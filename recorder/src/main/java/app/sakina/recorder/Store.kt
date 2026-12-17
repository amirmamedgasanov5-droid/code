package app.sakina.recorder

import android.content.Context
import android.content.Intent
import androidx.core.content.FileProvider
import java.io.File
import java.util.zip.ZipEntry
import java.util.zip.ZipOutputStream

class Store(private val ctx: Context) {
    private val dir get() = File(ctx.filesDir, "rec").also { it.mkdirs() }
    fun file(n: Int, dua: Boolean = false) = File(dir, (if (dua) "d_" else "n_") + "$n.wav")
    fun has(n: Int, dua: Boolean = false) = file(n, dua).let { it.exists() && it.length() > 44 }
    fun count(dua: Boolean = false) = (if (dua) DUAS else NAMES).count { has(it.n, dua) }
    fun delete(n: Int, dua: Boolean = false) { file(n, dua).delete() }

    /** Собирает все записанные имена в один zip: n_<номер>.wav + список.txt. */
    fun export(): Intent? {
        val have = NAMES.filter { has(it.n) }
        val haveD = DUAS.filter { has(it.n, true) }
        if (have.isEmpty() && haveD.isEmpty()) return null
        val out = File(ctx.cacheDir, "export").also { it.mkdirs() }
        out.listFiles()?.forEach { it.delete() }
        val zip = File(out, "sakina_names_${have.size}_duas_${haveD.size}.zip")
        ZipOutputStream(zip.outputStream().buffered()).use { z ->
            have.forEach {
                z.putNextEntry(ZipEntry("n_${it.n}.wav")); file(it.n).inputStream().use { i -> i.copyTo(z) }; z.closeEntry()
            }
            haveD.forEach {
                z.putNextEntry(ZipEntry("d_${it.n}.wav")); file(it.n, true).inputStream().use { i -> i.copyTo(z) }; z.closeEntry()
            }
            z.putNextEntry(ZipEntry("список.txt"))
            z.write((NAMES.joinToString("\n") { "n_${it.n}.wav\t${it.tr}\t${if (has(it.n)) "записано" else "НЕТ"}" } + "\n" + DUAS.joinToString("\n") { "d_${it.n}.wav\t${it.tr}\t${if (has(it.n, true)) "записано" else "НЕТ"}" }).toByteArray())
            z.closeEntry()
        }
        val uri = FileProvider.getUriForFile(ctx, "app.sakina.recorder.files", zip)
        return Intent(Intent.ACTION_SEND).apply {
            type = "application/zip"
            putExtra(Intent.EXTRA_STREAM, uri)
            putExtra(Intent.EXTRA_SUBJECT, "Сакина: озвучка (имён ${have.size}/99, дуа ${haveD.size}/${DUAS.size})")
            addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
        }
    }
}
