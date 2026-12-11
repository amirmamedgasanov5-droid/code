package app.sakina.reader.data

import android.content.Context

/** One explanation (sharh): the meaning, a list of benefits and a practical step. */
class Sharh(val meaning: String, val benefits: List<String>, val practice: String) {
    fun fullText(title: String) = buildString {
        append(title).append("\n\nСмысл. ").append(meaning).append("\n\nПользы:\n")
        benefits.forEach { append("• ").append(it).append('\n') }
        if (practice.isNotBlank()) append("\nПрактика. ").append(practice)
    }.trim()
}

/** Explanations of the forty (forty-two) hadiths of an-Nawawi, bundled as assets/sharh/nawawi40.txt. */
object SharhDb {
    private var cache: Map<Int, Sharh>? = null

    @Synchronized
    fun nawawi(ctx: Context, n: Int): Sharh? {
        val m = cache ?: load(ctx).also { cache = it }
        return m[n]
    }

    private fun load(ctx: Context): Map<Int, Sharh> {
        val out = HashMap<Int, Sharh>()
        val text = try { ctx.assets.open("sharh/nawawi40.txt").bufferedReader().readText() } catch (e: Exception) { return out }
        for (block in text.split(Regex("(?m)^=== ")).drop(1)) {
            val n = block.substringBefore('\n').trim().toIntOrNull() ?: continue
            val lines = block.substringAfter('\n').lines().map { it.trim() }.filter { it.isNotEmpty() }
            var meaning = ""; var practice = ""; val ben = ArrayList<String>()
            for (l in lines) when {
                l.startsWith("Смысл.") -> meaning = l.removePrefix("Смысл.").trim()
                l.startsWith("Пользы.") -> {}
                l.startsWith("•") -> ben += l.removePrefix("•").trim()
                l.startsWith("Практика.") -> practice = l.removePrefix("Практика.").trim()
            }
            out[n] = Sharh(meaning, ben, practice)
        }
        return out
    }
}
