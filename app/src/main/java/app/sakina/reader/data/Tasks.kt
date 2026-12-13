package app.sakina.reader.data

import android.content.Context
import androidx.compose.runtime.mutableStateListOf
import app.sakina.reader.Reminders
import org.json.JSONArray
import org.json.JSONObject

data class Task(val id: Long, val title: String, val time: Long, val done: Boolean)

/** One-off reminders written by the user: a note and a moment in time. */
class Tasks(private val context: Context) {
    private val sp = context.getSharedPreferences("sakina_tasks", Context.MODE_PRIVATE)
    val list = mutableStateListOf<Task>()

    init {
        val a = JSONArray(sp.getString("tasks", "[]"))
        for (i in 0 until a.length()) a.getJSONObject(i).let { list.add(Task(it.getLong("id"), it.getString("t"), it.getLong("w"), it.optBoolean("d"))) }
    }

    private fun save() {
        val a = JSONArray()
        list.forEach { a.put(JSONObject().put("id", it.id).put("t", it.title).put("w", it.time).put("d", it.done)) }
        sp.edit().putString("tasks", a.toString()).apply()
    }

    fun add(title: String, time: Long) {
        val t = Task(System.currentTimeMillis(), title.trim(), time, false)
        list.add(t); list.sortBy { it.time }; save()
        Reminders.scheduleTask(context, t)
    }

    fun toggle(t: Task) {
        val i = list.indexOf(t); if (i < 0) return
        val n = t.copy(done = !t.done)
        list[i] = n; save()
        if (n.done) Reminders.cancelTask(context, n) else Reminders.scheduleTask(context, n)
    }

    fun remove(t: Task) { list.remove(t); save(); Reminders.cancelTask(context, t) }

    fun rescheduleAll() = list.filter { !it.done }.forEach { Reminders.scheduleTask(context, it) }
}
