.class public Ling/galgaev/quran/download/DownloadInetFile;
.super Landroid/os/AsyncTask;
.source "DownloadInetFile.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/String;",
        "Ljava/lang/Long;",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# static fields
.field static final L:Ljava/lang/String; = "myLogs"


# instance fields
.field complete_runAction:Ling/galgaev/quran/intrface/DownloadSteps;

.field private ctx:Landroid/content/Context;

.field currentFileSize:J

.field fileChecker:Ling/galgaev/quran/download/MyFileChecker;

.field isBrokenFile:Ljava/lang/Boolean;

.field isComeFromActivity:Ljava/lang/Boolean;

.field isDB:Ljava/lang/Boolean;

.field pathToFile:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .line 45
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const/4 v0, 0x0

    .line 37
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/download/DownloadInetFile;->isDB:Ljava/lang/Boolean;

    iput-object v0, p0, Ling/galgaev/quran/download/DownloadInetFile;->isBrokenFile:Ljava/lang/Boolean;

    iput-object v0, p0, Ling/galgaev/quran/download/DownloadInetFile;->isComeFromActivity:Ljava/lang/Boolean;

    .line 46
    iput-object p2, p0, Ling/galgaev/quran/download/DownloadInetFile;->pathToFile:Ljava/lang/String;

    .line 47
    iput-object p1, p0, Ling/galgaev/quran/download/DownloadInetFile;->ctx:Landroid/content/Context;

    .line 48
    new-instance p2, Ling/galgaev/quran/download/MyFileChecker;

    invoke-direct {p2, p1}, Ling/galgaev/quran/download/MyFileChecker;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Ling/galgaev/quran/download/DownloadInetFile;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Boolean;)V
    .locals 1

    .line 51
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const/4 v0, 0x0

    .line 37
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/download/DownloadInetFile;->isDB:Ljava/lang/Boolean;

    iput-object v0, p0, Ling/galgaev/quran/download/DownloadInetFile;->isBrokenFile:Ljava/lang/Boolean;

    iput-object v0, p0, Ling/galgaev/quran/download/DownloadInetFile;->isComeFromActivity:Ljava/lang/Boolean;

    .line 52
    iput-object p2, p0, Ling/galgaev/quran/download/DownloadInetFile;->pathToFile:Ljava/lang/String;

    .line 53
    iput-object p1, p0, Ling/galgaev/quran/download/DownloadInetFile;->ctx:Landroid/content/Context;

    .line 54
    iput-object p3, p0, Ling/galgaev/quran/download/DownloadInetFile;->isDB:Ljava/lang/Boolean;

    .line 56
    new-instance p2, Ling/galgaev/quran/download/MyFileChecker;

    invoke-direct {p2, p1}, Ling/galgaev/quran/download/MyFileChecker;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Ling/galgaev/quran/download/DownloadInetFile;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    return-void
.end method

.method private isFileSizeNormally(JJ)Z
    .locals 8

    .line 178
    iget-object p3, p0, Ling/galgaev/quran/download/DownloadInetFile;->isDB:Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    const/4 p4, 0x1

    xor-int/2addr p3, p4

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    cmp-long v3, p1, v0

    if-lez v3, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    and-int/2addr p3, v0

    if-eqz p3, :cond_2

    .line 179
    new-instance p3, Ljava/io/File;

    iget-object v0, p0, Ling/galgaev/quran/download/DownloadInetFile;->pathToFile:Ljava/lang/String;

    invoke-direct {p3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 181
    invoke-virtual {p3}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v3, 0x400

    sub-long v3, p1, v3

    const-string v5, " \u0432\u043c\u0435\u0441\u0442\u043e "

    const-string v6, "myLogs"

    cmp-long v7, v0, v3

    if-gez v7, :cond_1

    .line 183
    iget-object p4, p0, Ling/galgaev/quran/download/DownloadInetFile;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    iget-object v0, p0, Ling/galgaev/quran/download/DownloadInetFile;->pathToFile:Ljava/lang/String;

    invoke-virtual {p3}, Ljava/io/File;->length()J

    move-result-wide v3

    invoke-virtual {p4, v0, v3, v4}, Ling/galgaev/quran/download/MyFileChecker;->saveHashBrokenFile(Ljava/lang/String;J)V

    .line 184
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u0417\u0410\u0413\u0420\u0423\u0417\u041a\u0410 \u0411\u042b\u041b\u0410 \u041f\u0420\u0415\u0420\u0412\u0410\u041d\u0410 \u0420\u0430\u0437\u043c\u0435\u0440 "

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/io/File;->length()J

    move-result-wide v0

    invoke-virtual {p4, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v6, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    .line 190
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/download/DownloadInetFile;->isBrokenFile:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 191
    iget-object v0, p0, Ling/galgaev/quran/download/DownloadInetFile;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    iget-object v1, p0, Ling/galgaev/quran/download/DownloadInetFile;->pathToFile:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ling/galgaev/quran/download/MyFileChecker;->deleteDatafromPref_FileRecovered(Ljava/lang/String;)V

    .line 192
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0411\u0438\u0442\u044b\u0439 \u0424\u0430\u0439\u043b \u0414\u043e\u0433\u0440\u0443\u0436\u0435\u043d "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/io/File;->length()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v6, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return p4
.end method

.method private newZapros([Ljava/lang/String;)I
    .locals 21

    move-object/from16 v1, p0

    const-string v2, "DownloadInetFile finally \u041a\u041e\u041d\u0415\u0426"

    const-string v3, " finally;"

    const-string v4, "myLogs"

    const-string v0, " & & & \u041d\u041e\u0412\u042b\u0419 \u0417\u0410\u041f\u0420\u041e\u0421"

    .line 229
    invoke-static {v4, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v7, 0x1

    const/4 v8, 0x0

    .line 240
    :try_start_0
    new-instance v0, Ljava/net/URL;

    aget-object v9, p1, v8

    invoke-direct {v0, v9}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 242
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, " & & &  url "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v4, v9}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 244
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Ljava/net/HttpURLConnection;
    :try_end_0
    .catch Ljava/net/ProtocolException; {:try_start_0 .. :try_end_0} :catch_2b
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_29
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_27
    .catchall {:try_start_0 .. :try_end_0} :catchall_b

    .line 246
    :try_start_1
    invoke-virtual {v9, v7}, Ljava/net/HttpURLConnection;->setDoInput(Z)V

    const-string v0, "GET"

    .line 247
    invoke-virtual {v9, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 248
    invoke-virtual {v9, v8}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    const/16 v0, 0x2710

    .line 250
    invoke-virtual {v9, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/16 v0, 0x3a98

    .line 251
    invoke-virtual {v9, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 252
    invoke-virtual {v9, v7}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 253
    invoke-virtual {v9, v8}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    const-string v0, " & & & setReadTimeout"

    .line 255
    invoke-static {v4, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 267
    iget-wide v10, v1, Ling/galgaev/quran/download/DownloadInetFile;->currentFileSize:J
    :try_end_1
    .catch Ljava/net/ProtocolException; {:try_start_1 .. :try_end_1} :catch_26
    .catch Ljava/net/MalformedURLException; {:try_start_1 .. :try_end_1} :catch_25
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_24
    .catchall {:try_start_1 .. :try_end_1} :catchall_a

    const-wide/16 v12, 0x0

    cmp-long v0, v10, v12

    if-lez v0, :cond_0

    :try_start_2
    const-string v0, "Accept-Ranges"

    .line 269
    invoke-virtual {v9, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v10, "bytes"

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_2
    .catch Ljava/net/ProtocolException; {:try_start_2 .. :try_end_2} :catch_4
    .catch Ljava/net/MalformedURLException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v0, :cond_0

    const/16 v10, 0x566a    # 3.1E-41f

    :try_start_3
    const-string v0, "Range"

    .line 273
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "bytes="

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v14, v1, Ling/galgaev/quran/download/DownloadInetFile;->currentFileSize:J

    invoke-virtual {v11, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v14, "-"

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v0, v11}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "& & & \u041d\u041e\u0412\u042b\u0419 \u0417\u0410\u041f\u0420\u041e\u0421 = \u0414\u041e\u0413\u0420\u0423\u0416\u0410\u042e \u0424\u0410\u0419\u041b"

    .line 274
    invoke-static {v4, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/net/ProtocolException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/net/MalformedURLException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_2

    :catch_0
    move-object/from16 v20, v9

    const/4 v7, 0x0

    goto/16 :goto_1e

    :catch_1
    move-exception v0

    move-object/from16 v20, v9

    const/4 v7, 0x0

    goto/16 :goto_22

    :catchall_0
    move-exception v0

    move-object v6, v0

    move-object/from16 v20, v9

    const/4 v11, 0x0

    :goto_0
    const/4 v13, 0x0

    goto/16 :goto_17

    :catch_2
    move-object/from16 v20, v9

    const/4 v11, 0x0

    :goto_1
    const/4 v13, 0x0

    goto/16 :goto_1a

    :catch_3
    move-object/from16 v20, v9

    const/4 v7, 0x0

    goto/16 :goto_1d

    :catch_4
    move-exception v0

    move-object/from16 v20, v9

    const/4 v7, 0x0

    goto/16 :goto_21

    :cond_0
    const/4 v10, 0x0

    :goto_2
    :try_start_4
    const-string v0, " & & &  NOW - conection.connect()"

    .line 278
    invoke-static {v4, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 280
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->connect()V

    .line 281
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "doInBack \u0417\u0430\u043f\u0440\u0430\u0448\u0438\u0432\u0430\u0435\u043c\u044b\u0439 \u0430\u0434\u0440\u0435\u0441 "

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v11, p1, v8

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 284
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v10

    .line 286
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "doInBack \u041a\u043e\u0434\u041e\u0442\u0432\u0435\u0442\u0430 \u0441\u0435\u0440\u0432\u0435\u0440\u0430 \u0414\u041e "

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v0, 0xce

    if-ne v10, v0, :cond_1

    const/4 v0, 0x1

    goto :goto_3

    :cond_1
    const/4 v0, 0x0

    :goto_3
    const/16 v11, 0xc8

    if-ne v10, v11, :cond_2

    const/4 v11, 0x1

    goto :goto_4

    :cond_2
    const/4 v11, 0x0

    :goto_4
    or-int/2addr v0, v11

    const/16 v11, 0xc9

    if-ne v10, v11, :cond_3

    const/4 v11, 0x1

    goto :goto_5

    :cond_3
    const/4 v11, 0x0

    :goto_5
    or-int/2addr v0, v11

    if-eqz v0, :cond_8

    .line 291
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "\u0421\u0435\u0440\u0432\u0435\u0440 \u043e\u0442\u0434\u0430\u0435\u0442 \u0444\u0430\u0439\u043b "

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 294
    new-instance v11, Ljava/io/BufferedInputStream;

    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-direct {v11, v0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_4
    .catch Ljava/net/ProtocolException; {:try_start_4 .. :try_end_4} :catch_23
    .catch Ljava/net/MalformedURLException; {:try_start_4 .. :try_end_4} :catch_22
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_24
    .catchall {:try_start_4 .. :try_end_4} :catchall_a

    .line 297
    :try_start_5
    iget-wide v14, v1, Ling/galgaev/quran/download/DownloadInetFile;->currentFileSize:J
    :try_end_5
    .catch Ljava/net/ProtocolException; {:try_start_5 .. :try_end_5} :catch_20
    .catch Ljava/net/MalformedURLException; {:try_start_5 .. :try_end_5} :catch_1f
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1e
    .catchall {:try_start_5 .. :try_end_5} :catchall_9

    cmp-long v0, v14, v12

    if-nez v0, :cond_4

    :try_start_6
    new-instance v0, Ljava/io/FileOutputStream;

    iget-object v14, v1, Ling/galgaev/quran/download/DownloadInetFile;->pathToFile:Ljava/lang/String;

    invoke-direct {v0, v14}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V
    :try_end_6
    .catch Ljava/net/ProtocolException; {:try_start_6 .. :try_end_6} :catch_6
    .catch Ljava/net/MalformedURLException; {:try_start_6 .. :try_end_6} :catch_5
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1e
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_6

    :catchall_1
    move-exception v0

    move-object v6, v0

    move-object/from16 v20, v9

    goto/16 :goto_0

    :catch_5
    move-object/from16 v20, v9

    const/4 v7, 0x0

    goto/16 :goto_1f

    :catch_6
    move-exception v0

    move-object/from16 v20, v9

    const/4 v7, 0x0

    goto/16 :goto_23

    :cond_4
    :try_start_7
    new-instance v0, Ljava/io/FileOutputStream;

    iget-object v14, v1, Ling/galgaev/quran/download/DownloadInetFile;->pathToFile:Ljava/lang/String;

    invoke-direct {v0, v14, v7}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;Z)V
    :try_end_7
    .catch Ljava/net/ProtocolException; {:try_start_7 .. :try_end_7} :catch_20
    .catch Ljava/net/MalformedURLException; {:try_start_7 .. :try_end_7} :catch_1f
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1e
    .catchall {:try_start_7 .. :try_end_7} :catchall_9

    :goto_6
    move-object v14, v0

    .line 299
    :try_start_8
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result v15
    :try_end_8
    .catch Ljava/net/ProtocolException; {:try_start_8 .. :try_end_8} :catch_1d
    .catch Ljava/net/MalformedURLException; {:try_start_8 .. :try_end_8} :catch_1c
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_1b
    .catchall {:try_start_8 .. :try_end_8} :catchall_8

    .line 301
    :try_start_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "doInBack \u0420\u0430\u0437\u043c\u0435\u0440 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u0430 "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " \u041f\u043e\u043b\u043d\u044b\u0439 \u0420\u0430\u0437\u043c\u0435\u0440 \u0444\u0430\u0439\u043b\u0430 "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v6, v1, Ling/galgaev/quran/download/DownloadInetFile;->currentFileSize:J

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 303
    new-instance v6, Ljava/io/BufferedOutputStream;

    const/16 v0, 0x400

    invoke-direct {v6, v14, v0}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V
    :try_end_9
    .catch Ljava/net/ProtocolException; {:try_start_9 .. :try_end_9} :catch_1a
    .catch Ljava/net/MalformedURLException; {:try_start_9 .. :try_end_9} :catch_19
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_18
    .catchall {:try_start_9 .. :try_end_9} :catchall_7

    :try_start_a
    new-array v7, v0, [B

    move-wide/from16 v17, v12

    .line 309
    :goto_7
    invoke-virtual {v11, v7, v8, v0}, Ljava/io/InputStream;->read([BII)I

    move-result v5
    :try_end_a
    .catch Ljava/net/ProtocolException; {:try_start_a .. :try_end_a} :catch_17
    .catch Ljava/net/MalformedURLException; {:try_start_a .. :try_end_a} :catch_14
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_11
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    int-to-long v0, v5

    cmp-long v5, v0, v12

    if-ltz v5, :cond_7

    long-to-int v5, v0

    .line 310
    :try_start_b
    invoke-virtual {v6, v7, v8, v5}, Ljava/io/BufferedOutputStream;->write([BII)V
    :try_end_b
    .catch Ljava/net/ProtocolException; {:try_start_b .. :try_end_b} :catch_a
    .catch Ljava/net/MalformedURLException; {:try_start_b .. :try_end_b} :catch_9
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_8
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    move-wide/from16 v19, v0

    move-object/from16 v1, p0

    .line 311
    :try_start_c
    iget-wide v12, v1, Ling/galgaev/quran/download/DownloadInetFile;->currentFileSize:J

    add-long v12, v12, v19

    iput-wide v12, v1, Ling/galgaev/quran/download/DownloadInetFile;->currentFileSize:J

    .line 313
    iget-wide v12, v1, Ling/galgaev/quran/download/DownloadInetFile;->currentFileSize:J
    :try_end_c
    .catch Ljava/net/ProtocolException; {:try_start_c .. :try_end_c} :catch_17
    .catch Ljava/net/MalformedURLException; {:try_start_c .. :try_end_c} :catch_14
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_11
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    const-wide/16 v19, 0x64

    mul-long v12, v12, v19

    move-object/from16 v20, v9

    int-to-long v8, v15

    :try_start_d
    div-long/2addr v12, v8

    long-to-int v0, v12

    int-to-long v8, v0

    cmp-long v0, v8, v17

    if-lez v0, :cond_5

    const/4 v5, 0x1

    new-array v0, v5, [Ljava/lang/Long;

    .line 316
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12
    :try_end_d
    .catch Ljava/net/ProtocolException; {:try_start_d .. :try_end_d} :catch_7
    .catch Ljava/net/MalformedURLException; {:try_start_d .. :try_end_d} :catch_15
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_12
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    const/4 v13, 0x0

    :try_start_e
    aput-object v12, v0, v13

    invoke-virtual {v1, v0}, Ling/galgaev/quran/download/DownloadInetFile;->publishProgress([Ljava/lang/Object;)V

    goto :goto_8

    :cond_5
    const/4 v5, 0x1

    const/4 v13, 0x0

    .line 322
    :goto_8
    invoke-virtual/range {p0 .. p0}, Ling/galgaev/quran/download/DownloadInetFile;->isCancelled()Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_9

    :cond_6
    move-wide/from16 v17, v8

    move-object/from16 v9, v20

    const/16 v0, 0x400

    const/4 v8, 0x0

    const-wide/16 v12, 0x0

    goto :goto_7

    :catchall_2
    move-exception v0

    goto/16 :goto_a

    :catch_7
    move-exception v0

    goto/16 :goto_10

    :catchall_3
    move-exception v0

    const/4 v13, 0x0

    move-object/from16 v1, p0

    move-object/from16 v20, v9

    goto/16 :goto_b

    :catch_8
    const/4 v13, 0x0

    move-object/from16 v1, p0

    move-object/from16 v20, v9

    goto/16 :goto_d

    :catch_9
    const/4 v13, 0x0

    move-object/from16 v1, p0

    move-object/from16 v20, v9

    goto/16 :goto_e

    :catch_a
    move-exception v0

    const/4 v13, 0x0

    move-object/from16 v1, p0

    move-object/from16 v20, v9

    goto/16 :goto_11

    :cond_7
    move-object/from16 v20, v9

    const/4 v5, 0x1

    const/4 v13, 0x0

    move-object/from16 v1, p0

    .line 326
    :goto_9
    invoke-virtual/range {v20 .. v20}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v8
    :try_end_e
    .catch Ljava/net/ProtocolException; {:try_start_e .. :try_end_e} :catch_10
    .catch Ljava/net/MalformedURLException; {:try_start_e .. :try_end_e} :catch_16
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_13
    .catchall {:try_start_e .. :try_end_e} :catchall_5

    .line 328
    :try_start_f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "doInBack \u041a\u043e\u0434\u041e\u0442\u0432\u0435\u0442\u0430 \u0414\u041e output.close() "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {v20 .. v20}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_f
    .catch Ljava/net/ProtocolException; {:try_start_f .. :try_end_f} :catch_f
    .catch Ljava/net/MalformedURLException; {:try_start_f .. :try_end_f} :catch_e
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_13
    .catchall {:try_start_f .. :try_end_f} :catchall_5

    .line 332
    :try_start_10
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "doInBack \u041a\u043e\u0434\u041e\u0442\u0432\u0435\u0442\u0430 \u041f\u041e\u0421\u041b\u0415 output.close() "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {v20 .. v20}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_10
    .catch Ljava/net/ProtocolException; {:try_start_10 .. :try_end_10} :catch_d
    .catch Ljava/net/MalformedURLException; {:try_start_10 .. :try_end_10} :catch_c
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_b
    .catchall {:try_start_10 .. :try_end_10} :catchall_4

    move-object/from16 v16, v6

    goto/16 :goto_13

    :catchall_4
    move-exception v0

    move-object/from16 v16, v6

    const/4 v13, 0x1

    goto :goto_c

    :catch_b
    move-object/from16 v16, v6

    const/4 v13, 0x1

    goto/16 :goto_25

    :catch_c
    move-object/from16 v16, v6

    move v10, v8

    move v8, v15

    const/4 v7, 0x1

    goto/16 :goto_29

    :catch_d
    move-exception v0

    move-object/from16 v16, v6

    move v10, v8

    move v8, v15

    const/4 v7, 0x1

    goto/16 :goto_2d

    :catch_e
    move-object/from16 v16, v6

    move v10, v8

    goto :goto_f

    :catch_f
    move-exception v0

    move-object/from16 v16, v6

    move v10, v8

    goto :goto_12

    :catchall_5
    move-exception v0

    goto :goto_b

    :catch_10
    move-exception v0

    goto :goto_11

    :catchall_6
    move-exception v0

    move-object/from16 v20, v9

    :goto_a
    const/4 v13, 0x0

    :goto_b
    move-object/from16 v16, v6

    :goto_c
    move-object v6, v0

    goto/16 :goto_32

    :catch_11
    move-object/from16 v20, v9

    :catch_12
    const/4 v13, 0x0

    :catch_13
    :goto_d
    move-object/from16 v16, v6

    goto/16 :goto_25

    :catch_14
    move-object/from16 v20, v9

    :catch_15
    const/4 v13, 0x0

    :catch_16
    :goto_e
    move-object/from16 v16, v6

    :goto_f
    move v8, v15

    const/4 v7, 0x0

    goto/16 :goto_29

    :catch_17
    move-exception v0

    move-object/from16 v20, v9

    :goto_10
    const/4 v13, 0x0

    :goto_11
    move-object/from16 v16, v6

    :goto_12
    move v8, v15

    const/4 v7, 0x0

    goto/16 :goto_2d

    :catchall_7
    move-exception v0

    move-object/from16 v20, v9

    const/4 v13, 0x0

    move-object v6, v0

    goto/16 :goto_19

    :catch_18
    move-object/from16 v20, v9

    const/4 v13, 0x0

    goto/16 :goto_1c

    :catch_19
    move-object/from16 v20, v9

    const/4 v13, 0x0

    move v8, v15

    const/4 v7, 0x0

    goto/16 :goto_20

    :catch_1a
    move-exception v0

    move-object/from16 v20, v9

    const/4 v13, 0x0

    move v8, v15

    const/4 v7, 0x0

    goto/16 :goto_24

    :catchall_8
    move-exception v0

    move-object/from16 v20, v9

    const/4 v13, 0x0

    move-object v6, v0

    goto/16 :goto_18

    :catch_1b
    move-object/from16 v20, v9

    const/4 v13, 0x0

    goto/16 :goto_1b

    :catch_1c
    move-object/from16 v20, v9

    const/4 v13, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    goto/16 :goto_20

    :catch_1d
    move-exception v0

    move-object/from16 v20, v9

    const/4 v13, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    goto/16 :goto_24

    :catchall_9
    move-exception v0

    move-object/from16 v20, v9

    const/4 v13, 0x0

    move-object v6, v0

    goto/16 :goto_17

    :catch_1e
    move-object/from16 v20, v9

    goto/16 :goto_1

    :catch_1f
    move-object/from16 v20, v9

    const/4 v13, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    goto/16 :goto_1f

    :catch_20
    move-exception v0

    move-object/from16 v20, v9

    const/4 v13, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    goto/16 :goto_23

    :cond_8
    move-object/from16 v20, v9

    const/4 v13, 0x0

    move v8, v10

    const/4 v5, 0x0

    const/4 v11, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    .line 353
    :goto_13
    invoke-static {v4, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v16, :cond_9

    .line 357
    :try_start_11
    invoke-virtual/range {v16 .. v16}, Ljava/io/BufferedOutputStream;->flush()V

    .line 358
    invoke-virtual/range {v16 .. v16}, Ljava/io/BufferedOutputStream;->close()V

    goto :goto_14

    :catch_21
    move-exception v0

    goto :goto_15

    :cond_9
    :goto_14
    if-eqz v14, :cond_a

    .line 361
    invoke-virtual {v14}, Ljava/io/OutputStream;->flush()V

    .line 362
    invoke-virtual {v14}, Ljava/io/OutputStream;->close()V

    :cond_a
    if-eqz v11, :cond_b

    .line 365
    invoke-virtual {v11}, Ljava/io/InputStream;->close()V

    :cond_b
    if-eqz v20, :cond_c

    .line 367
    invoke-virtual/range {v20 .. v20}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_11} :catch_21

    goto :goto_16

    .line 371
    :goto_15
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 375
    :cond_c
    :goto_16
    iget-object v0, v1, Ling/galgaev/quran/download/DownloadInetFile;->isDB:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    and-int/2addr v0, v5

    if-eqz v0, :cond_d

    .line 377
    iget-object v0, v1, Ling/galgaev/quran/download/DownloadInetFile;->pathToFile:Ljava/lang/String;

    invoke-direct {v1, v0}, Ling/galgaev/quran/download/DownloadInetFile;->unZip(Ljava/lang/String;)V

    :cond_d
    int-to-long v5, v15

    .line 380
    iget-wide v9, v1, Ling/galgaev/quran/download/DownloadInetFile;->currentFileSize:J

    invoke-direct {v1, v5, v6, v9, v10}, Ling/galgaev/quran/download/DownloadInetFile;->isFileSizeNormally(JJ)Z

    move-result v0

    if-nez v0, :cond_13

    const/16 v3, -0x3e8

    return v3

    :catch_22
    move-object/from16 v20, v9

    const/4 v13, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    goto :goto_1e

    :catch_23
    move-exception v0

    move-object/from16 v20, v9

    const/4 v13, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    goto :goto_22

    :catchall_a
    move-exception v0

    move-object/from16 v20, v9

    const/4 v13, 0x0

    move-object v6, v0

    const/4 v11, 0x0

    :goto_17
    const/4 v14, 0x0

    :goto_18
    const/4 v15, 0x0

    :goto_19
    const/16 v16, 0x0

    goto/16 :goto_32

    :catch_24
    move-object/from16 v20, v9

    const/4 v13, 0x0

    const/4 v11, 0x0

    :goto_1a
    const/4 v14, 0x0

    :goto_1b
    const/4 v15, 0x0

    :goto_1c
    const/16 v16, 0x0

    goto :goto_25

    :catch_25
    move-object/from16 v20, v9

    const/4 v13, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_1d
    const/4 v10, 0x0

    :goto_1e
    const/4 v11, 0x0

    :goto_1f
    const/4 v14, 0x0

    :goto_20
    const/16 v16, 0x0

    goto/16 :goto_29

    :catch_26
    move-exception v0

    move-object/from16 v20, v9

    const/4 v13, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_21
    const/4 v10, 0x0

    :goto_22
    const/4 v11, 0x0

    :goto_23
    const/4 v14, 0x0

    :goto_24
    const/16 v16, 0x0

    goto/16 :goto_2d

    :catchall_b
    move-exception v0

    const/4 v13, 0x0

    move-object v6, v0

    const/4 v11, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v20, 0x0

    goto/16 :goto_32

    :catch_27
    const/4 v13, 0x0

    const/4 v11, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v20, 0x0

    :goto_25
    const/16 v8, -0x64

    .line 353
    invoke-static {v4, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v16, :cond_e

    .line 357
    :try_start_12
    invoke-virtual/range {v16 .. v16}, Ljava/io/BufferedOutputStream;->flush()V

    .line 358
    invoke-virtual/range {v16 .. v16}, Ljava/io/BufferedOutputStream;->close()V

    goto :goto_26

    :catch_28
    move-exception v0

    goto :goto_27

    :cond_e
    :goto_26
    if-eqz v14, :cond_f

    .line 361
    invoke-virtual {v14}, Ljava/io/OutputStream;->flush()V

    .line 362
    invoke-virtual {v14}, Ljava/io/OutputStream;->close()V

    :cond_f
    if-eqz v11, :cond_10

    .line 365
    invoke-virtual {v11}, Ljava/io/InputStream;->close()V

    :cond_10
    if-eqz v20, :cond_11

    .line 367
    invoke-virtual/range {v20 .. v20}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_12} :catch_28

    goto :goto_28

    .line 371
    :goto_27
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 375
    :cond_11
    :goto_28
    iget-object v0, v1, Ling/galgaev/quran/download/DownloadInetFile;->isDB:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    and-int/2addr v0, v13

    if-eqz v0, :cond_12

    .line 377
    iget-object v0, v1, Ling/galgaev/quran/download/DownloadInetFile;->pathToFile:Ljava/lang/String;

    invoke-direct {v1, v0}, Ling/galgaev/quran/download/DownloadInetFile;->unZip(Ljava/lang/String;)V

    :cond_12
    int-to-long v6, v15

    .line 380
    iget-wide v9, v1, Ling/galgaev/quran/download/DownloadInetFile;->currentFileSize:J

    invoke-direct {v1, v6, v7, v9, v10}, Ling/galgaev/quran/download/DownloadInetFile;->isFileSizeNormally(JJ)Z

    move-result v0

    if-nez v0, :cond_13

    const/16 v3, -0x3e8

    return v3

    .line 384
    :cond_13
    invoke-static {v4, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_31

    :catch_29
    const/4 v13, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v20, 0x0

    :goto_29
    :try_start_13
    const-string v0, "doInBack = MalformedURLException"

    .line 343
    invoke-static {v4, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_c

    .line 353
    invoke-static {v4, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v16, :cond_14

    .line 357
    :try_start_14
    invoke-virtual/range {v16 .. v16}, Ljava/io/BufferedOutputStream;->flush()V

    .line 358
    invoke-virtual/range {v16 .. v16}, Ljava/io/BufferedOutputStream;->close()V

    goto :goto_2a

    :catch_2a
    move-exception v0

    goto :goto_2b

    :cond_14
    :goto_2a
    if-eqz v14, :cond_15

    .line 361
    invoke-virtual {v14}, Ljava/io/OutputStream;->flush()V

    .line 362
    invoke-virtual {v14}, Ljava/io/OutputStream;->close()V

    :cond_15
    if-eqz v11, :cond_16

    .line 365
    invoke-virtual {v11}, Ljava/io/InputStream;->close()V

    :cond_16
    if-eqz v20, :cond_17

    .line 367
    invoke-virtual/range {v20 .. v20}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_14} :catch_2a

    goto :goto_2c

    .line 371
    :goto_2b
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 375
    :cond_17
    :goto_2c
    iget-object v0, v1, Ling/galgaev/quran/download/DownloadInetFile;->isDB:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    and-int/2addr v0, v7

    if-eqz v0, :cond_18

    .line 377
    iget-object v0, v1, Ling/galgaev/quran/download/DownloadInetFile;->pathToFile:Ljava/lang/String;

    invoke-direct {v1, v0}, Ling/galgaev/quran/download/DownloadInetFile;->unZip(Ljava/lang/String;)V

    :cond_18
    int-to-long v6, v8

    .line 380
    iget-wide v8, v1, Ling/galgaev/quran/download/DownloadInetFile;->currentFileSize:J

    invoke-direct {v1, v6, v7, v8, v9}, Ling/galgaev/quran/download/DownloadInetFile;->isFileSizeNormally(JJ)Z

    move-result v0

    if-nez v0, :cond_1e

    const/16 v3, -0x3e8

    return v3

    :catch_2b
    move-exception v0

    const/4 v13, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v20, 0x0

    :goto_2d
    :try_start_15
    const-string v6, "doInBack = "

    .line 340
    invoke-virtual {v0}, Ljava/net/ProtocolException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Ling/galgaev/quran/common/Log;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_c

    .line 353
    invoke-static {v4, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v16, :cond_19

    .line 357
    :try_start_16
    invoke-virtual/range {v16 .. v16}, Ljava/io/BufferedOutputStream;->flush()V

    .line 358
    invoke-virtual/range {v16 .. v16}, Ljava/io/BufferedOutputStream;->close()V

    goto :goto_2e

    :catch_2c
    move-exception v0

    goto :goto_2f

    :cond_19
    :goto_2e
    if-eqz v14, :cond_1a

    .line 361
    invoke-virtual {v14}, Ljava/io/OutputStream;->flush()V

    .line 362
    invoke-virtual {v14}, Ljava/io/OutputStream;->close()V

    :cond_1a
    if-eqz v11, :cond_1b

    .line 365
    invoke-virtual {v11}, Ljava/io/InputStream;->close()V

    :cond_1b
    if-eqz v20, :cond_1c

    .line 367
    invoke-virtual/range {v20 .. v20}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_16} :catch_2c

    goto :goto_30

    .line 371
    :goto_2f
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 375
    :cond_1c
    :goto_30
    iget-object v0, v1, Ling/galgaev/quran/download/DownloadInetFile;->isDB:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    and-int/2addr v0, v7

    if-eqz v0, :cond_1d

    .line 377
    iget-object v0, v1, Ling/galgaev/quran/download/DownloadInetFile;->pathToFile:Ljava/lang/String;

    invoke-direct {v1, v0}, Ling/galgaev/quran/download/DownloadInetFile;->unZip(Ljava/lang/String;)V

    :cond_1d
    int-to-long v6, v8

    .line 380
    iget-wide v8, v1, Ling/galgaev/quran/download/DownloadInetFile;->currentFileSize:J

    invoke-direct {v1, v6, v7, v8, v9}, Ling/galgaev/quran/download/DownloadInetFile;->isFileSizeNormally(JJ)Z

    move-result v0

    if-nez v0, :cond_1e

    const/16 v3, -0x3e8

    return v3

    .line 384
    :cond_1e
    invoke-static {v4, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    move v8, v10

    :goto_31
    return v8

    :catchall_c
    move-exception v0

    move-object v6, v0

    move v13, v7

    move v15, v8

    .line 353
    :goto_32
    invoke-static {v4, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v16, :cond_1f

    .line 357
    :try_start_17
    invoke-virtual/range {v16 .. v16}, Ljava/io/BufferedOutputStream;->flush()V

    .line 358
    invoke-virtual/range {v16 .. v16}, Ljava/io/BufferedOutputStream;->close()V

    goto :goto_33

    :catch_2d
    move-exception v0

    goto :goto_34

    :cond_1f
    :goto_33
    if-eqz v14, :cond_20

    .line 361
    invoke-virtual {v14}, Ljava/io/OutputStream;->flush()V

    .line 362
    invoke-virtual {v14}, Ljava/io/OutputStream;->close()V

    :cond_20
    if-eqz v11, :cond_21

    .line 365
    invoke-virtual {v11}, Ljava/io/InputStream;->close()V

    :cond_21
    if-eqz v20, :cond_22

    .line 367
    invoke-virtual/range {v20 .. v20}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_17} :catch_2d

    goto :goto_35

    .line 371
    :goto_34
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 375
    :cond_22
    :goto_35
    iget-object v0, v1, Ling/galgaev/quran/download/DownloadInetFile;->isDB:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    and-int/2addr v0, v13

    if-eqz v0, :cond_23

    .line 377
    iget-object v0, v1, Ling/galgaev/quran/download/DownloadInetFile;->pathToFile:Ljava/lang/String;

    invoke-direct {v1, v0}, Ling/galgaev/quran/download/DownloadInetFile;->unZip(Ljava/lang/String;)V

    :cond_23
    int-to-long v7, v15

    .line 380
    iget-wide v9, v1, Ling/galgaev/quran/download/DownloadInetFile;->currentFileSize:J

    invoke-direct {v1, v7, v8, v9, v10}, Ling/galgaev/quran/download/DownloadInetFile;->isFileSizeNormally(JJ)Z

    move-result v0

    if-nez v0, :cond_24

    const/16 v3, -0x3e8

    return v3

    .line 384
    :cond_24
    invoke-static {v4, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 385
    goto :goto_37

    :goto_36
    throw v6

    :goto_37
    goto :goto_36
.end method

.method private okHttp(Ljava/lang/String;)Ljava/lang/Integer;
    .locals 19

    move-object/from16 v1, p0

    const-string v2, " "

    const-string v3, " finally finally finally finally target "

    const-string v4, "myLogs"

    .line 88
    new-instance v0, Lokhttp3/OkHttpClient;

    invoke-direct {v0}, Lokhttp3/OkHttpClient;-><init>()V

    .line 89
    new-instance v5, Lokhttp3/Request$Builder;

    invoke-direct {v5}, Lokhttp3/Request$Builder;-><init>()V

    move-object/from16 v6, p1

    invoke-virtual {v5, v6}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v5

    invoke-virtual {v5}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    move-result-object v5

    invoke-virtual {v5}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v5

    invoke-virtual {v0, v5}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    .line 93
    :try_start_0
    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    .line 95
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v5

    .line 96
    invoke-virtual {v5}, Lokhttp3/ResponseBody;->source()Lokio/BufferedSource;

    move-result-object v6

    .line 97
    iget-object v7, v1, Ling/galgaev/quran/download/DownloadInetFile;->isBrokenFile:Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    const-wide/16 v8, 0x0

    if-eqz v7, :cond_0

    .line 98
    iget-wide v10, v1, Ling/galgaev/quran/download/DownloadInetFile;->currentFileSize:J

    invoke-interface {v6, v10, v11}, Lokio/BufferedSource;->skip(J)V

    .line 99
    iget-wide v6, v1, Ling/galgaev/quran/download/DownloadInetFile;->currentFileSize:J

    goto :goto_0

    :cond_0
    move-wide v6, v8

    .line 102
    :goto_0
    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v10

    const/16 v11, 0xc8

    if-eq v10, v11, :cond_2

    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v10

    const/16 v11, 0xc9

    if-ne v10, v11, :cond_1

    goto :goto_1

    .line 165
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0421\u0435\u0440\u0432\u0435\u0440 \u043e\u0442\u0432\u0435\u0442\u0438\u043b - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 166
    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    return-object v0

    :cond_2
    :goto_1
    const/4 v10, 0x0

    .line 111
    :try_start_1
    invoke-virtual {v5}, Lokhttp3/ResponseBody;->byteStream()Ljava/io/InputStream;

    move-result-object v10

    const/16 v5, 0x1000

    new-array v5, v5, [B

    .line 115
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v11

    invoke-virtual {v11}, Lokhttp3/ResponseBody;->contentLength()J

    move-result-wide v11
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 119
    :try_start_2
    new-instance v13, Ljava/io/FileOutputStream;

    iget-object v14, v1, Ling/galgaev/quran/download/DownloadInetFile;->pathToFile:Ljava/lang/String;

    iget-object v15, v1, Ling/galgaev/quran/download/DownloadInetFile;->isBrokenFile:Ljava/lang/Boolean;

    invoke-virtual {v15}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v15

    invoke-direct {v13, v14, v15}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;Z)V

    const/4 v14, 0x1

    new-array v15, v14, [Ljava/lang/Long;

    .line 121
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v16

    const/4 v8, 0x0

    aput-object v16, v15, v8

    invoke-virtual {v1, v15}, Ling/galgaev/quran/download/DownloadInetFile;->publishProgress([Ljava/lang/Object;)V

    const-wide/16 v17, 0x0

    .line 123
    :goto_2
    invoke-virtual {v10, v5}, Ljava/io/InputStream;->read([B)I

    move-result v9

    const/4 v15, -0x1

    if-ne v9, v15, :cond_5

    .line 144
    invoke-virtual {v13}, Ljava/io/OutputStream;->flush()V

    .line 145
    invoke-virtual {v13}, Ljava/io/OutputStream;->close()V

    .line 147
    iget-object v5, v1, Ling/galgaev/quran/download/DownloadInetFile;->isDB:Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 148
    iget-object v5, v1, Ling/galgaev/quran/download/DownloadInetFile;->pathToFile:Ljava/lang/String;

    invoke-direct {v1, v5}, Ling/galgaev/quran/download/DownloadInetFile;->unZip(Ljava/lang/String;)V

    .line 150
    :cond_3
    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 156
    :try_start_3
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 157
    invoke-direct {v1, v11, v12, v6, v7}, Ling/galgaev/quran/download/DownloadInetFile;->isFileSizeNormally(JJ)Z

    if-eqz v10, :cond_4

    .line 160
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    :cond_4
    return-object v0

    .line 127
    :cond_5
    :try_start_4
    invoke-virtual {v13, v5, v8, v9}, Ljava/io/OutputStream;->write([BII)V

    int-to-long v8, v9

    add-long/2addr v6, v8

    const-wide/16 v8, 0x64

    mul-long v8, v8, v6

    .line 131
    div-long/2addr v8, v11

    cmp-long v15, v8, v17

    if-lez v15, :cond_6

    new-array v15, v14, [Ljava/lang/Long;

    .line 133
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v16

    const/16 v17, 0x0

    aput-object v16, v15, v17

    invoke-virtual {v1, v15}, Ling/galgaev/quran/download/DownloadInetFile;->publishProgress([Ljava/lang/Object;)V

    goto :goto_3

    :cond_6
    const/16 v17, 0x0

    .line 137
    :goto_3
    invoke-virtual/range {p0 .. p0}, Ling/galgaev/quran/download/DownloadInetFile;->isCancelled()Z

    move-result v15

    if-eqz v15, :cond_8

    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0444\u0430\u0439\u043b\u0430 - \u041e\u0422\u041c\u0415\u041d\u0410 "

    .line 138
    invoke-static {v4, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v0, -0x64

    .line 140
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 156
    :try_start_5
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 157
    invoke-direct {v1, v11, v12, v6, v7}, Ling/galgaev/quran/download/DownloadInetFile;->isFileSizeNormally(JJ)Z

    if-eqz v10, :cond_7

    .line 160
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_2

    :cond_7
    return-object v0

    :cond_8
    move-wide/from16 v17, v8

    const/4 v8, 0x0

    goto/16 :goto_2

    :catchall_0
    move-exception v0

    goto :goto_5

    :catch_0
    move-wide v8, v11

    goto :goto_4

    :catchall_1
    move-exception v0

    const-wide/16 v11, 0x0

    goto :goto_5

    :catch_1
    const-wide/16 v8, 0x0

    :goto_4
    :try_start_6
    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0444\u0430\u0439\u043b\u0430 - IOException ignore "

    .line 152
    invoke-static {v4, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v0, 0x91

    .line 153
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 156
    :try_start_7
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 157
    invoke-direct {v1, v8, v9, v6, v7}, Ling/galgaev/quran/download/DownloadInetFile;->isFileSizeNormally(JJ)Z

    if-eqz v10, :cond_9

    .line 160
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V

    :cond_9
    return-object v0

    :catchall_2
    move-exception v0

    move-wide v11, v8

    .line 156
    :goto_5
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 157
    invoke-direct {v1, v11, v12, v6, v7}, Ling/galgaev/quran/download/DownloadInetFile;->isFileSizeNormally(JJ)Z

    if-eqz v10, :cond_a

    .line 160
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V

    .line 162
    :cond_a
    throw v0
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_2

    :catch_2
    move-exception v0

    const-string v2, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0438 \u0444\u0430\u0439\u043b\u0430 - IOException \u043d\u0435 \u043f\u043e\u0448\u043b\u043e"

    .line 169
    invoke-static {v4, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 170
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    const/16 v0, 0x69

    .line 171
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method private unZip(Ljava/lang/String;)V
    .locals 10

    const-string v0, "/"

    const-string v1, "myLogs"

    const-string v2, "ZipOpen"

    .line 397
    invoke-static {v1, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 401
    :try_start_0
    new-instance v2, Ljava/util/zip/ZipFile;

    invoke-direct {v2, p1}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V

    .line 403
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 404
    new-instance v4, Ljava/util/zip/ZipInputStream;

    invoke-direct {v4, v3}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    const-string v3, "ZipStart"

    .line 410
    invoke-static {v1, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 411
    :goto_0
    invoke-virtual {v4}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v3

    if-eqz v3, :cond_1

    const-string v5, "while"

    .line 412
    invoke-static {v1, v5}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 417
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 418
    invoke-virtual {v5}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v5

    .line 420
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "fileOUT "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 422
    new-instance v6, Ljava/io/FileOutputStream;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v6, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    .line 425
    new-instance v3, Ljava/io/BufferedOutputStream;

    invoke-direct {v3, v6}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    const/16 v5, 0x400

    new-array v7, v5, [B

    :goto_1
    const/4 v8, 0x0

    .line 430
    invoke-virtual {v4, v7, v8, v5}, Ljava/util/zip/ZipInputStream;->read([BII)I

    move-result v9

    if-ltz v9, :cond_0

    .line 431
    invoke-virtual {v3, v7, v8, v9}, Ljava/io/BufferedOutputStream;->write([BII)V

    goto :goto_1

    .line 439
    :cond_0
    invoke-virtual {v4}, Ljava/util/zip/ZipInputStream;->closeEntry()V

    .line 440
    invoke-virtual {v3}, Ljava/io/BufferedOutputStream;->close()V

    .line 441
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V

    goto :goto_0

    .line 444
    :cond_1
    invoke-virtual {v4}, Ljava/util/zip/ZipInputStream;->close()V

    .line 445
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->close()V

    .line 448
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 449
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 451
    iget-object p1, p0, Ling/galgaev/quran/download/DownloadInetFile;->isComeFromActivity:Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_2

    .line 452
    iget-object p1, p0, Ling/galgaev/quran/download/DownloadInetFile;->ctx:Landroid/content/Context;

    check-cast p1, Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-virtual {p1}, Ling/galgaev/quran/service/Quran_Audio_Service;->playNOW()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    .line 455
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

    :cond_2
    :goto_2
    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/String;)Ljava/lang/Integer;
    .locals 2

    .line 80
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    const/4 v0, 0x0

    .line 81
    aget-object p1, p1, v0

    invoke-direct {p0, p1}, Ling/galgaev/quran/download/DownloadInetFile;->okHttp(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    .line 83
    :cond_0
    invoke-direct {p0, p1}, Ling/galgaev/quran/download/DownloadInetFile;->newZapros([Ljava/lang/String;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 33
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Ling/galgaev/quran/download/DownloadInetFile;->doInBackground([Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method protected onCancelled()V
    .locals 2

    .line 220
    invoke-super {p0}, Landroid/os/AsyncTask;->onCancelled()V

    .line 221
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " \u041e\u0422\u041c\u0415\u041d\u0410 \u0417\u0410\u0414\u0410\u0427\u0418 \u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0438 \u0444\u0430\u0439\u043b\u0430  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/download/DownloadInetFile;->pathToFile:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 222
    iget-object v0, p0, Ling/galgaev/quran/download/DownloadInetFile;->complete_runAction:Ling/galgaev/quran/intrface/DownloadSteps;

    if-eqz v0, :cond_0

    .line 223
    invoke-interface {v0}, Ling/galgaev/quran/intrface/DownloadSteps;->onCancelled()V

    :cond_0
    return-void
.end method

.method protected onPostExecute(Ljava/lang/Integer;)V
    .locals 1

    .line 214
    iget-object v0, p0, Ling/galgaev/quran/download/DownloadInetFile;->complete_runAction:Ling/galgaev/quran/intrface/DownloadSteps;

    if-eqz v0, :cond_0

    .line 215
    invoke-interface {v0, p1}, Ling/galgaev/quran/intrface/DownloadSteps;->onDowloadComplite(Ljava/lang/Integer;)V

    :cond_0
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 33
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Ling/galgaev/quran/download/DownloadInetFile;->onPostExecute(Ljava/lang/Integer;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 6

    .line 61
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    .line 63
    iget-object v0, p0, Ling/galgaev/quran/download/DownloadInetFile;->complete_runAction:Ling/galgaev/quran/intrface/DownloadSteps;

    if-eqz v0, :cond_0

    .line 64
    invoke-interface {v0}, Ling/galgaev/quran/intrface/DownloadSteps;->onStart()V

    .line 67
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/download/DownloadInetFile;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    iget-object v1, p0, Ling/galgaev/quran/download/DownloadInetFile;->pathToFile:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ling/galgaev/quran/download/MyFileChecker;->checkHashFile(Ljava/lang/String;)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    const-string v4, "myLogs"

    cmp-long v5, v0, v2

    if-lez v5, :cond_1

    const-string v2, "_____------_____\u0414\u043e\u0433\u0440\u0443\u0436\u0430\u044e \u0431\u0438\u0442\u044b\u0439 \u0444\u0430\u0439\u043b "

    .line 70
    invoke-static {v4, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x1

    .line 71
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iput-object v2, p0, Ling/galgaev/quran/download/DownloadInetFile;->isBrokenFile:Ljava/lang/Boolean;

    .line 72
    iput-wide v0, p0, Ling/galgaev/quran/download/DownloadInetFile;->currentFileSize:J

    .line 74
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "------ \u0444\u0430\u0439\u043b\u0430 \u0431\u0438\u0442\u044b\u0439? "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " \u043a\u0430\u0447\u0430\u0435\u043c \u0441 \u0431\u0430\u0439\u0442\u0430 "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v0, p0, Ling/galgaev/quran/download/DownloadInetFile;->currentFileSize:J

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected varargs onProgressUpdate([Ljava/lang/Long;)V
    .locals 1

    .line 202
    iget-object v0, p0, Ling/galgaev/quran/download/DownloadInetFile;->complete_runAction:Ling/galgaev/quran/intrface/DownloadSteps;

    if-eqz v0, :cond_0

    .line 203
    invoke-interface {v0, p1}, Ling/galgaev/quran/intrface/DownloadSteps;->onProgress([Ljava/lang/Long;)V

    :cond_0
    return-void
.end method

.method protected bridge synthetic onProgressUpdate([Ljava/lang/Object;)V
    .locals 0

    .line 33
    check-cast p1, [Ljava/lang/Long;

    invoke-virtual {p0, p1}, Ling/galgaev/quran/download/DownloadInetFile;->onProgressUpdate([Ljava/lang/Long;)V

    return-void
.end method

.method public setDownloadListner(Ling/galgaev/quran/intrface/DownloadSteps;)V
    .locals 0

    .line 207
    iput-object p1, p0, Ling/galgaev/quran/download/DownloadInetFile;->complete_runAction:Ling/galgaev/quran/intrface/DownloadSteps;

    return-void
.end method
