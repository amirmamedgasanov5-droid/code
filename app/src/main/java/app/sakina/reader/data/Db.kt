package app.sakina.reader.data

import android.content.Context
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

    fun init(context: Context, version: Int) {
        val target = File(context.noBackupFilesDir, "$FILE.v$version")
        if (!target.exists()) {
            context.noBackupFilesDir.listFiles()?.filter { it.name.startsWith(FILE) }?.forEach { it.delete() }
            context.assets.open(FILE).use { input -> target.outputStream().use { input.copyTo(it) } }
        }
        db = SQLiteDatabase.openDatabase(target.path, null, SQLiteDatabase.OPEN_READONLY)
    }

    /** All items of the named list in order; empty when the list does not exist. */
    @Synchronized
    fun list(name: String): List<String> = cache.getOrPut(name) {
        val out = ArrayList<String>()
        db.rawQuery("select v from arr where name=? order by i", arrayOf(name)).use { c ->
            while (c.moveToNext()) out.add(c.getString(0))
        }
        out
    }

    fun ints(name: String): List<Int> = list(name).map { it.trim().toIntOrNull() ?: 0 }

    fun exists(name: String): Boolean = list(name).isNotEmpty()
}
