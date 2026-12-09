package ing.galgaev.quran.bookmarks;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.widget.Toast;
import androidx.core.util.Pair;
import androidx.core.view.InputDeviceCompat;
import androidx.recyclerview.widget.ItemTouchHelper;
import com.mta.tehreer.unicode.Script;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.objects.GroupStarObj;
import ing.galgaev.quran.objects.Panel_Construction;
import ing.galgaev.quran.objects.Stars_Child;
import ing.galgaev.quran.objects.Stars_Group;
import ing.galgaev.quran.service.BonusPlayerService;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Set;

/* loaded from: classes.dex */
public class BookmarksDBAdapter {
    public static final int SORT_ALPHABETICAL = 2;
    public static final int SORT_DATE_ADDED = 0;
    public static final int SORT_LOCATION = 1;
    public static final int SORT_WITH_COMMENTS = 4;
    public static final int SORT_ooooooooooo = 3;
    private Context ctx;
    private SQLiteDatabase mDb;

    public BookmarksDBAdapter(Context context) {
        this.mDb = DB_GBookmarks.getInstance(context).getWrite();
        this.ctx = context;
    }

    public void closeDB() {
        this.mDb.close();
    }

    public void addRukia() {
        long addTag = addTag(DB_GBookmarks.TagsTable.ADD_RUKIA_TAG);
        addFirstStar(this.mDb, addTag, 1, 1, 7, "");
        addFirstStar(this.mDb, addTag, 2, 1, 5, "");
        addFirstStar(this.mDb, addTag, 2, 255, InputDeviceCompat.SOURCE_KEYBOARD, "");
        addFirstStar(this.mDb, addTag, 2, 284, 286, "");
        addFirstStar(this.mDb, addTag, 36, 1, 83, "");
        addFirstStar(this.mDb, addTag, 55, 1, 78, "");
        addFirstStar(this.mDb, addTag, 56, 1, 96, "");
        addFirstStar(this.mDb, addTag, 109, 1, 6, "");
        addFirstStar(this.mDb, addTag, 112, 1, 4, "");
        addFirstStar(this.mDb, addTag, 113, 1, 5, "");
        addFirstStar(this.mDb, addTag, 114, 1, 6, "");
    }

    public void addDuas() {
        long addTag = addTag(DB_GBookmarks.TagsTable.ADD_DUA_TAG);
        addFirstStar(this.mDb, addTag, 1, 1, 7, "");
        addFirstStar(this.mDb, addTag, 2, 67, 67, "");
        addFirstStar(this.mDb, addTag, 2, Script.WARANG_CITI, 128, "");
        addFirstStar(this.mDb, addTag, 2, BonusPlayerService.DOWNLOAD_IN_PROCESS_STATUS, BonusPlayerService.DOWNLOAD_IN_PROCESS_STATUS, "");
        addFirstStar(this.mDb, addTag, 2, ItemTouchHelper.Callback.DEFAULT_SWIPE_ANIMATION_DURATION, ItemTouchHelper.Callback.DEFAULT_SWIPE_ANIMATION_DURATION, "");
        addFirstStar(this.mDb, addTag, 2, 285, 286, "");
        addFirstStar(this.mDb, addTag, 3, 8, 9, "");
        addFirstStar(this.mDb, addTag, 3, 16, 16, "");
        addFirstStar(this.mDb, addTag, 3, 38, 38, "");
        addFirstStar(this.mDb, addTag, 3, 53, 53, "");
        addFirstStar(this.mDb, addTag, 3, Script.HANIFI_ROHINGYA, Script.HANIFI_ROHINGYA, "");
        addFirstStar(this.mDb, addTag, 3, 191, 194, "");
        addFirstStar(this.mDb, addTag, 4, 75, 75, "");
        addFirstStar(this.mDb, addTag, 5, 25, 25, "");
        addFirstStar(this.mDb, addTag, 5, 83, 84, "");
        addFirstStar(this.mDb, addTag, 5, 114, 114, "");
        addFirstStar(this.mDb, addTag, 7, 23, 23, "");
        addFirstStar(this.mDb, addTag, 7, 47, 47, "");
        addFirstStar(this.mDb, addTag, 7, 89, 89, "");
        addFirstStar(this.mDb, addTag, 7, Script.WARANG_CITI, Script.WARANG_CITI, "");
        addFirstStar(this.mDb, addTag, 7, BonusPlayerService.PLAYER_REPEAT_ON_STATUS, BonusPlayerService.PLAYER_REPEAT_ON_STATUS, "");
        addFirstStar(this.mDb, addTag, 7, 155, 156, "");
        addFirstStar(this.mDb, addTag, 7, 189, 189, "");
        addFirstStar(this.mDb, addTag, 10, 22, 22, "");
        addFirstStar(this.mDb, addTag, 10, 85, 86, "");
        addFirstStar(this.mDb, addTag, 10, 88, 88, "");
        addFirstStar(this.mDb, addTag, 11, 41, 41, "");
        addFirstStar(this.mDb, addTag, 11, 47, 47, "");
        addFirstStar(this.mDb, addTag, 12, 23, 23, "");
        addFirstStar(this.mDb, addTag, 12, 33, 33, "");
        addFirstStar(this.mDb, addTag, 12, 101, 101, "");
        addFirstStar(this.mDb, addTag, 14, 35, 35, "");
        addFirstStar(this.mDb, addTag, 14, 40, 41, "");
        addFirstStar(this.mDb, addTag, 17, 24, 24, "");
        addFirstStar(this.mDb, addTag, 17, 80, 80, "");
        addFirstStar(this.mDb, addTag, 18, 10, 10, "");
        addFirstStar(this.mDb, addTag, 19, 4, 6, "");
        addFirstStar(this.mDb, addTag, 19, 18, 18, "");
        addFirstStar(this.mDb, addTag, 20, 25, 28, "");
        addFirstStar(this.mDb, addTag, 20, 114, 114, "");
        addFirstStar(this.mDb, addTag, 21, 83, 83, "");
        addFirstStar(this.mDb, addTag, 21, 87, 87, "");
        addFirstStar(this.mDb, addTag, 21, 89, 89, "");
        addFirstStar(this.mDb, addTag, 21, 112, 112, "");
        addFirstStar(this.mDb, addTag, 23, 26, 26, "");
        addFirstStar(this.mDb, addTag, 23, 29, 29, "");
        addFirstStar(this.mDb, addTag, 23, 94, 94, "");
        addFirstStar(this.mDb, addTag, 23, 97, 98, "");
        addFirstStar(this.mDb, addTag, 23, 109, 109, "");
        addFirstStar(this.mDb, addTag, 23, 118, 118, "");
        addFirstStar(this.mDb, addTag, 25, 65, 65, "");
        addFirstStar(this.mDb, addTag, 25, 74, 74, "");
        addFirstStar(this.mDb, addTag, 26, 83, 89, "");
        addFirstStar(this.mDb, addTag, 26, 117, 118, "");
        addFirstStar(this.mDb, addTag, 26, 169, 169, "");
        addFirstStar(this.mDb, addTag, 27, 19, 19, "");
        addFirstStar(this.mDb, addTag, 27, 44, 44, "");
        addFirstStar(this.mDb, addTag, 28, 16, 17, "");
        addFirstStar(this.mDb, addTag, 28, 21, 21, "");
        addFirstStar(this.mDb, addTag, 28, 24, 24, "");
        addFirstStar(this.mDb, addTag, 29, 30, 30, "");
        addFirstStar(this.mDb, addTag, 37, 100, 100, "");
        addFirstStar(this.mDb, addTag, 38, 35, 35, "");
        addFirstStar(this.mDb, addTag, 38, 41, 41, "");
        addFirstStar(this.mDb, addTag, 40, 7, 9, "");
        addFirstStar(this.mDb, addTag, 40, 27, 27, "");
        addFirstStar(this.mDb, addTag, 40, 44, 44, "");
        addFirstStar(this.mDb, addTag, 46, 15, 15, "");
        addFirstStar(this.mDb, addTag, 54, 10, 10, "");
        addFirstStar(this.mDb, addTag, 59, 10, 10, "");
        addFirstStar(this.mDb, addTag, 60, 4, 4, "");
        addFirstStar(this.mDb, addTag, 66, 8, 8, "");
        addFirstStar(this.mDb, addTag, 66, 11, 11, "");
        addFirstStar(this.mDb, addTag, 71, 26, 26, "");
        addFirstStar(this.mDb, addTag, 71, 28, 28, "");
    }

    public void addFirstStar(SQLiteDatabase sQLiteDatabase, long j, int i, int i2, int i3, String str) {
        while (i2 <= i3) {
            ContentValues contentValues = new ContentValues();
            contentValues.put("sura", Integer.valueOf(i));
            contentValues.put("ayah", Integer.valueOf(i2));
            contentValues.put("comment", str);
            long insert = sQLiteDatabase.insert("bookmarks", null, contentValues);
            ContentValues contentValues2 = new ContentValues();
            contentValues2.put("bookmark_id", Long.valueOf(insert));
            contentValues2.put("tag_id", Long.valueOf(j));
            sQLiteDatabase.insert("bookmark_tag", null, contentValues2);
            i2++;
        }
    }

    public int addBookmark(int i, int i2) {
        Log.d(DB_GBookmarks.LOG_TAG, Panel_Construction.BOOKMARK_ADD);
        int bookmarkID = getBookmarkID(i, i2);
        if (bookmarkID > 0) {
            return bookmarkID;
        }
        ContentValues contentValues = new ContentValues();
        contentValues.put("sura", Integer.valueOf(i));
        contentValues.put("ayah", Integer.valueOf(i2));
        return (int) this.mDb.insert("bookmarks", null, contentValues);
    }

    public int addBookmarkNO_GROUP(int i, int i2, String str) {
        Log.d(DB_GBookmarks.LOG_TAG, "Добавить Закладку с комментарием");
        int bookmarkID = getBookmarkID(i, i2);
        ContentValues contentValues = new ContentValues();
        contentValues.put("sura", Integer.valueOf(i));
        contentValues.put("ayah", Integer.valueOf(i2));
        contentValues.put("comment", str);
        List<Integer> oneBookmarkTags = getOneBookmarkTags(bookmarkID);
        if (bookmarkID > 0 && oneBookmarkTags.size() < 1) {
            return (int) this.mDb.insert("bookmarks", null, contentValues);
        }
        this.mDb.update("bookmarks", contentValues, "_ID = ?", new String[]{String.valueOf(bookmarkID)});
        return bookmarkID;
    }

    public int addBookmarkComment(int i, int i2, String str) {
        Log.d(DB_GBookmarks.LOG_TAG, "Добавить Закладку с комментарием");
        int bookmarkID = getBookmarkID(i, i2);
        ContentValues contentValues = new ContentValues();
        contentValues.put("sura", Integer.valueOf(i));
        contentValues.put("ayah", Integer.valueOf(i2));
        contentValues.put("comment", str);
        if (bookmarkID <= 0) {
            return (int) this.mDb.insert("bookmarks", null, contentValues);
        }
        this.mDb.update("bookmarks", contentValues, "_ID = ?", new String[]{String.valueOf(bookmarkID)});
        return bookmarkID;
    }

    public int addRangeBookmarks(ArrayList<GroupStarObj> arrayList, int i, int i2, int i3) {
        Log.d(DB_GBookmarks.LOG_TAG, "Добавить несколько закладок 1суры сразу");
        List<Tag> tags = getTags();
        while (i2 <= i3) {
            int bookmarkID = getBookmarkID(i, i2);
            ContentValues contentValues = new ContentValues();
            contentValues.put("sura", Integer.valueOf(i));
            contentValues.put("ayah", Integer.valueOf(i2));
            contentValues.put("comment", "");
            if (bookmarkID <= 0) {
                bookmarkID = (int) this.mDb.insert("bookmarks", null, contentValues);
            } else {
                this.mDb.update("bookmarks", contentValues, "_ID = ?", new String[]{String.valueOf(bookmarkID)});
            }
            if (arrayList.size() > 0) {
                for (int i4 = 0; i4 < arrayList.size(); i4++) {
                    if (arrayList.get(i4).isSelected()) {
                        includeInGroup(bookmarkID, tags.get(i4).id);
                    }
                }
            } else {
                includeInNO_Group(bookmarkID);
            }
            i2++;
        }
        return -1;
    }

    public String getBookmarkComment(int i, int i2) {
        String[] strArr = {"comment"};
        StringBuilder sb = new StringBuilder();
        sb.append("sura = ");
        sb.append(i);
        sb.append(" AND ");
        sb.append("ayah");
        sb.append(" = ");
        sb.append(i2);
        String str = "";
        sb.append("");
        Cursor cursor = null;
        try {
            cursor = this.mDb.query("bookmarks", strArr, sb.toString(), null, null, null, null);
            if (cursor != null && cursor.moveToFirst()) {
                str = cursor.getString(0);
            }
            return str;
        } finally {
            if (cursor != null) {
                cursor.close();
            }
        }
    }

    public boolean removeBookmark(int i) {
        this.mDb.delete("bookmark_tag", "bookmark_id = " + i, null);
        SQLiteDatabase sQLiteDatabase = this.mDb;
        StringBuilder sb = new StringBuilder();
        sb.append("_ID = ");
        sb.append(i);
        return sQLiteDatabase.delete("bookmarks", sb.toString(), null) == 1;
    }

    public long includeInGroup(long j, long j2) {
        Log.d(DB_GBookmarks.LOG_TAG, "Добавляем Закладку в Группу(Тэг)");
        ContentValues contentValues = new ContentValues();
        contentValues.put("bookmark_id", Long.valueOf(j));
        contentValues.put("tag_id", Long.valueOf(j2));
        return this.mDb.insert("bookmark_tag", null, contentValues);
    }

    public int removeOneBookmark_fromOneGroup(int i, int i2) {
        Log.d(DB_GBookmarks.LOG_TAG, "Убираем одну Закладку " + i + " из определенной Группы(Тэг) " + i2);
        int i3 = 0;
        String[] strArr = {String.valueOf(i), String.valueOf(i2)};
        List<Integer> oneBookmarkTags = getOneBookmarkTags(i);
        Log.d(DB_GBookmarks.LOG_TAG, "В скольких группах эта закладка  " + oneBookmarkTags.size());
        if (oneBookmarkTags.size() <= 1) {
            this.mDb.delete("bookmarks", "_ID = " + i, null);
            Toast.makeText(this.ctx, "Аят удален из всех Закладок", 0).show();
            i3 = -1;
        }
        this.mDb.delete("bookmark_tag", "bookmark_id = ? AND tag_id = ?", strArr);
        return i3;
    }

    public void removeOneTag_andAllChilds(Stars_Group stars_Group) {
        Log.d(DB_GBookmarks.LOG_TAG, "Убираем одну Группу и все закладки");
        String[] strArr = {String.valueOf(stars_Group.getId())};
        this.mDb.delete("tags", "_ID = ? ", strArr);
        List<Stars_Child> spisokChildov = stars_Group.getSpisokChildov();
        for (int i = 0; i < spisokChildov.size(); i++) {
            int id = spisokChildov.get(i).getId();
            List<Integer> oneBookmarkTags = getOneBookmarkTags(id);
            Log.d(DB_GBookmarks.LOG_TAG, "В скольких группах эта закладка - " + oneBookmarkTags.size());
            if (oneBookmarkTags.size() == 1) {
                this.mDb.delete("bookmarks", "_ID= " + id, null);
            }
        }
        this.mDb.delete("bookmark_tag", "tag_id = ? ", strArr);
    }

    public boolean removeOneBookmark_FromAllGroups(int i) {
        Log.d(DB_GBookmarks.LOG_TAG, "Убираем Закладку из всех Групп(Тэг)");
        List<Integer> oneBookmarkTags = getOneBookmarkTags(i);
        int size = oneBookmarkTags.size();
        String[] strArr = new String[0];
        for (int i2 = 0; i2 < size; i2++) {
            strArr[0] = String.valueOf(oneBookmarkTags.get(i2).intValue());
            this.mDb.delete("bookmark_tag", "tag_id = ?", strArr);
        }
        return removeBookmark(i);
    }

    public int getBookmarkID(int i, int i2) {
        Cursor cursor = null;
        try {
            cursor = this.mDb.query("bookmarks", new String[]{"_ID"}, "sura = " + i + " AND ayah = " + i2, null, null, null, null);
            return (cursor == null || !cursor.moveToFirst()) ? -1 : cursor.getInt(0);
        } finally {
            if (cursor != null) {
                cursor.close();
            }
        }
    }

    public List<Integer> getOneBookmarkTags(int i) {
        String[] strArr = {"tag_id"};
        String str = "bookmark_id = " + i;
        ArrayList arrayList = new ArrayList();
        Cursor cursor = null;
        try {
            cursor = this.mDb.query("bookmark_tag", strArr, str, null, null, null, "tag_id ASC");
            if (cursor != null) {
                while (cursor.moveToNext()) {
                    arrayList.add(Integer.valueOf(cursor.getInt(0)));
                }
            }
            Log.d(DB_GBookmarks.LOG_TAG, "Эта закладка в  " + arrayList.size() + " группах");
            return arrayList;
        } finally {
            if (cursor != null) {
                cursor.close();
            }
        }
    }

    public void includeInNO_Group(long j) {
        long j2 = get_Group_ID_by_name(DB_GBookmarks.TagsTable.NO_TAG_EMPTY_TAG);
        if (j2 == -1) {
            j2 = addTag(DB_GBookmarks.TagsTable.NO_TAG_EMPTY_TAG);
        }
        includeInGroup(j, j2);
    }

    public int get_Group_ID_by_name(String str) {
        Cursor cursor = null;
        try {
            cursor = this.mDb.query("tags", new String[]{"_ID"}, "name= '" + str + "'", null, null, null, null);
            return (cursor == null || !cursor.moveToFirst()) ? -1 : cursor.getInt(0);
        } finally {
            if (cursor != null) {
                cursor.close();
            }
        }
    }

    public List<BookmarkObj> getOneTag_allBookmarks(int i, int i2) {
        String str = "tag_id = " + i;
        String str2 = "sura ASC, ayah ASC";
        if (i2 == 0) {
            str2 = "bookmarks.added_date DESC";
        } else if (i2 != 2) {
            if (i2 == 3) {
                str2 = "bookmark_id ASC";
            } else if (i2 == 4) {
                str = "tag_id = " + i + " AND comment != ''";
            }
        }
        String str3 = str;
        String str4 = str2;
        String[] strArr = {"bookmark_tag.bookmark_id", "bookmarks.sura", "bookmarks.ayah", "bookmarks.note", "bookmarks.comment", "bookmarks.added_date"};
        ArrayList arrayList = new ArrayList();
        Cursor cursor = null;
        try {
            cursor = this.mDb.query("bookmark_tag LEFT JOIN bookmarks ON bookmark_tag.bookmark_id = bookmarks._ID", strArr, str3, null, null, null, str4);
            if (cursor != null) {
                while (cursor.moveToNext()) {
                    int i3 = cursor.getInt(0);
                    Integer valueOf = Integer.valueOf(cursor.getInt(1));
                    if (valueOf.intValue() != 0) {
                        arrayList.add(new BookmarkObj(i3, valueOf, Integer.valueOf(cursor.getInt(2)), cursor.getString(3), cursor.getString(4), cursor.getLong(5)));
                    }
                }
            }
            return arrayList;
        } finally {
            if (cursor != null) {
                cursor.close();
            }
        }
    }

    public List<BookmarkObj> getBookmarks_withoutTags() {
        ArrayList arrayList = new ArrayList();
        Cursor cursor = null;
        try {
            cursor = this.mDb.query("bookmarks LEFT JOIN bookmark_tag ON bookmarks._ID = bookmark_tag.bookmark_id", null, "bookmark_tag.bookmark_id IS NULL", null, null, null, null);
            if (cursor != null) {
                while (cursor.moveToNext()) {
                    arrayList.add(new BookmarkObj(cursor.getInt(0), Integer.valueOf(cursor.getInt(1)), Integer.valueOf(cursor.getInt(2)), cursor.getString(3), cursor.getString(4), cursor.getLong(5)));
                }
            }
            return arrayList;
        } finally {
            if (cursor != null) {
                cursor.close();
            }
        }
    }

    public void modifBookmarks_withoutTags() {
        Iterator<BookmarkObj> it = getBookmarks_withoutTags().iterator();
        while (it.hasNext()) {
            includeInNO_Group(it.next().id);
        }
    }

    public List<Integer> getAllBookmarks() {
        ArrayList arrayList = new ArrayList();
        Cursor cursor = null;
        try {
            cursor = this.mDb.query("bookmark_tag", null, null, null, null, null, null);
            if (cursor != null) {
                while (cursor.moveToNext()) {
                    arrayList.add(Integer.valueOf(cursor.getInt(0)));
                }
            }
            return arrayList;
        } finally {
            if (cursor != null) {
                cursor.close();
            }
        }
    }

    public List<String> getAllBookmarksForWidjet() {
        String[] strArr = {"sura", "ayah"};
        ArrayList arrayList = new ArrayList();
        Cursor cursor = null;
        try {
            cursor = this.mDb.query("bookmarks", strArr, null, null, null, null, null);
            if (cursor != null) {
                while (cursor.moveToNext()) {
                    arrayList.add(cursor.getInt(0) + "," + cursor.getInt(1));
                }
            }
            Log.d(DB_GBookmarks.LOG_TAG, "getAllBookmarksForWidjet()size() " + arrayList.size());
            return arrayList;
        } finally {
            if (cursor != null) {
                cursor.close();
            }
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:21:0x0073  */
    /* JADX WARN: Removed duplicated region for block: B:26:0x0095 A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:30:0x0036 A[SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public java.util.List<ing.galgaev.quran.bookmarks.BookmarkObj> getBookmarks(int r23) {
        /*
            r22 = this;
            r0 = r23
            java.lang.String r1 = "sura ASC, ayah ASC"
            r2 = 1
            if (r0 == 0) goto L8
            goto La
        L8:
            java.lang.String r1 = "bookmarks.added_date DESC"
        La:
            java.util.ArrayList r0 = new java.util.ArrayList
            r0.<init>()
            java.lang.StringBuilder r3 = new java.lang.StringBuilder
            java.lang.String r4 = "SELECT bookmarks._ID, bookmarks.sura, bookmarks.ayah,strftime('%s', bookmarks.added_date), bookmark_tag.tag_id FROM bookmarks LEFT JOIN bookmark_tag ON bookmarks._ID = bookmark_tag.bookmark_id"
            r3.<init>(r4)
            java.lang.String r4 = " ORDER BY "
            r3.append(r4)
            r3.append(r1)
            r1 = 0
            r4 = r22
            android.database.sqlite.SQLiteDatabase r5 = r4.mDb     // Catch: java.lang.Throwable -> Lad
            java.lang.String r3 = r3.toString()     // Catch: java.lang.Throwable -> Lad
            android.database.Cursor r3 = r5.rawQuery(r3, r1)     // Catch: java.lang.Throwable -> Lad
            if (r3 == 0) goto La9
            r5 = -1
            java.util.ArrayList r7 = new java.util.ArrayList     // Catch: java.lang.Throwable -> La7
            r7.<init>()     // Catch: java.lang.Throwable -> La7
            r8 = r5
            r5 = r1
        L36:
            boolean r6 = r3.moveToNext()     // Catch: java.lang.Throwable -> La7
            if (r6 == 0) goto L9d
            r6 = 0
            int r11 = r3.getInt(r6)     // Catch: java.lang.Throwable -> La7
            int r6 = r3.getInt(r2)     // Catch: java.lang.Throwable -> La7
            java.lang.Integer r6 = java.lang.Integer.valueOf(r6)     // Catch: java.lang.Throwable -> La7
            r10 = 2
            int r10 = r3.getInt(r10)     // Catch: java.lang.Throwable -> La7
            java.lang.Integer r10 = java.lang.Integer.valueOf(r10)     // Catch: java.lang.Throwable -> La7
            r12 = 3
            long r16 = r3.getLong(r12)     // Catch: java.lang.Throwable -> La7
            r12 = 4
            long r18 = r3.getLong(r12)     // Catch: java.lang.Throwable -> La7
            int r12 = r6.intValue()     // Catch: java.lang.Throwable -> La7
            if (r12 == 0) goto L6c
            int r12 = r10.intValue()     // Catch: java.lang.Throwable -> La7
            if (r12 != 0) goto L69
            goto L6c
        L69:
            r12 = r6
            r13 = r10
            goto L6e
        L6c:
            r12 = r1
            r13 = r12
        L6e:
            long r14 = (long) r11     // Catch: java.lang.Throwable -> La7
            int r6 = (r8 > r14 ? 1 : (r8 == r14 ? 0 : -1))
            if (r6 == 0) goto L8f
            if (r5 == 0) goto L7c
            ing.galgaev.quran.bookmarks.BookmarkObj r5 = r5.withTags(r7)     // Catch: java.lang.Throwable -> La7
            r0.add(r5)     // Catch: java.lang.Throwable -> La7
        L7c:
            r7.clear()     // Catch: java.lang.Throwable -> La7
            ing.galgaev.quran.bookmarks.BookmarkObj r5 = new ing.galgaev.quran.bookmarks.BookmarkObj     // Catch: java.lang.Throwable -> La7
            java.lang.String r6 = ""
            java.lang.String r8 = ""
            r10 = r5
            r20 = r14
            r14 = r6
            r15 = r8
            r10.<init>(r11, r12, r13, r14, r15, r16)     // Catch: java.lang.Throwable -> La7
            r8 = r20
        L8f:
            r10 = 0
            int r6 = (r18 > r10 ? 1 : (r18 == r10 ? 0 : -1))
            if (r6 <= 0) goto L36
            java.lang.Long r6 = java.lang.Long.valueOf(r18)     // Catch: java.lang.Throwable -> La7
            r7.add(r6)     // Catch: java.lang.Throwable -> La7
            goto L36
        L9d:
            if (r5 == 0) goto La9
            ing.galgaev.quran.bookmarks.BookmarkObj r1 = r5.withTags(r7)     // Catch: java.lang.Throwable -> La7
            r0.add(r1)     // Catch: java.lang.Throwable -> La7
            goto La9
        La7:
            r0 = move-exception
            goto Laf
        La9:
            r3.close()
            return r0
        Lad:
            r0 = move-exception
            r3 = r1
        Laf:
            r3.close()
            goto Lb4
        Lb3:
            throw r0
        Lb4:
            goto Lb3
        */
        throw new UnsupportedOperationException("Method not decompiled: ing.galgaev.quran.bookmarks.BookmarksDBAdapter.getBookmarks(int):java.util.List");
    }

    public void bulkDelete(List<Long> list, List<Long> list2, List<Pair<Long, Long>> list3) {
        this.mDb.beginTransaction();
        try {
            String[] strArr = new String[1];
            int size = list.size();
            for (int i = 0; i < size; i++) {
                strArr[0] = String.valueOf(list.get(i).longValue());
                this.mDb.delete("tags", "_ID = ?", strArr);
                this.mDb.delete("bookmark_tag", "tag_id = ?", strArr);
            }
            int size2 = list2.size();
            for (int i2 = 0; i2 < size2; i2++) {
                strArr[0] = String.valueOf(list2.get(i2).longValue());
                this.mDb.delete("bookmarks", "_ID = ?", strArr);
                this.mDb.delete("bookmark_tag", "bookmark_id = ?", strArr);
            }
            String[] strArr2 = new String[2];
            int size3 = list3.size();
            for (int i3 = 0; i3 < size3; i3++) {
                Pair<Long, Long> pair = list3.get(i3);
                strArr2[0] = String.valueOf(pair.first);
                strArr2[1] = String.valueOf(pair.second);
                this.mDb.delete("bookmark_tag", "bookmark_id = ? AND tag_id = ?", strArr2);
            }
            this.mDb.setTransactionSuccessful();
        } finally {
            this.mDb.endTransaction();
        }
    }

    public List<Tag> getTags() {
        return getTags(2, false);
    }

    public List<Tag> getTagsSpinner() {
        return getTags(2, true);
    }

    public List<Tag> getTags(int i) {
        return getTags(i, false);
    }

    public List<Tag> getTags(int i, boolean z) {
        String str = i != 0 ? "name ASC" : "added_date DESC";
        ArrayList arrayList = new ArrayList();
        Cursor cursor = null;
        try {
            cursor = this.mDb.query("tags", null, null, null, null, null, str);
            if (cursor != null) {
                while (cursor.moveToNext()) {
                    int i2 = cursor.getInt(0);
                    String string = cursor.getString(1);
                    if (!z || !(string.equals(DB_GBookmarks.TagsTable.NO_TAG_EMPTY_TAG) | string.equals(DB_GBookmarks.TagsTable.ADD_RUKIA_TAG) | string.equals(DB_GBookmarks.TagsTable.ADD_DUA_TAG))) {
                        arrayList.add(new Tag(i2, string));
                    }
                }
            }
            return arrayList;
        } finally {
            cursor.close();
        }
    }

    public long addTag(String str) {
        ContentValues contentValues = new ContentValues();
        contentValues.put("name", str);
        return this.mDb.insert("tags", null, contentValues);
    }

    public boolean updateTag(int i, String str) {
        ContentValues contentValues = new ContentValues();
        contentValues.put("_ID", Integer.valueOf(i));
        contentValues.put("name", str);
        SQLiteDatabase sQLiteDatabase = this.mDb;
        StringBuilder sb = new StringBuilder();
        sb.append("_ID=");
        sb.append(i);
        return 1 == sQLiteDatabase.update("tags", contentValues, sb.toString(), null);
    }

    public boolean tagBookmarks(long[] jArr, Set<Long> set, boolean z) {
        this.mDb.beginTransaction();
        if (z) {
            try {
                for (long j : jArr) {
                    this.mDb.delete("bookmark_tag", "bookmark_id=" + j, null);
                }
            } catch (Exception unused) {
                this.mDb.endTransaction();
                return false;
            } catch (Throwable th) {
                this.mDb.endTransaction();
                throw th;
            }
        }
        for (Long l : set) {
            for (long j2 : jArr) {
                ContentValues contentValues = new ContentValues();
                contentValues.put("bookmark_id", Long.valueOf(j2));
                contentValues.put("tag_id", l);
                this.mDb.replace("bookmark_tag", null, contentValues);
            }
        }
        this.mDb.setTransactionSuccessful();
        this.mDb.endTransaction();
        return true;
    }

    public boolean importBookmarks(BookmarkData bookmarkData) {
        this.mDb.beginTransaction();
        try {
            this.mDb.delete("bookmarks", null, null);
            this.mDb.delete("bookmark_tag", null, null);
            this.mDb.delete("tags", null, null);
            ContentValues contentValues = new ContentValues();
            List<Tag> tags = bookmarkData.getTags();
            int size = tags.size();
            for (int i = 0; i < size; i++) {
                Tag tag = tags.get(i);
                contentValues.clear();
                contentValues.put("name", tag.name);
                contentValues.put("_ID", Integer.valueOf(tag.id));
                this.mDb.insert("tags", null, contentValues);
            }
            List<BookmarkObj> bookmarks = bookmarkData.getBookmarks();
            int size2 = bookmarks.size();
            for (int i2 = 0; i2 < size2; i2++) {
                BookmarkObj bookmarkObj = bookmarks.get(i2);
                contentValues.clear();
                contentValues.put("_ID", Integer.valueOf(bookmarkObj.id));
                contentValues.put("sura", bookmarkObj.sura);
                contentValues.put("ayah", bookmarkObj.ayah);
                contentValues.put("added_date", Long.valueOf(bookmarkObj.timestamp));
                this.mDb.insert("bookmarks", null, contentValues);
                List<Long> list = bookmarkObj.tags;
                for (int i3 = 0; i3 < list.size(); i3++) {
                    contentValues.clear();
                    contentValues.put("bookmark_id", Integer.valueOf(bookmarkObj.id));
                    contentValues.put("tag_id", list.get(i3));
                    this.mDb.insert("bookmark_tag", null, contentValues);
                }
            }
            this.mDb.setTransactionSuccessful();
            this.mDb.endTransaction();
            return true;
        } catch (Exception unused) {
            this.mDb.endTransaction();
            return false;
        } catch (Throwable th) {
            this.mDb.endTransaction();
            throw th;
        }
    }
}
