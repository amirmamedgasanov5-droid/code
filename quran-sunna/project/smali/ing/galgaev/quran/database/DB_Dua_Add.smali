.class public Ling/galgaev/quran/database/DB_Dua_Add;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "DB_Dua_Add.java"


# static fields
.field public static final DATABASE_NAME:Ljava/lang/String; = "user_dua"

.field public static final DATABASE_VERSION:I = 0x1

.field public static final DUA_COL_ARABIC:Ljava/lang/String; = "arabic"

.field public static final DUA_COL_COLOR:Ljava/lang/String; = "color"

.field public static final DUA_COL_COMMENT:Ljava/lang/String; = "comment"

.field public static final DUA_COL_DATE:Ljava/lang/String; = "date"

.field public static final DUA_COL_PERVOD:Ljava/lang/String; = "translit"

.field public static final DUA_COL_STATUS:Ljava/lang/String; = "dua_status"

.field public static final DUA_COL_TITLE:Ljava/lang/String; = "title"

.field public static final DUA_COL_TRANSLITERATION:Ljava/lang/String; = "transliteration"

.field public static final DUA_TABLE:Ljava/lang/String; = "dua_table"

.field public static final DUA_TIME_STAMP_COLUMN:Ljava/lang/String; = "dua_time_stamp"

.field public static final SELECTION_LIKE_TITLE:Ljava/lang/String; = "title LIKE ?"

.field public static final SELECTION_STATUS:Ljava/lang/String; = "dua_status = ?"

.field public static final SELECTION_TIME_STAMP:Ljava/lang/String; = "dua_time_stamp = ?"

.field private static final TASKS_TABLE_CREATE_SCRIPT:Ljava/lang/String; = "CREATE TABLE dua_table (_id INTEGER PRIMARY KEY AUTOINCREMENT, title TEXT NOT NULL, translit TEXT NOT NULL, arabic TEXT NOT NULL, transliteration TEXT NOT NULL, comment TEXT NOT NULL, date LONG, color INTEGER, dua_status INTEGER, dua_time_stamp LONG);"


# instance fields
.field private queryManager:Ling/galgaev/quran/database/DB_DuaAdd_QueryManager;

.field private updateManager:Ling/galgaev/quran/database/DB_DuaAdd_UpdateManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    const-string v0, "user_dua"

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 57
    invoke-direct {p0, p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    .line 58
    new-instance p1, Ling/galgaev/quran/database/DB_DuaAdd_QueryManager;

    invoke-virtual {p0}, Ling/galgaev/quran/database/DB_Dua_Add;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    invoke-direct {p1, v0}, Ling/galgaev/quran/database/DB_DuaAdd_QueryManager;-><init>(Landroid/database/sqlite/SQLiteDatabase;)V

    iput-object p1, p0, Ling/galgaev/quran/database/DB_Dua_Add;->queryManager:Ling/galgaev/quran/database/DB_DuaAdd_QueryManager;

    .line 59
    new-instance p1, Ling/galgaev/quran/database/DB_DuaAdd_UpdateManager;

    invoke-virtual {p0}, Ling/galgaev/quran/database/DB_Dua_Add;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    invoke-direct {p1, v0}, Ling/galgaev/quran/database/DB_DuaAdd_UpdateManager;-><init>(Landroid/database/sqlite/SQLiteDatabase;)V

    iput-object p1, p0, Ling/galgaev/quran/database/DB_Dua_Add;->updateManager:Ling/galgaev/quran/database/DB_DuaAdd_UpdateManager;

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 1

    const-string v0, "CREATE TABLE dua_table (_id INTEGER PRIMARY KEY AUTOINCREMENT, title TEXT NOT NULL, translit TEXT NOT NULL, arabic TEXT NOT NULL, transliteration TEXT NOT NULL, comment TEXT NOT NULL, date LONG, color INTEGER, dua_status INTEGER, dua_time_stamp LONG);"

    .line 64
    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 0

    const-string p2, "DROP TABLE dua_table"

    .line 69
    invoke-virtual {p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 70
    invoke-virtual {p0, p1}, Ling/galgaev/quran/database/DB_Dua_Add;->onCreate(Landroid/database/sqlite/SQLiteDatabase;)V

    return-void
.end method

.method public query()Ling/galgaev/quran/database/DB_DuaAdd_QueryManager;
    .locals 1

    .line 97
    iget-object v0, p0, Ling/galgaev/quran/database/DB_Dua_Add;->queryManager:Ling/galgaev/quran/database/DB_DuaAdd_QueryManager;

    return-object v0
.end method

.method public removeDua(J)V
    .locals 2

    .line 106
    invoke-virtual {p0}, Ling/galgaev/quran/database/DB_Dua_Add;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    aput-object p1, v1, p2

    const-string p1, "dua_table"

    const-string p2, "dua_time_stamp = ?"

    invoke-virtual {v0, p1, p2, v1}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    return-void
.end method

.method public saveDua(Ling/galgaev/quran/objects/ModelDua;)V
    .locals 5

    .line 75
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 77
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getTitle()Ljava/lang/String;

    move-result-object v1

    const-string v2, "title"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getArabic()Ljava/lang/String;

    move-result-object v1

    const-string v2, "arabic"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 79
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getPerevod()Ljava/lang/String;

    move-result-object v1

    const-string v2, "translit"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getTransliteration()Ljava/lang/String;

    move-result-object v1

    const-string v2, "transliteration"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getComment()Ljava/lang/String;

    move-result-object v1

    const-string v2, "comment"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getDate()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "date"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 85
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getPriority()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "color"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 86
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getStatus()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "dua_status"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 88
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getTimeStamp()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "dua_time_stamp"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 90
    sget-object v1, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " - TimeStamp()"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getTimeStamp()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    invoke-virtual {p0}, Ling/galgaev/quran/database/DB_Dua_Add;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p1

    const-string v1, "dua_table"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2, v0}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v0

    .line 93
    sget-object p1, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " - \u041d\u043e\u0432\u043e\u0435 \u0414\u0423\u0410"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public update()Ling/galgaev/quran/database/DB_DuaAdd_UpdateManager;
    .locals 1

    .line 101
    iget-object v0, p0, Ling/galgaev/quran/database/DB_Dua_Add;->updateManager:Ling/galgaev/quran/database/DB_DuaAdd_UpdateManager;

    return-object v0
.end method
