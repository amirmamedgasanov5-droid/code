package app.sakina.reader.data

import android.content.Context
import android.database.sqlite.SQLiteDatabase
import java.io.File

data class HBook(val id: String, val title: String, val count: Int)
data class HChap(val book: String, val idx: Int, val title: String, val first: Int, val n: Int)
data class HItem(val book: String, val num: Int, val chap: Int, val ar: String, val ru: String)

/** Big hadith collections (Russian + Arabic) kept in their own read-only database. */
object HadithDb {
    private const val FILE = "hadith.db"
    private var db: SQLiteDatabase? = null

    @Synchronized
    private fun open(context: Context): SQLiteDatabase {
        db?.let { return it }
        val target = File(context.noBackupFilesDir, "$FILE.v1")
        if (!target.exists()) {
            context.noBackupFilesDir.listFiles()?.filter { it.name.startsWith(FILE) }?.forEach { it.delete() }
            context.assets.open(FILE).use { i -> target.outputStream().use { i.copyTo(it) } }
        }
        return SQLiteDatabase.openDatabase(target.path, null, SQLiteDatabase.OPEN_READONLY).also { db = it }
    }

    fun books(ctx: Context): List<HBook> = open(ctx).rawQuery("select id,title,n from books order by rowid", null).use { c ->
        buildList { while (c.moveToNext()) add(HBook(c.getString(0), c.getString(1), c.getInt(2))) }
    }

    fun chapters(ctx: Context, book: String): List<HChap> = open(ctx).rawQuery("select book,idx,title,first,n from chap where book=? order by idx", arrayOf(book)).use { c ->
        buildList { while (c.moveToNext()) add(HChap(c.getString(0), c.getInt(1), c.getString(2).ifBlank { "Прочее" }, c.getInt(3), c.getInt(4))) }
    }

    private fun items(c: android.database.Cursor) = buildList { c.use { while (it.moveToNext()) add(HItem(it.getString(0), it.getInt(1), it.getInt(2), it.getString(3), it.getString(4))) } }

    fun inChapter(ctx: Context, book: String, chap: Int): List<HItem> =
        items(open(ctx).rawQuery("select book,num,chap,ar,ru from h where book=? and chap=? order by num", arrayOf(book, chap.toString())))

    fun one(ctx: Context, book: String, num: Int): HItem? =
        items(open(ctx).rawQuery("select book,num,chap,ar,ru from h where book=? and num=?", arrayOf(book, num.toString()))).firstOrNull()

    fun search(ctx: Context, q: String, limit: Int = 80): List<HItem> {
        val t = q.trim()
        if (t.length < 3) return emptyList()
        val esc = t.replace("\\", "\\\\").replace("%", "\\%").replace("_", "\\_")
        return items(open(ctx).rawQuery("select book,num,chap,ar,ru from h where ru like ? escape '\\' limit $limit", arrayOf("%$esc%")))
    }

    /** Short, self-contained hadiths for cards and quotes. */
    private val tailRe = Regex("от (Пророка|Посланника Аллаха)\\s*ﷺ?[»”)]*$")
    /** Entries that only repeat a chain of narrators or point back to the previous hadith: the text itself is elsewhere. */
    fun referential(h: HItem): Boolean {
        val t = h.ru.trim()
        return t.startsWith("(…)") || (t.length < 330 && tailRe.containsMatchIn(t)) ||
            (t.length < 300 && (t.contains("этим иснадом") || t.contains("такой же хадис") || t.contains("этот же хадис")))
    }

    fun shortOnes(ctx: Context, limit: Int = 600): List<HItem> =
        items(open(ctx).rawQuery("select book,num,chap,ar,ru from h where length(ru) between 60 and 330 and ru not like '%[%' and ru not like '(…)%' order by random() limit ${limit * 2}", null))
            .filter { !referential(it) }.take(limit)

    fun title(ctx: Context, id: String) = books(ctx).firstOrNull { it.id == id }?.title ?: id
}
