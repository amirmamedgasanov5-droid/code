package ing.galgaev.quran.bookmarks;

import android.content.Context;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import ing.galgaev.quran.common.Log;

/* loaded from: classes.dex */
public class DB_DuaAndNotes {
    private static final String BOOKMARK_TAGS_INDEX = "create unique index if not exists bookmark_tag_index on bookmark_tag(bookmark_id,tag_id);";
    private static final String CREATE_BOOKMARKS_TABLE = " create table if not exists bookmarks (_ID integer primary key autoincrement, sura integer, ayah integer, note text, comment text, added_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP);";
    private static final String CREATE_BOOKMARK_TAG_TABLE = " create table if not exists bookmark_tag (_ID integer primary key, bookmark_id INTEGER NOT NULL, tag_id INTEGER NOT NULL, added_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP);";
    private static final String CREATE_TAGS_TABLE = " create table if not exists tags (_ID integer primary key, name TEXT NOT NULL, added_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP);";

    public static class BookmarkTagTable {
        public static final String ADDED_DATE = "added_date";
        public static final String BOOKMARK_ID = "bookmark_id";
        public static final String ID = "_ID";
        public static final String TABLE_NAME = "bookmark_tag";
        public static final String TAG_ID = "tag_id";
    }

    public static class BookmarksTable {
        public static final String ADDED_DATE = "added_date";
        public static final String AYAH = "ayah";
        public static final String COMMENT = "comment";
        public static final String ID = "_ID";
        public static final String NOTE = "note";
        public static final String SURA = "sura";
        public static final String TABLE_NAME = "bookmarks";
    }

    public static class TagsTable {
        public static final String ADDED_DATE = "added_date";
        public static final String ID = "_ID";
        public static final String NAME = "name";
        public static final String TABLE_NAME = "tags";
    }

    private class DBHelper extends SQLiteOpenHelper {
        public DBHelper(Context context, String str, SQLiteDatabase.CursorFactory cursorFactory, int i) {
            super(context, str, cursorFactory, i);
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onCreate(SQLiteDatabase sQLiteDatabase) {
            sQLiteDatabase.execSQL(DB_DuaAndNotes.CREATE_BOOKMARKS_TABLE);
            sQLiteDatabase.execSQL(DB_DuaAndNotes.CREATE_TAGS_TABLE);
            sQLiteDatabase.execSQL(DB_DuaAndNotes.CREATE_BOOKMARK_TAG_TABLE);
            sQLiteDatabase.execSQL(DB_DuaAndNotes.BOOKMARK_TAGS_INDEX);
            Log.d(DB_GBookmarks.LOG_TAG, "База СОЗДАНИЕ");
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onUpgrade(SQLiteDatabase sQLiteDatabase, int i, int i2) {
            Log.d(DB_GBookmarks.LOG_TAG, "База ОБНОВЛЕНИЕ");
        }
    }
}
