.class public Ling/galgaev/quran/bookmarks/DB_GBookmarks;
.super Ljava/lang/Object;
.source "DB_GBookmarks.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/bookmarks/DB_GBookmarks$DBHelper;,
        Ling/galgaev/quran/bookmarks/DB_GBookmarks$BookmarkTagTable;,
        Ling/galgaev/quran/bookmarks/DB_GBookmarks$TagsTable;,
        Ling/galgaev/quran/bookmarks/DB_GBookmarks$BookmarksTable;
    }
.end annotation


# static fields
.field private static final BOOKMARK_TAGS_INDEX:Ljava/lang/String; = "create unique index if not exists bookmark_tag_index on bookmark_tag(bookmark_id,tag_id);"

.field private static final CREATE_BOOKMARKS_TABLE:Ljava/lang/String; = " create table if not exists bookmarks (_ID integer primary key autoincrement, sura integer, ayah integer, note text, comment text, added_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP);"

.field private static final CREATE_BOOKMARK_TAG_TABLE:Ljava/lang/String; = " create table if not exists bookmark_tag (_ID integer primary key, bookmark_id INTEGER NOT NULL, tag_id INTEGER NOT NULL, added_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP);"

.field private static final CREATE_TAGS_TABLE:Ljava/lang/String; = " create table if not exists tags (_ID integer primary key, name TEXT NOT NULL, added_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP);"

.field public static final DB_NAME:Ljava/lang/String; = "GBookmarks.vai"

.field private static final DB_VERSION:I = 0x1

.field public static final LOG_TAG:Ljava/lang/String; = "myLogs"

.field public static final QUERY_BOOKMARKS:Ljava/lang/String; = "SELECT bookmarks._ID, bookmarks.sura, bookmarks.ayah,strftime(\'%s\', bookmarks.added_date), bookmark_tag.tag_id FROM bookmarks LEFT JOIN bookmark_tag ON bookmarks._ID = bookmark_tag.bookmark_id"

.field private static sInstance:Ling/galgaev/quran/bookmarks/DB_GBookmarks;


# instance fields
.field private final mCtx:Landroid/content/Context;

.field private mDB:Landroid/database/sqlite/SQLiteDatabase;

.field public mDBHelper:Ling/galgaev/quran/bookmarks/DB_GBookmarks$DBHelper;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 116
    iput-object p1, p0, Ling/galgaev/quran/bookmarks/DB_GBookmarks;->mCtx:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/bookmarks/DB_GBookmarks;)Landroid/content/Context;
    .locals 0

    .line 15
    iget-object p0, p0, Ling/galgaev/quran/bookmarks/DB_GBookmarks;->mCtx:Landroid/content/Context;

    return-object p0
.end method

.method public static getInstance(Landroid/content/Context;)Ling/galgaev/quran/bookmarks/DB_GBookmarks;
    .locals 1

    .line 27
    sget-object v0, Ling/galgaev/quran/bookmarks/DB_GBookmarks;->sInstance:Ling/galgaev/quran/bookmarks/DB_GBookmarks;

    if-nez v0, :cond_0

    .line 29
    new-instance v0, Ling/galgaev/quran/bookmarks/DB_GBookmarks;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v0, p0}, Ling/galgaev/quran/bookmarks/DB_GBookmarks;-><init>(Landroid/content/Context;)V

    sput-object v0, Ling/galgaev/quran/bookmarks/DB_GBookmarks;->sInstance:Ling/galgaev/quran/bookmarks/DB_GBookmarks;

    .line 31
    :cond_0
    sget-object p0, Ling/galgaev/quran/bookmarks/DB_GBookmarks;->sInstance:Ling/galgaev/quran/bookmarks/DB_GBookmarks;

    return-object p0
.end method


# virtual methods
.method public addFirstTag(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)J
    .locals 2

    .line 133
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const-string v1, "name"

    .line 134
    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p2, "tags"

    const/4 v1, 0x0

    .line 135
    invoke-virtual {p1, p2, v1, v0}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide p1

    return-wide p1
.end method

.method public close()V
    .locals 1

    .line 127
    iget-object v0, p0, Ling/galgaev/quran/bookmarks/DB_GBookmarks;->mDBHelper:Ling/galgaev/quran/bookmarks/DB_GBookmarks$DBHelper;

    if-eqz v0, :cond_0

    .line 128
    invoke-virtual {v0}, Ling/galgaev/quran/bookmarks/DB_GBookmarks$DBHelper;->close()V

    :cond_0
    return-void
.end method

.method public getWrite()Landroid/database/sqlite/SQLiteDatabase;
    .locals 8

    const-string v0, "myLogs"

    const-string v1, "\u0411\u0430\u0437\u0430 \u0430\u0434\u0440\u0435\u0441 GBookmarks.vai"

    .line 120
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    new-instance v0, Ling/galgaev/quran/bookmarks/DB_GBookmarks$DBHelper;

    iget-object v4, p0, Ling/galgaev/quran/bookmarks/DB_GBookmarks;->mCtx:Landroid/content/Context;

    const-string v5, "GBookmarks.vai"

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v2, v0

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Ling/galgaev/quran/bookmarks/DB_GBookmarks$DBHelper;-><init>(Ling/galgaev/quran/bookmarks/DB_GBookmarks;Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    iput-object v0, p0, Ling/galgaev/quran/bookmarks/DB_GBookmarks;->mDBHelper:Ling/galgaev/quran/bookmarks/DB_GBookmarks$DBHelper;

    .line 122
    iget-object v0, p0, Ling/galgaev/quran/bookmarks/DB_GBookmarks;->mDBHelper:Ling/galgaev/quran/bookmarks/DB_GBookmarks$DBHelper;

    invoke-virtual {v0}, Ling/galgaev/quran/bookmarks/DB_GBookmarks$DBHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    return-object v0
.end method
