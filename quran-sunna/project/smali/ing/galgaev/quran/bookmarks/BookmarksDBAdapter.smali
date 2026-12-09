.class public Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;
.super Ljava/lang/Object;
.source "BookmarksDBAdapter.java"


# static fields
.field public static final SORT_ALPHABETICAL:I = 0x2

.field public static final SORT_DATE_ADDED:I = 0x0

.field public static final SORT_LOCATION:I = 0x1

.field public static final SORT_WITH_COMMENTS:I = 0x4

.field public static final SORT_ooooooooooo:I = 0x3


# instance fields
.field private ctx:Landroid/content/Context;

.field private mDb:Landroid/database/sqlite/SQLiteDatabase;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    invoke-static {p1}, Ling/galgaev/quran/bookmarks/DB_GBookmarks;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/bookmarks/DB_GBookmarks;

    move-result-object v0

    .line 34
    invoke-virtual {v0}, Ling/galgaev/quran/bookmarks/DB_GBookmarks;->getWrite()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    .line 35
    iput-object p1, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->ctx:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public addBookmark(II)I
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "\u0414\u043e\u0431\u0430\u0432\u0438\u0442\u044c \u0417\u0430\u043a\u043b\u0430\u0434\u043a\u0443"

    .line 159
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 160
    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->getBookmarkID(II)I

    move-result v0

    if-gtz v0, :cond_0

    .line 165
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 166
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string v1, "sura"

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 167
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string p2, "ayah"

    invoke-virtual {v0, p2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 169
    iget-object p1, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/4 p2, 0x0

    const-string v1, "bookmarks"

    invoke-virtual {p1, v1, p2, v0}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide p1

    long-to-int p2, p1

    return p2

    :cond_0
    return v0
.end method

.method public addBookmarkComment(IILjava/lang/String;)I
    .locals 4

    const-string v0, "myLogs"

    const-string v1, "\u0414\u043e\u0431\u0430\u0432\u0438\u0442\u044c \u0417\u0430\u043a\u043b\u0430\u0434\u043a\u0443 \u0441 \u043a\u043e\u043c\u043c\u0435\u043d\u0442\u0430\u0440\u0438\u0435\u043c"

    .line 201
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 202
    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->getBookmarkID(II)I

    move-result v0

    .line 205
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 206
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string v2, "sura"

    invoke-virtual {v1, v2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 207
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string p2, "ayah"

    invoke-virtual {v1, p2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string p1, "comment"

    .line 208
    invoke-virtual {v1, p1, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "bookmarks"

    if-gtz v0, :cond_0

    .line 212
    iget-object p2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/4 p3, 0x0

    invoke-virtual {p2, p1, p3, v1}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide p1

    long-to-int p2, p1

    return p2

    .line 215
    :cond_0
    iget-object p2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/4 p3, 0x1

    new-array p3, p3, [Ljava/lang/String;

    const/4 v2, 0x0

    .line 216
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, p3, v2

    const-string v2, "_ID = ?"

    .line 215
    invoke-virtual {p2, p1, v1, v2, p3}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    return v0
.end method

.method public addBookmarkNO_GROUP(IILjava/lang/String;)I
    .locals 4

    const-string v0, "myLogs"

    const-string v1, "\u0414\u043e\u0431\u0430\u0432\u0438\u0442\u044c \u0417\u0430\u043a\u043b\u0430\u0434\u043a\u0443 \u0441 \u043a\u043e\u043c\u043c\u0435\u043d\u0442\u0430\u0440\u0438\u0435\u043c"

    .line 177
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 178
    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->getBookmarkID(II)I

    move-result v0

    .line 181
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 182
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string v2, "sura"

    invoke-virtual {v1, v2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 183
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string p2, "ayah"

    invoke-virtual {v1, p2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string p1, "comment"

    .line 184
    invoke-virtual {v1, p1, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 186
    invoke-virtual {p0, v0}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->getOneBookmarkTags(I)Ljava/util/List;

    move-result-object p1

    const/4 p2, 0x1

    const-string p3, "bookmarks"

    if-lez v0, :cond_0

    .line 188
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-ge p1, p2, :cond_0

    .line 190
    iget-object p1, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/4 p2, 0x0

    invoke-virtual {p1, p3, p2, v1}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide p1

    long-to-int p2, p1

    return p2

    .line 193
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    new-array p2, p2, [Ljava/lang/String;

    const/4 v2, 0x0

    .line 194
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, p2, v2

    const-string v2, "_ID = ?"

    .line 193
    invoke-virtual {p1, p3, v1, v2, p2}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    return v0
.end method

.method public addDuas()V
    .locals 11

    const-string v0, "DUA_TAG"

    .line 59
    invoke-virtual {p0, v0}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addTag(Ljava/lang/String;)J

    move-result-wide v9

    .line 60
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/4 v5, 0x1

    const/4 v6, 0x1

    const/4 v7, 0x7

    const-string v8, ""

    move-object v1, p0

    move-wide v3, v9

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 61
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/4 v5, 0x2

    const/16 v6, 0x43

    const/16 v7, 0x43

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 62
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0x7e

    const/16 v7, 0x80

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 63
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0xc9

    const/16 v7, 0xc9

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 64
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0xfa

    const/16 v7, 0xfa

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 65
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0x11d

    const/16 v7, 0x11e

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 66
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/4 v5, 0x3

    const/16 v6, 0x8

    const/16 v7, 0x9

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 67
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0x10

    const/16 v7, 0x10

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 68
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0x26

    const/16 v7, 0x26

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 69
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0x35

    const/16 v7, 0x35

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 70
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0x93

    const/16 v7, 0x93

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 71
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0xbf

    const/16 v7, 0xc2

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 72
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/4 v5, 0x4

    const/16 v6, 0x4b

    const/16 v7, 0x4b

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 73
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/4 v5, 0x5

    const/16 v6, 0x19

    const/16 v7, 0x19

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 74
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0x53

    const/16 v7, 0x54

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 75
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0x72

    const/16 v7, 0x72

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 76
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/4 v5, 0x7

    const/16 v6, 0x17

    const/16 v7, 0x17

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 77
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0x2f

    const/16 v7, 0x2f

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 78
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0x59

    const/16 v7, 0x59

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 79
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0x7e

    const/16 v7, 0x7e

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 80
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0x97

    const/16 v7, 0x97

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 81
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0x9b

    const/16 v7, 0x9c

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 82
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0xbd

    const/16 v7, 0xbd

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 84
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v5, 0xa

    const/16 v6, 0x16

    const/16 v7, 0x16

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 85
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0x55

    const/16 v7, 0x56

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 86
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0x58

    const/16 v7, 0x58

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 87
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v5, 0xb

    const/16 v6, 0x29

    const/16 v7, 0x29

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 88
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0x2f

    const/16 v7, 0x2f

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 89
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v5, 0xc

    const/16 v6, 0x17

    const/16 v7, 0x17

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 90
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0x21

    const/16 v7, 0x21

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 91
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0x65

    const/16 v7, 0x65

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 93
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v5, 0xe

    const/16 v6, 0x23

    const/16 v7, 0x23

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 94
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0x28

    const/16 v7, 0x29

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 95
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v5, 0x11

    const/16 v6, 0x18

    const/16 v7, 0x18

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 96
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0x50

    const/16 v7, 0x50

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 97
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v5, 0x12

    const/16 v6, 0xa

    const/16 v7, 0xa

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 98
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v5, 0x13

    const/4 v6, 0x4

    const/4 v7, 0x6

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 99
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0x12

    const/16 v7, 0x12

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 100
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v5, 0x14

    const/16 v6, 0x19

    const/16 v7, 0x1c

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 101
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0x72

    const/16 v7, 0x72

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 102
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v5, 0x15

    const/16 v6, 0x53

    const/16 v7, 0x53

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 103
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0x57

    const/16 v7, 0x57

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 104
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0x59

    const/16 v7, 0x59

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 105
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0x70

    const/16 v7, 0x70

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 106
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v5, 0x17

    const/16 v6, 0x1a

    const/16 v7, 0x1a

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 107
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0x1d

    const/16 v7, 0x1d

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 108
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0x5e

    const/16 v7, 0x5e

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 109
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0x61

    const/16 v7, 0x62

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 110
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0x6d

    const/16 v7, 0x6d

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 111
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0x76

    const/16 v7, 0x76

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 112
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v5, 0x19

    const/16 v6, 0x41

    const/16 v7, 0x41

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 113
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0x4a

    const/16 v7, 0x4a

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 114
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v5, 0x1a

    const/16 v6, 0x53

    const/16 v7, 0x59

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 115
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0x75

    const/16 v7, 0x76

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 116
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0xa9

    const/16 v7, 0xa9

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 117
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v5, 0x1b

    const/16 v6, 0x13

    const/16 v7, 0x13

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 118
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0x2c

    const/16 v7, 0x2c

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 119
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v5, 0x1c

    const/16 v6, 0x10

    const/16 v7, 0x11

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 120
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0x15

    const/16 v7, 0x15

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 121
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0x18

    const/16 v7, 0x18

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 122
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v5, 0x1d

    const/16 v6, 0x1e

    const/16 v7, 0x1e

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 123
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v5, 0x25

    const/16 v6, 0x64

    const/16 v7, 0x64

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 124
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v5, 0x26

    const/16 v6, 0x23

    const/16 v7, 0x23

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 125
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0x29

    const/16 v7, 0x29

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 126
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v5, 0x28

    const/4 v6, 0x7

    const/16 v7, 0x9

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 127
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0x1b

    const/16 v7, 0x1b

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 128
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0x2c

    const/16 v7, 0x2c

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 129
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v5, 0x2e

    const/16 v6, 0xf

    const/16 v7, 0xf

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 130
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v5, 0x36

    const/16 v6, 0xa

    const/16 v7, 0xa

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 131
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v5, 0x3b

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 132
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v5, 0x3c

    const/4 v6, 0x4

    const/4 v7, 0x4

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 133
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v5, 0x42

    const/16 v6, 0x8

    const/16 v7, 0x8

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 134
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0xb

    const/16 v7, 0xb

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 135
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v5, 0x47

    const/16 v6, 0x1a

    const/16 v7, 0x1a

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 136
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0x1c

    const/16 v7, 0x1c

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    return-void
.end method

.method public addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V
    .locals 4

    :goto_0
    if-gt p5, p6, :cond_0

    .line 143
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 144
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "sura"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 145
    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "ayah"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v1, "comment"

    .line 146
    invoke-virtual {v0, v1, p7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    const-string v2, "bookmarks"

    .line 147
    invoke-virtual {p1, v2, v1, v0}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v2

    .line 149
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 151
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const-string v3, "bookmark_id"

    invoke-virtual {v0, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 152
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const-string v3, "tag_id"

    invoke-virtual {v0, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string v2, "bookmark_tag"

    .line 153
    invoke-virtual {p1, v2, v1, v0}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    add-int/lit8 p5, p5, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public addRangeBookmarks(Ljava/util/ArrayList;III)I
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/GroupStarObj;",
            ">;III)I"
        }
    .end annotation

    const-string v0, "myLogs"

    const-string v1, "\u0414\u043e\u0431\u0430\u0432\u0438\u0442\u044c \u043d\u0435\u0441\u043a\u043e\u043b\u044c\u043a\u043e \u0437\u0430\u043a\u043b\u0430\u0434\u043e\u043a 1\u0441\u0443\u0440\u044b \u0441\u0440\u0430\u0437\u0443"

    .line 223
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 226
    invoke-virtual {p0}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->getTags()Ljava/util/List;

    move-result-object v0

    :goto_0
    if-gt p3, p4, :cond_4

    .line 233
    invoke-virtual {p0, p2, p3}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->getBookmarkID(II)I

    move-result v1

    .line 236
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 237
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "sura"

    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 238
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "ayah"

    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v3, "comment"

    const-string v4, ""

    .line 239
    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x0

    const-string v4, "bookmarks"

    if-gtz v1, :cond_0

    .line 242
    iget-object v1, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/4 v5, 0x0

    invoke-virtual {v1, v4, v5, v2}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v1

    long-to-int v1, v1

    goto :goto_1

    .line 246
    :cond_0
    iget-object v5, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/String;

    .line 247
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v3

    const-string v7, "_ID = ?"

    .line 246
    invoke-virtual {v5, v4, v2, v7, v6}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 252
    :goto_1
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_2

    .line 253
    :goto_2
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v3, v2, :cond_3

    .line 254
    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ling/galgaev/quran/objects/GroupStarObj;

    invoke-virtual {v2}, Ling/galgaev/quran/objects/GroupStarObj;->isSelected()Z

    move-result v2

    if-eqz v2, :cond_1

    int-to-long v4, v1

    .line 255
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ling/galgaev/quran/bookmarks/Tag;

    iget v2, v2, Ling/galgaev/quran/bookmarks/Tag;->id:I

    int-to-long v6, v2

    invoke-virtual {p0, v4, v5, v6, v7}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->includeInGroup(JJ)J

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_2
    int-to-long v1, v1

    .line 259
    invoke-virtual {p0, v1, v2}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->includeInNO_Group(J)V

    :cond_3
    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_4
    const/4 p1, -0x1

    return p1
.end method

.method public addRukia()V
    .locals 11

    const-string v0, "RUKIA_TAG"

    .line 44
    invoke-virtual {p0, v0}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addTag(Ljava/lang/String;)J

    move-result-wide v9

    .line 45
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/4 v5, 0x1

    const/4 v6, 0x1

    const/4 v7, 0x7

    const-string v8, ""

    move-object v1, p0

    move-wide v3, v9

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 46
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/4 v5, 0x2

    const/4 v7, 0x5

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 47
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0xff

    const/16 v7, 0x101

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 48
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v6, 0x11c

    const/16 v7, 0x11e

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 49
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v5, 0x24

    const/4 v6, 0x1

    const/16 v7, 0x53

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 50
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v5, 0x37

    const/16 v7, 0x4e

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 51
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v5, 0x38

    const/16 v7, 0x60

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 52
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v5, 0x6d

    const/4 v7, 0x6

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 53
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v5, 0x70

    const/4 v7, 0x4

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 54
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v5, 0x71

    const/4 v7, 0x5

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    .line 55
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/16 v5, 0x72

    const/4 v7, 0x6

    const-string v8, ""

    invoke-virtual/range {v1 .. v8}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addFirstStar(Landroid/database/sqlite/SQLiteDatabase;JIIILjava/lang/String;)V

    return-void
.end method

.method public addTag(Ljava/lang/String;)J
    .locals 3

    .line 918
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const-string v1, "name"

    .line 919
    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 920
    iget-object p1, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v1, "tags"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2, v0}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v0

    return-wide v0
.end method

.method public bulkDelete(Ljava/util/List;Ljava/util/List;Ljava/util/List;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;",
            "Ljava/util/List<",
            "Landroidx/core/util/Pair<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;>;)V"
        }
    .end annotation

    .line 814
    iget-object v0, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    const/4 v0, 0x1

    :try_start_0
    new-array v1, v0, [Ljava/lang/String;

    .line 820
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    const-string v5, "_ID = ?"

    const-string v6, "bookmark_tag"

    if-ge v4, v2, :cond_0

    .line 821
    :try_start_1
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    .line 822
    invoke-static {v7, v8}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v1, v3

    .line 823
    iget-object v7, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v8, "tags"

    invoke-virtual {v7, v8, v5, v1}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 824
    iget-object v5, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v7, "tag_id = ?"

    invoke-virtual {v5, v6, v7, v1}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 829
    :cond_0
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    const/4 v2, 0x0

    :goto_1
    if-ge v2, p1, :cond_1

    .line 830
    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    .line 831
    invoke-static {v7, v8}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v3

    .line 832
    iget-object v4, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v7, "bookmarks"

    invoke-virtual {v4, v7, v5, v1}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 833
    iget-object v4, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v7, "bookmark_id = ?"

    invoke-virtual {v4, v6, v7, v1}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/String;

    .line 839
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p2

    const/4 v1, 0x0

    :goto_2
    if-ge v1, p2, :cond_2

    .line 840
    invoke-interface {p3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/core/util/Pair;

    .line 841
    iget-object v4, v2, Landroidx/core/util/Pair;->first:Ljava/lang/Object;

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, p1, v3

    .line 842
    iget-object v2, v2, Landroidx/core/util/Pair;->second:Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, p1, v0

    .line 843
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v4, "bookmark_id = ? AND tag_id = ?"

    invoke-virtual {v2, v6, v4, p1}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 848
    :cond_2
    iget-object p1, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 850
    iget-object p1, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    return-void

    :catchall_0
    move-exception p1

    iget-object p2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {p2}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 851
    goto :goto_4

    :goto_3
    throw p1

    :goto_4
    goto :goto_3
.end method

.method public closeDB()V
    .locals 1

    .line 39
    iget-object v0, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    return-void
.end method

.method public getAllBookmarks()Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 689
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 693
    :try_start_0
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v3, "bookmark_tag"

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-virtual/range {v2 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 696
    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x0

    .line 697
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    if-eqz v1, :cond_1

    .line 702
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    :cond_1
    return-object v0

    :catchall_0
    move-exception v0

    if-eqz v1, :cond_2

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 703
    :cond_2
    goto :goto_2

    :goto_1
    throw v0

    :goto_2
    goto :goto_1
.end method

.method public getAllBookmarksForWidjet()Ljava/util/List;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x2

    new-array v3, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v1, "sura"

    aput-object v1, v3, v0

    const/4 v9, 0x1

    const-string v1, "ayah"

    aput-object v1, v3, v9

    .line 716
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    const/4 v11, 0x0

    .line 720
    :try_start_0
    iget-object v1, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v2, "bookmarks"

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v1 .. v8}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v11

    if-eqz v11, :cond_0

    .line 723
    :goto_0
    invoke-interface {v11}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 725
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v11, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v11, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v10, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    if-eqz v11, :cond_1

    .line 730
    invoke-interface {v11}, Landroid/database/Cursor;->close()V

    .line 734
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getAllBookmarksForWidjet()size() "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v10

    :catchall_0
    move-exception v0

    if-eqz v11, :cond_2

    .line 730
    invoke-interface {v11}, Landroid/database/Cursor;->close()V

    .line 731
    :cond_2
    goto :goto_2

    :goto_1
    throw v0

    :goto_2
    goto :goto_1
.end method

.method public getBookmarkComment(II)Ljava/lang/String;
    .locals 9

    const/4 v0, 0x1

    new-array v3, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v1, "comment"

    aput-object v1, v3, v0

    .line 273
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sura = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " AND "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "ayah"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " = "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ""

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 p2, 0x0

    .line 289
    :try_start_0
    iget-object v1, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v2, "bookmarks"

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v1 .. v8}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 291
    invoke-interface {p2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 292
    invoke-interface {p2, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    if-eqz p2, :cond_1

    .line 298
    invoke-interface {p2}, Landroid/database/Cursor;->close()V

    :cond_1
    return-object p1

    :catchall_0
    move-exception p1

    if-eqz p2, :cond_2

    invoke-interface {p2}, Landroid/database/Cursor;->close()V

    .line 299
    :cond_2
    throw p1
.end method

.method public getBookmarkID(II)I
    .locals 9

    const/4 v0, 0x1

    new-array v3, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v1, "_ID"

    aput-object v1, v3, v0

    .line 434
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sura = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " AND "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "ayah"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " = "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 p1, 0x0

    .line 440
    :try_start_0
    iget-object v1, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v2, "bookmarks"

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v1 .. v8}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 442
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 443
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    const/4 p2, -0x1

    :goto_0
    if-eqz p1, :cond_1

    .line 446
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    :cond_1
    return p2

    :catchall_0
    move-exception p2

    if-eqz p1, :cond_2

    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 447
    :cond_2
    throw p2
.end method

.method public getBookmarks(I)Ljava/util/List;
    .locals 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ling/galgaev/quran/bookmarks/BookmarkObj;",
            ">;"
        }
    .end annotation

    move/from16 v0, p1

    const-string v1, "sura ASC, ayah ASC"

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "bookmarks.added_date DESC"

    .line 763
    :goto_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 764
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "SELECT bookmarks._ID, bookmarks.sura, bookmarks.ayah,strftime(\'%s\', bookmarks.added_date), bookmark_tag.tag_id FROM bookmarks LEFT JOIN bookmark_tag ON bookmarks._ID = bookmark_tag.bookmark_id"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, " ORDER BY "

    .line 765
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    move-object/from16 v4, p0

    .line 769
    :try_start_0
    iget-object v5, v4, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3, v1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v3, :cond_7

    const-wide/16 v5, -0x1

    .line 773
    :try_start_1
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    move-wide v8, v5

    move-object v5, v1

    .line 774
    :cond_1
    :goto_1
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v6

    if-eqz v6, :cond_6

    const/4 v6, 0x0

    .line 775
    invoke-interface {v3, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v11

    .line 776
    invoke-interface {v3, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v10, 0x2

    .line 777
    invoke-interface {v3, v10}, Landroid/database/Cursor;->getInt(I)I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const/4 v12, 0x3

    .line 778
    invoke-interface {v3, v12}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v16

    const/4 v12, 0x4

    .line 779
    invoke-interface {v3, v12}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v18

    .line 781
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v12

    if-eqz v12, :cond_3

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v12

    if-nez v12, :cond_2

    goto :goto_2

    :cond_2
    move-object v12, v6

    move-object v13, v10

    goto :goto_3

    :cond_3
    :goto_2
    move-object v12, v1

    move-object v13, v12

    :goto_3
    int-to-long v14, v11

    cmp-long v6, v8, v14

    if-eqz v6, :cond_5

    if-eqz v5, :cond_4

    .line 788
    invoke-virtual {v5, v7}, Ling/galgaev/quran/bookmarks/BookmarkObj;->withTags(Ljava/util/List;)Ling/galgaev/quran/bookmarks/BookmarkObj;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 790
    :cond_4
    invoke-interface {v7}, Ljava/util/List;->clear()V

    .line 791
    new-instance v5, Ling/galgaev/quran/bookmarks/BookmarkObj;

    const-string v6, ""

    const-string v8, ""

    move-object v10, v5

    move-wide/from16 v20, v14

    move-object v14, v6

    move-object v15, v8

    invoke-direct/range {v10 .. v17}, Ling/galgaev/quran/bookmarks/BookmarkObj;-><init>(ILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;J)V

    move-wide/from16 v8, v20

    :cond_5
    const-wide/16 v10, 0x0

    cmp-long v6, v18, v10

    if-lez v6, :cond_1

    .line 796
    invoke-static/range {v18 .. v19}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v7, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_6
    if-eqz v5, :cond_7

    .line 801
    invoke-virtual {v5, v7}, Ling/galgaev/quran/bookmarks/BookmarkObj;->withTags(Ljava/util/List;)Ling/galgaev/quran/bookmarks/BookmarkObj;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_4

    :catchall_0
    move-exception v0

    goto :goto_5

    .line 806
    :cond_7
    :goto_4
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    return-object v0

    :catchall_1
    move-exception v0

    move-object v3, v1

    :goto_5
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 807
    goto :goto_7

    :goto_6
    throw v0

    :goto_7
    goto :goto_6
.end method

.method public getBookmarks_withoutTags()Ljava/util/List;
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ling/galgaev/quran/bookmarks/BookmarkObj;",
            ">;"
        }
    .end annotation

    const-string v2, "bookmarks LEFT JOIN bookmark_tag ON bookmarks._ID = bookmark_tag.bookmark_id"

    const-string v4, "bookmark_tag.bookmark_id IS NULL"

    .line 637
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v9, 0x0

    move-object/from16 v10, p0

    .line 641
    :try_start_0
    iget-object v1, v10, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v1 .. v8}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v9

    if-eqz v9, :cond_0

    .line 649
    :goto_0
    invoke-interface {v9}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    .line 651
    invoke-interface {v9, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v12

    const/4 v1, 0x1

    .line 652
    invoke-interface {v9, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const/4 v1, 0x2

    .line 653
    invoke-interface {v9, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    const/4 v1, 0x3

    .line 654
    invoke-interface {v9, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v15

    const/4 v1, 0x4

    .line 655
    invoke-interface {v9, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v16

    const/4 v1, 0x5

    .line 656
    invoke-interface {v9, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v17

    .line 659
    new-instance v1, Ling/galgaev/quran/bookmarks/BookmarkObj;

    move-object v11, v1

    invoke-direct/range {v11 .. v18}, Ling/galgaev/quran/bookmarks/BookmarkObj;-><init>(ILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;J)V

    .line 662
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    if-eqz v9, :cond_1

    .line 668
    invoke-interface {v9}, Landroid/database/Cursor;->close()V

    :cond_1
    return-object v0

    :catchall_0
    move-exception v0

    if-eqz v9, :cond_2

    invoke-interface {v9}, Landroid/database/Cursor;->close()V

    .line 669
    :cond_2
    goto :goto_2

    :goto_1
    throw v0

    :goto_2
    goto :goto_1
.end method

.method public getOneBookmarkTags(I)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x1

    new-array v3, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v1, "tag_id"

    aput-object v1, v3, v0

    .line 461
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "bookmark_id = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 463
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    const/4 v9, 0x0

    .line 467
    :try_start_0
    iget-object v1, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v2, "bookmark_tag"

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-string v8, "tag_id ASC"

    invoke-virtual/range {v1 .. v8}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v9

    if-eqz v9, :cond_0

    .line 471
    :goto_0
    invoke-interface {v9}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 475
    invoke-interface {v9, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    if-eqz v9, :cond_1

    .line 481
    invoke-interface {v9}, Landroid/database/Cursor;->close()V

    .line 483
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u042d\u0442\u0430 \u0437\u0430\u043a\u043b\u0430\u0434\u043a\u0430 \u0432  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u0433\u0440\u0443\u043f\u043f\u0430\u0445"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1

    :catchall_0
    move-exception p1

    if-eqz v9, :cond_2

    .line 481
    invoke-interface {v9}, Landroid/database/Cursor;->close()V

    .line 482
    :cond_2
    goto :goto_2

    :goto_1
    throw p1

    :goto_2
    goto :goto_1
.end method

.method public getOneTag_allBookmarks(II)Ljava/util/List;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/List<",
            "Ling/galgaev/quran/bookmarks/BookmarkObj;",
            ">;"
        }
    .end annotation

    move/from16 v0, p1

    move/from16 v1, p2

    .line 532
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "tag_id = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "sura ASC, ayah ASC"

    const/4 v5, 0x4

    const/4 v6, 0x3

    const/4 v7, 0x2

    if-eqz v1, :cond_3

    if-eq v1, v7, :cond_1

    if-eq v1, v6, :cond_2

    if-eq v1, v5, :cond_0

    goto :goto_0

    .line 551
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " AND "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "comment"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " != \'\'"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_1
    :goto_0
    move-object v11, v2

    move-object v15, v4

    goto :goto_1

    :cond_2
    const-string v4, "bookmark_id ASC"

    goto :goto_0

    :cond_3
    const-string v4, "bookmarks.added_date DESC"

    goto :goto_0

    :goto_1
    const/4 v0, 0x6

    new-array v10, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v1, "bookmark_tag.bookmark_id"

    aput-object v1, v10, v0

    const/4 v1, 0x1

    const-string v2, "bookmarks.sura"

    aput-object v2, v10, v1

    const-string v2, "bookmarks.ayah"

    aput-object v2, v10, v7

    const-string v2, "bookmarks.note"

    aput-object v2, v10, v6

    const-string v2, "bookmarks.comment"

    aput-object v2, v10, v5

    const/4 v2, 0x5

    const-string v3, "bookmarks.added_date"

    aput-object v3, v10, v2

    const-string v9, "bookmark_tag LEFT JOIN bookmarks ON bookmark_tag.bookmark_id = bookmarks._ID"

    .line 579
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const/4 v4, 0x0

    move-object/from16 v14, p0

    .line 586
    :try_start_0
    iget-object v8, v14, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v16, 0x0

    move-object/from16 v14, v16

    invoke-virtual/range {v8 .. v15}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4

    if-eqz v4, :cond_5

    .line 589
    :goto_2
    invoke-interface {v4}, Landroid/database/Cursor;->moveToNext()Z

    move-result v8

    if-eqz v8, :cond_5

    .line 591
    invoke-interface {v4, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v10

    .line 592
    invoke-interface {v4, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    .line 594
    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v8

    if-nez v8, :cond_4

    goto :goto_2

    .line 597
    :cond_4
    invoke-interface {v4, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    .line 598
    invoke-interface {v4, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v13

    .line 599
    invoke-interface {v4, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    .line 600
    invoke-interface {v4, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v15

    .line 605
    new-instance v8, Ling/galgaev/quran/bookmarks/BookmarkObj;

    move-object v9, v8

    invoke-direct/range {v9 .. v16}, Ling/galgaev/quran/bookmarks/BookmarkObj;-><init>(ILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;J)V

    .line 608
    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :cond_5
    if-eqz v4, :cond_6

    .line 617
    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    :cond_6
    return-object v3

    :catchall_0
    move-exception v0

    if-eqz v4, :cond_7

    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    .line 618
    :cond_7
    goto :goto_4

    :goto_3
    throw v0

    :goto_4
    goto :goto_3
.end method

.method public getTags()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ling/galgaev/quran/bookmarks/Tag;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x2

    const/4 v1, 0x0

    .line 857
    invoke-virtual {p0, v0, v1}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->getTags(IZ)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getTags(I)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ling/galgaev/quran/bookmarks/Tag;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 867
    invoke-virtual {p0, p1, v0}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->getTags(IZ)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public getTags(IZ)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IZ)",
            "Ljava/util/List<",
            "Ling/galgaev/quran/bookmarks/Tag;",
            ">;"
        }
    .end annotation

    if-eqz p1, :cond_0

    const-string p1, "name ASC"

    :goto_0
    move-object v7, p1

    goto :goto_1

    :cond_0
    const-string p1, "added_date DESC"

    goto :goto_0

    .line 885
    :goto_1
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    const/4 v8, 0x0

    .line 890
    :try_start_0
    iget-object v0, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v1, "tags"

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v8

    if-eqz v8, :cond_2

    .line 893
    :goto_2
    invoke-interface {v8}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    .line 894
    invoke-interface {v8, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    const/4 v1, 0x1

    .line 895
    invoke-interface {v8, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    if-eqz p2, :cond_1

    const-string v2, "NO_TAG"

    .line 899
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "RUKIA_TAG"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    or-int/2addr v2, v3

    const-string v3, "DUA_TAG"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    or-int/2addr v2, v3

    if-eqz v2, :cond_1

    goto :goto_2

    .line 903
    :cond_1
    new-instance v2, Ling/galgaev/quran/bookmarks/Tag;

    invoke-direct {v2, v0, v1}, Ling/galgaev/quran/bookmarks/Tag;-><init>(ILjava/lang/String;)V

    .line 904
    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 911
    :cond_2
    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    return-object p1

    :catchall_0
    move-exception p1

    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    .line 912
    goto :goto_4

    :goto_3
    throw p1

    :goto_4
    goto :goto_3
.end method

.method public getTagsSpinner()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ling/galgaev/quran/bookmarks/Tag;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x2

    const/4 v1, 0x1

    .line 862
    invoke-virtual {p0, v0, v1}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->getTags(IZ)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public get_Group_ID_by_name(Ljava/lang/String;)I
    .locals 9

    const/4 v0, 0x1

    new-array v3, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v1, "_ID"

    aput-object v1, v3, v0

    .line 510
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "name= \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\'"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 p1, 0x0

    .line 515
    :try_start_0
    iget-object v1, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v2, "tags"

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v1 .. v8}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 517
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 518
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    :goto_0
    if-eqz p1, :cond_1

    .line 521
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    :cond_1
    return v0

    :catchall_0
    move-exception v0

    if-eqz p1, :cond_2

    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 522
    :cond_2
    throw v0
.end method

.method public importBookmarks(Ling/galgaev/quran/bookmarks/BookmarkData;)Z
    .locals 13

    const-string v0, "tags"

    const-string v1, "bookmark_tag"

    const-string v2, "bookmarks"

    .line 972
    iget-object v3, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    const/4 v3, 0x0

    .line 974
    :try_start_0
    iget-object v4, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/4 v5, 0x0

    invoke-virtual {v4, v2, v5, v5}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 975
    iget-object v4, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v4, v1, v5, v5}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 976
    iget-object v4, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v4, v0, v5, v5}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 978
    new-instance v4, Landroid/content/ContentValues;

    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    .line 980
    invoke-virtual {p1}, Ling/galgaev/quran/bookmarks/BookmarkData;->getTags()Ljava/util/List;

    move-result-object v6

    .line 981
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v7
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v8, 0x0

    :goto_0
    const-string v9, "_ID"

    if-ge v8, v7, :cond_0

    .line 982
    :try_start_1
    invoke-interface {v6, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ling/galgaev/quran/bookmarks/Tag;

    .line 983
    invoke-virtual {v4}, Landroid/content/ContentValues;->clear()V

    const-string v11, "name"

    .line 984
    iget-object v12, v10, Ling/galgaev/quran/bookmarks/Tag;->name:Ljava/lang/String;

    invoke-virtual {v4, v11, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 985
    iget v10, v10, Ling/galgaev/quran/bookmarks/Tag;->id:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v4, v9, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 986
    iget-object v9, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v9, v0, v5, v4}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 989
    :cond_0
    invoke-virtual {p1}, Ling/galgaev/quran/bookmarks/BookmarkData;->getBookmarks()Ljava/util/List;

    move-result-object p1

    .line 990
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v6, 0x0

    :goto_1
    if-ge v6, v0, :cond_2

    .line 991
    invoke-interface {p1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ling/galgaev/quran/bookmarks/BookmarkObj;

    .line 993
    invoke-virtual {v4}, Landroid/content/ContentValues;->clear()V

    .line 994
    iget v8, v7, Ling/galgaev/quran/bookmarks/BookmarkObj;->id:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v4, v9, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v8, "sura"

    .line 995
    iget-object v10, v7, Ling/galgaev/quran/bookmarks/BookmarkObj;->sura:Ljava/lang/Integer;

    invoke-virtual {v4, v8, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v8, "ayah"

    .line 996
    iget-object v10, v7, Ling/galgaev/quran/bookmarks/BookmarkObj;->ayah:Ljava/lang/Integer;

    invoke-virtual {v4, v8, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v8, "added_date"

    .line 998
    iget-wide v10, v7, Ling/galgaev/quran/bookmarks/BookmarkObj;->timestamp:J

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-virtual {v4, v8, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 999
    iget-object v8, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v8, v2, v5, v4}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    .line 1001
    iget-object v8, v7, Ling/galgaev/quran/bookmarks/BookmarkObj;->tags:Ljava/util/List;

    const/4 v10, 0x0

    .line 1002
    :goto_2
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v11

    if-ge v10, v11, :cond_1

    .line 1003
    invoke-virtual {v4}, Landroid/content/ContentValues;->clear()V

    const-string v11, "bookmark_id"

    .line 1004
    iget v12, v7, Ling/galgaev/quran/bookmarks/BookmarkObj;->id:I

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v4, v11, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v11, "tag_id"

    .line 1005
    invoke-interface {v8, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Long;

    invoke-virtual {v4, v11, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 1006
    iget-object v11, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v11, v1, v5, v4}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 1010
    :cond_2
    iget-object p1, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1014
    iget-object p1, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    const/4 v3, 0x1

    goto :goto_3

    :catchall_0
    move-exception p1

    iget-object v0, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 1015
    throw p1

    .line 1014
    :catch_0
    iget-object p1, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    :goto_3
    return v3
.end method

.method public includeInGroup(JJ)J
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "\u0414\u043e\u0431\u0430\u0432\u043b\u044f\u0435\u043c \u0417\u0430\u043a\u043b\u0430\u0434\u043a\u0443 \u0432 \u0413\u0440\u0443\u043f\u043f\u0443(\u0422\u044d\u0433)"

    .line 318
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 320
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 323
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const-string p2, "bookmark_id"

    invoke-virtual {v0, p2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 324
    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const-string p2, "tag_id"

    invoke-virtual {v0, p2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 326
    iget-object p1, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string p2, "bookmark_tag"

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3, v0}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide p1

    return-wide p1
.end method

.method public includeInNO_Group(J)V
    .locals 6

    const-string v0, "NO_TAG"

    .line 493
    invoke-virtual {p0, v0}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->get_Group_ID_by_name(Ljava/lang/String;)I

    move-result v1

    int-to-long v1, v1

    const-wide/16 v3, -0x1

    cmp-long v5, v1, v3

    if-nez v5, :cond_0

    .line 496
    invoke-virtual {p0, v0}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addTag(Ljava/lang/String;)J

    move-result-wide v1

    .line 500
    :cond_0
    invoke-virtual {p0, p1, p2, v1, v2}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->includeInGroup(JJ)J

    return-void
.end method

.method public modifBookmarks_withoutTags()V
    .locals 3

    .line 677
    invoke-virtual {p0}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->getBookmarks_withoutTags()Ljava/util/List;

    move-result-object v0

    .line 679
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/bookmarks/BookmarkObj;

    .line 680
    iget v1, v1, Ling/galgaev/quran/bookmarks/BookmarkObj;->id:I

    int-to-long v1, v1

    invoke-virtual {p0, v1, v2}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->includeInNO_Group(J)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public removeBookmark(I)Z
    .locals 4

    .line 310
    iget-object v0, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "bookmark_id = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const-string v3, "bookmark_tag"

    invoke-virtual {v0, v3, v1, v2}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 312
    iget-object v0, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "_ID = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "bookmarks"

    invoke-virtual {v0, v1, p1, v2}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public removeOneBookmark_FromAllGroups(I)Z
    .locals 8

    const-string v0, "myLogs"

    const-string v1, "\u0423\u0431\u0438\u0440\u0430\u0435\u043c \u0417\u0430\u043a\u043b\u0430\u0434\u043a\u0443 \u0438\u0437 \u0432\u0441\u0435\u0445 \u0413\u0440\u0443\u043f\u043f(\u0422\u044d\u0433)"

    .line 393
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 395
    invoke-virtual {p0, p1}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->getOneBookmarkTags(I)Ljava/util/List;

    move-result-object v0

    .line 396
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/String;

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v1, :cond_0

    .line 401
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 402
    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v2

    .line 404
    iget-object v5, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v6, "bookmark_tag"

    const-string v7, "tag_id = ?"

    invoke-virtual {v5, v6, v7, v3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 407
    :cond_0
    invoke-virtual {p0, p1}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->removeBookmark(I)Z

    move-result p1

    return p1
.end method

.method public removeOneBookmark_fromOneGroup(II)I
    .locals 6

    .line 332
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0423\u0431\u0438\u0440\u0430\u0435\u043c \u043e\u0434\u043d\u0443 \u0417\u0430\u043a\u043b\u0430\u0434\u043a\u0443 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u0438\u0437 \u043e\u043f\u0440\u0435\u0434\u0435\u043b\u0435\u043d\u043d\u043e\u0439 \u0413\u0440\u0443\u043f\u043f\u044b(\u0422\u044d\u0433) "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    .line 336
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v0, v3

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    const/4 v2, 0x1

    aput-object p2, v0, v2

    .line 340
    invoke-virtual {p0, p1}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->getOneBookmarkTags(I)Ljava/util/List;

    move-result-object p2

    .line 342
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u0412 \u0441\u043a\u043e\u043b\u044c\u043a\u0438\u0445 \u0433\u0440\u0443\u043f\u043f\u0430\u0445 \u044d\u0442\u0430 \u0437\u0430\u043a\u043b\u0430\u0434\u043a\u0430  "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 346
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-gt p2, v2, :cond_0

    .line 347
    iget-object p2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "_ID = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    const-string v2, "bookmarks"

    invoke-virtual {p2, v2, p1, v1}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 348
    iget-object p1, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->ctx:Landroid/content/Context;

    const-string p2, "\u0410\u044f\u0442 \u0443\u0434\u0430\u043b\u0435\u043d \u0438\u0437 \u0432\u0441\u0435\u0445 \u0417\u0430\u043a\u043b\u0430\u0434\u043e\u043a"

    invoke-static {p1, p2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    const/4 v3, -0x1

    .line 352
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string p2, "bookmark_tag"

    const-string v1, "bookmark_id = ? AND tag_id = ?"

    invoke-virtual {p1, p2, v1, v0}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    return v3
.end method

.method public removeOneTag_andAllChilds(Ling/galgaev/quran/objects/Stars_Group;)V
    .locals 8

    const-string v0, "myLogs"

    const-string v1, "\u0423\u0431\u0438\u0440\u0430\u0435\u043c \u043e\u0434\u043d\u0443 \u0413\u0440\u0443\u043f\u043f\u0443 \u0438 \u0432\u0441\u0435 \u0437\u0430\u043a\u043b\u0430\u0434\u043a\u0438"

    .line 362
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/String;

    .line 365
    invoke-virtual {p1}, Ling/galgaev/quran/objects/Stars_Group;->getId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 368
    iget-object v3, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v5, "tags"

    const-string v6, "_ID = ? "

    invoke-virtual {v3, v5, v6, v2}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 371
    invoke-virtual {p1}, Ling/galgaev/quran/objects/Stars_Group;->getSpisokChildov()Ljava/util/List;

    move-result-object p1

    .line 372
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v4, v3, :cond_1

    .line 374
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ling/galgaev/quran/objects/Stars_Child;

    invoke-virtual {v3}, Ling/galgaev/quran/objects/Stars_Child;->getId()I

    move-result v3

    .line 377
    invoke-virtual {p0, v3}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->getOneBookmarkTags(I)Ljava/util/List;

    move-result-object v5

    .line 378
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u0412 \u0441\u043a\u043e\u043b\u044c\u043a\u0438\u0445 \u0433\u0440\u0443\u043f\u043f\u0430\u0445 \u044d\u0442\u0430 \u0437\u0430\u043a\u043b\u0430\u0434\u043a\u0430 - "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 382
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ne v5, v1, :cond_0

    .line 383
    iget-object v5, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "_ID= "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v6, 0x0

    const-string v7, "bookmarks"

    invoke-virtual {v5, v7, v3, v6}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 388
    :cond_1
    iget-object p1, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v0, "bookmark_tag"

    const-string v1, "tag_id = ? "

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    return-void
.end method

.method public tagBookmarks([JLjava/util/Set;Z)Z
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([J",
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;Z)Z"
        }
    .end annotation

    .line 941
    iget-object v0, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    const/4 v0, 0x0

    const-string v1, "bookmark_tag"

    const/4 v2, 0x0

    if-eqz p3, :cond_0

    .line 946
    :try_start_0
    array-length p3, p1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, p3, :cond_0

    aget-wide v4, p1, v3

    .line 947
    iget-object v6, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "bookmark_id="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v1, v4, v0}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 952
    :cond_0
    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Long;

    .line 953
    array-length v3, p1

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v3, :cond_1

    aget-wide v5, p1, v4

    .line 954
    new-instance v7, Landroid/content/ContentValues;

    invoke-direct {v7}, Landroid/content/ContentValues;-><init>()V

    const-string v8, "bookmark_id"

    .line 955
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v7, v8, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string v5, "tag_id"

    .line 956
    invoke-virtual {v7, v5, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 957
    iget-object v5, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v5, v1, v0, v7}, Landroid/database/sqlite/SQLiteDatabase;->replace(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 960
    :cond_2
    iget-object p1, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 966
    iget-object p1, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception p1

    iget-object p2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {p2}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 967
    throw p1

    .line 966
    :catch_0
    iget-object p1, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    return v2
.end method

.method public updateTag(ILjava/lang/String;)Z
    .locals 3

    .line 924
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 925
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "_ID"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v1, "name"

    .line 926
    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 927
    iget-object p2, p0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "_ID="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "tags"

    const/4 v2, 0x0

    invoke-virtual {p2, v1, v0, p1, v2}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    const/4 p2, 0x1

    if-ne p2, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    return p2
.end method
