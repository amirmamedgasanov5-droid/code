package app.sakina.recorder

import kotlin.math.PI
import kotlin.math.abs
import kotlin.math.cos
import kotlin.math.log10
import kotlin.math.max
import kotlin.math.min
import kotlin.math.pow
import kotlin.math.sin
import kotlin.math.sqrt

/** Обработка записи: фильтр низких частот, шумоподавление, обрезка тишины, нормализация, плавные края. */
object Dsp {
    fun process(src: ShortArray, sr: Int, c: Cfg): ShortArray {
        if (src.isEmpty()) return src
        var x = FloatArray(src.size) { src[it] / 32768f }
        if (c.hpHz > 0) x = highpass(x, sr, c.hpHz.toFloat())
        if (c.nr > 0) x = denoise(x, sr, c.nr)
        if (c.trim) x = trim(x, sr, c.trimDb, c.padMs)
        if (c.normalize) normalize(x, c.targetDb)
        fade(x, sr, c.fadeMs)
        return ShortArray(x.size) { (x[it] * 32767f).coerceIn(-32768f, 32767f).toInt().toShort() }
    }

    private fun db(v: Float) = 20f * log10(max(v, 1e-6f))
    private fun lin(db: Float) = 10f.pow(db / 20f)

    /** Биквад Баттерворта 2-го порядка, дважды (≈ 24 дБ/окт.). */
    private fun highpass(x: FloatArray, sr: Int, fc: Float): FloatArray {
        val w = 2.0 * PI * fc / sr
        val q = 0.7071
        val alpha = sin(w) / (2 * q)
        val cw = cos(w)
        val a0 = 1 + alpha
        val b0 = ((1 + cw) / 2 / a0).toFloat(); val b1 = (-(1 + cw) / a0).toFloat(); val b2 = b0
        val a1 = (-2 * cw / a0).toFloat(); val a2 = ((1 - alpha) / a0).toFloat()
        var y = x
        repeat(2) {
            val o = FloatArray(y.size)
            var x1 = 0f; var x2 = 0f; var y1 = 0f; var y2 = 0f
            for (i in y.indices) {
                val v = b0 * y[i] + b1 * x1 + b2 * x2 - a1 * y1 - a2 * y2
                x2 = x1; x1 = y[i]; y2 = y1; y1 = v; o[i] = v
            }
            y = o
        }
        return y
    }

    private fun frameRms(x: FloatArray, frame: Int): FloatArray {
        val n = (x.size + frame - 1) / frame
        return FloatArray(n) { f ->
            val s = f * frame; val e = min(x.size, s + frame)
            var acc = 0.0
            for (i in s until e) acc += x[i] * x[i]
            sqrt(acc / max(1, e - s)).toFloat()
        }
    }

    /** Порог шума оценивается как 15-й перцентиль громкости кадров (в паузах слышен только шум). */
    private fun noiseFloor(rms: FloatArray): Float {
        val s = rms.sorted()
        return s[(s.size * 0.15f).toInt().coerceIn(0, s.size - 1)]
    }

    /** Мягкий экспандер: в паузах и между звуками громкость падает, голос не трогаем. */
    private fun denoise(x: FloatArray, sr: Int, strength: Int): FloatArray {
        val frame = sr / 100
        val rms = frameRms(x, frame)
        val floor = max(noiseFloor(rms), 1e-4f)
        val thr = floor * (1.5f + strength / 25f)
        val minGain = 1f - 0.92f * (strength / 100f)
        val out = FloatArray(x.size)
        val att = 1f - kotlin.math.exp(-1f / (0.005f * sr))
        val rel = 1f - kotlin.math.exp(-1f / (0.120f * sr))
        var g = 1f
        for (i in x.indices) {
            val r = rms[min(rms.size - 1, i / frame)]
            val target = if (r >= thr) 1f else max(minGain, (r / thr).pow(1.5f))
            g += (target - g) * (if (target > g) att else rel)
            out[i] = x[i] * g
        }
        return out
    }

    private fun trim(x: FloatArray, sr: Int, thrDb: Int, padMs: Int): FloatArray {
        val frame = sr / 100
        val rms = frameRms(x, frame)
        val thr = max(lin(thrDb.toFloat()), noiseFloor(rms) * 3f)
        val first = rms.indexOfFirst { it >= thr }
        val last = rms.indexOfLast { it >= thr }
        if (first < 0 || last < first) return x
        val pad = sr * padMs / 1000
        val s = max(0, first * frame - pad)
        val e = min(x.size, (last + 1) * frame + pad)
        return x.copyOfRange(s, e)
    }

    private fun normalize(x: FloatArray, targetDb: Int) {
        var peak = 0f
        for (v in x) peak = max(peak, abs(v))
        if (peak < 1e-4f) return
        val gain = min(lin(targetDb.toFloat()) / peak, 30f)
        for (i in x.indices) x[i] *= gain
    }

    private fun fade(x: FloatArray, sr: Int, ms: Int) {
        val n = min(sr * ms / 1000, x.size / 2)
        for (i in 0 until n) { val k = i / n.toFloat(); x[i] *= k; x[x.size - 1 - i] *= k }
    }

    fun peakDb(x: ShortArray): Float { var p = 0; for (v in x) p = max(p, abs(v.toInt())); return db(p / 32768f) }

    /** Огибающая для рисования формы волны. */
    fun bars(x: ShortArray, n: Int): FloatArray {
        if (x.isEmpty()) return FloatArray(n)
        val step = max(1, x.size / n)
        return FloatArray(n) { b ->
            var p = 0; val s = b * step; val e = min(x.size, s + step)
            for (i in s until e) p = max(p, abs(x[i].toInt()))
            p / 32768f
        }
    }
}
