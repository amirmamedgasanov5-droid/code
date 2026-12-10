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
                val tagOf = HashMap<Long, String>()
                if ("tags" in tables && "bookmark_tag" in tables) {
                    val names = HashMap<Long, String>()
                    d.rawQuery("select _ID, name from tags", null).use { while (it.moveToNext()) names[it.getLong(0)] = it.getString(1) ?: "" }
                    d.rawQuery("select bookmark_id, tag_id from bookmark_tag", null).use { while (it.moveToNext()) names[it.getLong(1)]?.let { n -> tagOf.putIfAbsent(it.getLong(0), n) } }
                }
                for (t in tables) {
                    val cols = ArrayList<String>()
                    d.rawQuery("pragma table_info(\"$t\")", null).use { while (it.moveToNext()) cols.add(it.getString(1)) }
                    val low = cols.map { it.lowercase() }
                    val sc = cols.getOrNull(low.indexOfFirst { it in suraNames }) ?: continue
                    val ac = cols.getOrNull(low.indexOfFirst { it in ayaNames }) ?: continue
                    val idc = cols.getOrNull(low.indexOfFirst { it == "_id" || it == "id" })
                    val nc = cols.getOrNull(low.indexOfFirst { it == "note" || it == "comment" || it == "text" })
                    val dc = cols.getOrNull(low.indexOfFirst { it.contains("date") || it.contains("time") })
                    val sel = listOfNotNull(sc, ac, idc, nc, dc).joinToString(",") { "\"$it\"" }
                    d.rawQuery("select $sel from \"$t\"", null).use { c ->
                        while (c.moveToNext()) {
                            var i = 0
                            val s = c.getInt(i++); val a = c.getInt(i++)
                            val id = if (idc != null) c.getLong(i++) else -1L
                            val note = if (nc != null) (c.getString(i++) ?: "") else ""
                            if (dc != null) i++
                            if (valid(s, a) && user.addBookmark(s, a, tagOf[id] ?: "", note, 0)) added++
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
                        val note = listOf("note", "comment", "text").firstNotNullOfOrNull { keys[it] }?.let { x.optString(it) } ?: ""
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
