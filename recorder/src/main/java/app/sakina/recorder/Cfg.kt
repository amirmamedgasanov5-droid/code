package app.sakina.recorder

import android.content.Context
import android.media.MediaRecorder

/** Все настройки записи; хранятся в SharedPreferences. */
class Cfg(ctx: Context) {
    private val p = ctx.getSharedPreferences("cfg", Context.MODE_PRIVATE)

    var source: Int get() = p.getInt("source", MediaRecorder.AudioSource.VOICE_RECOGNITION); set(v) = p.edit().putInt("source", v).apply()
    var sampleRate: Int get() = p.getInt("sr", 44100); set(v) = p.edit().putInt("sr", v).apply()
    var hwNs: Boolean get() = p.getBoolean("hwNs", true); set(v) = p.edit().putBoolean("hwNs", v).apply()
    var hwAec: Boolean get() = p.getBoolean("hwAec", false); set(v) = p.edit().putBoolean("hwAec", v).apply()
    var hwAgc: Boolean get() = p.getBoolean("hwAgc", false); set(v) = p.edit().putBoolean("hwAgc", v).apply()
    var hpHz: Int get() = p.getInt("hp", 80); set(v) = p.edit().putInt("hp", v).apply()
    var nr: Int get() = p.getInt("nr", 50); set(v) = p.edit().putInt("nr", v).apply()
    var trim: Boolean get() = p.getBoolean("trim", true); set(v) = p.edit().putBoolean("trim", v).apply()
    var trimDb: Int get() = p.getInt("trimDb", -45); set(v) = p.edit().putInt("trimDb", v).apply()
    var padMs: Int get() = p.getInt("padMs", 250); set(v) = p.edit().putInt("padMs", v).apply()
    var normalize: Boolean get() = p.getBoolean("norm", true); set(v) = p.edit().putBoolean("norm", v).apply()
    var targetDb: Int get() = p.getInt("targetDb", -1); set(v) = p.edit().putInt("targetDb", v).apply()
    var fadeMs: Int get() = p.getInt("fade", 15); set(v) = p.edit().putInt("fade", v).apply()
    var countdown: Int get() = p.getInt("cd", 2); set(v) = p.edit().putInt("cd", v).apply()
    var autoStop: Boolean get() = p.getBoolean("auto", true); set(v) = p.edit().putBoolean("auto", v).apply()
    var silenceMs: Int get() = p.getInt("sil", 900); set(v) = p.edit().putInt("sil", v).apply()
    var voiceDb: Int get() = p.getInt("voiceDb", -35); set(v) = p.edit().putInt("voiceDb", v).apply()
    var autoNext: Boolean get() = p.getBoolean("next", false); set(v) = p.edit().putBoolean("next", v).apply()
    var keepOn: Boolean get() = p.getBoolean("keepOn", true); set(v) = p.edit().putBoolean("keepOn", v).apply()
}
