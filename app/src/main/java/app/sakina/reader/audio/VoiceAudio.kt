package app.sakina.reader.audio

import android.content.Context
import org.json.JSONObject

/**
 * The recorded Russian voices used by the previous app: a human reading of the Kuliev translation
 * (one file per sura) and of as-Saadi's tafsir (files covering groups of ayahs).
 */
object VoiceAudio {
    class Segment(val from: Int, val to: Int, val url: String)

    private const val TRANSLATION = "https://s2.musulmanin.com/quran-rus/quran-rus/"
    private const val TAFSIR = "https://www.quran.ink/mp3/"
    private var table: Map<Int, List<Segment>>? = null

    fun translationUrl(sura: Int) = TRANSLATION + "%03d.mp3".format(sura)

    fun tafsir(ctx: Context, sura: Int): List<Segment> {
        val t = table ?: load(ctx).also { table = it }
        return t[sura] ?: emptyList()
    }

    private fun load(ctx: Context): Map<Int, List<Segment>> {
        val o = JSONObject(ctx.assets.open("tafsir_audio.json").bufferedReader().use { it.readText() })
        val m = HashMap<Int, List<Segment>>()
        for (k in o.keys()) {
            val a = o.getJSONArray(k)
            m[k.toInt()] = List(a.length()) { i -> a.getJSONArray(i).let { Segment(it.getInt(0), it.getInt(1), TAFSIR + it.getString(2) + ".mp3") } }
        }
        return m
    }
}
