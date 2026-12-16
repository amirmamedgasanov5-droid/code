package app.sakina.recorder

import android.content.Context
import android.content.Intent
import androidx.core.content.FileProvider
import java.io.File
import java.util.zip.ZipEntry
import java.util.zip.ZipOutputStream

class Store(private val ctx: Context) {
    private val dir get() = File(ctx.filesDir, "rec").also { it.mkdirs() }
    fun file(n: Int) = File(dir, "n_$n.wav")
    fun has(n: Int) = file(n).let { it.exists() && it.length() > 44 }
    fun count() = NAMES.count { has(it.n) }
    fun delete(n: Int) { file(n).delete() }

    /** Собирает все записанные имена в один zip: n_<номер>.wav + список.txt. */
    fun export(): Intent? {
        val have = NAMES.filter { has(it.n) }
        if (have.isEmpty()) return null
        val out = File(ctx.cacheDir, "export").also { it.mkdirs() }
        out.listFiles()?.forEach { it.delete() }
        val zip = File(out, "sakina_names_${have.size}.zip")
        ZipOutputStream(zip.outputStream().buffered()).use { z ->
            have.forEach {
                z.putNextEntry(ZipEntry("n_${it.n}.wav")); file(it.n).inputStream().use { i -> i.copyTo(z) }; z.closeEntry()
            }
            z.putNextEntry(ZipEntry("список.txt"))
            z.write(NAMES.joinToString("\n") { "n_${it.n}.wav\t${it.tr}\t${if (has(it.n)) "записано" else "НЕТ"}" }.toByteArray())
            z.closeEntry()
        }
        val uri = FileProvider.getUriForFile(ctx, "app.sakina.recorder.files", zip)
        return Intent(Intent.ACTION_SEND).apply {
            type = "application/zip"
            putExtra(Intent.EXTRA_STREAM, uri)
            putExtra(Intent.EXTRA_SUBJECT, "Сакина: озвучка имён (${have.size}/99)")
            addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
        }
    }
}
