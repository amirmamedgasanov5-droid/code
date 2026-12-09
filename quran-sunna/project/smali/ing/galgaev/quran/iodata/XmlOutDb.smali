.class public Ling/galgaev/quran/iodata/XmlOutDb;
.super Ljava/lang/Object;
.source "XmlOutDb.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/iodata/XmlOutDb$DBHelper;
    }
.end annotation


# static fields
.field private static final BASE_TABLE_NAME:Ljava/lang/String; = "tafsir"

.field public static final COLUMN_AYA:Ljava/lang/String; = "aya"

.field public static final COLUMN_SURA:Ljava/lang/String; = "sura"

.field public static final COLUMN_TEXT:Ljava/lang/String; = "text"

.field private static final DB_PATH:Ljava/lang/String; = "/data/data/ing.galgaev.quran/databases/"

.field private static final DB_VERSION:I = 0x1


# instance fields
.field private final DB_NAME:Ljava/lang/String;

.field private ID_RAW:I

.field ctx:Landroid/content/Context;

.field private mDB:Landroid/database/sqlite/SQLiteDatabase;

.field private mDBHelper:Ling/galgaev/quran/iodata/XmlOutDb$DBHelper;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 37
    iput v0, p0, Ling/galgaev/quran/iodata/XmlOutDb;->ID_RAW:I

    const-string v0, "tafkasir.ha"

    .line 38
    iput-object v0, p0, Ling/galgaev/quran/iodata/XmlOutDb;->DB_NAME:Ljava/lang/String;

    .line 43
    iput-object p1, p0, Ling/galgaev/quran/iodata/XmlOutDb;->ctx:Landroid/content/Context;

    .line 44
    invoke-direct {p0}, Ling/galgaev/quran/iodata/XmlOutDb;->start()V

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/iodata/XmlOutDb;)I
    .locals 0

    .line 34
    iget p0, p0, Ling/galgaev/quran/iodata/XmlOutDb;->ID_RAW:I

    return p0
.end method

.method static synthetic access$100(Ling/galgaev/quran/iodata/XmlOutDb;)Landroid/database/sqlite/SQLiteDatabase;
    .locals 0

    .line 34
    iget-object p0, p0, Ling/galgaev/quran/iodata/XmlOutDb;->mDB:Landroid/database/sqlite/SQLiteDatabase;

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

    const-string v1, "\u0411\u0430\u0437\u0430 copyDataBase /data/data/ing.galgaev.quran/databases/tafkasir.ha"

    .line 67
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 69
    new-instance v0, Ljava/io/FileInputStream;

    const-string v1, "/data/data/ing.galgaev.quran/databases/tafkasir.ha"

    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 72
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/iodata/XmlOutDb;->ctx:Landroid/content/Context;

    invoke-static {v2}, Ling/galgaev/quran/common/VaiFolder;->getPath_vaiQuran(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "tafkasir.ha"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 75
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x400

    new-array v1, v1, [B

    .line 80
    :goto_0
    invoke-virtual {v0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_0

    const/4 v4, 0x0

    .line 81
    invoke-virtual {v2, v1, v4, v3}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    .line 85
    :cond_0
    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V

    .line 86
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    .line 87
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void
.end method

.method private start()V
    .locals 3

    .line 57
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/data/ing.galgaev.quran/databases/tafkasir.ha"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 58
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "myLogs"

    const-string v2, "\u0423\u0434\u0430\u043b\u044f\u0435\u043c \u043f\u0440\u0435\u0434. \u0431\u0430\u0437\u0443"

    .line 59
    invoke-static {v1, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 62
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/iodata/XmlOutDb;->createDB()V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    .line 111
    iget-object v0, p0, Ling/galgaev/quran/iodata/XmlOutDb;->mDBHelper:Ling/galgaev/quran/iodata/XmlOutDb$DBHelper;

    if-eqz v0, :cond_0

    .line 112
    invoke-virtual {v0}, Ling/galgaev/quran/iodata/XmlOutDb$DBHelper;->close()V

    :cond_0
    return-void
.end method

.method public createDB()V
    .locals 8

    const-string v0, "myLogs"

    const-string v1, "\u0411\u0430\u0437\u0430 \u0430\u0434\u0440\u0435\u0441 /data/data/ing.galgaev.quran/databases/tafkasir.ha"

    .line 97
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    new-instance v0, Ling/galgaev/quran/iodata/XmlOutDb$DBHelper;

    iget-object v4, p0, Ling/galgaev/quran/iodata/XmlOutDb;->ctx:Landroid/content/Context;

    const-string v5, "/data/data/ing.galgaev.quran/databases/tafkasir.ha"

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v2, v0

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Ling/galgaev/quran/iodata/XmlOutDb$DBHelper;-><init>(Ling/galgaev/quran/iodata/XmlOutDb;Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    iput-object v0, p0, Ling/galgaev/quran/iodata/XmlOutDb;->mDBHelper:Ling/galgaev/quran/iodata/XmlOutDb$DBHelper;

    .line 99
    iget-object v0, p0, Ling/galgaev/quran/iodata/XmlOutDb;->mDBHelper:Ling/galgaev/quran/iodata/XmlOutDb$DBHelper;

    invoke-virtual {v0}, Ling/galgaev/quran/iodata/XmlOutDb$DBHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/iodata/XmlOutDb;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    .line 103
    :try_start_0
    invoke-direct {p0}, Ling/galgaev/quran/iodata/XmlOutDb;->copyDataBase()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 105
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    return-void
.end method
