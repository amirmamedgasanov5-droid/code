.class public Ling/galgaev/quran/database/DB_RectForWarshMushaf;
.super Ljava/lang/Object;
.source "DB_RectForWarshMushaf.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/database/DB_RectForWarshMushaf$DBHelper;
    }
.end annotation


# static fields
.field public static final COLUMN_AYA:Ljava/lang/String; = "aya"

.field public static final COLUMN_BOTTOM:Ljava/lang/String; = "bottom"

.field public static final COLUMN_LEFT:Ljava/lang/String; = "left"

.field public static final COLUMN_PAGE:Ljava/lang/String; = "page"

.field public static final COLUMN_RIGHT:Ljava/lang/String; = "right"

.field public static final COLUMN_SURA:Ljava/lang/String; = "sura"

.field public static final COLUMN_TOP:Ljava/lang/String; = "top"

.field private static final DB_NAME:Ljava/lang/String; = "rectMushaf6.db"

.field private static final DB_PATH:Ljava/lang/String; = "/data/data/ing.galgaev.quran/databases/"

.field private static final DB_TABLE:Ljava/lang/String; = "rect"

.field private static final DB_VERSION:I = 0x1


# instance fields
.field private final db_fileCop:Ling/galgaev/quran/database/DB_FileHelper;

.field private db_path:Ljava/lang/String;

.field private db_path_and_base:Ljava/lang/String;

.field private mCtx:Landroid/content/Context;

.field private mDB:Landroid/database/sqlite/SQLiteDatabase;

.field private mDBHelper:Ling/galgaev/quran/database/DB_RectForWarshMushaf$DBHelper;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->mCtx:Landroid/content/Context;

    .line 42
    new-instance v0, Ling/galgaev/quran/database/DB_FileHelper;

    invoke-direct {v0, p1}, Ling/galgaev/quran/database/DB_FileHelper;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->db_fileCop:Ling/galgaev/quran/database/DB_FileHelper;

    const-string v0, "rectMushaf6.db"

    .line 44
    invoke-virtual {p1, v0}, Landroid/content/Context;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->db_path_and_base:Ljava/lang/String;

    .line 45
    iget-object p1, p0, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->db_path_and_base:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->db_path:Ljava/lang/String;

    .line 46
    invoke-virtual {p0}, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->checkAndOpen()V

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/database/DB_RectForWarshMushaf;)Landroid/database/sqlite/SQLiteDatabase;
    .locals 0

    .line 15
    iget-object p0, p0, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    return-object p0
.end method

.method private open()V
    .locals 8

    .line 65
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0411\u0430\u0437\u0430 \u0430\u0434\u0440\u0435\u0441 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->db_path_and_base:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 66
    new-instance v0, Ling/galgaev/quran/database/DB_RectForWarshMushaf$DBHelper;

    iget-object v4, p0, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->mCtx:Landroid/content/Context;

    iget-object v5, p0, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->db_path_and_base:Ljava/lang/String;

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v2, v0

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Ling/galgaev/quran/database/DB_RectForWarshMushaf$DBHelper;-><init>(Ling/galgaev/quran/database/DB_RectForWarshMushaf;Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    iput-object v0, p0, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->mDBHelper:Ling/galgaev/quran/database/DB_RectForWarshMushaf$DBHelper;

    .line 67
    iget-object v0, p0, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->mDBHelper:Ling/galgaev/quran/database/DB_RectForWarshMushaf$DBHelper;

    invoke-virtual {v0}, Ling/galgaev/quran/database/DB_RectForWarshMushaf$DBHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    return-void
.end method

.method private test()V
    .locals 7

    .line 54
    new-instance v6, Ling/galgaev/quran/database/DB_RectForWarshMushaf$DBHelper;

    iget-object v2, p0, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->mCtx:Landroid/content/Context;

    const-string v3, "rectMushaf6.db"

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object v0, v6

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Ling/galgaev/quran/database/DB_RectForWarshMushaf$DBHelper;-><init>(Ling/galgaev/quran/database/DB_RectForWarshMushaf;Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    iput-object v6, p0, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->mDBHelper:Ling/galgaev/quran/database/DB_RectForWarshMushaf$DBHelper;

    .line 55
    iget-object v0, p0, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->mDBHelper:Ling/galgaev/quran/database/DB_RectForWarshMushaf$DBHelper;

    invoke-virtual {v0}, Ling/galgaev/quran/database/DB_RectForWarshMushaf$DBHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    .line 56
    iget-object v0, p0, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->getPath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->db_path_and_base:Ljava/lang/String;

    .line 57
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0411\u0430\u0437\u0430 \u0430\u0434\u0440\u0435\u0441 constructure "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->db_path_and_base:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    iget-object v0, p0, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    return-void
.end method


# virtual methods
.method public checkAndOpen()V
    .locals 8

    .line 131
    iget-object v0, p0, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->db_fileCop:Ling/galgaev/quran/database/DB_FileHelper;

    iget-object v1, p0, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->db_path_and_base:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ling/galgaev/quran/database/DB_FileHelper;->checkDataBase(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "myLogs"

    if-eqz v0, :cond_0

    .line 134
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0411\u0410\u0417\u0410 \u0421\u0423\u0429\u0415\u0421\u0422\u0412\u0423\u0415\u0422 - "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->db_path_and_base:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 135
    invoke-direct {p0}, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->open()V

    goto :goto_0

    .line 137
    :cond_0
    new-instance v0, Ling/galgaev/quran/database/DB_RectForWarshMushaf$DBHelper;

    iget-object v4, p0, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->mCtx:Landroid/content/Context;

    iget-object v5, p0, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->db_path_and_base:Ljava/lang/String;

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v2, v0

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Ling/galgaev/quran/database/DB_RectForWarshMushaf$DBHelper;-><init>(Ling/galgaev/quran/database/DB_RectForWarshMushaf;Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    iput-object v0, p0, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->mDBHelper:Ling/galgaev/quran/database/DB_RectForWarshMushaf$DBHelper;

    .line 142
    iget-object v0, p0, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->mDBHelper:Ling/galgaev/quran/database/DB_RectForWarshMushaf$DBHelper;

    invoke-virtual {v0}, Ling/galgaev/quran/database/DB_RectForWarshMushaf$DBHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    .line 145
    :try_start_0
    iget-object v0, p0, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 146
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041a\u041e\u041f\u0418\u0420\u0423\u042e \u0411\u0410\u0417\u0423 - "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->db_path_and_base:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 147
    iget-object v0, p0, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->db_fileCop:Ling/galgaev/quran/database/DB_FileHelper;

    const-string v1, "rectMushaf6.db"

    iget-object v2, p0, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->db_path:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Ling/galgaev/quran/database/DB_FileHelper;->copyDataBase(Ljava/lang/String;Ljava/lang/String;Ling/galgaev/quran/intrface/UnzipSteps;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    .line 149
    :catch_0
    new-instance v0, Ljava/lang/Error;

    const-string v1, "Error copying database"

    invoke-direct {v0, v1}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public close()V
    .locals 1

    .line 72
    iget-object v0, p0, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->mDBHelper:Ling/galgaev/quran/database/DB_RectForWarshMushaf$DBHelper;

    if-eqz v0, :cond_0

    .line 73
    invoke-virtual {v0}, Ling/galgaev/quran/database/DB_RectForWarshMushaf$DBHelper;->close()V

    :cond_0
    return-void
.end method

.method public getAllData()Landroid/database/Cursor;
    .locals 8

    .line 78
    iget-object v0, p0, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const-string v1, "rect"

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public getAllRectForPage(I)Landroid/database/Cursor;
    .locals 8

    .line 83
    :try_start_0
    iget-object v0, p0, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const-string v1, "rect"

    const/4 v2, 0x7

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "page"

    aput-object v4, v2, v3

    const/4 v3, 0x1

    const-string v4, "sura"

    aput-object v4, v2, v3

    const/4 v3, 0x2

    const-string v4, "aya"

    aput-object v4, v2, v3

    const/4 v3, 0x3

    const-string v4, "left"

    aput-object v4, v2, v3

    const/4 v3, 0x4

    const-string v4, "top"

    aput-object v4, v2, v3

    const/4 v3, 0x5

    const-string v4, "right"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "bottom"

    aput-object v4, v2, v3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "page ="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getRectForAyah(III)Landroid/database/Cursor;
    .locals 9

    const/4 v0, 0x5

    new-array v3, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v1, "rowid"

    aput-object v1, v3, v0

    const/4 v0, 0x1

    const-string v1, "left"

    aput-object v1, v3, v0

    const/4 v0, 0x2

    const-string v1, "top"

    aput-object v1, v3, v0

    const/4 v0, 0x3

    const-string v1, "right"

    aput-object v1, v3, v0

    const/4 v0, 0x4

    const-string v1, "bottom"

    aput-object v1, v3, v0

    .line 115
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "page = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " AND sura = "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " AND aya = "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 118
    :try_start_0
    iget-object v1, p0, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const-string v2, "rect"

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v1 .. v8}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public updateRect(Landroid/graphics/RectF;I)V
    .locals 3

    .line 94
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 95
    iget v1, p1, Landroid/graphics/RectF;->left:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "left"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 96
    iget v1, p1, Landroid/graphics/RectF;->top:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "top"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 97
    iget v1, p1, Landroid/graphics/RectF;->right:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "right"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 98
    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    const-string v1, "bottom"

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 99
    iget-object p1, p0, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "rowid = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v1, "rect"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v0, p2, v2}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    return-void
.end method
