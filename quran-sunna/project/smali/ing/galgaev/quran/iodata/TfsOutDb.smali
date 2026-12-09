.class public Ling/galgaev/quran/iodata/TfsOutDb;
.super Ljava/lang/Object;
.source "TfsOutDb.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/iodata/TfsOutDb$DBHelper;
    }
.end annotation


# static fields
.field static final ARRAY:Ljava/lang/String; = "array"

.field private static final BASE_TABLE_NAME:Ljava/lang/String; = "tafsir"

.field public static final COLUMN_AYA:Ljava/lang/String; = "aya"

.field public static final COLUMN_ID:Ljava/lang/String; = "_id"

.field public static final COLUMN_SURA:Ljava/lang/String; = "sura"

.field public static final COLUMN_TEXT:Ljava/lang/String; = "text"

.field private static final DB_NAME:Ljava/lang/String; = "tafkasir.db"

.field private static final DB_PATH:Ljava/lang/String; = "/data/data/ing.galgaev.quran/databases/"

.field private static final DB_VERSION:I = 0x1

.field static final PACKAGE:Ljava/lang/String; = "ing.galgaev.quran"

.field static final RES_TEXT:Ljava/lang/String; = "tafkasir_ru"

.field static final UNDERSCORE:Ljava/lang/String; = "_"


# instance fields
.field ctx:Landroid/content/Context;

.field private mDB:Landroid/database/sqlite/SQLiteDatabase;

.field private mDBHelper:Ling/galgaev/quran/iodata/TfsOutDb$DBHelper;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput-object p1, p0, Ling/galgaev/quran/iodata/TfsOutDb;->ctx:Landroid/content/Context;

    .line 44
    invoke-direct {p0}, Ling/galgaev/quran/iodata/TfsOutDb;->start()V

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/iodata/TfsOutDb;)Landroid/database/sqlite/SQLiteDatabase;
    .locals 0

    .line 24
    iget-object p0, p0, Ling/galgaev/quran/iodata/TfsOutDb;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    return-object p0
.end method

.method private copyDataBase()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "myLogs"

    const-string v1, "\u0411\u0430\u0437\u0430 copyDataBase /data/data/ing.galgaev.quran/databases/tafkasir.db"

    .line 60
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    new-instance v0, Ljava/io/FileInputStream;

    const-string v1, "/data/data/ing.galgaev.quran/databases/tafkasir.db"

    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 65
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/iodata/TfsOutDb;->ctx:Landroid/content/Context;

    invoke-static {v2}, Ling/galgaev/quran/common/VaiFolder;->getPath_vaiQuran(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "tafkasir.db"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 68
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x400

    new-array v1, v1, [B

    .line 73
    :goto_0
    invoke-virtual {v0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_0

    const/4 v4, 0x0

    .line 74
    invoke-virtual {v2, v1, v4, v3}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    .line 78
    :cond_0
    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V

    .line 79
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    .line 80
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void
.end method

.method private start()V
    .locals 2

    .line 49
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/data/ing.galgaev.quran/databases/tafkasir.db"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 55
    invoke-virtual {p0}, Ling/galgaev/quran/iodata/TfsOutDb;->openDB()V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    .line 104
    iget-object v0, p0, Ling/galgaev/quran/iodata/TfsOutDb;->mDBHelper:Ling/galgaev/quran/iodata/TfsOutDb$DBHelper;

    if-eqz v0, :cond_0

    .line 105
    invoke-virtual {v0}, Ling/galgaev/quran/iodata/TfsOutDb$DBHelper;->close()V

    :cond_0
    return-void
.end method

.method public openDB()V
    .locals 8

    const-string v0, "myLogs"

    const-string v1, "\u0411\u0430\u0437\u0430 \u0430\u0434\u0440\u0435\u0441 /data/data/ing.galgaev.quran/databases/tafkasir.db"

    .line 90
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    new-instance v0, Ling/galgaev/quran/iodata/TfsOutDb$DBHelper;

    iget-object v4, p0, Ling/galgaev/quran/iodata/TfsOutDb;->ctx:Landroid/content/Context;

    const-string v5, "/data/data/ing.galgaev.quran/databases/tafkasir.db"

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v2, v0

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Ling/galgaev/quran/iodata/TfsOutDb$DBHelper;-><init>(Ling/galgaev/quran/iodata/TfsOutDb;Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    iput-object v0, p0, Ling/galgaev/quran/iodata/TfsOutDb;->mDBHelper:Ling/galgaev/quran/iodata/TfsOutDb$DBHelper;

    .line 92
    iget-object v0, p0, Ling/galgaev/quran/iodata/TfsOutDb;->mDBHelper:Ling/galgaev/quran/iodata/TfsOutDb$DBHelper;

    invoke-virtual {v0}, Ling/galgaev/quran/iodata/TfsOutDb$DBHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/iodata/TfsOutDb;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    .line 96
    :try_start_0
    invoke-direct {p0}, Ling/galgaev/quran/iodata/TfsOutDb;->copyDataBase()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 98
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    return-void
.end method
