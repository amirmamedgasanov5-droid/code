.class Ling/galgaev/quran/bookmarks/DB_GBookmarks$DBHelper;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "DB_GBookmarks.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/bookmarks/DB_GBookmarks;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DBHelper"
.end annotation


# instance fields
.field Comment:Ljava/lang/String;

.field final synthetic this$0:Ling/galgaev/quran/bookmarks/DB_GBookmarks;


# direct methods
.method public constructor <init>(Ling/galgaev/quran/bookmarks/DB_GBookmarks;Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V
    .locals 0

    .line 141
    iput-object p1, p0, Ling/galgaev/quran/bookmarks/DB_GBookmarks$DBHelper;->this$0:Ling/galgaev/quran/bookmarks/DB_GBookmarks;

    .line 142
    invoke-direct {p0, p2, p3, p4, p5}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    return-void
.end method

.method private copyOldBookmarks(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 6

    .line 173
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 174
    iget-object v1, p0, Ling/galgaev/quran/bookmarks/DB_GBookmarks$DBHelper;->this$0:Ling/galgaev/quran/bookmarks/DB_GBookmarks;

    invoke-static {v1}, Ling/galgaev/quran/bookmarks/DB_GBookmarks;->access$000(Ling/galgaev/quran/bookmarks/DB_GBookmarks;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const/4 v2, 0x0

    const-string v3, "Stars_size"

    .line 178
    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    :goto_0
    if-ge v2, v3, :cond_0

    .line 181
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Star_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 185
    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 186
    invoke-virtual {p0, p1, v1}, Ling/galgaev/quran/bookmarks/DB_GBookmarks$DBHelper;->str_suraNum_z_ayaIndex_COMMENT(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    return-void
.end method


# virtual methods
.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 2

    const-string v0, " create table if not exists bookmarks (_ID integer primary key autoincrement, sura integer, ayah integer, note text, comment text, added_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP);"

    .line 151
    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    const-string v0, " create table if not exists tags (_ID integer primary key, name TEXT NOT NULL, added_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP);"

    .line 152
    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    const-string v0, " create table if not exists bookmark_tag (_ID integer primary key, bookmark_id INTEGER NOT NULL, tag_id INTEGER NOT NULL, added_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP);"

    .line 153
    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    const-string v0, "create unique index if not exists bookmark_tag_index on bookmark_tag(bookmark_id,tag_id);"

    .line 154
    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 155
    iget-object v0, p0, Ling/galgaev/quran/bookmarks/DB_GBookmarks$DBHelper;->this$0:Ling/galgaev/quran/bookmarks/DB_GBookmarks;

    const-string v1, " \u041d\u0430\u0436\u043c\u0438\u0442\u0435 \u0438 \u0414\u0435\u0440\u0436\u0438\u0442\u0435"

    invoke-virtual {v0, p1, v1}, Ling/galgaev/quran/bookmarks/DB_GBookmarks;->addFirstTag(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)J

    const-string v0, "myLogs"

    const-string v1, "\u0411\u0430\u0437\u0430 \u0421\u041e\u0417\u0414\u0410\u041d\u0418\u0415"

    .line 158
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 160
    invoke-direct {p0, p1}, Ling/galgaev/quran/bookmarks/DB_GBookmarks$DBHelper;->copyOldBookmarks(Landroid/database/sqlite/SQLiteDatabase;)V

    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 0

    const-string p1, "myLogs"

    const-string p2, "\u0411\u0430\u0437\u0430 \u041e\u0411\u041d\u041e\u0412\u041b\u0415\u041d\u0418\u0415"

    .line 167
    invoke-static {p1, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public str_suraNum_z_ayaIndex(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)V
    .locals 3

    const-string v0, ","

    .line 217
    invoke-virtual {p2, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    .line 220
    invoke-virtual {p2, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    add-int/lit8 v0, v0, 0x1

    .line 221
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {p2, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    add-int/lit8 p2, p2, 0x1

    .line 223
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 224
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "sura"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 225
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string v1, "ayah"

    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 226
    iget-object p2, p0, Ling/galgaev/quran/bookmarks/DB_GBookmarks$DBHelper;->Comment:Ljava/lang/String;

    const-string v1, "comment"

    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p2, "bookmarks"

    const/4 v1, 0x0

    .line 228
    invoke-virtual {p1, p2, v1, v0}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    return-void
.end method

.method public str_suraNum_z_ayaIndex_COMMENT(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)V
    .locals 3

    const-string v0, ""

    .line 196
    iput-object v0, p0, Ling/galgaev/quran/bookmarks/DB_GBookmarks$DBHelper;->Comment:Ljava/lang/String;

    const-string v0, "&"

    .line 198
    invoke-virtual {p2, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    add-int/lit8 v1, v0, 0x1

    .line 202
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {p2, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/bookmarks/DB_GBookmarks$DBHelper;->Comment:Ljava/lang/String;

    const/4 v1, 0x0

    .line 205
    invoke-virtual {p2, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/bookmarks/DB_GBookmarks$DBHelper;->str_suraNum_z_ayaIndex(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)V

    goto :goto_0

    .line 209
    :cond_0
    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/bookmarks/DB_GBookmarks$DBHelper;->str_suraNum_z_ayaIndex(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
