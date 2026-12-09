package ing.galgaev.quran.bookmarks;

import android.content.ContentValues;
import android.content.Context;
import android.content.SharedPreferences;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import android.preference.PreferenceManager;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.dialog.DialogAddStarOldForPage;
import java.util.ArrayList;
import java.util.Iterator;

/* loaded from: classes.dex */
public class DB_GBookmarks {
    private static final String BOOKMARK_TAGS_INDEX = "create unique index if not exists bookmark_tag_index on bookmark_tag(bookmark_id,tag_id);";
    private static final String CREATE_BOOKMARKS_TABLE = " create table if not exists bookmarks (_ID integer primary key autoincrement, sura integer, ayah integer, note text, comment text, added_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP);";
    private static final String CREATE_BOOKMARK_TAG_TABLE = " create table if not exists bookmark_tag (_ID integer primary key, bookmark_id INTEGER NOT NULL, tag_id INTEGER NOT NULL, added_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP);";
    private static final String CREATE_TAGS_TABLE = " create table if not exists tags (_ID integer primary key, name TEXT NOT NULL, added_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP);";
    public static final String DB_NAME = "GBookmarks.vai";
    private static final int DB_VERSION = 1;
    public static final String LOG_TAG = "myLogs";
    public static final String QUERY_BOOKMARKS = "SELECT bookmarks._ID, bookmarks.sura, bookmarks.ayah,strftime('%s', bookmarks.added_date), bookmark_tag.tag_id FROM bookmarks LEFT JOIN bookmark_tag ON bookmarks._ID = bookmark_tag.bookmark_id";
    private static DB_GBookmarks sInstance;
    private final Context mCtx;
    private SQLiteDatabase mDB;
    public DBHelper mDBHelper;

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
        public static final String ADD_DUA_TAG = "DUA_TAG";
        public static final String ADD_RUKIA_TAG = "RUKIA_TAG";
        public static final String ID = "_ID";
        public static final String NAME = "name";
        public static final String NO_TAG_EMPTY_TAG = "NO_TAG";
        public static final String TABLE_NAME = "tags";
    }

    public static DB_GBookmarks getInstance(Context context) {
        if (sInstance == null) {
            sInstance = new DB_GBookmarks(context.getApplicationContext());
        }
        return sInstance;
    }

    public DB_GBookmarks(Context context) {
        this.mCtx = context;
    }

    public SQLiteDatabase getWrite() {
        Log.d(LOG_TAG, "База адрес GBookmarks.vai");
        this.mDBHelper = new DBHelper(this.mCtx, DB_NAME, null, 1);
        return this.mDBHelper.getWritableDatabase();
    }

    public void close() {
        DBHelper dBHelper = this.mDBHelper;
        if (dBHelper != null) {
            dBHelper.close();
        }
    }

    public long addFirstTag(SQLiteDatabase sQLiteDatabase, String str) {
        ContentValues contentValues = new ContentValues();
        contentValues.put("name", str);
        return sQLiteDatabase.insert("tags", null, contentValues);
    }

    private class DBHelper extends SQLiteOpenHelper {
        String Comment;

        public DBHelper(Context context, String str, SQLiteDatabase.CursorFactory cursorFactory, int i) {
            super(context, str, cursorFactory, i);
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onCreate(SQLiteDatabase sQLiteDatabase) {
            sQLiteDatabase.execSQL(DB_GBookmarks.CREATE_BOOKMARKS_TABLE);
            sQLiteDatabase.execSQL(DB_GBookmarks.CREATE_TAGS_TABLE);
            sQLiteDatabase.execSQL(DB_GBookmarks.CREATE_BOOKMARK_TAG_TABLE);
            sQLiteDatabase.execSQL(DB_GBookmarks.BOOKMARK_TAGS_INDEX);
            DB_GBookmarks.this.addFirstTag(sQLiteDatabase, " Нажмите и Держите");
            Log.d(DB_GBookmarks.LOG_TAG, "База СОЗДАНИЕ");
            copyOldBookmarks(sQLiteDatabase);
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onUpgrade(SQLiteDatabase sQLiteDatabase, int i, int i2) {
            Log.d(DB_GBookmarks.LOG_TAG, "База ОБНОВЛЕНИЕ");
        }

        private void copyOldBookmarks(SQLiteDatabase sQLiteDatabase) {
            ArrayList arrayList = new ArrayList();
            SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(DB_GBookmarks.this.mCtx);
            int i = defaultSharedPreferences.getInt("Stars_size", 0);
            for (int i2 = 0; i2 < i; i2++) {
                arrayList.add(defaultSharedPreferences.getString(DialogAddStarOldForPage.SPREF_STARS + i2, null));
            }
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                str_suraNum_z_ayaIndex_COMMENT(sQLiteDatabase, (String) it.next());
            }
        }

        public void str_suraNum_z_ayaIndex_COMMENT(SQLiteDatabase sQLiteDatabase, String str) {
            this.Comment = "";
            int indexOf = str.indexOf("&");
            if (indexOf != -1) {
                this.Comment = str.substring(indexOf + 1, str.length());
                str_suraNum_z_ayaIndex(sQLiteDatabase, str.substring(0, indexOf));
            } else {
                str_suraNum_z_ayaIndex(sQLiteDatabase, str);
            }
        }

        public void str_suraNum_z_ayaIndex(SQLiteDatabase sQLiteDatabase, String str) {
            int indexOf = str.indexOf(",");
            int parseInt = Integer.parseInt(str.substring(0, indexOf));
            int parseInt2 = Integer.parseInt(str.substring(indexOf + 1, str.length())) + 1;
            ContentValues contentValues = new ContentValues();
            contentValues.put("sura", Integer.valueOf(parseInt));
            contentValues.put("ayah", Integer.valueOf(parseInt2));
            contentValues.put("comment", this.Comment);
            sQLiteDatabase.insert("bookmarks", null, contentValues);
        }
    }
}
