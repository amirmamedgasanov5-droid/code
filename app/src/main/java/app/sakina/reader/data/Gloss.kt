package app.sakina.reader.data

/** Русские значения слов Корана. В базе значения английские: «wbw_ru.tsv» (английское значение, табуляция, русское) собран
 *  скриптом tools/gloss: словарь слов плюс правила. Это подстрочник для учёбы; смысл аята смотрите в переводе Э. Кулиева. */
object Gloss {
    private val map: Map<String, String> by lazy {
        val m = HashMap<String, String>(32000)
        runCatching {
            Db.appCtx?.assets?.open("wbw_ru.tsv")?.bufferedReader()?.useLines { ls ->
                ls.forEach { l -> val t = l.indexOf('\t'); if (t > 0) m[l.substring(0, t)] = l.substring(t + 1) }
            }
        }
        m
    }

    fun ru(en: String): String = map[en.trim()]?.takeIf { it.isNotBlank() } ?: en
}
