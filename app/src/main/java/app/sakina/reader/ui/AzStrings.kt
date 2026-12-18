package app.sakina.reader.ui

import android.content.Context

/**
 * Azərbaycan dili: ключ — русский исходный текст. Словарь лежит в assets/i18n_az.tsv
 * (строка «ru<TAB>az»; строки, начинающиеся с «~», — фрагменты для шаблонных строк с числами и именами).
 */
object AzStrings {
    private var full: Map<String, String> = emptyMap()
    private var frags: List<Pair<String, String>> = emptyList()
    @Volatile private var loaded = false

    fun load(ctx: Context) {
        if (loaded) return
        val f = HashMap<String, String>(4096); val g = ArrayList<Pair<String, String>>()
        runCatching {
            ctx.assets.open("i18n_az.tsv").bufferedReader().useLines { lines ->
                for (l in lines) {
                    if (l.isBlank()) continue
                    val frag = l.startsWith("~")
                    val t = (if (frag) l.substring(1) else l).split('\t')
                    if (t.size < 2) continue
                    val k = t[0].replace("\\n", "\n"); val v = t[1].replace("\\n", "\n")
                    if (frag) g += k to v else f[k] = v
                }
            }
        }
        loadData(ctx); full = f; frags = g.sortedByDescending { it.first.length }; loaded = true
    }

    private var dataMap: Map<String, String> = emptyMap()

    /** Переводы массивов базы данных: ключ «имя|номер». */
    fun data(key: String): String? = dataMap[key]

    fun loadData(ctx: Context) {
        val m = HashMap<String, String>(2048)
        runCatching {
            ctx.assets.open("i18n_az_data.tsv").bufferedReader().useLines { lines ->
                for (l in lines) { val t = l.split('\t'); if (t.size >= 2) m[t[0]] = t[1].replace("\\n", "\n") }
            }
        }
        dataMap = m
    }

    fun tr(s: String): String {
        full[s]?.let { return it }
        var out = s
        for ((ru, az) in frags) if (out.contains(ru)) out = out.replace(ru, az)
        return out
    }
}
