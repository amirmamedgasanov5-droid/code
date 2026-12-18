package app.sakina.reader.data

import android.content.Context
import androidx.compose.runtime.getValue
import androidx.compose.runtime.setValue
import android.database.sqlite.SQLiteDatabase
import java.io.File

/**
 * Read-only store of all bundled text content: a single table of named string lists.
 * The packaged database is copied out of assets on first launch (and after updates).
 */
object Db {
    private const val FILE = "sakina_data.db"
    private lateinit var db: SQLiteDatabase
    private val cache = HashMap<String, List<String>>()

    private val latch = java.util.concurrent.CountDownLatch(1)
    /** False only on the very first start after an install or update, while the data file is being unpacked. */
    var ready by androidx.compose.runtime.mutableStateOf(false); private set

    /** Fast path runs right away; the one-time unpacking runs in the background so the app can show a skeleton meanwhile. */
    fun init(context: Context, version: Int) {
        val target = File(context.noBackupFilesDir, "$FILE.v$version")
        if (target.exists()) { open(context, version); return }
        Thread { open(context, version) }.start()
    }

    private fun open(context: Context, version: Int) {
        val target = File(context.noBackupFilesDir, "$FILE.v$version")
        if (!target.exists()) {
            context.noBackupFilesDir.listFiles()?.filter { it.name.startsWith(FILE) }?.forEach { it.delete() }
            context.assets.open(FILE).use { input -> target.outputStream().use { input.copyTo(it) } }
        }
        db = SQLiteDatabase.openDatabase(target.path, null, SQLiteDatabase.OPEN_READONLY)
        latch.countDown()
        if (android.os.Looper.myLooper() == android.os.Looper.getMainLooper()) ready = true else android.os.Handler(android.os.Looper.getMainLooper()).post { ready = true }
    }

    /** All items of the named list in order; empty when the list does not exist. */
    @Synchronized
    fun list(name: String): List<String> = cache.getOrPut(if (app.sakina.reader.ui.UiLang.isAz) "az:$name" else name) {
        latch.await()
        val out = ArrayList<String>()
        val az = app.sakina.reader.ui.UiLang.isAz
        db.rawQuery("select v, i from arr where name=? order by i", arrayOf(name)).use { c ->
            while (c.moveToNext()) out.add(((if (az) app.sakina.reader.ui.AzStrings.data("$name|${c.getInt(1)}") else null) ?: c.getString(0)).replace("\u06DD", "").replace("\u06DE", "").replace("\u06DF", "").replace("\u06E0", "").replace("\u060C", ","))
        }
        out
    }

    fun ints(name: String): List<Int> = list(name).map { it.trim().toIntOrNull() ?: 0 }

    fun exists(name: String): Boolean = list(name).isNotEmpty()
}
