package app.sakina.recorder

import java.io.File
import java.io.RandomAccessFile
import java.nio.ByteBuffer
import java.nio.ByteOrder

object Wav {
    fun write(f: File, pcm: ShortArray, sr: Int) {
        f.parentFile?.mkdirs()
        val data = pcm.size * 2
        val b = ByteBuffer.allocate(44 + data).order(ByteOrder.LITTLE_ENDIAN)
        b.put("RIFF".toByteArray()); b.putInt(36 + data); b.put("WAVE".toByteArray())
        b.put("fmt ".toByteArray()); b.putInt(16); b.putShort(1); b.putShort(1)
        b.putInt(sr); b.putInt(sr * 2); b.putShort(2); b.putShort(16)
        b.put("data".toByteArray()); b.putInt(data)
        for (s in pcm) b.putShort(s)
        val tmp = File(f.path + ".tmp")
        tmp.writeBytes(b.array())
        tmp.renameTo(f)
    }

    /** Читает моно 16-бит WAV, который записало это же приложение. */
    fun read(f: File): Pair<ShortArray, Int>? = try {
        RandomAccessFile(f, "r").use { r ->
            val all = ByteArray(r.length().toInt()); r.readFully(all)
            val b = ByteBuffer.wrap(all).order(ByteOrder.LITTLE_ENDIAN)
            val sr = b.getInt(24)
            val n = (all.size - 44) / 2
            val out = ShortArray(n) { b.getShort(44 + it * 2) }
            out to sr
        }
    } catch (e: Exception) { null }
}
