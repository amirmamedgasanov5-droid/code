package app.sakina.reader.data

import android.content.Context
import androidx.compose.runtime.mutableStateListOf
import org.json.JSONArray
import org.json.JSONObject

data class Bookmark(val sura: Int, val aya: Int, val group: String, val note: String, val time: Long)

data class UserDua(val id: Long, val title: String, val arabic: String, val text: String)

/** Bookmarks (with groups) and user-written invocations, persisted as JSON. */
class UserData(context: Context) {
    private val sp = context.getSharedPreferences("sakina_user", Context.MODE_PRIVATE)

    val bookmarks = mutableStateListOf<Bookmark>()
    val groups = mutableStateListOf<String>()
    val duas = mutableStateListOf<UserDua>()

    init {
        JSONArray(sp.getString("bookmarks", "[]")).let { a ->
            for (i in 0 until a.length()) a.getJSONObject(i).let {
                bookmarks.add(Bookmark(it.getInt("s"), it.getInt("a"), it.optString("g", DEFAULT_GROUP), it.optString("n"), it.optLong("t")))
            }
        }
        JSONArray(sp.getString("groups", "[]")).let { a -> for (i in 0 until a.length()) groups.add(a.getString(i)) }
        if (DEFAULT_GROUP !in groups) groups.add(0, DEFAULT_GROUP)
        JSONArray(sp.getString("duas", "[]")).let { a ->
            for (i in 0 until a.length()) a.getJSONObject(i).let {
                duas.add(UserDua(it.getLong("id"), it.getString("title"), it.optString("ar"), it.optString("tx")))
            }
        }
    }

    private fun save() {
        val b = JSONArray()
        bookmarks.forEach { b.put(JSONObject().put("s", it.sura).put("a", it.aya).put("g", it.group).put("n", it.note).put("t", it.time)) }
        val g = JSONArray(); groups.forEach { g.put(it) }
        val d = JSONArray()
        duas.forEach { d.put(JSONObject().put("id", it.id).put("title", it.title).put("ar", it.arabic).put("tx", it.text)) }
        sp.edit().putString("bookmarks", b.toString()).putString("groups", g.toString()).putString("duas", d.toString()).apply()
    }

    fun bookmarkOf(sura: Int, aya: Int) = bookmarks.firstOrNull { it.sura == sura && it.aya == aya }

    fun isBookmarked(sura: Int, aya: Int) = bookmarks.any { it.sura == sura && it.aya == aya }

    fun toggleBookmark(sura: Int, aya: Int, group: String = DEFAULT_GROUP) {
        val existing = bookmarks.indexOfFirst { it.sura == sura && it.aya == aya }
        if (existing >= 0) bookmarks.removeAll { it.sura == sura && it.aya == aya } else bookmarks.add(0, Bookmark(sura, aya, group, "", System.currentTimeMillis()))
        save()
    }

    fun update(old: Bookmark, group: String, note: String) {
        val i = bookmarks.indexOf(old)
        if (i >= 0) bookmarks[i] = old.copy(group = group, note = note)
        save()
    }

    fun addGroup(name: String) {
        val n = name.trim()
        if (n.isNotEmpty() && n !in groups) { groups.add(n); save() }
    }

    fun removeGroup(name: String) {
        if (name == DEFAULT_GROUP) return
        groups.remove(name)
        for (i in bookmarks.indices) if (bookmarks[i].group == name) bookmarks[i] = bookmarks[i].copy(group = DEFAULT_GROUP)
        save()
    }

    fun addDua(title: String, arabic: String, text: String) {
        duas.add(0, UserDua(System.currentTimeMillis(), title.trim(), arabic.trim(), text.trim())); save()
    }

    fun removeDua(id: Long) { duas.removeAll { it.id == id }; save() }

    /** Adds a bookmark unless it already exists; creates the group when needed. Returns true if added. */
    fun addBookmark(sura: Int, aya: Int, group: String, note: String, time: Long): Boolean {
        val g = group.trim().ifEmpty { DEFAULT_GROUP }
        val ex = bookmarks.indexOfFirst { it.sura == sura && it.aya == aya && it.group == g }
        if (ex >= 0) {
            if (note.isNotBlank() && bookmarks[ex].note.isBlank()) { bookmarks[ex] = bookmarks[ex].copy(note = note); save() }
            return false
        }
        if (g !in groups) groups.add(g)
        bookmarks.add(Bookmark(sura, aya, g, note, if (time > 0) time else System.currentTimeMillis()))
        save()
        return true
    }

    /** Everything the user created, as one JSON text (for backup). */
    fun export(): String = JSONObject().put("bookmarks", sp.getString("bookmarks", "[]")).put("groups", sp.getString("groups", "[]")).put("duas", sp.getString("duas", "[]")).toString()

    /** Merges a backup produced by [export]; returns false if the text is not a backup. */
    fun import(text: String): Boolean = try {
        val o = JSONObject(text)
        val b = JSONArray(o.getString("bookmarks"))
        for (i in 0 until b.length()) b.getJSONObject(i).let {
            val s = it.getInt("s"); val a = it.getInt("a")
            if (!isBookmarked(s, a)) bookmarks.add(Bookmark(s, a, it.optString("g", DEFAULT_GROUP), it.optString("n"), it.optLong("t")))
        }
        val g = JSONArray(o.getString("groups")); for (i in 0 until g.length()) if (g.getString(i) !in groups) groups.add(g.getString(i))
        val d = JSONArray(o.getString("duas"))
        for (i in 0 until d.length()) d.getJSONObject(i).let { x -> if (duas.none { it.id == x.getLong("id") }) duas.add(UserDua(x.getLong("id"), x.getString("title"), x.optString("ar"), x.optString("tx"))) }
        save(); true
    } catch (_: Exception) { false }

    companion object { const val DEFAULT_GROUP = "Избранное" }
}
