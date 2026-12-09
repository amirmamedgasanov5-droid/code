.class public Ling/galgaev/quran/bookmarks/DB_DuaAndNotes;
.super Ljava/lang/Object;
.source "DB_DuaAndNotes.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/bookmarks/DB_DuaAndNotes$DBHelper;,
        Ling/galgaev/quran/bookmarks/DB_DuaAndNotes$BookmarkTagTable;,
        Ling/galgaev/quran/bookmarks/DB_DuaAndNotes$TagsTable;,
        Ling/galgaev/quran/bookmarks/DB_DuaAndNotes$BookmarksTable;
    }
.end annotation


# static fields
.field private static final BOOKMARK_TAGS_INDEX:Ljava/lang/String; = "create unique index if not exists bookmark_tag_index on bookmark_tag(bookmark_id,tag_id);"

.field private static final CREATE_BOOKMARKS_TABLE:Ljava/lang/String; = " create table if not exists bookmarks (_ID integer primary key autoincrement, sura integer, ayah integer, note text, comment text, added_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP);"

.field private static final CREATE_BOOKMARK_TAG_TABLE:Ljava/lang/String; = " create table if not exists bookmark_tag (_ID integer primary key, bookmark_id INTEGER NOT NULL, tag_id INTEGER NOT NULL, added_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP);"

.field private static final CREATE_TAGS_TABLE:Ljava/lang/String; = " create table if not exists tags (_ID integer primary key, name TEXT NOT NULL, added_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP);"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
