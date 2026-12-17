package app.sakina.recorder

import android.annotation.SuppressLint
import android.media.AudioFormat
import android.media.AudioRecord
import android.media.audiofx.AcousticEchoCanceler
import android.media.audiofx.AutomaticGainControl
import android.media.audiofx.NoiseSuppressor
import android.os.Handler
import android.os.Looper
import kotlin.math.abs
import kotlin.math.max

/** Запись с микрофона: 16 бит, моно. Аппаратное шумоподавление/AGC/эхоподавление включаются по настройкам. */
class Rec(private val c: Cfg, private val long: Boolean, private val onLevel: (Float) -> Unit, private val onAutoStop: () -> Unit) {
    private var ar: AudioRecord? = null
    private var thread: Thread? = null
    @Volatile private var running = false
    private var buf = ShortArray(44100 * 4)
    private var len = 0
    private val h = Handler(Looper.getMainLooper())
    private var fx = mutableListOf<android.media.audiofx.AudioEffect>()
    var sampleRate = 44100; private set
    var notes = mutableListOf<String>(); private set

    @SuppressLint("MissingPermission")
    fun start(): Boolean {
        sampleRate = c.sampleRate
        val min = AudioRecord.getMinBufferSize(sampleRate, AudioFormat.CHANNEL_IN_MONO, AudioFormat.ENCODING_PCM_16BIT)
        if (min <= 0) return false
        val r = try {
            AudioRecord(c.source, sampleRate, AudioFormat.CHANNEL_IN_MONO, AudioFormat.ENCODING_PCM_16BIT, min * 4)
        } catch (e: Exception) { return false }
        if (r.state != AudioRecord.STATE_INITIALIZED) { r.release(); return false }
        ar = r
        notes.clear()
        val sid = r.audioSessionId
        if (c.hwNs) { if (NoiseSuppressor.isAvailable()) NoiseSuppressor.create(sid)?.let { it.enabled = true; fx += it } else notes += "аппаратное шумоподавление недоступно" }
        if (c.hwAec) { if (AcousticEchoCanceler.isAvailable()) AcousticEchoCanceler.create(sid)?.let { it.enabled = true; fx += it } else notes += "эхоподавление недоступно" }
        if (c.hwAgc) { if (AutomaticGainControl.isAvailable()) AutomaticGainControl.create(sid)?.let { it.enabled = true; fx += it } else notes += "AGC недоступен" }
        len = 0; running = true
        r.startRecording()
        val voiceThr = (32768 * Math.pow(10.0, c.voiceDb / 20.0)).toInt()
        thread = Thread {
            val chunk = ShortArray(sampleRate / 50)
            var voiced = false; var quiet = 0; var fired = false
            val maxLen = sampleRate * (if (long) 120 else 12)
            val silenceNeed = if (long) max(c.silenceMs, 2200) else c.silenceMs
            while (running) {
                val n = r.read(chunk, 0, chunk.size)
                if (n <= 0) continue
                if (len + n > buf.size) buf = buf.copyOf(buf.size * 2)
                System.arraycopy(chunk, 0, buf, len, n); len += n
                var p = 0
                for (i in 0 until n) p = max(p, abs(chunk[i].toInt()))
                val lvl = p / 32768f
                h.post { onLevel(lvl) }
                if (p >= voiceThr) { voiced = true; quiet = 0 } else if (voiced) quiet += n * 1000 / sampleRate
                if (!fired && ((c.autoStop && voiced && quiet >= silenceNeed) || len >= maxLen)) { fired = true; h.post { onAutoStop() } }
            }
        }.also { it.start() }
        return true
    }

    fun stop(): ShortArray {
        running = false
        try { thread?.join(500) } catch (_: Exception) {}
        try { ar?.stop() } catch (_: Exception) {}
        fx.forEach { try { it.release() } catch (_: Exception) {} }; fx.clear()
        ar?.release(); ar = null
        return buf.copyOf(len)
    }
}
