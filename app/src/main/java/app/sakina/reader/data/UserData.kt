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

    fun isBookmarked(sura: Int, aya: Int) = bookmarks.any { it.sura == sura && it.aya == aya }

    fun toggleBookmark(sura: Int, aya: Int, group: String = DEFAULT_GROUP) {
        val existing = bookmarks.indexOfFirst { it.sura == sura && it.aya == aya }
        if (existing >= 0) bookmarks.removeAt(existing) else bookmarks.add(0, Bookmark(sura, aya, group, "", System.currentTimeMillis()))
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

    companion object { const val DEFAULT_GROUP = "Избранное" }
}
