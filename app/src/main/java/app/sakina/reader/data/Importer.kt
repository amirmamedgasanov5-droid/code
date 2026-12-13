package app.sakina.reader.data

import android.content.Context
import android.database.sqlite.SQLiteDatabase
import android.net.Uri
import org.json.JSONArray
import org.json.JSONObject
import java.io.File

/**
 * Brings bookmarks over from files exported by other apps (including the previous "Коран и Сунна"):
 * SQLite backups with sura/ayah tables, JSON exports, and plain text lists of references such as "2:255".
 */
object Importer {
    class Result(val bookmarks: Int, val groups: Int, val kind: String)

    private val suraNames = listOf("sura", "surah", "soura", "chapter")
    private val ayaNames = listOf("ayah", "aya", "ayat", "verse")

    fun import(ctx: Context, uri: Uri, user: UserData): Result? {
        val bytes = ctx.contentResolver.openInputStream(uri)?.use { it.readBytes() } ?: return null
        if (bytes.size > 120_000_000) return null
        val groupsBefore = user.groups.size
        val head = String(bytes, 0, minOf(16, bytes.size), Charsets.ISO_8859_1)
        val (added, kind) = when {
            head.startsWith("SQLite format 3") -> fromSqlite(ctx, bytes, user) to "База данных"
            else -> {
                val text = String(bytes, Charsets.UTF_8).trimStart('﻿')
                val t = text.trimStart()
                when {
                    t.startsWith("{") && t.contains("\"bookmarks\"") && t.contains("\"duas\"") -> {
                        val before = user.bookmarks.size
                        if (user.import(text)) (user.bookmarks.size - before) to "Резервная копия Сакины" else 0 to "?"
                    }
                    t.startsWith("{") || t.startsWith("[") -> fromJson(t, user) to "JSON"
                    else -> fromText(text, user) to "Текст"
                }
            }
        }
        return Result(added, user.groups.size - groupsBefore, kind)
    }

    fun hasStorageAccess(ctx: Context): Boolean =
        if (android.os.Build.VERSION.SDK_INT >= 30) android.os.Environment.isExternalStorageManager()
        else androidx.core.content.ContextCompat.checkSelfPermission(ctx, android.Manifest.permission.READ_EXTERNAL_STORAGE) == android.content.pm.PackageManager.PERMISSION_GRANTED

    /** Looks through shared storage for exports and backups left there by other Quran apps. */
    @Suppress("DEPRECATION")
    fun scan(): List<File> {
        val root = android.os.Environment.getExternalStorageDirectory() ?: return emptyList()
        val out = ArrayList<File>()
        val ext = setOf("vai", "db", "sqlite", "sqlite3", "json", "txt", "bak", "backup")
        val hint = Regex("quran|коран|bookmark|закладк|vai|backup|sunna|сунна|muslim|hafiz|ayah", RegexOption.IGNORE_CASE)
        fun walk(d: File, depth: Int, inHinted: Boolean) {
            val list = try { d.listFiles() } catch (_: Exception) { null } ?: return
            for (f in list) {
                if (f.name.startsWith(".")) continue
                if (f.isDirectory) {
                    if (depth < 3 && f.name != "Android" && f.name != "DCIM" && f.name != "Pictures" && f.name != "Movies" && f.name != "Music")
                        walk(f, depth + 1, inHinted || hint.containsMatchIn(f.name))
                } else if (f.length() in 20..120_000_000 && f.extension.lowercase() in ext && (inHinted || hint.containsMatchIn(f.name))) out.add(f)
            }
        }
        walk(root, 0, false)
        return out.sortedByDescending { it.lastModified() }.take(40)
    }

    private val special = setOf("no_tag", "dua_tag", "rukia_tag", "нажмите и держите")
    private fun realTag(n: String) = n.isNotBlank() && n.trim().lowercase() !in special

    private fun valid(sura: Int, aya: Int) = sura in 1..114 && aya >= 1 && aya <= Quran.sura(sura).ayahCount

    private fun fromSqlite(ctx: Context, bytes: ByteArray, user: UserData): Int {
        val f = File.createTempFile("import", ".db", ctx.cacheDir)
        var added = 0
        try {
            f.writeBytes(bytes)
            val db = SQLiteDatabase.openDatabase(f.path, null, SQLiteDatabase.OPEN_READONLY)
            db.use { d ->
                val tables = ArrayList<String>()
                d.rawQuery("select name from sqlite_master where type='table'", null).use { while (it.moveToNext()) tables.add(it.getString(0)) }
                // tag names: tags(_ID, name) joined through bookmark_tag(bookmark_id, tag_id)
                val tagOf = HashMap<Long, MutableList<String>>()
                if ("tags" in tables && "bookmark_tag" in tables) {
                    val names = HashMap<Long, String>()
                    d.rawQuery("select _ID, name from tags", null).use { while (it.moveToNext()) names[it.getLong(0)] = it.getString(1) ?: "" }
                    d.rawQuery("select bookmark_id, tag_id from bookmark_tag", null).use { while (it.moveToNext()) names[it.getLong(1)]?.let { n -> if (realTag(n)) tagOf.getOrPut(it.getLong(0)) { ArrayList() }.add(n.trim()) } }
                }
                for (t in tables) {
                    val cols = ArrayList<String>()
                    d.rawQuery("pragma table_info(\"$t\")", null).use { while (it.moveToNext()) cols.add(it.getString(1)) }
                    val low = cols.map { it.lowercase() }
                    val sc = cols.getOrNull(low.indexOfFirst { it in suraNames }) ?: continue
                    val ac = cols.getOrNull(low.indexOfFirst { it in ayaNames }) ?: continue
                    val idc = cols.getOrNull(low.indexOfFirst { it == "_id" || it == "id" })
                    val nc = cols.getOrNull(low.indexOfFirst { it == "comment" })
                    val nc2 = cols.getOrNull(low.indexOfFirst { it == "note" || it == "text" || it == "notes" || it == "memo" })
                    val dc = cols.getOrNull(low.indexOfFirst { it.contains("date") || it.contains("time") })
                    val sel = listOfNotNull(sc, ac, idc, nc, nc2).joinToString(",") { "\"$it\"" } + (if (dc != null) ",strftime('%s',\"$dc\")" else "")
                    d.rawQuery("select $sel from \"$t\"", null).use { c ->
                        while (c.moveToNext()) {
                            var i = 0
                            val s = c.getInt(i++); val a = c.getInt(i++)
                            val id = if (idc != null) c.getLong(i++) else -1L
                            val n1 = if (nc != null) (c.getString(i++) ?: "") else ""
                            val n2 = if (nc2 != null) (c.getString(i++) ?: "") else ""
                            val note = listOf(n1, n2).map { it.trim() }.filter { it.isNotEmpty() }.distinct().joinToString("\n")
                            val ts = if (dc != null) c.getLong(i++) * 1000 else 0L
                            if (valid(s, a)) {
                                val gs = tagOf[id]?.distinct() ?: listOf("")
                                var any = false
                                gs.forEach { g -> if (user.addBookmark(s, a, g, note, ts)) any = true }
                                if (any) added++
                            }
                        }
                    }
                }
            }
        } catch (_: Exception) {
        } finally { f.delete() }
        return added
    }

    private fun fromJson(text: String, user: UserData): Int {
        var added = 0
        fun walk(x: Any?) {
            when (x) {
                is JSONArray -> for (i in 0 until x.length()) walk(x.opt(i))
                is JSONObject -> {
                    val keys = x.keys().asSequence().associateBy { it.lowercase() }
                    val sk = suraNames.firstNotNullOfOrNull { keys[it] }
                    val ak = ayaNames.firstNotNullOfOrNull { keys[it] }
                    if (sk != null && ak != null) {
                        val s = x.optInt(sk); val a = x.optInt(ak)
                        val note = listOf("comment", "note", "notes", "text", "memo").mapNotNull { keys[it]?.let { k -> x.optString(k).trim() } }.filter { it.isNotEmpty() }.distinct().joinToString("\n")
                        val group = listOf("tag", "group", "folder", "category").firstNotNullOfOrNull { keys[it] }?.let { x.optString(it) } ?: ""
                        if (valid(s, a) && user.addBookmark(s, a, group, note, 0)) added++
                    } else keys.values.forEach { walk(x.opt(it)) }
                }
            }
        }
        try { walk(if (text.startsWith("[")) JSONArray(text) else JSONObject(text)) } catch (_: Exception) { }
        return added
    }

    private fun fromText(text: String, user: UserData): Int {
        var added = 0
        Regex("""(?<![\d])(\d{1,3})\s*[:,.\-/]\s*(\d{1,3})(?![\d])""").findAll(text).forEach { m ->
            val s = m.groupValues[1].toInt(); val a = m.groupValues[2].toInt()
            if (valid(s, a) && user.addBookmark(s, a, "Импорт", "", 0)) added++
        }
        return added
    }
}
