.class public Ling/galgaev/quran/database/DB_FileHelper;
.super Ljava/lang/Object;
.source "DB_FileHelper.java"


# static fields
.field public static final DBs_ZIP:Ljava/lang/String; = "dosh.to1"


# instance fields
.field private final ctx:Landroid/content/Context;

.field unPackListner:Ling/galgaev/quran/intrface/UnzipSteps;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Ling/galgaev/quran/database/DB_FileHelper;->ctx:Landroid/content/Context;

    return-void
.end method

.method private doesDatabaseExist(Ljava/lang/String;)Z
    .locals 2

    .line 43
    iget-object v0, p0, Ling/galgaev/quran/database/DB_FileHelper;->ctx:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    .line 44
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0430\u0434\u0440\u0435\u0441 \u0431\u0430\u0437\u044b "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 45
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p1

    return p1
.end method

.method private unZip(Ljava/lang/String;)V
    .locals 11

    const-string v0, "/"

    const-string v1, "myLogs"

    const-string v2, "ZipOpen"

    .line 120
    invoke-static {v1, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 124
    :try_start_0
    new-instance v2, Ljava/util/zip/ZipFile;

    invoke-direct {v2, p1}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V

    .line 126
    iget-object v3, p0, Ling/galgaev/quran/database/DB_FileHelper;->unPackListner:Ling/galgaev/quran/intrface/UnzipSteps;

    if-eqz v3, :cond_0

    .line 127
    iget-object v3, p0, Ling/galgaev/quran/database/DB_FileHelper;->unPackListner:Ling/galgaev/quran/intrface/UnzipSteps;

    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->size()I

    move-result v4

    invoke-interface {v3, v4}, Ling/galgaev/quran/intrface/UnzipSteps;->onStartUnzip(I)V

    .line 130
    :cond_0
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 131
    new-instance v4, Ljava/util/zip/ZipInputStream;

    invoke-direct {v4, v3}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    .line 134
    new-instance v3, Ljava/io/BufferedInputStream;

    invoke-direct {v3, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    const-string v3, "ZipStart"

    .line 137
    invoke-static {v1, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x0

    const/4 v5, 0x0

    .line 138
    :goto_0
    invoke-virtual {v4}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v6

    if-eqz v6, :cond_3

    const-string v7, "while"

    .line 139
    invoke-static {v1, v7}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v7, 0x1

    add-int/2addr v5, v7

    .line 143
    iget-object v8, p0, Ling/galgaev/quran/database/DB_FileHelper;->unPackListner:Ling/galgaev/quran/intrface/UnzipSteps;

    if-eqz v8, :cond_1

    .line 144
    iget-object v8, p0, Ling/galgaev/quran/database/DB_FileHelper;->unPackListner:Ling/galgaev/quran/intrface/UnzipSteps;

    new-array v7, v7, [Ljava/lang/Integer;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v7, v3

    invoke-interface {v8, v7}, Ling/galgaev/quran/intrface/UnzipSteps;->onProgressUnzip([Ljava/lang/Integer;)V

    .line 148
    :cond_1
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 149
    invoke-virtual {v7}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v7

    .line 151
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "fileOUT "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v1, v8}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 153
    new-instance v8, Ljava/io/FileOutputStream;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v8, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    .line 156
    new-instance v6, Ljava/io/BufferedOutputStream;

    invoke-direct {v6, v8}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    const/16 v7, 0x400

    new-array v9, v7, [B

    .line 161
    :goto_1
    invoke-virtual {v4, v9, v3, v7}, Ljava/util/zip/ZipInputStream;->read([BII)I

    move-result v10

    if-ltz v10, :cond_2

    .line 162
    invoke-virtual {v6, v9, v3, v10}, Ljava/io/BufferedOutputStream;->write([BII)V

    goto :goto_1

    .line 172
    :cond_2
    invoke-virtual {v4}, Ljava/util/zip/ZipInputStream;->closeEntry()V

    .line 173
    invoke-virtual {v6}, Ljava/io/BufferedOutputStream;->close()V

    .line 174
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V

    goto :goto_0

    .line 177
    :cond_3
    invoke-virtual {v4}, Ljava/util/zip/ZipInputStream;->close()V

    .line 178
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->close()V

    .line 180
    iget-object v0, p0, Ling/galgaev/quran/database/DB_FileHelper;->unPackListner:Ling/galgaev/quran/intrface/UnzipSteps;

    if-eqz v0, :cond_4

    .line 181
    iget-object v0, p0, Ling/galgaev/quran/database/DB_FileHelper;->unPackListner:Ling/galgaev/quran/intrface/UnzipSteps;

    invoke-interface {v0}, Ling/galgaev/quran/intrface/UnzipSteps;->onUnzipComplite()V

    .line 184
    :cond_4
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 185
    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    .line 189
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "unzip "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Decompress"

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_2
    return-void
.end method


# virtual methods
.method public checkDataBase(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 62
    :try_start_0
    invoke-static {p1, v1, v0}, Landroid/database/sqlite/SQLiteDatabase;->openDatabase(Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteCantOpenDatabaseException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    :goto_0
    if-eqz v1, :cond_0

    .line 70
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    :cond_0
    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    return v0
.end method

.method public copyDataBase(Ljava/lang/String;Ljava/lang/String;Ling/galgaev/quran/intrface/UnzipSteps;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 83
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0, p3}, Ling/galgaev/quran/database/DB_FileHelper;->copyDataBase(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ling/galgaev/quran/intrface/UnzipSteps;)V

    return-void
.end method

.method public copyDataBase(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ling/galgaev/quran/intrface/UnzipSteps;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 89
    iput-object p4, p0, Ling/galgaev/quran/database/DB_FileHelper;->unPackListner:Ling/galgaev/quran/intrface/UnzipSteps;

    .line 91
    iget-object p4, p0, Ling/galgaev/quran/database/DB_FileHelper;->ctx:Landroid/content/Context;

    invoke-virtual {p4}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p4

    invoke-virtual {p4, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p4

    .line 94
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 97
    new-instance p2, Ljava/io/FileOutputStream;

    invoke-direct {p2, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    const/16 v0, 0x400

    new-array v0, v0, [B

    .line 102
    :goto_0
    invoke-virtual {p4, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_0

    const/4 v2, 0x0

    .line 103
    invoke-virtual {p2, v0, v2, v1}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    .line 107
    :cond_0
    invoke-virtual {p2}, Ljava/io/OutputStream;->flush()V

    .line 108
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    .line 109
    invoke-virtual {p4}, Ljava/io/InputStream;->close()V

    .line 111
    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 112
    invoke-direct {p0, p1}, Ling/galgaev/quran/database/DB_FileHelper;->unZip(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public setUnZipListner(Ling/galgaev/quran/intrface/UnzipSteps;)V
    .locals 0

    .line 39
    iput-object p1, p0, Ling/galgaev/quran/database/DB_FileHelper;->unPackListner:Ling/galgaev/quran/intrface/UnzipSteps;

    return-void
.end method
