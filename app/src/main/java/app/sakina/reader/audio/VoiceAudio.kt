package app.sakina.reader.audio

import android.content.Context
import androidx.media3.common.C
import app.sakina.reader.data.Db
import org.json.JSONObject

/**
 * The recorded Russian voices of the previous app: a human reading of the Kuliev translation (one file per sura)
 * and of as-Saadi's tafsir (files covering groups of ayahs). Per-ayah start/end times, saved from the previous
 * app, let each ayah be cut out of those files.
 */
object VoiceAudio {
    class Segment(val from: Int, val to: Int, val url: String)
    /** A piece of a recording: [start]..[end] milliseconds ([end] = [C.TIME_END_OF_SOURCE] for "to the end"). */
    class Clip(val url: String, val start: Long, val end: Long)

    private const val TRANSLATION = "https://s2.musulmanin.com/quran-rus/quran-rus/"
    private const val TAFSIR = "https://www.quran.ink/mp3/"
    private var table: Map<String, Map<Int, List<Segment>>>? = null

    private fun load(ctx: Context): Map<String, Map<Int, List<Segment>>> {
        val o = JSONObject(ctx.assets.open("tafsir_audio.json").bufferedReader().use { it.readText() })
        return o.keys().asSequence().associateWith { ver ->
            val v = o.getJSONObject(ver)
            v.keys().asSequence().associate { k ->
                val a = v.getJSONArray(k)
                k.toInt() to List(a.length()) { i -> a.getJSONArray(i).let { Segment(it.getInt(0), it.getInt(1), TAFSIR + it.getString(2) + ".mp3") } }
            }
        }
    }

    private fun ints(name: String) = Db.list(name).map { it.trim().toLongOrNull() ?: 0L }

    fun translationClip(sura: Int, aya: Int): Clip? {
        val t = ints("kulinew$sura")
        val s = t.getOrNull(aya - 1) ?: return null
        val e = t.getOrNull(aya) ?: return null
        if (e <= s) return null
        return Clip(TRANSLATION + "%03d.mp3".format(sura), s, e)
    }

    fun tafsirClip(ctx: Context, sura: Int, aya: Int): Clip? {
        val tbl = table ?: load(ctx).also { table = it }
        var ver = "new"
        var times = ints("tafnewime$sura")
        if (times.none { it != 0L }) { ver = "old"; times = ints("tafime$sura") }
        val s = times.getOrNull((aya - 1) * 2) ?: return null
        val e = times.getOrNull((aya - 1) * 2 + 1) ?: return null
        if (s == 0L && e == 0L) return null
        val seg = tbl[ver]?.get(sura)?.firstOrNull { aya in it.from..it.to } ?: return null
        val end = if (e == -5L) C.TIME_END_OF_SOURCE else e
        if (end != C.TIME_END_OF_SOURCE && end <= s) return null
        return Clip(seg.url, s, end)
    }
}
