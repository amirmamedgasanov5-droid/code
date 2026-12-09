.class public Ling/galgaev/quran/download/DownloadInetFileOld;
.super Landroid/os/AsyncTask;
.source "DownloadInetFileOld.java"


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
.field audioFileType:Ljava/lang/String;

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

    .line 43
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const-string v0, ""

    .line 31
    iput-object v0, p0, Ling/galgaev/quran/download/DownloadInetFileOld;->audioFileType:Ljava/lang/String;

    const/4 v0, 0x0

    .line 32
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/download/DownloadInetFileOld;->isDB:Ljava/lang/Boolean;

    iput-object v0, p0, Ling/galgaev/quran/download/DownloadInetFileOld;->isBrokenFile:Ljava/lang/Boolean;

    iput-object v0, p0, Ling/galgaev/quran/download/DownloadInetFileOld;->isComeFromActivity:Ljava/lang/Boolean;

    .line 44
    iput-object p2, p0, Ling/galgaev/quran/download/DownloadInetFileOld;->pathToFile:Ljava/lang/String;

    .line 45
    iput-object p1, p0, Ling/galgaev/quran/download/DownloadInetFileOld;->ctx:Landroid/content/Context;

    .line 46
    new-instance p2, Ling/galgaev/quran/download/MyFileChecker;

    invoke-direct {p2, p1}, Ling/galgaev/quran/download/MyFileChecker;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Ling/galgaev/quran/download/DownloadInetFileOld;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Boolean;)V
    .locals 1

    .line 49
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const-string v0, ""

    .line 31
    iput-object v0, p0, Ling/galgaev/quran/download/DownloadInetFileOld;->audioFileType:Ljava/lang/String;

    const/4 v0, 0x0

    .line 32
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/download/DownloadInetFileOld;->isDB:Ljava/lang/Boolean;

    iput-object v0, p0, Ling/galgaev/quran/download/DownloadInetFileOld;->isBrokenFile:Ljava/lang/Boolean;

    iput-object v0, p0, Ling/galgaev/quran/download/DownloadInetFileOld;->isComeFromActivity:Ljava/lang/Boolean;

    .line 50
    iput-object p2, p0, Ling/galgaev/quran/download/DownloadInetFileOld;->pathToFile:Ljava/lang/String;

    .line 51
    iput-object p1, p0, Ling/galgaev/quran/download/DownloadInetFileOld;->ctx:Landroid/content/Context;

    .line 52
    iput-object p3, p0, Ling/galgaev/quran/download/DownloadInetFileOld;->isDB:Ljava/lang/Boolean;

    .line 54
    new-instance p2, Ling/galgaev/quran/download/MyFileChecker;

    invoke-direct {p2, p1}, Ling/galgaev/quran/download/MyFileChecker;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Ling/galgaev/quran/download/DownloadInetFileOld;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    return-void
.end method

.method private newZapros([Ljava/lang/String;)I
    .locals 22

    move-object/from16 v1, p0

    const-string v2, "\u0411\u0438\u0442\u044b\u0439 \u0424\u0430\u0439\u043b \u0414\u043e\u0433\u0440\u0443\u0436\u0435\u043d "

    const-string v3, "\u0417\u0410\u0413\u0420\u0423\u0417\u041a\u0410 \u0411\u042b\u041b\u0410 \u041f\u0420\u0415\u0420\u0412\u0410\u041d\u0410 \u0420\u0430\u0437\u043c\u0435\u0440 "

    const-string v4, "DownloadInetFile finally \u041a\u041e\u041d\u0415\u0426"

    const-string v5, " finally;"

    const-string v6, " \u0432\u043c\u0435\u0441\u0442\u043e "

    const-string v7, "myLogs"

    const-string v0, " & & & \u041d\u041e\u0412\u042b\u0419 \u0417\u0410\u041f\u0420\u041e\u0421"

    .line 203
    invoke-static {v7, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v10, 0x1

    const/4 v11, 0x0

    .line 215
    :try_start_0
    new-instance v0, Ljava/net/URL;

    aget-object v12, p1, v11

    invoke-direct {v0, v12}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 218
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, " & & &  url "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v7, v12}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 220
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Ljava/net/HttpURLConnection;
    :try_end_0
    .catch Ljava/net/ProtocolException; {:try_start_0 .. :try_end_0} :catch_38
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_36
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_34
    .catchall {:try_start_0 .. :try_end_0} :catchall_d

    .line 222
    :try_start_1
    invoke-virtual {v12, v10}, Ljava/net/HttpURLConnection;->setDoInput(Z)V

    const-string v0, "GET"

    .line 223
    invoke-virtual {v12, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 224
    invoke-virtual {v12, v11}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    const/16 v0, 0x2710

    .line 228
    invoke-virtual {v12, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/16 v0, 0x3a98

    .line 229
    invoke-virtual {v12, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 230
    invoke-virtual {v12, v10}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 231
    invoke-virtual {v12, v11}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    const-string v0, " & & & setReadTimeout"

    .line 233
    invoke-static {v7, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 247
    iget-wide v13, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->currentFileSize:J
    :try_end_1
    .catch Ljava/net/ProtocolException; {:try_start_1 .. :try_end_1} :catch_33
    .catch Ljava/net/MalformedURLException; {:try_start_1 .. :try_end_1} :catch_32
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_31
    .catchall {:try_start_1 .. :try_end_1} :catchall_c

    const-wide/16 v15, 0x0

    cmp-long v0, v13, v15

    if-lez v0, :cond_0

    :try_start_2
    const-string v0, "Accept-Ranges"

    .line 249
    invoke-virtual {v12, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v13, "bytes"

    invoke-virtual {v0, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_2
    .catch Ljava/net/ProtocolException; {:try_start_2 .. :try_end_2} :catch_5
    .catch Ljava/net/MalformedURLException; {:try_start_2 .. :try_end_2} :catch_4
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v0, :cond_0

    const/16 v13, 0x566a    # 3.1E-41f

    :try_start_3
    const-string v0, "Range"

    .line 253
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "bytes="

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v9, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->currentFileSize:J

    invoke-virtual {v14, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, "-"

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v12, v0, v9}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "& & & \u041d\u041e\u0412\u042b\u0419 \u0417\u0410\u041f\u0420\u041e\u0421 = \u0414\u041e\u0413\u0420\u0423\u0416\u0410\u042e \u0424\u0410\u0419\u041b"

    .line 254
    invoke-static {v7, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/net/ProtocolException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/net/MalformedURLException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_4

    :catch_0
    move-object/from16 v18, v12

    const/16 v12, 0x566a    # 3.1E-41f

    goto :goto_1

    :catch_1
    move-object/from16 v18, v12

    const/4 v10, 0x0

    const/16 v12, 0x566a    # 3.1E-41f

    goto :goto_2

    :catch_2
    move-exception v0

    move-object/from16 v18, v12

    const/4 v10, 0x0

    const/16 v12, 0x566a    # 3.1E-41f

    goto :goto_3

    :catchall_0
    move-exception v0

    move-object v9, v0

    move-object/from16 v18, v12

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_0
    const/16 v16, 0x0

    goto/16 :goto_22

    :catch_3
    move-object/from16 v18, v12

    const/4 v12, 0x0

    :goto_1
    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    goto/16 :goto_24

    :catch_4
    move-object/from16 v18, v12

    const/4 v10, 0x0

    const/4 v12, 0x0

    :goto_2
    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    goto/16 :goto_26

    :catch_5
    move-exception v0

    move-object/from16 v18, v12

    const/4 v10, 0x0

    const/4 v12, 0x0

    :goto_3
    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    goto/16 :goto_28

    :cond_0
    const/4 v13, 0x0

    :goto_4
    :try_start_4
    const-string v0, " & & &  NOW - conection.connect()"

    .line 258
    invoke-static {v7, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 261
    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->connect()V

    .line 262
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "doInBack \u0417\u0430\u043f\u0440\u0430\u0448\u0438\u0432\u0430\u0435\u043c\u044b\u0439 \u0430\u0434\u0440\u0435\u0441 "

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v9, p1, v11

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 265
    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v9
    :try_end_4
    .catch Ljava/net/ProtocolException; {:try_start_4 .. :try_end_4} :catch_30
    .catch Ljava/net/MalformedURLException; {:try_start_4 .. :try_end_4} :catch_2f
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2e
    .catchall {:try_start_4 .. :try_end_4} :catchall_c

    .line 267
    :try_start_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "doInBack \u041a\u043e\u0434\u041e\u0442\u0432\u0435\u0442\u0430 \u0441\u0435\u0440\u0432\u0435\u0440\u0430 \u0414\u041e "

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v0, 0xce

    if-ne v9, v0, :cond_1

    const/4 v0, 0x1

    goto :goto_5

    :cond_1
    const/4 v0, 0x0

    :goto_5
    const/16 v10, 0xc8

    if-ne v9, v10, :cond_2

    const/4 v10, 0x1

    goto :goto_6

    :cond_2
    const/4 v10, 0x0

    :goto_6
    or-int/2addr v0, v10

    if-eqz v0, :cond_7

    .line 272
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u0421\u0435\u0440\u0432\u0435\u0440 \u043e\u0442\u0434\u0430\u0435\u0442 \u0444\u0430\u0439\u043b "

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 275
    new-instance v10, Ljava/io/BufferedInputStream;

    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-direct {v10, v0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_5
    .catch Ljava/net/ProtocolException; {:try_start_5 .. :try_end_5} :catch_2d
    .catch Ljava/net/MalformedURLException; {:try_start_5 .. :try_end_5} :catch_2c
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2b
    .catchall {:try_start_5 .. :try_end_5} :catchall_c

    .line 278
    :try_start_6
    iget-wide v13, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->currentFileSize:J
    :try_end_6
    .catch Ljava/net/ProtocolException; {:try_start_6 .. :try_end_6} :catch_29
    .catch Ljava/net/MalformedURLException; {:try_start_6 .. :try_end_6} :catch_28
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_27
    .catchall {:try_start_6 .. :try_end_6} :catchall_b

    cmp-long v0, v13, v15

    if-nez v0, :cond_3

    :try_start_7
    new-instance v0, Ljava/io/FileOutputStream;

    iget-object v13, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->pathToFile:Ljava/lang/String;

    invoke-direct {v0, v13}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V
    :try_end_7
    .catch Ljava/net/ProtocolException; {:try_start_7 .. :try_end_7} :catch_8
    .catch Ljava/net/MalformedURLException; {:try_start_7 .. :try_end_7} :catch_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_6
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_7

    :catchall_1
    move-exception v0

    move-object v9, v0

    move-object v15, v10

    move-object/from16 v18, v12

    const/4 v13, 0x0

    const/4 v14, 0x0

    goto/16 :goto_0

    :catch_6
    move-object v15, v10

    move-object/from16 v18, v12

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    move v12, v9

    goto/16 :goto_29

    :catch_7
    move-object v15, v10

    move-object/from16 v18, v12

    const/4 v10, 0x0

    const/4 v13, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    move v12, v9

    goto/16 :goto_2e

    :catch_8
    move-exception v0

    move-object v15, v10

    move-object/from16 v18, v12

    const/4 v10, 0x0

    const/4 v13, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    move v12, v9

    goto/16 :goto_33

    :cond_3
    :try_start_8
    new-instance v0, Ljava/io/FileOutputStream;

    iget-object v13, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->pathToFile:Ljava/lang/String;

    const/4 v14, 0x1

    invoke-direct {v0, v13, v14}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;Z)V
    :try_end_8
    .catch Ljava/net/ProtocolException; {:try_start_8 .. :try_end_8} :catch_29
    .catch Ljava/net/MalformedURLException; {:try_start_8 .. :try_end_8} :catch_28
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_27
    .catchall {:try_start_8 .. :try_end_8} :catchall_b

    :goto_7
    move-object v13, v0

    .line 284
    :try_start_9
    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result v14
    :try_end_9
    .catch Ljava/net/ProtocolException; {:try_start_9 .. :try_end_9} :catch_26
    .catch Ljava/net/MalformedURLException; {:try_start_9 .. :try_end_9} :catch_25
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_24
    .catchall {:try_start_9 .. :try_end_9} :catchall_a

    .line 286
    :try_start_a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "doInBack \u0420\u0430\u0437\u043c\u0435\u0440 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u0430 "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, "  \u0420\u0430\u0437\u043c\u0435\u0440 \u0444\u0430\u0439\u043b\u0430 "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_a
    .catch Ljava/net/ProtocolException; {:try_start_a .. :try_end_a} :catch_23
    .catch Ljava/net/MalformedURLException; {:try_start_a .. :try_end_a} :catch_22
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_21
    .catchall {:try_start_a .. :try_end_a} :catchall_9

    move-object/from16 v18, v12

    :try_start_b
    iget-wide v11, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->currentFileSize:J

    invoke-virtual {v0, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 288
    new-instance v8, Ljava/io/BufferedOutputStream;

    const/16 v0, 0x400

    invoke-direct {v8, v13, v0}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V
    :try_end_b
    .catch Ljava/net/ProtocolException; {:try_start_b .. :try_end_b} :catch_20
    .catch Ljava/net/MalformedURLException; {:try_start_b .. :try_end_b} :catch_1f
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_1e
    .catchall {:try_start_b .. :try_end_b} :catchall_8

    :try_start_c
    new-array v11, v0, [B

    move-wide/from16 v19, v15

    :goto_8
    const/4 v12, 0x0

    .line 294
    invoke-virtual {v10, v11, v12, v0}, Ljava/io/InputStream;->read([BII)I

    move-result v15
    :try_end_c
    .catch Ljava/net/ProtocolException; {:try_start_c .. :try_end_c} :catch_1d
    .catch Ljava/net/MalformedURLException; {:try_start_c .. :try_end_c} :catch_19
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_15
    .catchall {:try_start_c .. :try_end_c} :catchall_7

    int-to-long v0, v15

    const-wide/16 v15, 0x0

    cmp-long v17, v0, v15

    if-ltz v17, :cond_6

    long-to-int v15, v0

    .line 295
    :try_start_d
    invoke-virtual {v8, v11, v12, v15}, Ljava/io/BufferedOutputStream;->write([BII)V
    :try_end_d
    .catch Ljava/net/ProtocolException; {:try_start_d .. :try_end_d} :catch_d
    .catch Ljava/net/MalformedURLException; {:try_start_d .. :try_end_d} :catch_c
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_b
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    move-wide v15, v0

    move-object/from16 v21, v8

    move v12, v9

    move-object/from16 v1, p0

    .line 296
    :try_start_e
    iget-wide v8, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->currentFileSize:J

    add-long/2addr v8, v15

    iput-wide v8, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->currentFileSize:J

    .line 298
    iget-wide v8, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->currentFileSize:J
    :try_end_e
    .catch Ljava/net/ProtocolException; {:try_start_e .. :try_end_e} :catch_a
    .catch Ljava/net/MalformedURLException; {:try_start_e .. :try_end_e} :catch_1a
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_16
    .catchall {:try_start_e .. :try_end_e} :catchall_3

    const-wide/16 v15, 0x64

    mul-long v8, v8, v15

    move-object v15, v10

    move-object v0, v11

    int-to-long v10, v14

    :try_start_f
    div-long/2addr v8, v10

    long-to-int v9, v8

    int-to-long v8, v9

    cmp-long v10, v8, v19

    if-lez v10, :cond_4

    const/4 v10, 0x1

    new-array v11, v10, [Ljava/lang/Long;

    .line 301
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10
    :try_end_f
    .catch Ljava/net/ProtocolException; {:try_start_f .. :try_end_f} :catch_9
    .catch Ljava/net/MalformedURLException; {:try_start_f .. :try_end_f} :catch_1b
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_17
    .catchall {:try_start_f .. :try_end_f} :catchall_2

    const/16 v16, 0x0

    :try_start_10
    aput-object v10, v11, v16

    invoke-virtual {v1, v11}, Ling/galgaev/quran/download/DownloadInetFileOld;->publishProgress([Ljava/lang/Object;)V

    goto :goto_9

    :cond_4
    const/16 v16, 0x0

    .line 310
    :goto_9
    invoke-virtual/range {p0 .. p0}, Ling/galgaev/quran/download/DownloadInetFileOld;->isCancelled()Z

    move-result v10

    if-eqz v10, :cond_5

    goto :goto_a

    :cond_5
    move-object v11, v0

    move-wide/from16 v19, v8

    move v9, v12

    move-object v10, v15

    move-object/from16 v8, v21

    const/16 v0, 0x400

    goto :goto_8

    :catchall_2
    move-exception v0

    goto/16 :goto_c

    :catch_9
    move-exception v0

    goto/16 :goto_11

    :catchall_3
    move-exception v0

    goto/16 :goto_b

    :catch_a
    move-exception v0

    goto/16 :goto_10

    :catchall_4
    move-exception v0

    const/16 v16, 0x0

    move-object/from16 v1, p0

    move-object/from16 v21, v8

    move-object v15, v10

    goto/16 :goto_d

    :catch_b
    const/16 v16, 0x0

    move-object/from16 v1, p0

    move-object/from16 v21, v8

    move v12, v9

    move-object v15, v10

    goto/16 :goto_e

    :catch_c
    const/16 v16, 0x0

    move-object/from16 v1, p0

    move-object/from16 v21, v8

    move v12, v9

    move-object v15, v10

    goto/16 :goto_f

    :catch_d
    move-exception v0

    const/16 v16, 0x0

    move-object/from16 v1, p0

    move-object/from16 v21, v8

    move v12, v9

    move-object v15, v10

    goto/16 :goto_12

    :cond_6
    const/16 v16, 0x0

    move-object/from16 v1, p0

    move-object/from16 v21, v8

    move v12, v9

    move-object v15, v10

    .line 314
    :goto_a
    invoke-virtual/range {v18 .. v18}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v11
    :try_end_10
    .catch Ljava/net/ProtocolException; {:try_start_10 .. :try_end_10} :catch_14
    .catch Ljava/net/MalformedURLException; {:try_start_10 .. :try_end_10} :catch_1c
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_18
    .catchall {:try_start_10 .. :try_end_10} :catchall_6

    .line 316
    :try_start_11
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "doInBack \u041a\u043e\u0434\u041e\u0442\u0432\u0435\u0442\u0430 \u0414\u041e output.close() "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {v18 .. v18}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_11
    .catch Ljava/net/ProtocolException; {:try_start_11 .. :try_end_11} :catch_13
    .catch Ljava/net/MalformedURLException; {:try_start_11 .. :try_end_11} :catch_12
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_6

    .line 320
    :try_start_12
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "doInBack \u041a\u043e\u0434\u041e\u0442\u0432\u0435\u0442\u0430 \u041f\u041e\u0421\u041b\u0415 output.close() "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {v18 .. v18}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_12
    .catch Ljava/net/ProtocolException; {:try_start_12 .. :try_end_12} :catch_10
    .catch Ljava/net/MalformedURLException; {:try_start_12 .. :try_end_12} :catch_f
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_e
    .catchall {:try_start_12 .. :try_end_12} :catchall_5

    move-object/from16 v17, v21

    const/4 v8, 0x1

    goto/16 :goto_19

    :catchall_5
    move-exception v0

    move-object v9, v0

    move-object/from16 v17, v21

    const/4 v11, 0x1

    goto/16 :goto_39

    :catch_e
    move v12, v11

    move-object/from16 v17, v21

    const/4 v11, 0x1

    goto/16 :goto_29

    :catch_f
    move v12, v11

    move v11, v14

    move-object/from16 v17, v21

    const/4 v10, 0x1

    goto/16 :goto_2e

    :catch_10
    move-exception v0

    move v12, v11

    move v11, v14

    move-object/from16 v17, v21

    const/4 v10, 0x1

    goto/16 :goto_33

    :catch_11
    move v12, v11

    goto :goto_e

    :catch_12
    move v12, v11

    goto :goto_f

    :catch_13
    move-exception v0

    move v12, v11

    goto :goto_12

    :catchall_6
    move-exception v0

    goto :goto_d

    :catch_14
    move-exception v0

    goto :goto_12

    :catchall_7
    move-exception v0

    move-object/from16 v21, v8

    :goto_b
    move-object v15, v10

    :goto_c
    const/16 v16, 0x0

    :goto_d
    move-object v9, v0

    move-object/from16 v17, v21

    const/4 v11, 0x0

    goto/16 :goto_39

    :catch_15
    move-object/from16 v21, v8

    move v12, v9

    :catch_16
    move-object v15, v10

    :catch_17
    const/16 v16, 0x0

    :catch_18
    :goto_e
    move-object/from16 v17, v21

    const/4 v11, 0x0

    goto/16 :goto_29

    :catch_19
    move-object/from16 v21, v8

    move v12, v9

    :catch_1a
    move-object v15, v10

    :catch_1b
    const/16 v16, 0x0

    :catch_1c
    :goto_f
    move v11, v14

    move-object/from16 v17, v21

    const/4 v10, 0x0

    goto/16 :goto_2e

    :catch_1d
    move-exception v0

    move-object/from16 v21, v8

    move v12, v9

    :goto_10
    move-object v15, v10

    :goto_11
    const/16 v16, 0x0

    :goto_12
    move v11, v14

    move-object/from16 v17, v21

    const/4 v10, 0x0

    goto/16 :goto_33

    :catchall_8
    move-exception v0

    move-object v15, v10

    goto :goto_13

    :catch_1e
    move v12, v9

    move-object v15, v10

    const/16 v16, 0x0

    goto :goto_14

    :catch_1f
    move v12, v9

    move-object v15, v10

    const/16 v16, 0x0

    goto :goto_15

    :catch_20
    move-exception v0

    move v12, v9

    move-object v15, v10

    const/16 v16, 0x0

    goto :goto_16

    :catchall_9
    move-exception v0

    move-object v15, v10

    move-object/from16 v18, v12

    :goto_13
    const/16 v16, 0x0

    move-object v9, v0

    const/4 v11, 0x0

    goto/16 :goto_22

    :catch_21
    move-object v15, v10

    move-object/from16 v18, v12

    const/16 v16, 0x0

    move v12, v9

    :goto_14
    const/4 v11, 0x0

    goto/16 :goto_24

    :catch_22
    move-object v15, v10

    move-object/from16 v18, v12

    const/16 v16, 0x0

    move v12, v9

    :goto_15
    move v11, v14

    const/4 v10, 0x0

    goto/16 :goto_26

    :catch_23
    move-exception v0

    move-object v15, v10

    move-object/from16 v18, v12

    const/16 v16, 0x0

    move v12, v9

    :goto_16
    move v11, v14

    const/4 v10, 0x0

    goto/16 :goto_28

    :catchall_a
    move-exception v0

    move-object v15, v10

    move-object/from16 v18, v12

    const/16 v16, 0x0

    move-object v9, v0

    const/4 v11, 0x0

    goto :goto_17

    :catch_24
    move-object v15, v10

    move-object/from16 v18, v12

    const/16 v16, 0x0

    move v12, v9

    const/4 v11, 0x0

    goto :goto_18

    :catch_25
    move-object v15, v10

    move-object/from16 v18, v12

    const/16 v16, 0x0

    move v12, v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    goto/16 :goto_26

    :catch_26
    move-exception v0

    move-object v15, v10

    move-object/from16 v18, v12

    const/16 v16, 0x0

    move v12, v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    goto/16 :goto_28

    :catchall_b
    move-exception v0

    move-object v15, v10

    move-object/from16 v18, v12

    const/16 v16, 0x0

    move-object v9, v0

    const/4 v11, 0x0

    const/4 v13, 0x0

    :goto_17
    const/4 v14, 0x0

    goto/16 :goto_22

    :catch_27
    move-object v15, v10

    move-object/from16 v18, v12

    const/16 v16, 0x0

    move v12, v9

    const/4 v11, 0x0

    const/4 v13, 0x0

    :goto_18
    const/4 v14, 0x0

    goto/16 :goto_24

    :catch_28
    move-object v15, v10

    move-object/from16 v18, v12

    const/16 v16, 0x0

    move v12, v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    goto/16 :goto_26

    :catch_29
    move-exception v0

    move-object v15, v10

    move-object/from16 v18, v12

    const/16 v16, 0x0

    move v12, v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    goto/16 :goto_28

    :cond_7
    move-object/from16 v18, v12

    const/16 v16, 0x0

    move v12, v9

    move v11, v12

    const/4 v8, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    .line 341
    :goto_19
    invoke-static {v7, v5}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v17, :cond_8

    .line 345
    :try_start_13
    invoke-virtual/range {v17 .. v17}, Ljava/io/BufferedOutputStream;->flush()V

    .line 346
    invoke-virtual/range {v17 .. v17}, Ljava/io/BufferedOutputStream;->close()V

    goto :goto_1a

    :catch_2a
    move-exception v0

    goto :goto_1b

    :cond_8
    :goto_1a
    if-eqz v13, :cond_9

    .line 349
    invoke-virtual {v13}, Ljava/io/OutputStream;->flush()V

    .line 350
    invoke-virtual {v13}, Ljava/io/OutputStream;->close()V

    :cond_9
    if-eqz v15, :cond_a

    .line 353
    invoke-virtual {v15}, Ljava/io/InputStream;->close()V

    :cond_a
    if-eqz v18, :cond_b

    .line 355
    invoke-virtual/range {v18 .. v18}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_13} :catch_2a

    goto :goto_1c

    .line 359
    :goto_1b
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 363
    :cond_b
    :goto_1c
    iget-object v0, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->isDB:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    and-int/2addr v0, v8

    if-eqz v0, :cond_c

    .line 365
    iget-object v0, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->pathToFile:Ljava/lang/String;

    invoke-direct {v1, v0}, Ling/galgaev/quran/download/DownloadInetFileOld;->unZip(Ljava/lang/String;)V

    .line 369
    :cond_c
    iget-object v0, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->isDB:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v5, 0x1

    xor-int/2addr v0, v5

    if-lez v14, :cond_d

    const/16 v16, 0x1

    :cond_d
    and-int v0, v0, v16

    if-eqz v0, :cond_f

    .line 370
    new-instance v0, Ljava/io/File;

    iget-object v5, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->pathToFile:Ljava/lang/String;

    invoke-direct {v0, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 372
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v8

    add-int/lit16 v5, v14, -0x400

    int-to-long v12, v5

    cmp-long v5, v8, v12

    if-gez v5, :cond_e

    .line 374
    iget-object v2, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    iget-object v4, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->pathToFile:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v8

    invoke-virtual {v2, v4, v8, v9}, Ling/galgaev/quran/download/MyFileChecker;->saveHashBrokenFile(Ljava/lang/String;J)V

    .line 375
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    :goto_1d
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :goto_1e
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, -0x3e8

    return v2

    .line 380
    :cond_e
    iget-object v3, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->isBrokenFile:Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_f

    .line 381
    iget-object v3, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    iget-object v5, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->pathToFile:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ling/galgaev/quran/download/MyFileChecker;->deleteDatafromPref_FileRecovered(Ljava/lang/String;)V

    .line 382
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v8

    invoke-virtual {v3, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 388
    :cond_f
    invoke-static {v7, v4}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    move v12, v11

    goto/16 :goto_38

    :catch_2b
    move-object/from16 v18, v12

    const/16 v16, 0x0

    move v12, v9

    goto :goto_1f

    :catch_2c
    move-object/from16 v18, v12

    const/16 v16, 0x0

    move v12, v9

    goto :goto_20

    :catch_2d
    move-exception v0

    move-object/from16 v18, v12

    const/16 v16, 0x0

    move v12, v9

    goto :goto_21

    :catch_2e
    move-object/from16 v18, v12

    const/16 v16, 0x0

    move v12, v13

    :goto_1f
    const/4 v11, 0x0

    goto :goto_23

    :catch_2f
    move-object/from16 v18, v12

    const/16 v16, 0x0

    move v12, v13

    :goto_20
    const/4 v10, 0x0

    const/4 v11, 0x0

    goto :goto_25

    :catch_30
    move-exception v0

    move-object/from16 v18, v12

    const/16 v16, 0x0

    move v12, v13

    :goto_21
    const/4 v10, 0x0

    const/4 v11, 0x0

    goto :goto_27

    :catchall_c
    move-exception v0

    move-object/from16 v18, v12

    const/16 v16, 0x0

    move-object v9, v0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_22
    const/16 v17, 0x0

    goto/16 :goto_39

    :catch_31
    move-object/from16 v18, v12

    const/16 v16, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_23
    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_24
    const/16 v17, 0x0

    goto :goto_29

    :catch_32
    move-object/from16 v18, v12

    const/16 v16, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_25
    const/4 v13, 0x0

    const/4 v15, 0x0

    :goto_26
    const/16 v17, 0x0

    goto/16 :goto_2e

    :catch_33
    move-exception v0

    move-object/from16 v18, v12

    const/16 v16, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_27
    const/4 v13, 0x0

    const/4 v15, 0x0

    :goto_28
    const/16 v17, 0x0

    goto/16 :goto_33

    :catchall_d
    move-exception v0

    const/16 v16, 0x0

    move-object v9, v0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    goto/16 :goto_39

    :catch_34
    const/16 v16, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    .line 341
    :goto_29
    invoke-static {v7, v5}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v17, :cond_10

    .line 345
    :try_start_14
    invoke-virtual/range {v17 .. v17}, Ljava/io/BufferedOutputStream;->flush()V

    .line 346
    invoke-virtual/range {v17 .. v17}, Ljava/io/BufferedOutputStream;->close()V

    goto :goto_2a

    :catch_35
    move-exception v0

    goto :goto_2b

    :cond_10
    :goto_2a
    if-eqz v13, :cond_11

    .line 349
    invoke-virtual {v13}, Ljava/io/OutputStream;->flush()V

    .line 350
    invoke-virtual {v13}, Ljava/io/OutputStream;->close()V

    :cond_11
    if-eqz v15, :cond_12

    .line 353
    invoke-virtual {v15}, Ljava/io/InputStream;->close()V

    :cond_12
    if-eqz v18, :cond_13

    .line 355
    invoke-virtual/range {v18 .. v18}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_14} :catch_35

    goto :goto_2c

    .line 359
    :goto_2b
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 363
    :cond_13
    :goto_2c
    iget-object v0, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->isDB:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    and-int/2addr v0, v11

    if-eqz v0, :cond_14

    .line 365
    iget-object v0, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->pathToFile:Ljava/lang/String;

    invoke-direct {v1, v0}, Ling/galgaev/quran/download/DownloadInetFileOld;->unZip(Ljava/lang/String;)V

    .line 369
    :cond_14
    iget-object v0, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->isDB:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v5, 0x1

    xor-int/2addr v0, v5

    if-lez v14, :cond_15

    const/16 v16, 0x1

    :cond_15
    and-int v0, v0, v16

    if-eqz v0, :cond_17

    .line 370
    new-instance v0, Ljava/io/File;

    iget-object v5, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->pathToFile:Ljava/lang/String;

    invoke-direct {v0, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 372
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v9

    add-int/lit16 v5, v14, -0x400

    move/from16 p1, v12

    int-to-long v11, v5

    cmp-long v5, v9, v11

    if-gez v5, :cond_16

    .line 374
    iget-object v2, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    iget-object v4, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->pathToFile:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v9

    invoke-virtual {v2, v4, v9, v10}, Ling/galgaev/quran/download/MyFileChecker;->saveHashBrokenFile(Ljava/lang/String;J)V

    .line 375
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    goto/16 :goto_1d

    .line 380
    :cond_16
    iget-object v3, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->isBrokenFile:Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_18

    .line 381
    iget-object v3, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    iget-object v5, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->pathToFile:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ling/galgaev/quran/download/MyFileChecker;->deleteDatafromPref_FileRecovered(Ljava/lang/String;)V

    .line 382
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v8

    invoke-virtual {v3, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2d

    :cond_17
    move/from16 p1, v12

    .line 388
    :cond_18
    :goto_2d
    invoke-static {v7, v4}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    move/from16 v12, p1

    goto/16 :goto_38

    :catch_36
    const/16 v16, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    :goto_2e
    :try_start_15
    const-string v0, "doInBack = MalformedURLException"

    .line 331
    invoke-static {v7, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_e

    .line 341
    invoke-static {v7, v5}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v17, :cond_19

    .line 345
    :try_start_16
    invoke-virtual/range {v17 .. v17}, Ljava/io/BufferedOutputStream;->flush()V

    .line 346
    invoke-virtual/range {v17 .. v17}, Ljava/io/BufferedOutputStream;->close()V

    goto :goto_2f

    :catch_37
    move-exception v0

    goto :goto_30

    :cond_19
    :goto_2f
    if-eqz v13, :cond_1a

    .line 349
    invoke-virtual {v13}, Ljava/io/OutputStream;->flush()V

    .line 350
    invoke-virtual {v13}, Ljava/io/OutputStream;->close()V

    :cond_1a
    if-eqz v15, :cond_1b

    .line 353
    invoke-virtual {v15}, Ljava/io/InputStream;->close()V

    :cond_1b
    if-eqz v18, :cond_1c

    .line 355
    invoke-virtual/range {v18 .. v18}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_16} :catch_37

    goto :goto_31

    .line 359
    :goto_30
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 363
    :cond_1c
    :goto_31
    iget-object v0, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->isDB:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    and-int/2addr v0, v10

    if-eqz v0, :cond_1d

    .line 365
    iget-object v0, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->pathToFile:Ljava/lang/String;

    invoke-direct {v1, v0}, Ling/galgaev/quran/download/DownloadInetFileOld;->unZip(Ljava/lang/String;)V

    .line 369
    :cond_1d
    iget-object v0, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->isDB:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v5, 0x1

    xor-int/2addr v0, v5

    if-lez v11, :cond_1e

    const/16 v16, 0x1

    :cond_1e
    and-int v0, v0, v16

    if-eqz v0, :cond_27

    .line 370
    new-instance v0, Ljava/io/File;

    iget-object v5, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->pathToFile:Ljava/lang/String;

    invoke-direct {v0, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 372
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v9

    add-int/lit16 v5, v11, -0x400

    int-to-long v13, v5

    cmp-long v5, v9, v13

    if-gez v5, :cond_1f

    .line 374
    iget-object v2, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    iget-object v4, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->pathToFile:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v9

    invoke-virtual {v2, v4, v9, v10}, Ling/galgaev/quran/download/MyFileChecker;->saveHashBrokenFile(Ljava/lang/String;J)V

    .line 375
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    :goto_32
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto/16 :goto_1e

    .line 380
    :cond_1f
    iget-object v3, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->isBrokenFile:Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_27

    .line 381
    iget-object v3, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    iget-object v5, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->pathToFile:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ling/galgaev/quran/download/MyFileChecker;->deleteDatafromPref_FileRecovered(Ljava/lang/String;)V

    .line 382
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    goto/16 :goto_37

    :catch_38
    move-exception v0

    const/16 v16, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    :goto_33
    :try_start_17
    const-string v9, "doInBack = "

    .line 328
    invoke-virtual {v0}, Ljava/net/ProtocolException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Ling/galgaev/quran/common/Log;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_e

    .line 341
    invoke-static {v7, v5}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v17, :cond_20

    .line 345
    :try_start_18
    invoke-virtual/range {v17 .. v17}, Ljava/io/BufferedOutputStream;->flush()V

    .line 346
    invoke-virtual/range {v17 .. v17}, Ljava/io/BufferedOutputStream;->close()V

    goto :goto_34

    :catch_39
    move-exception v0

    goto :goto_35

    :cond_20
    :goto_34
    if-eqz v13, :cond_21

    .line 349
    invoke-virtual {v13}, Ljava/io/OutputStream;->flush()V

    .line 350
    invoke-virtual {v13}, Ljava/io/OutputStream;->close()V

    :cond_21
    if-eqz v15, :cond_22

    .line 353
    invoke-virtual {v15}, Ljava/io/InputStream;->close()V

    :cond_22
    if-eqz v18, :cond_23

    .line 355
    invoke-virtual/range {v18 .. v18}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_18
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_18} :catch_39

    goto :goto_36

    .line 359
    :goto_35
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 363
    :cond_23
    :goto_36
    iget-object v0, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->isDB:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    and-int/2addr v0, v10

    if-eqz v0, :cond_24

    .line 365
    iget-object v0, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->pathToFile:Ljava/lang/String;

    invoke-direct {v1, v0}, Ling/galgaev/quran/download/DownloadInetFileOld;->unZip(Ljava/lang/String;)V

    .line 369
    :cond_24
    iget-object v0, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->isDB:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v5, 0x1

    xor-int/2addr v0, v5

    if-lez v11, :cond_25

    const/16 v16, 0x1

    :cond_25
    and-int v0, v0, v16

    if-eqz v0, :cond_27

    .line 370
    new-instance v0, Ljava/io/File;

    iget-object v5, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->pathToFile:Ljava/lang/String;

    invoke-direct {v0, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 372
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v9

    add-int/lit16 v5, v11, -0x400

    int-to-long v13, v5

    cmp-long v5, v9, v13

    if-gez v5, :cond_26

    .line 374
    iget-object v2, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    iget-object v4, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->pathToFile:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v9

    invoke-virtual {v2, v4, v9, v10}, Ling/galgaev/quran/download/MyFileChecker;->saveHashBrokenFile(Ljava/lang/String;J)V

    .line 375
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    goto/16 :goto_32

    .line 380
    :cond_26
    iget-object v3, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->isBrokenFile:Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_27

    .line 381
    iget-object v3, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    iget-object v5, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->pathToFile:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ling/galgaev/quran/download/MyFileChecker;->deleteDatafromPref_FileRecovered(Ljava/lang/String;)V

    .line 382
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    :goto_37
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v8

    invoke-virtual {v3, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 388
    :cond_27
    invoke-static {v7, v4}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_38
    return v12

    :catchall_e
    move-exception v0

    move-object v9, v0

    move v14, v11

    move v11, v10

    .line 341
    :goto_39
    invoke-static {v7, v5}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v17, :cond_28

    .line 345
    :try_start_19
    invoke-virtual/range {v17 .. v17}, Ljava/io/BufferedOutputStream;->flush()V

    .line 346
    invoke-virtual/range {v17 .. v17}, Ljava/io/BufferedOutputStream;->close()V

    goto :goto_3a

    :catch_3a
    move-exception v0

    goto :goto_3b

    :cond_28
    :goto_3a
    if-eqz v13, :cond_29

    .line 349
    invoke-virtual {v13}, Ljava/io/OutputStream;->flush()V

    .line 350
    invoke-virtual {v13}, Ljava/io/OutputStream;->close()V

    :cond_29
    if-eqz v15, :cond_2a

    .line 353
    invoke-virtual {v15}, Ljava/io/InputStream;->close()V

    :cond_2a
    if-eqz v18, :cond_2b

    .line 355
    invoke-virtual/range {v18 .. v18}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_19
    .catch Ljava/io/IOException; {:try_start_19 .. :try_end_19} :catch_3a

    goto :goto_3c

    .line 359
    :goto_3b
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 363
    :cond_2b
    :goto_3c
    iget-object v0, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->isDB:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    and-int/2addr v0, v11

    if-eqz v0, :cond_2c

    .line 365
    iget-object v0, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->pathToFile:Ljava/lang/String;

    invoke-direct {v1, v0}, Ling/galgaev/quran/download/DownloadInetFileOld;->unZip(Ljava/lang/String;)V

    .line 369
    :cond_2c
    iget-object v0, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->isDB:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v5, 0x1

    xor-int/2addr v0, v5

    if-lez v14, :cond_2d

    const/16 v16, 0x1

    :cond_2d
    and-int v0, v0, v16

    if-eqz v0, :cond_2f

    .line 370
    new-instance v0, Ljava/io/File;

    iget-object v5, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->pathToFile:Ljava/lang/String;

    invoke-direct {v0, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 372
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v10

    add-int/lit16 v5, v14, -0x400

    int-to-long v12, v5

    cmp-long v5, v10, v12

    if-gez v5, :cond_2e

    .line 374
    iget-object v2, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    iget-object v4, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->pathToFile:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v9

    invoke-virtual {v2, v4, v9, v10}, Ling/galgaev/quran/download/MyFileChecker;->saveHashBrokenFile(Ljava/lang/String;J)V

    .line 375
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    goto/16 :goto_1d

    .line 380
    :cond_2e
    iget-object v3, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->isBrokenFile:Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_2f

    .line 381
    iget-object v3, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    iget-object v5, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->pathToFile:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ling/galgaev/quran/download/MyFileChecker;->deleteDatafromPref_FileRecovered(Ljava/lang/String;)V

    .line 382
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v10

    invoke-virtual {v3, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 388
    :cond_2f
    invoke-static {v7, v4}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 389
    goto :goto_3e

    :goto_3d
    throw v9

    :goto_3e
    goto :goto_3d
.end method

.method private oldZAPROS([Ljava/lang/String;)I
    .locals 19

    move-object/from16 v1, p0

    const-string v2, "doInBack = "

    const-string v0, "myLogs"

    const-string v3, "& & & \u0421\u0422\u0410\u0420\u042b\u0419 \u0417\u0410\u041f\u0420\u041e\u0421"

    .line 399
    invoke-static {v0, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 405
    :try_start_0
    new-instance v6, Ljava/net/URL;

    aget-object v7, p1, v5

    invoke-direct {v6, v7}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 407
    invoke-virtual {v6}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v7

    check-cast v7, Ljava/net/HttpURLConnection;

    const/16 v8, 0x2710

    .line 408
    invoke-virtual {v7, v8}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 409
    invoke-virtual {v7, v8}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const-string v8, "GET"

    .line 411
    invoke-virtual {v7, v8}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 412
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->connect()V

    .line 413
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "doInBack \u0417\u0430\u043f\u0440\u0430\u0448\u0438\u0432\u0430\u0435\u043c\u044b\u0439 \u0430\u0434\u0440\u0435\u0441 "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v9, p1, v5

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 416
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v8
    :try_end_0
    .catch Ljava/net/ProtocolException; {:try_start_0 .. :try_end_0} :catch_11
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_10
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_f
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 418
    :try_start_1
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "doInBack \u041a\u043e\u0434\u041e\u0442\u0432\u0435\u0442\u0430 \u0441\u0435\u0440\u0432\u0435\u0440\u0430 \u0414\u041e "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v9}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v9, 0xc8

    if-ne v8, v9, :cond_2

    .line 424
    new-instance v9, Ljava/io/BufferedInputStream;

    invoke-virtual {v6}, Ljava/net/URL;->openStream()Ljava/io/InputStream;

    move-result-object v6

    invoke-direct {v9, v6}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 427
    new-instance v6, Ljava/io/FileOutputStream;

    iget-object v10, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->pathToFile:Ljava/lang/String;

    invoke-direct {v6, v10}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    .line 432
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result v10
    :try_end_1
    .catch Ljava/net/ProtocolException; {:try_start_1 .. :try_end_1} :catch_e
    .catch Ljava/net/MalformedURLException; {:try_start_1 .. :try_end_1} :catch_d
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_c
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 433
    :try_start_2
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "doInBack \u0420\u0430\u0437\u043c\u0435\u0440 \u0444\u0430\u0439\u043b\u0430 "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v0, v11}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v11, 0x1000

    new-array v11, v11, [B

    const-wide/16 v12, 0x0

    .line 438
    :goto_0
    invoke-virtual {v9, v11}, Ljava/io/InputStream;->read([B)I

    move-result v14
    :try_end_2
    .catch Ljava/net/ProtocolException; {:try_start_2 .. :try_end_2} :catch_b
    .catch Ljava/net/MalformedURLException; {:try_start_2 .. :try_end_2} :catch_a
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_9
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    const/4 v15, -0x1

    if-eq v14, v15, :cond_1

    move-object/from16 p1, v6

    int-to-long v5, v14

    add-long/2addr v12, v5

    if-lez v10, :cond_0

    :try_start_3
    new-array v5, v4, [Ljava/lang/Long;

    const-wide/16 v16, 0x64

    mul-long v16, v16, v12

    int-to-long v3, v10

    .line 444
    div-long v16, v16, v3

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3
    :try_end_3
    .catch Ljava/net/ProtocolException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/net/MalformedURLException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    const/4 v4, 0x0

    :try_start_4
    aput-object v3, v5, v4
    :try_end_4
    .catch Ljava/net/ProtocolException; {:try_start_4 .. :try_end_4} :catch_8
    .catch Ljava/net/MalformedURLException; {:try_start_4 .. :try_end_4} :catch_7
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_6
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    invoke-virtual {v1, v5}, Ling/galgaev/quran/download/DownloadInetFileOld;->publishProgress([Ljava/lang/Object;)V
    :try_end_5
    .catch Ljava/net/ProtocolException; {:try_start_5 .. :try_end_5} :catch_2
    .catch Ljava/net/MalformedURLException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catch_0
    move-exception v0

    move v5, v10

    const/4 v4, 0x0

    goto/16 :goto_9

    :catch_1
    move-exception v0

    move v5, v10

    const/4 v4, 0x0

    goto/16 :goto_b

    :catch_2
    move-exception v0

    move v5, v10

    const/4 v4, 0x0

    goto/16 :goto_d

    :cond_0
    :goto_1
    move-object/from16 v3, p1

    const/4 v4, 0x0

    .line 449
    :try_start_6
    invoke-virtual {v3, v11, v4, v14}, Ljava/io/OutputStream;->write([BII)V

    move-object v6, v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    goto :goto_0

    :cond_1
    move-object v3, v6

    const/4 v4, 0x0

    .line 454
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v5
    :try_end_6
    .catch Ljava/net/ProtocolException; {:try_start_6 .. :try_end_6} :catch_8
    .catch Ljava/net/MalformedURLException; {:try_start_6 .. :try_end_6} :catch_7
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 457
    :try_start_7
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "doInBack \u041a\u043e\u0434\u041e\u0442\u0432\u0435\u0442\u0430 \u041f\u041e\u0421\u041b\u0415 "

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v7

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 460
    invoke-virtual {v3}, Ljava/io/OutputStream;->flush()V

    const-string v7, " output.flush();"

    .line 461
    invoke-static {v0, v7}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 463
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V

    const-string v3, " output.close();"

    .line 464
    invoke-static {v0, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 465
    invoke-virtual {v9}, Ljava/io/InputStream;->close()V

    const-string v3, " input.close();"

    .line 466
    invoke-static {v0, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 469
    iget-object v0, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->isDB:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 470
    iget-object v0, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->pathToFile:Ljava/lang/String;

    invoke-direct {v1, v0}, Ling/galgaev/quran/download/DownloadInetFileOld;->unZip(Ljava/lang/String;)V
    :try_end_7
    .catch Ljava/net/ProtocolException; {:try_start_7 .. :try_end_7} :catch_5
    .catch Ljava/net/MalformedURLException; {:try_start_7 .. :try_end_7} :catch_4
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    goto :goto_5

    :catch_3
    move-exception v0

    move v8, v5

    goto :goto_2

    :catch_4
    move-exception v0

    move v8, v5

    goto :goto_3

    :catch_5
    move-exception v0

    move v8, v5

    goto :goto_4

    :catchall_0
    move-exception v0

    goto/16 :goto_10

    :catch_6
    move-exception v0

    goto :goto_2

    :catch_7
    move-exception v0

    goto :goto_3

    :catch_8
    move-exception v0

    goto :goto_4

    :catchall_1
    move-exception v0

    const/4 v4, 0x0

    goto/16 :goto_10

    :catch_9
    move-exception v0

    const/4 v4, 0x0

    :goto_2
    move v5, v10

    goto :goto_9

    :catch_a
    move-exception v0

    const/4 v4, 0x0

    :goto_3
    move v5, v10

    goto/16 :goto_b

    :catch_b
    move-exception v0

    const/4 v4, 0x0

    :goto_4
    move v5, v10

    goto/16 :goto_d

    :cond_2
    const/4 v4, 0x0

    move v5, v8

    const/4 v10, 0x0

    .line 485
    :cond_3
    :goto_5
    iget-object v0, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->isDB:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v2, 0x1

    xor-int/2addr v0, v2

    if-lez v10, :cond_4

    const/16 v18, 0x1

    goto :goto_6

    :cond_4
    const/16 v18, 0x0

    :goto_6
    and-int v0, v0, v18

    if-eqz v0, :cond_5

    .line 486
    new-instance v0, Ljava/io/File;

    iget-object v2, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->pathToFile:Ljava/lang/String;

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 488
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v2

    int-to-long v7, v10

    cmp-long v4, v2, v7

    if-gez v4, :cond_5

    .line 489
    :goto_7
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    :goto_8
    const/16 v2, -0x3e8

    return v2

    :cond_5
    move v8, v5

    goto/16 :goto_f

    :catch_c
    move-exception v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    goto :goto_9

    :catch_d
    move-exception v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    goto :goto_b

    :catch_e
    move-exception v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    goto :goto_d

    :catchall_2
    move-exception v0

    const/4 v4, 0x0

    const/4 v10, 0x0

    goto/16 :goto_10

    :catch_f
    move-exception v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v8, 0x0

    .line 481
    :goto_9
    :try_start_8
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Ling/galgaev/quran/common/Log;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 485
    iget-object v0, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->isDB:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v2, 0x1

    xor-int/2addr v0, v2

    if-lez v5, :cond_6

    const/16 v18, 0x1

    goto :goto_a

    :cond_6
    const/16 v18, 0x0

    :goto_a
    and-int v0, v0, v18

    if-eqz v0, :cond_9

    .line 486
    new-instance v0, Ljava/io/File;

    iget-object v2, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->pathToFile:Ljava/lang/String;

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 488
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v2

    int-to-long v4, v5

    cmp-long v7, v2, v4

    if-gez v7, :cond_9

    goto :goto_7

    :catch_10
    move-exception v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v8, 0x0

    .line 478
    :goto_b
    :try_start_9
    invoke-virtual {v0}, Ljava/net/MalformedURLException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Ling/galgaev/quran/common/Log;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    .line 485
    iget-object v0, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->isDB:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v2, 0x1

    xor-int/2addr v0, v2

    if-lez v5, :cond_7

    const/16 v18, 0x1

    goto :goto_c

    :cond_7
    const/16 v18, 0x0

    :goto_c
    and-int v0, v0, v18

    if-eqz v0, :cond_9

    .line 486
    new-instance v0, Ljava/io/File;

    iget-object v2, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->pathToFile:Ljava/lang/String;

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 488
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v2

    int-to-long v4, v5

    cmp-long v7, v2, v4

    if-gez v7, :cond_9

    goto :goto_7

    :catch_11
    move-exception v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v8, 0x0

    .line 475
    :goto_d
    :try_start_a
    invoke-virtual {v0}, Ljava/net/ProtocolException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Ling/galgaev/quran/common/Log;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    .line 485
    iget-object v0, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->isDB:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v2, 0x1

    xor-int/2addr v0, v2

    if-lez v5, :cond_8

    const/16 v18, 0x1

    goto :goto_e

    :cond_8
    const/16 v18, 0x0

    :goto_e
    and-int v0, v0, v18

    if-eqz v0, :cond_9

    .line 486
    new-instance v0, Ljava/io/File;

    iget-object v2, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->pathToFile:Ljava/lang/String;

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 488
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v2

    int-to-long v4, v5

    cmp-long v7, v2, v4

    if-gez v7, :cond_9

    goto/16 :goto_7

    :cond_9
    :goto_f
    return v8

    :catchall_3
    move-exception v0

    move v10, v5

    .line 485
    :goto_10
    iget-object v2, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->isDB:Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    const/4 v3, 0x1

    xor-int/2addr v2, v3

    if-lez v10, :cond_a

    goto :goto_11

    :cond_a
    const/4 v3, 0x0

    :goto_11
    and-int/2addr v2, v3

    if-eqz v2, :cond_b

    .line 486
    new-instance v2, Ljava/io/File;

    iget-object v3, v1, Ling/galgaev/quran/download/DownloadInetFileOld;->pathToFile:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 488
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    int-to-long v7, v10

    cmp-long v5, v3, v7

    if-gez v5, :cond_b

    .line 489
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    goto/16 :goto_8

    .line 495
    :cond_b
    goto :goto_13

    :goto_12
    throw v0

    :goto_13
    goto :goto_12
.end method

.method private unZip(Ljava/lang/String;)V
    .locals 10

    const-string v0, "/"

    const-string v1, "myLogs"

    const-string v2, "ZipOpen"

    .line 501
    invoke-static {v1, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 505
    :try_start_0
    new-instance v2, Ljava/util/zip/ZipFile;

    invoke-direct {v2, p1}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V

    .line 507
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 508
    new-instance v4, Ljava/util/zip/ZipInputStream;

    invoke-direct {v4, v3}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    const-string v3, "ZipStart"

    .line 514
    invoke-static {v1, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 515
    :goto_0
    invoke-virtual {v4}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v3

    if-eqz v3, :cond_1

    const-string v5, "while"

    .line 516
    invoke-static {v1, v5}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 522
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 523
    invoke-virtual {v5}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v5

    .line 525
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

    .line 527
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

    .line 530
    new-instance v3, Ljava/io/BufferedOutputStream;

    invoke-direct {v3, v6}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    const/16 v5, 0x400

    new-array v7, v5, [B

    :goto_1
    const/4 v8, 0x0

    .line 535
    invoke-virtual {v4, v7, v8, v5}, Ljava/util/zip/ZipInputStream;->read([BII)I

    move-result v9

    if-ltz v9, :cond_0

    .line 536
    invoke-virtual {v3, v7, v8, v9}, Ljava/io/BufferedOutputStream;->write([BII)V

    goto :goto_1

    .line 546
    :cond_0
    invoke-virtual {v4}, Ljava/util/zip/ZipInputStream;->closeEntry()V

    .line 547
    invoke-virtual {v3}, Ljava/io/BufferedOutputStream;->close()V

    .line 548
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V

    goto :goto_0

    .line 551
    :cond_1
    invoke-virtual {v4}, Ljava/util/zip/ZipInputStream;->close()V

    .line 552
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->close()V

    .line 555
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 556
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 558
    iget-object p1, p0, Ling/galgaev/quran/download/DownloadInetFileOld;->isComeFromActivity:Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_2

    .line 559
    iget-object p1, p0, Ling/galgaev/quran/download/DownloadInetFileOld;->ctx:Landroid/content/Context;

    check-cast p1, Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-virtual {p1}, Ling/galgaev/quran/service/Quran_Audio_Service;->playNOW()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    .line 562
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
    .locals 0

    .line 125
    invoke-direct {p0, p1}, Ling/galgaev/quran/download/DownloadInetFileOld;->newZapros([Ljava/lang/String;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 28
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Ling/galgaev/quran/download/DownloadInetFileOld;->doInBackground([Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method protected onCancelled()V
    .locals 2

    .line 178
    invoke-super {p0}, Landroid/os/AsyncTask;->onCancelled()V

    .line 179
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " \u041e\u0422\u041c\u0415\u041d\u0410 \u0417\u0410\u0414\u0410\u0427\u0418 \u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0438 \u0444\u0430\u0439\u043b\u0430  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/download/DownloadInetFileOld;->pathToFile:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 180
    iget-object v0, p0, Ling/galgaev/quran/download/DownloadInetFileOld;->complete_runAction:Ling/galgaev/quran/intrface/DownloadSteps;

    if-eqz v0, :cond_0

    .line 181
    invoke-interface {v0}, Ling/galgaev/quran/intrface/DownloadSteps;->onCancelled()V

    :cond_0
    return-void
.end method

.method protected onPostExecute(Ljava/lang/Integer;)V
    .locals 1

    .line 171
    iget-object v0, p0, Ling/galgaev/quran/download/DownloadInetFileOld;->complete_runAction:Ling/galgaev/quran/intrface/DownloadSteps;

    if-eqz v0, :cond_0

    .line 172
    invoke-interface {v0, p1}, Ling/galgaev/quran/intrface/DownloadSteps;->onDowloadComplite(Ljava/lang/Integer;)V

    :cond_0
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 28
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Ling/galgaev/quran/download/DownloadInetFileOld;->onPostExecute(Ljava/lang/Integer;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 6

    .line 69
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    .line 79
    iget-object v0, p0, Ling/galgaev/quran/download/DownloadInetFileOld;->complete_runAction:Ling/galgaev/quran/intrface/DownloadSteps;

    if-eqz v0, :cond_0

    .line 80
    invoke-interface {v0}, Ling/galgaev/quran/intrface/DownloadSteps;->onStart()V

    .line 106
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/download/DownloadInetFileOld;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    iget-object v1, p0, Ling/galgaev/quran/download/DownloadInetFileOld;->pathToFile:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ling/galgaev/quran/download/MyFileChecker;->checkHashFile(Ljava/lang/String;)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    const-string v4, "myLogs"

    cmp-long v5, v0, v2

    if-lez v5, :cond_1

    const-string v2, "_____------_____\u0414\u043e\u0433\u0440\u0443\u0436\u0430\u044e \u0431\u0438\u0442\u044b\u0439 \u0444\u0430\u0439\u043b "

    .line 109
    invoke-static {v4, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x1

    .line 110
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iput-object v2, p0, Ling/galgaev/quran/download/DownloadInetFileOld;->isBrokenFile:Ljava/lang/Boolean;

    .line 111
    iput-wide v0, p0, Ling/galgaev/quran/download/DownloadInetFileOld;->currentFileSize:J

    .line 113
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "------ \u0444\u0430\u0439\u043b\u0430 \u0431\u0438\u0442\u044b\u0439? "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " \u043a\u0430\u0447\u0430\u0435\u043c \u0441 \u0431\u0430\u0439\u0442\u0430 "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v0, p0, Ling/galgaev/quran/download/DownloadInetFileOld;->currentFileSize:J

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected varargs onProgressUpdate([Ljava/lang/Long;)V
    .locals 1

    .line 143
    iget-object v0, p0, Ling/galgaev/quran/download/DownloadInetFileOld;->complete_runAction:Ling/galgaev/quran/intrface/DownloadSteps;

    if-eqz v0, :cond_0

    .line 144
    invoke-interface {v0, p1}, Ling/galgaev/quran/intrface/DownloadSteps;->onProgress([Ljava/lang/Long;)V

    :cond_0
    return-void
.end method

.method protected bridge synthetic onProgressUpdate([Ljava/lang/Object;)V
    .locals 0

    .line 28
    check-cast p1, [Ljava/lang/Long;

    invoke-virtual {p0, p1}, Ling/galgaev/quran/download/DownloadInetFileOld;->onProgressUpdate([Ljava/lang/Long;)V

    return-void
.end method

.method public setDownloadListner(Ling/galgaev/quran/intrface/DownloadSteps;)V
    .locals 0

    .line 149
    iput-object p1, p0, Ling/galgaev/quran/download/DownloadInetFileOld;->complete_runAction:Ling/galgaev/quran/intrface/DownloadSteps;

    return-void
.end method
