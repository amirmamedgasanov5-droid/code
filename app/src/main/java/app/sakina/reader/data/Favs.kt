package app.sakina.reader.data

import androidx.compose.runtime.mutableStateListOf
import org.json.JSONArray
import org.json.JSONObject

/** Saved cards (wisdom, scholars' sayings, ...) kept in preferences as JSON. */
object Favs {
    class Item(val text: String, val source: String)
    val items = mutableStateListOf<Item>()
    private var prefs: Prefs? = null

    fun init(p: Prefs) {
        if (prefs != null) return
        prefs = p
        runCatching {
            val a = JSONArray(p.strOf("favs", "[]"))
            for (i in 0 until a.length()) { val o = a.getJSONObject(i); items += Item(o.getString("t"), o.optString("s")) }
        }
    }

    fun has(text: String) = items.any { it.text == text }

    fun toggle(text: String, source: String) {
        val i = items.indexOfFirst { it.text == text }
        if (i >= 0) items.removeAt(i) else items.add(0, Item(text, source))
        save()
    }

    fun remove(item: Item) { items.remove(item); save() }

    private fun save() {
        val a = JSONArray()
        items.forEach { a.put(JSONObject().put("t", it.text).put("s", it.source)) }
        prefs?.putStr("favs", a.toString())
    }
}
