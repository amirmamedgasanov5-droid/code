.class public Ling/galgaev/quran/database/DB_Local_Timings;
.super Ljava/lang/Object;
.source "DB_Local_Timings.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/database/DB_Local_Timings$DBHelper;
    }
.end annotation


# static fields
.field static final CHTECI_WORDS_DB:[Ljava/lang/String;

.field public static final COLUMN_AYA:Ljava/lang/String; = "aya"

.field public static final COLUMN_AYA_AND:Ljava/lang/String; = " AND aya = "

.field public static final COLUMN_ENG:Ljava/lang/String; = "angler"

.field public static final COLUMN_ID:Ljava/lang/String; = "_id"

.field public static final COLUMN_KALAMA:Ljava/lang/String; = "kalyama"

.field public static final COLUMN_KALAMA_AND:Ljava/lang/String; = " AND kalyama = "

.field public static final COLUMN_OAZ:Ljava/lang/String; = "dosha"

.field public static final COLUMN_OVLA:Ljava/lang/String; = "ovla"

.field public static final COLUMN_RU:Ljava/lang/String; = "g1askhe"

.field public static final COLUMN_SURA:Ljava/lang/String; = "sura"

.field public static final COLUMN_SURA_RAVNO:Ljava/lang/String; = "sura = "

.field public static final COLUMN_TIME:Ljava/lang/String; = "val"

.field public static final DB_NAME:Ljava/lang/String; = "dosh.ha"

.field public static final DB_TABLE:Ljava/lang/String; = "kalyama"

.field public static final DB_TABLE_DOSH_OAZ:Ljava/lang/String; = "doshoz"

.field public static final DB_TABLE_DOSH_OVLA:Ljava/lang/String; = "doshovla"

.field public static final DB_TABLE_ENG:Ljava/lang/String; = "doshang"

.field public static final DB_TABLE_RU:Ljava/lang/String; = "doshgaski"

.field private static final DB_VERSION:I = 0x2

.field public static final TAG_ID:Ljava/lang/String; = "tag_id"

.field static final UNDERSCORE:Ljava/lang/String; = "_"

.field static chtec_time_in_db:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field columns:[Ljava/lang/String;

.field private final ctx:Landroid/content/Context;

.field private final db_fileCop:Ling/galgaev/quran/database/DB_FileHelper;

.field private final db_path:Ljava/lang/String;

.field private final db_path_and_base:Ljava/lang/String;

.field private mDB:Landroid/database/sqlite/SQLiteDatabase;

.field private mDBHelper:Ling/galgaev/quran/database/DB_Local_Timings$DBHelper;

.field selection:Ljava/lang/StringBuilder;

.field stringMapKey:Ljava/lang/StringBuilder;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/16 v0, 0x15

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "C5"

    aput-object v2, v0, v1

    const-string v2, "C6"

    const/4 v3, 0x1

    aput-object v2, v0, v3

    const/4 v3, 0x2

    aput-object v2, v0, v3

    const-string v2, "C8"

    const/4 v3, 0x3

    aput-object v2, v0, v3

    const/4 v3, 0x4

    aput-object v2, v0, v3

    const-string v2, "C3"

    const/4 v3, 0x5

    aput-object v2, v0, v3

    const/4 v3, 0x6

    aput-object v2, v0, v3

    const-string v2, "C4"

    const/4 v3, 0x7

    aput-object v2, v0, v3

    const/16 v3, 0x8

    aput-object v2, v0, v3

    const-string v2, "C7"

    const/16 v3, 0x9

    aput-object v2, v0, v3

    const/16 v3, 0xa

    aput-object v2, v0, v3

    const-string v2, "C9"

    const/16 v3, 0xb

    aput-object v2, v0, v3

    const/16 v3, 0xc

    aput-object v2, v0, v3

    const/16 v2, 0xd

    const-string v3, "C1"

    aput-object v3, v0, v2

    const-string v2, "C10"

    const/16 v3, 0xe

    aput-object v2, v0, v3

    const/16 v3, 0xf

    aput-object v2, v0, v3

    const/16 v2, 0x10

    const-string v3, "C11"

    aput-object v3, v0, v2

    const-string v2, "C2"

    const/16 v3, 0x11

    aput-object v2, v0, v3

    const/16 v3, 0x12

    aput-object v2, v0, v3

    const-string v2, "C12"

    const/16 v3, 0x13

    aput-object v2, v0, v3

    const/16 v3, 0x14

    aput-object v2, v0, v3

    .line 62
    sput-object v0, Ling/galgaev/quran/database/DB_Local_Timings;->CHTECI_WORDS_DB:[Ljava/lang/String;

    .line 63
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ling/galgaev/quran/database/DB_Local_Timings;->chtec_time_in_db:Ljava/util/Map;

    .line 66
    :goto_0
    sget-object v0, Ling/galgaev/quran/activity/AudioDlg_Activity;->CHTECI_WORDS_INDX:[I

    array-length v0, v0

    if-ge v1, v0, :cond_0

    .line 67
    sget-object v0, Ling/galgaev/quran/database/DB_Local_Timings;->chtec_time_in_db:Ljava/util/Map;

    sget-object v2, Ling/galgaev/quran/activity/AudioDlg_Activity;->CHTECI_WORDS_INDX:[I

    aget v2, v2, v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    sget-object v3, Ling/galgaev/quran/database/DB_Local_Timings;->CHTECI_WORDS_DB:[Ljava/lang/String;

    aget-object v3, v3, v1

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 367
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/database/DB_Local_Timings;->stringMapKey:Ljava/lang/StringBuilder;

    .line 556
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/database/DB_Local_Timings;->selection:Ljava/lang/StringBuilder;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "_id"

    aput-object v2, v0, v1

    .line 561
    iput-object v0, p0, Ling/galgaev/quran/database/DB_Local_Timings;->columns:[Ljava/lang/String;

    .line 78
    iput-object p1, p0, Ling/galgaev/quran/database/DB_Local_Timings;->ctx:Landroid/content/Context;

    .line 79
    new-instance v0, Ling/galgaev/quran/database/DB_FileHelper;

    invoke-direct {v0, p1}, Ling/galgaev/quran/database/DB_FileHelper;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ling/galgaev/quran/database/DB_Local_Timings;->db_fileCop:Ling/galgaev/quran/database/DB_FileHelper;

    const-string v0, "dosh.ha"

    .line 80
    invoke-virtual {p1, v0}, Landroid/content/Context;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/database/DB_Local_Timings;->db_path_and_base:Ljava/lang/String;

    .line 81
    invoke-virtual {p1, v0}, Landroid/content/Context;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/database/DB_Local_Timings;->db_path:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/database/DB_Local_Timings;)Landroid/database/sqlite/SQLiteDatabase;
    .locals 0

    .line 29
    iget-object p0, p0, Ling/galgaev/quran/database/DB_Local_Timings;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    return-object p0
.end method

.method static synthetic access$100(Ling/galgaev/quran/database/DB_Local_Timings;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 29
    invoke-direct {p0}, Ling/galgaev/quran/database/DB_Local_Timings;->copyDB_AfterUpdate()V

    return-void
.end method

.method private copyDB_AfterUpdate()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 329
    new-instance v0, Ljava/io/FileInputStream;

    iget-object v1, p0, Ling/galgaev/quran/database/DB_Local_Timings;->db_path_and_base:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 332
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/database/DB_Local_Timings;->ctx:Landroid/content/Context;

    invoke-static {v2}, Ling/galgaev/quran/common/VaiFolder;->getPath_vaiQuran(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "dosh.ha"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 335
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x400

    new-array v1, v1, [B

    .line 340
    :goto_0
    invoke-virtual {v0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_0

    const/4 v4, 0x0

    .line 341
    invoke-virtual {v2, v1, v4, v3}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    .line 345
    :cond_0
    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V

    .line 346
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    .line 347
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void
.end method


# virtual methods
.method public addDataInNewTable()V
    .locals 13

    .line 106
    invoke-virtual {p0}, Ling/galgaev/quran/database/DB_Local_Timings;->update()V

    .line 114
    iget-object v0, p0, Ling/galgaev/quran/database/DB_Local_Timings;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0335e6

    .line 117
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    const/16 v4, 0x72

    if-ge v3, v4, :cond_2

    .line 121
    aget v4, v1, v3

    const/4 v5, 0x0

    :cond_0
    if-ge v5, v4, :cond_1

    .line 126
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "S_WordsTrans"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v7, v3, 0x1

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, "_"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v8, "array"

    const-string v9, "ing.galgaev.quran"

    invoke-virtual {v0, v6, v8, v9}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    .line 127
    invoke-virtual {v0, v6}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v6

    const/4 v8, 0x4

    new-array v8, v8, [Ljava/lang/Object;

    .line 128
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v2

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/4 v10, 0x1

    aput-object v9, v8, v10

    const/4 v9, 0x2

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v8, v9

    const/4 v9, 0x3

    aget-object v10, v6, v2

    aput-object v10, v8, v9

    const-string v9, "C\u0443\u0440\u0430 %d,  \u0410\u044f\u0442 %d,  \u0421\u043b\u043e\u0432\u043e %d, \u0412\u0440\u0435\u043c\u044f %s "

    invoke-static {v9, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "myLogs"

    invoke-static {v9, v8}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v8, 0x0

    .line 130
    :goto_1
    array-length v9, v6

    if-ge v8, v9, :cond_0

    .line 134
    new-instance v9, Landroid/content/ContentValues;

    invoke-direct {v9}, Landroid/content/ContentValues;-><init>()V

    add-int/lit8 v10, v8, 0x1

    .line 135
    invoke-virtual {p0, v7, v5, v10}, Ling/galgaev/quran/database/DB_Local_Timings;->getBookmarkID(III)I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const-string v12, "tag_id"

    invoke-virtual {v9, v12, v11}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 136
    aget-object v8, v6, v8

    const-string v11, "g1askhe"

    invoke-virtual {v9, v11, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 138
    iget-object v8, p0, Ling/galgaev/quran/database/DB_Local_Timings;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const/4 v11, 0x0

    const-string v12, "doshgaski"

    invoke-virtual {v8, v12, v11, v9}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move v8, v10

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 143
    :cond_2
    invoke-virtual {p0}, Ling/galgaev/quran/database/DB_Local_Timings;->endWrite()V

    .line 173
    :try_start_0
    invoke-direct {p0}, Ling/galgaev/quran/database/DB_Local_Timings;->copyDB_AfterUpdate()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 175
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :goto_2
    return-void
.end method

.method public addRow(Ljava/lang/String;Landroid/content/ContentValues;)J
    .locals 2

    .line 353
    iget-object v0, p0, Ling/galgaev/quran/database/DB_Local_Timings;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1, p2}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide p1

    return-wide p1
.end method

.method public checkAndOpen()V
    .locals 1

    const/4 v0, 0x0

    .line 524
    invoke-virtual {p0, v0}, Ling/galgaev/quran/database/DB_Local_Timings;->checkAndOpen(Ling/galgaev/quran/intrface/UnzipSteps;)V

    return-void
.end method

.method public checkAndOpen(Ling/galgaev/quran/intrface/UnzipSteps;)V
    .locals 10

    const-string v0, "dosh.to1"

    const-string v1, "Error copying database"

    .line 532
    iget-object v2, p0, Ling/galgaev/quran/database/DB_Local_Timings;->db_fileCop:Ling/galgaev/quran/database/DB_FileHelper;

    iget-object v3, p0, Ling/galgaev/quran/database/DB_Local_Timings;->db_path_and_base:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ling/galgaev/quran/database/DB_FileHelper;->checkDataBase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 535
    invoke-virtual {p0}, Ling/galgaev/quran/database/DB_Local_Timings;->open()V

    goto :goto_0

    :cond_0
    const-string v2, "myLogs"

    const-string v3, "\u0421\u041e\u0417\u0414\u0410\u0422\u042c \u0421\u041e\u0417\u0414\u0410\u0422\u042c \u0421\u041e\u0417\u0414\u0410\u0422\u042c \u0421\u041e\u0417\u0414\u0410\u0422\u042c }{ A"

    .line 537
    invoke-static {v2, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 538
    new-instance v2, Ling/galgaev/quran/database/DB_Local_Timings$DBHelper;

    iget-object v6, p0, Ling/galgaev/quran/database/DB_Local_Timings;->ctx:Landroid/content/Context;

    iget-object v7, p0, Ling/galgaev/quran/database/DB_Local_Timings;->db_path_and_base:Ljava/lang/String;

    const/4 v8, 0x0

    const/4 v9, 0x2

    move-object v4, v2

    move-object v5, p0

    invoke-direct/range {v4 .. v9}, Ling/galgaev/quran/database/DB_Local_Timings$DBHelper;-><init>(Ling/galgaev/quran/database/DB_Local_Timings;Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    iput-object v2, p0, Ling/galgaev/quran/database/DB_Local_Timings;->mDBHelper:Ling/galgaev/quran/database/DB_Local_Timings$DBHelper;

    const/4 v2, 0x1

    .line 542
    :try_start_0
    iget-object v3, p0, Ling/galgaev/quran/database/DB_Local_Timings;->mDBHelper:Ling/galgaev/quran/database/DB_Local_Timings$DBHelper;

    invoke-virtual {v3}, Ling/galgaev/quran/database/DB_Local_Timings$DBHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v3

    iput-object v3, p0, Ling/galgaev/quran/database/DB_Local_Timings;->mDB:Landroid/database/sqlite/SQLiteDatabase;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 545
    :try_start_1
    iget-object v3, p0, Ling/galgaev/quran/database/DB_Local_Timings;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 546
    iget-object v3, p0, Ling/galgaev/quran/database/DB_Local_Timings;->db_fileCop:Ling/galgaev/quran/database/DB_FileHelper;

    iget-object v4, p0, Ling/galgaev/quran/database/DB_Local_Timings;->db_path:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v3, v0, v4, v2, p1}, Ling/galgaev/quran/database/DB_FileHelper;->copyDataBase(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ling/galgaev/quran/intrface/UnzipSteps;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception p1

    .line 548
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 549
    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1, v1}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw p1

    :catchall_0
    move-exception v3

    .line 545
    :try_start_2
    iget-object v4, p0, Ling/galgaev/quran/database/DB_Local_Timings;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v4}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 546
    iget-object v4, p0, Ling/galgaev/quran/database/DB_Local_Timings;->db_fileCop:Ling/galgaev/quran/database/DB_FileHelper;

    iget-object v5, p0, Ling/galgaev/quran/database/DB_Local_Timings;->db_path:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v4, v0, v5, v2, p1}, Ling/galgaev/quran/database/DB_FileHelper;->copyDataBase(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ling/galgaev/quran/intrface/UnzipSteps;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    .line 551
    throw v3

    :catch_1
    move-exception p1

    .line 548
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 549
    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1, v1}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public close()V
    .locals 1

    .line 358
    iget-object v0, p0, Ling/galgaev/quran/database/DB_Local_Timings;->mDBHelper:Ling/galgaev/quran/database/DB_Local_Timings$DBHelper;

    if-eqz v0, :cond_0

    .line 359
    invoke-virtual {v0}, Ling/galgaev/quran/database/DB_Local_Timings$DBHelper;->close()V

    :cond_0
    return-void
.end method

.method public endWrite()V
    .locals 1

    .line 660
    iget-object v0, p0, Ling/galgaev/quran/database/DB_Local_Timings;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V

    .line 661
    iget-object v0, p0, Ling/galgaev/quran/database/DB_Local_Timings;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    return-void
.end method

.method public getAllData()Landroid/database/Cursor;
    .locals 8

    .line 364
    iget-object v0, p0, Ling/galgaev/quran/database/DB_Local_Timings;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const-string v1, "kalyama"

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

.method public getBookmarkID(III)I
    .locals 10

    .line 564
    iget-object v0, p0, Ling/galgaev/quran/database/DB_Local_Timings;->selection:Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    const v2, 0x7fffffff

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 568
    iget-object v0, p0, Ling/galgaev/quran/database/DB_Local_Timings;->selection:Ljava/lang/StringBuilder;

    const-string v2, "sura = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " AND aya = "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " AND kalyama = "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 p1, 0x0

    .line 576
    :try_start_0
    iget-object v2, p0, Ling/galgaev/quran/database/DB_Local_Timings;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const-string v3, "kalyama"

    iget-object v4, p0, Ling/galgaev/quran/database/DB_Local_Timings;->columns:[Ljava/lang/String;

    iget-object p2, p0, Ling/galgaev/quran/database/DB_Local_Timings;->selection:Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-virtual/range {v2 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    const/4 p2, -0x1

    if-eqz p1, :cond_0

    .line 578
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p3

    if-eqz p3, :cond_0

    .line 579
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result p3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    const/4 p3, -0x1

    :goto_0
    if-eqz p1, :cond_1

    .line 581
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    :cond_1
    if-ne p3, p2, :cond_2

    .line 585
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u0437\u0430\u043f\u0440\u043e\u0441 \u043e\u0448\u0438\u0431\u043a\u0430!!! "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Ling/galgaev/quran/database/DB_Local_Timings;->selection:Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "myLogs"

    invoke-static {p2, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return p3

    :catchall_0
    move-exception p2

    if-eqz p1, :cond_3

    .line 581
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 582
    :cond_3
    throw p2
.end method

.method public getDoshSuraArray(ILjava/lang/String;Ljava/lang/String;)Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 399
    invoke-virtual {p0, p1, p2, p3}, Ling/galgaev/quran/database/DB_Local_Timings;->getOneSuraCursor(ILjava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 400
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "-!!!- Cursor  = "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "myLogs"

    invoke-static {p3, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 402
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    if-eqz p1, :cond_1

    .line 404
    invoke-interface {p1}, Landroid/database/Cursor;->getCount()I

    move-result p3

    const/4 v0, 0x1

    if-lt p3, v0, :cond_1

    .line 406
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    .line 410
    :cond_0
    iget-object p3, p0, Ling/galgaev/quran/database/DB_Local_Timings;->stringMapKey:Ljava/lang/StringBuilder;

    const v1, 0x7fffffff

    const/4 v2, 0x0

    invoke-virtual {p3, v2, v1}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 412
    iget-object p3, p0, Ling/galgaev/quran/database/DB_Local_Timings;->stringMapKey:Ljava/lang/StringBuilder;

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "_"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x2

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 413
    iget-object p3, p0, Ling/galgaev/quran/database/DB_Local_Timings;->stringMapKey:Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const/4 v1, 0x3

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, p3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 416
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result p3

    if-nez p3, :cond_0

    .line 417
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    :cond_1
    return-object p2
.end method

.method public getDoshSuraAyaArray(IILjava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 425
    invoke-virtual {p0, p1, p2, p3, p4}, Ling/galgaev/quran/database/DB_Local_Timings;->getOneSuraAyaCursor(IILjava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 426
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "-!!!- Cursor  = "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "myLogs"

    invoke-static {p3, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 428
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    if-eqz p1, :cond_1

    .line 430
    invoke-interface {p1}, Landroid/database/Cursor;->getCount()I

    move-result p4

    const/4 v0, 0x1

    if-lt p4, v0, :cond_1

    .line 432
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    .line 433
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "_"

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v0, 0x2

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u0432\u0440\u0435\u043c\u044f = "

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v0, 0x3

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p3, p4}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 436
    :cond_0
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-interface {p2, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 437
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result p3

    if-nez p3, :cond_0

    .line 438
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    :cond_1
    return-object p2
.end method

.method public getOneSura(I)Landroid/database/Cursor;
    .locals 10

    .line 455
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "_id = 1 AND sura = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 457
    iget-object v2, p0, Ling/galgaev/quran/database/DB_Local_Timings;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const-string v3, "kalyama"

    const/4 p1, 0x5

    new-array v4, p1, [Ljava/lang/String;

    const/4 p1, 0x0

    const-string v0, "_id"

    aput-object v0, v4, p1

    const/4 p1, 0x1

    const-string v0, "sura"

    aput-object v0, v4, p1

    const/4 p1, 0x2

    const-string v0, "aya"

    aput-object v0, v4, p1

    const/4 p1, 0x3

    const-string v0, "kalyama"

    aput-object v0, v4, p1

    const/4 p1, 0x4

    const-string v0, "val"

    aput-object v0, v4, p1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-virtual/range {v2 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getOneSuraAyaCursor(IILjava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 12

    const-string v0, "kalyama"

    const-string v1, " = "

    const-string v2, "aya"

    .line 503
    :try_start_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "sura = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v4, p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " AND "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v4, p2

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 505
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move-object v4, p3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " LEFT JOIN "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " ON "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "_id"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "tag_id"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, p0

    .line 511
    :try_start_1
    iget-object v4, v1, Ling/galgaev/quran/database/DB_Local_Timings;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const/4 v3, 0x4

    new-array v6, v3, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v8, "sura"

    aput-object v8, v6, v3

    const/4 v3, 0x1

    aput-object v2, v6, v3

    const/4 v2, 0x2

    aput-object v0, v6, v2

    const/4 v0, 0x3

    aput-object p4, v6, v0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-virtual/range {v4 .. v11}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return-object v0

    :catch_0
    move-object v1, p0

    :catch_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public getOneSuraCursor(ILjava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 11

    const-string v0, "kalyama"

    .line 486
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sura = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 488
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " LEFT JOIN "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " ON "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "_id"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " = "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "tag_id"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 494
    iget-object v3, p0, Ling/galgaev/quran/database/DB_Local_Timings;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const/4 p1, 0x4

    new-array v5, p1, [Ljava/lang/String;

    const/4 p1, 0x0

    const-string p2, "sura"

    aput-object p2, v5, p1

    const/4 p1, 0x1

    const-string p2, "aya"

    aput-object p2, v5, p1

    const/4 p1, 0x2

    aput-object v0, v5, p1

    const/4 p1, 0x3

    aput-object p3, v5, p1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-virtual/range {v3 .. v10}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getOneSuraTimes(II)Landroid/database/Cursor;
    .locals 11

    const-string v0, "kalyama"

    .line 466
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sura = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string p1, "myLogs"

    .line 468
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u0427\u0442\u0435\u0446 \u043b\u0435\u0436\u0438\u0442 \u0432 \u0442\u0430\u0431\u043b\u0438\u0446\u0435 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Ling/galgaev/quran/database/DB_Local_Timings;->chtec_time_in_db:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 471
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Ling/galgaev/quran/database/DB_Local_Timings;->chtec_time_in_db:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {v1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " LEFT JOIN "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " ON "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "_id"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " = "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "tag_id"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 477
    iget-object v3, p0, Ling/galgaev/quran/database/DB_Local_Timings;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const/4 p1, 0x4

    new-array v5, p1, [Ljava/lang/String;

    const/4 p1, 0x0

    const-string p2, "sura"

    aput-object p2, v5, p1

    const/4 p1, 0x1

    const-string p2, "aya"

    aput-object p2, v5, p1

    const/4 p1, 0x2

    aput-object v0, v5, p1

    const/4 p1, 0x3

    const-string p2, "val"

    aput-object p2, v5, p1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-virtual/range {v3 .. v10}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getTimingArray(II)Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 372
    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/database/DB_Local_Timings;->getOneSuraTimes(II)Landroid/database/Cursor;

    move-result-object p1

    .line 375
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    if-eqz p1, :cond_1

    .line 377
    invoke-interface {p1}, Landroid/database/Cursor;->getCount()I

    move-result v0

    const/4 v1, 0x1

    if-lt v0, v1, :cond_1

    .line 379
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    .line 383
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/database/DB_Local_Timings;->stringMapKey:Ljava/lang/StringBuilder;

    const/16 v2, 0xc

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 385
    iget-object v0, p0, Ling/galgaev/quran/database/DB_Local_Timings;->stringMapKey:Ljava/lang/StringBuilder;

    invoke-interface {p1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "_"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 386
    iget-object v0, p0, Ling/galgaev/quran/database/DB_Local_Timings;->stringMapKey:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x3

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p2, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 389
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-nez v0, :cond_0

    .line 390
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    :cond_1
    return-object p2
.end method

.method public open()V
    .locals 8

    .line 87
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u041e\u0442\u043a\u0440\u044b\u0442\u044c \u0411\u0430\u0437\u0430 \u0430\u0434\u0440\u0435\u0441 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/database/DB_Local_Timings;->db_path_and_base:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 88
    new-instance v0, Ling/galgaev/quran/database/DB_Local_Timings$DBHelper;

    iget-object v4, p0, Ling/galgaev/quran/database/DB_Local_Timings;->ctx:Landroid/content/Context;

    iget-object v5, p0, Ling/galgaev/quran/database/DB_Local_Timings;->db_path_and_base:Ljava/lang/String;

    const/4 v6, 0x0

    const/4 v7, 0x2

    move-object v2, v0

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Ling/galgaev/quran/database/DB_Local_Timings$DBHelper;-><init>(Ling/galgaev/quran/database/DB_Local_Timings;Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    iput-object v0, p0, Ling/galgaev/quran/database/DB_Local_Timings;->mDBHelper:Ling/galgaev/quran/database/DB_Local_Timings$DBHelper;

    .line 89
    iget-object v0, p0, Ling/galgaev/quran/database/DB_Local_Timings;->mDBHelper:Ling/galgaev/quran/database/DB_Local_Timings$DBHelper;

    invoke-virtual {v0}, Ling/galgaev/quran/database/DB_Local_Timings$DBHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/database/DB_Local_Timings;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    return-void
.end method

.method public update()V
    .locals 8

    .line 95
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u041c\u043e\u0434\u0438\u0444\u0438\u043a\u0430\u0446\u0438\u044f \u0411\u0430\u0437\u0430 \u0430\u0434\u0440\u0435\u0441 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/database/DB_Local_Timings;->db_path_and_base:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    new-instance v0, Ling/galgaev/quran/database/DB_Local_Timings$DBHelper;

    iget-object v4, p0, Ling/galgaev/quran/database/DB_Local_Timings;->ctx:Landroid/content/Context;

    iget-object v5, p0, Ling/galgaev/quran/database/DB_Local_Timings;->db_path_and_base:Ljava/lang/String;

    const/4 v6, 0x0

    const/4 v7, 0x2

    move-object v2, v0

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Ling/galgaev/quran/database/DB_Local_Timings$DBHelper;-><init>(Ling/galgaev/quran/database/DB_Local_Timings;Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    iput-object v0, p0, Ling/galgaev/quran/database/DB_Local_Timings;->mDBHelper:Ling/galgaev/quran/database/DB_Local_Timings$DBHelper;

    .line 97
    iget-object v0, p0, Ling/galgaev/quran/database/DB_Local_Timings;->mDBHelper:Ling/galgaev/quran/database/DB_Local_Timings$DBHelper;

    invoke-virtual {v0}, Ling/galgaev/quran/database/DB_Local_Timings$DBHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/database/DB_Local_Timings;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    .line 98
    iget-object v0, p0, Ling/galgaev/quran/database/DB_Local_Timings;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 99
    iget-object v0, p0, Ling/galgaev/quran/database/DB_Local_Timings;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/database/sqlite/SQLiteDatabase;->setLockingEnabled(Z)V

    return-void
.end method

.method public updateFromCSV_DataInWordsTable()V
    .locals 13

    .line 182
    invoke-virtual {p0}, Ling/galgaev/quran/database/DB_Local_Timings;->update()V

    .line 184
    :try_start_0
    new-instance v0, Ljava/io/InputStreamReader;

    iget-object v1, p0, Ling/galgaev/quran/database/DB_Local_Timings;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    const-string v2, "quran_words_ru.csv"

    invoke-virtual {v1, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 186
    new-instance v1, Ljava/io/BufferedReader;

    invoke-direct {v1, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 190
    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    const-string v2, ","

    .line 192
    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    add-int/lit8 v3, v2, 0x1

    .line 194
    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    .line 196
    invoke-virtual {v0, v4, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const-string v2, ":"

    .line 198
    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 204
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    const-string v5, "g1askhe"

    .line 206
    invoke-virtual {v2, v5, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 208
    iget-object v3, p0, Ling/galgaev/quran/database/DB_Local_Timings;->selection:Ljava/lang/StringBuilder;

    const v5, 0x7fffffff

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 209
    iget-object v3, p0, Ling/galgaev/quran/database/DB_Local_Timings;->selection:Ljava/lang/StringBuilder;

    const-string v5, "sura = "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v5, v0, v4

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " AND aya = "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x1

    aget-object v5, v0, v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " AND kalyama = "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x2

    aget-object v0, v0, v5

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, -0x1

    const/4 v3, 0x0

    .line 216
    :try_start_1
    iget-object v5, p0, Ling/galgaev/quran/database/DB_Local_Timings;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const-string v6, "kalyama"

    iget-object v7, p0, Ling/galgaev/quran/database/DB_Local_Timings;->columns:[Ljava/lang/String;

    iget-object v8, p0, Ling/galgaev/quran/database/DB_Local_Timings;->selection:Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-virtual/range {v5 .. v12}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v5, :cond_0

    .line 218
    :try_start_2
    invoke-interface {v5}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 219
    invoke-interface {v5, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object v3, v5

    goto :goto_2

    :cond_0
    :goto_1
    if-eqz v5, :cond_1

    .line 222
    :try_start_3
    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    :cond_1
    const-string v4, "myLogs"

    .line 227
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "-!!!- id row  = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 228
    iget-object v4, p0, Ling/galgaev/quran/database/DB_Local_Timings;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const-string v5, "doshgaski"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "tag_id = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v5, v2, v0, v3}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    goto/16 :goto_0

    :catchall_1
    move-exception v0

    :goto_2
    if-eqz v3, :cond_2

    .line 222
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 223
    :cond_2
    throw v0
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    :catch_0
    move-exception v0

    .line 232
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 236
    :cond_3
    invoke-virtual {p0}, Ling/galgaev/quran/database/DB_Local_Timings;->endWrite()V

    .line 240
    :try_start_4
    invoke-direct {p0}, Ling/galgaev/quran/database/DB_Local_Timings;->copyDB_AfterUpdate()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_3

    :catch_1
    move-exception v0

    .line 242
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :goto_3
    return-void
.end method

.method public updateFromDB_DataInWordsTable()V
    .locals 14

    .line 249
    invoke-virtual {p0}, Ling/galgaev/quran/database/DB_Local_Timings;->update()V

    .line 251
    new-instance v0, Ling/galgaev/quran/database/DB_Local_Text;

    iget-object v1, p0, Ling/galgaev/quran/database/DB_Local_Timings;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Ling/galgaev/quran/database/DB_Local_Text;-><init>(Landroid/content/Context;)V

    const-string v1, "quran_words_ing.db"

    .line 252
    invoke-virtual {v0, v1}, Ling/galgaev/quran/database/DB_Local_Text;->setDB_StructureAcademyApp(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 255
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    const-string v2, "myLogs"

    if-eqz v1, :cond_5

    const/4 v1, 0x0

    const/4 v3, 0x0

    :cond_0
    const/4 v4, 0x1

    add-int/2addr v3, v4

    .line 261
    iget-object v5, p0, Ling/galgaev/quran/database/DB_Local_Timings;->selection:Ljava/lang/StringBuilder;

    const v6, 0x7fffffff

    invoke-virtual {v5, v1, v6}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 262
    iget-object v5, p0, Ling/galgaev/quran/database/DB_Local_Timings;->selection:Ljava/lang/StringBuilder;

    const-string v6, "sura = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " AND aya = "

    .line 263
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " AND kalyama = "

    .line 264
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x2

    invoke-interface {v0, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v4, -0x1

    const/4 v5, 0x0

    .line 270
    :try_start_0
    iget-object v6, p0, Ling/galgaev/quran/database/DB_Local_Timings;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const-string v7, "kalyama"

    iget-object v8, p0, Ling/galgaev/quran/database/DB_Local_Timings;->columns:[Ljava/lang/String;

    iget-object v9, p0, Ling/galgaev/quran/database/DB_Local_Timings;->selection:Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-virtual/range {v6 .. v13}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v6, :cond_1

    .line 272
    :try_start_1
    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v7

    if-eqz v7, :cond_1

    .line 273
    invoke-interface {v6, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    .line 279
    :cond_1
    new-instance v7, Landroid/content/ContentValues;

    invoke-direct {v7}, Landroid/content/ContentValues;-><init>()V

    const-string v8, "tag_id"

    .line 280
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v7, v8, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v8, "angler"

    const/4 v9, 0x3

    .line 281
    invoke-interface {v0, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v8, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 283
    iget-object v8, p0, Ling/galgaev/quran/database/DB_Local_Timings;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const-string v10, "doshang"

    invoke-virtual {v8, v10, v5, v7}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v6, :cond_2

    .line 296
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    :cond_2
    const/16 v5, 0x3e8

    if-le v3, v5, :cond_3

    .line 302
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "-!!!- save text  = "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 303
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "-!!!- id row  = "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x0

    .line 310
    :cond_3
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v4

    if-nez v4, :cond_0

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_0

    :catchall_1
    move-exception v0

    move-object v6, v5

    :goto_0
    if-eqz v6, :cond_4

    .line 296
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 297
    :cond_4
    throw v0

    .line 313
    :cond_5
    :goto_1
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 315
    invoke-virtual {p0}, Ling/galgaev/quran/database/DB_Local_Timings;->endWrite()V

    const-string v0, "-!!!- \u0417\u0430\u043f\u0438\u0441\u044c \u0411\u0430\u0437\u044b \u041e\u043a\u043e\u043d\u0447\u0435\u043d\u0430 \u043e\u043a\u043e\u043d\u0447\u0435\u043d\u0430 "

    .line 317
    invoke-static {v2, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 320
    :try_start_2
    invoke-direct {p0}, Ling/galgaev/quran/database/DB_Local_Timings;->copyDB_AfterUpdate()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 322
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :goto_2
    return-void
.end method
