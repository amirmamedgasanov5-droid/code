.class Ling/galgaev/quran/service/PNG_Paper_Service$Potok;
.super Ljava/lang/Object;
.source "PNG_Paper_Service.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/service/PNG_Paper_Service;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "Potok"
.end annotation


# instance fields
.field indxPotok:I

.field final synthetic this$0:Ling/galgaev/quran/service/PNG_Paper_Service;


# direct methods
.method public constructor <init>(Ling/galgaev/quran/service/PNG_Paper_Service;I)V
    .locals 0

    .line 254
    iput-object p1, p0, Ling/galgaev/quran/service/PNG_Paper_Service$Potok;->this$0:Ling/galgaev/quran/service/PNG_Paper_Service;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 255
    iput p2, p0, Ling/galgaev/quran/service/PNG_Paper_Service$Potok;->indxPotok:I

    return-void
.end method

.method private newZapros()I
    .locals 23

    move-object/from16 v1, p0

    const-string v2, "\u0411\u0438\u0442\u044b\u0439 \u0424\u0430\u0439\u043b \u0414\u043e\u0433\u0440\u0443\u0436\u0435\u043d "

    const-string v3, "\u0417\u0410\u0413\u0420\u0423\u0417\u041a\u0410 \u0411\u042b\u041b\u0410 \u041f\u0420\u0415\u0420\u0412\u0410\u041d\u0410 \u0420\u0430\u0437\u043c\u0435\u0440 "

    const-string v4, "DownloadInetFile finally \u041a\u041e\u041d\u0415\u0426"

    const-string v5, " finally;"

    const-string v6, " \u0432\u043c\u0435\u0441\u0442\u043e "

    .line 311
    iget v0, v1, Ling/galgaev/quran/service/PNG_Paper_Service$Potok;->indxPotok:I

    invoke-static {v0}, Ling/galgaev/quran/service/PNG_Paper_Service;->makeFileName(I)Ljava/lang/String;

    move-result-object v0

    .line 313
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v1, Ling/galgaev/quran/service/PNG_Paper_Service$Potok;->this$0:Ling/galgaev/quran/service/PNG_Paper_Service;

    iget-object v8, v8, Ling/galgaev/quran/service/PNG_Paper_Service;->vaiFolder:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 316
    iget-object v0, v1, Ling/galgaev/quran/service/PNG_Paper_Service$Potok;->this$0:Ling/galgaev/quran/service/PNG_Paper_Service;

    invoke-static {v0}, Ling/galgaev/quran/service/PNG_Paper_Service;->access$200(Ling/galgaev/quran/service/PNG_Paper_Service;)Ling/galgaev/quran/download/MyFileChecker;

    move-result-object v0

    invoke-virtual {v0, v7}, Ling/galgaev/quran/download/MyFileChecker;->checkHashFile(Ljava/lang/String;)J

    move-result-wide v8

    const/4 v0, 0x1

    const/4 v12, 0x0

    const-wide/16 v13, -0x1

    cmp-long v15, v8, v13

    if-lez v15, :cond_0

    .line 319
    sget-object v13, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    const-string v14, "_____------_____\u0414\u043e\u0433\u0440\u0443\u0436\u0430\u044e \u0431\u0438\u0442\u044b\u0439 \u0444\u0430\u0439\u043b "

    invoke-static {v13, v14}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v13, 0x1

    goto :goto_0

    :cond_0
    const-wide/16 v8, 0x0

    const/4 v13, 0x0

    .line 324
    :goto_0
    sget-object v14, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    const-string v15, " & & & \u041d\u041e\u0412\u042b\u0419 \u0417\u0410\u041f\u0420\u041e\u0421"

    invoke-static {v14, v15}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 335
    :try_start_0
    new-instance v14, Ljava/net/URL;

    iget-object v15, v1, Ling/galgaev/quran/service/PNG_Paper_Service$Potok;->this$0:Ling/galgaev/quran/service/PNG_Paper_Service;

    invoke-static {v15}, Ling/galgaev/quran/service/PNG_Paper_Service;->access$300(Ling/galgaev/quran/service/PNG_Paper_Service;)I

    move-result v15

    iget v10, v1, Ling/galgaev/quran/service/PNG_Paper_Service$Potok;->indxPotok:I

    invoke-static {v15, v10}, Ling/galgaev/quran/service/PNG_Paper_Service;->makeUrlDownload(II)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v14, v10}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 337
    sget-object v10, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, " & & &  url "

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 339
    invoke-virtual {v14}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v10

    check-cast v10, Ljava/net/HttpURLConnection;
    :try_end_0
    .catch Ljava/net/ProtocolException; {:try_start_0 .. :try_end_0} :catch_2c
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_2a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_28
    .catchall {:try_start_0 .. :try_end_0} :catchall_9

    .line 341
    :try_start_1
    invoke-virtual {v10, v0}, Ljava/net/HttpURLConnection;->setDoInput(Z)V

    const-string v11, "GET"

    .line 342
    invoke-virtual {v10, v11}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 343
    invoke-virtual {v10, v12}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    const/16 v11, 0x2710

    .line 345
    invoke-virtual {v10, v11}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/16 v11, 0x3a98

    .line 346
    invoke-virtual {v10, v11}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 347
    invoke-virtual {v10, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 348
    invoke-virtual {v10, v12}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 350
    sget-object v11, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    const-string v15, " & & & setReadTimeout"

    invoke-static {v11, v15}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/net/ProtocolException; {:try_start_1 .. :try_end_1} :catch_27
    .catch Ljava/net/MalformedURLException; {:try_start_1 .. :try_end_1} :catch_26
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_25
    .catchall {:try_start_1 .. :try_end_1} :catchall_8

    const-wide/16 v17, 0x0

    cmp-long v11, v8, v17

    if-lez v11, :cond_1

    :try_start_2
    const-string v11, "Accept-Ranges"

    .line 354
    invoke-virtual {v10, v11}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v15, "bytes"

    invoke-virtual {v11, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11
    :try_end_2
    .catch Ljava/net/ProtocolException; {:try_start_2 .. :try_end_2} :catch_5
    .catch Ljava/net/MalformedURLException; {:try_start_2 .. :try_end_2} :catch_4
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v11, :cond_1

    :try_start_3
    const-string v15, "Range"

    .line 358
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "bytes="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v12, "-"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v15, v11}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 359
    sget-object v11, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    const-string v12, "& & & \u041d\u041e\u0412\u042b\u0419 \u0417\u0410\u041f\u0420\u041e\u0421 = \u0414\u041e\u0413\u0420\u0423\u0416\u0410\u042e \u0424\u0410\u0419\u041b"

    invoke-static {v11, v12}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/net/ProtocolException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/net/MalformedURLException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const/16 v12, 0x566a    # 3.1E-41f

    goto :goto_4

    :catch_0
    move-object v8, v1

    move/from16 v19, v13

    const/16 v1, 0x566a    # 3.1E-41f

    goto :goto_3

    :catch_1
    move-object v8, v1

    move/from16 v19, v13

    const/4 v1, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v21, 0x566a    # 3.1E-41f

    goto/16 :goto_2c

    :catch_2
    move-exception v0

    move-object v8, v1

    move/from16 v19, v13

    const/4 v1, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v21, 0x566a    # 3.1E-41f

    goto/16 :goto_33

    :catchall_0
    move-exception v0

    move-object v8, v1

    move/from16 v19, v13

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    :goto_1
    const/16 v16, 0x0

    const/16 v20, 0x0

    :goto_2
    move-object v1, v0

    goto/16 :goto_39

    :catch_3
    move-object v8, v1

    move/from16 v19, v13

    const/4 v1, 0x0

    :goto_3
    const/4 v12, 0x0

    const/4 v13, 0x0

    goto/16 :goto_23

    :catch_4
    move-object v8, v1

    move/from16 v19, v13

    const/4 v1, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    goto/16 :goto_2b

    :catch_5
    move-exception v0

    move-object v8, v1

    move/from16 v19, v13

    const/4 v1, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    goto/16 :goto_32

    :cond_1
    const/4 v12, 0x0

    .line 363
    :goto_4
    :try_start_4
    sget-object v11, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    const-string v15, " & & &  NOW - conection.connect()"

    invoke-static {v11, v15}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 365
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->connect()V

    .line 366
    sget-object v11, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "doInBack \u0417\u0430\u043f\u0440\u0430\u0448\u0438\u0432\u0430\u0435\u043c\u044b\u0439 \u0430\u0434\u0440\u0435\u0441 "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 369
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v12
    :try_end_4
    .catch Ljava/net/ProtocolException; {:try_start_4 .. :try_end_4} :catch_24
    .catch Ljava/net/MalformedURLException; {:try_start_4 .. :try_end_4} :catch_23
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_22
    .catchall {:try_start_4 .. :try_end_4} :catchall_8

    .line 371
    :try_start_5
    sget-object v0, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "doInBack \u041a\u043e\u0434\u041e\u0442\u0432\u0435\u0442\u0430 \u0441\u0435\u0440\u0432\u0435\u0440\u0430 \u0414\u041e "

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v0, v11}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/net/ProtocolException; {:try_start_5 .. :try_end_5} :catch_21
    .catch Ljava/net/MalformedURLException; {:try_start_5 .. :try_end_5} :catch_20
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1f
    .catchall {:try_start_5 .. :try_end_5} :catchall_8

    const/16 v0, 0xce

    if-ne v12, v0, :cond_2

    const/4 v0, 0x1

    goto :goto_5

    :cond_2
    const/4 v0, 0x0

    :goto_5
    const/16 v11, 0xc8

    if-ne v12, v11, :cond_3

    const/4 v11, 0x1

    goto :goto_6

    :cond_3
    const/4 v11, 0x0

    :goto_6
    or-int/2addr v0, v11

    if-eqz v0, :cond_7

    .line 376
    :try_start_6
    sget-object v0, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "\u0421\u0435\u0440\u0432\u0435\u0440 \u043e\u0442\u0434\u0430\u0435\u0442 \u0444\u0430\u0439\u043b "

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v0, v11}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 379
    new-instance v14, Ljava/io/BufferedInputStream;

    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-direct {v14, v0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_6
    .catch Ljava/net/ProtocolException; {:try_start_6 .. :try_end_6} :catch_1d
    .catch Ljava/net/MalformedURLException; {:try_start_6 .. :try_end_6} :catch_1c
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1b
    .catchall {:try_start_6 .. :try_end_6} :catchall_7

    const-wide/16 v17, 0x0

    cmp-long v0, v8, v17

    if-nez v0, :cond_4

    .line 382
    :try_start_7
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v7}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V
    :try_end_7
    .catch Ljava/net/ProtocolException; {:try_start_7 .. :try_end_7} :catch_8
    .catch Ljava/net/MalformedURLException; {:try_start_7 .. :try_end_7} :catch_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_6
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_7

    :catchall_1
    move-exception v0

    move-object v8, v1

    move/from16 v19, v13

    const/4 v12, 0x0

    const/4 v13, 0x0

    goto/16 :goto_1

    :catch_6
    move-object v8, v1

    move v1, v12

    move/from16 v19, v13

    const/4 v12, 0x0

    const/4 v13, 0x0

    goto/16 :goto_24

    :catch_7
    move-object v8, v1

    move/from16 v21, v12

    move/from16 v19, v13

    move-object v1, v14

    const/4 v12, 0x0

    const/4 v13, 0x0

    goto/16 :goto_1e

    :catch_8
    move-exception v0

    move-object v8, v1

    move/from16 v21, v12

    move/from16 v19, v13

    move-object v1, v14

    const/4 v12, 0x0

    const/4 v13, 0x0

    goto/16 :goto_20

    :cond_4
    :try_start_8
    new-instance v0, Ljava/io/FileOutputStream;

    const/4 v11, 0x1

    invoke-direct {v0, v7, v11}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;Z)V
    :try_end_8
    .catch Ljava/net/ProtocolException; {:try_start_8 .. :try_end_8} :catch_1a
    .catch Ljava/net/MalformedURLException; {:try_start_8 .. :try_end_8} :catch_19
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_18
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    :goto_7
    move-object v11, v0

    .line 384
    :try_start_9
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result v15
    :try_end_9
    .catch Ljava/net/ProtocolException; {:try_start_9 .. :try_end_9} :catch_17
    .catch Ljava/net/MalformedURLException; {:try_start_9 .. :try_end_9} :catch_16
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_15
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    move/from16 v21, v12

    move/from16 v19, v13

    if-eqz v13, :cond_5

    int-to-long v12, v15

    add-long/2addr v12, v8

    long-to-int v0, v12

    move v12, v0

    goto :goto_8

    :cond_5
    move v12, v15

    .line 390
    :goto_8
    :try_start_a
    sget-object v0, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "doInBack \u0420\u0430\u0437\u043c\u0435\u0440 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u0430 "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " \u041f\u043e\u043b\u043d\u044b\u0439 \u0420\u0430\u0437\u043c\u0435\u0440 \u0444\u0430\u0439\u043b\u0430 "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 393
    new-instance v8, Ljava/io/BufferedOutputStream;

    const/16 v0, 0x400

    invoke-direct {v8, v11, v0}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V
    :try_end_a
    .catch Ljava/net/ProtocolException; {:try_start_a .. :try_end_a} :catch_14
    .catch Ljava/net/MalformedURLException; {:try_start_a .. :try_end_a} :catch_13
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_12
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    :try_start_b
    new-array v9, v0, [B
    :try_end_b
    .catch Ljava/net/ProtocolException; {:try_start_b .. :try_end_b} :catch_11
    .catch Ljava/net/MalformedURLException; {:try_start_b .. :try_end_b} :catch_f
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_d
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    move-object/from16 v20, v11

    const/4 v13, 0x0

    .line 397
    :goto_9
    :try_start_c
    invoke-virtual {v14, v9, v13, v0}, Ljava/io/InputStream;->read([BII)I

    move-result v11

    int-to-long v0, v11

    const-wide/16 v17, 0x0

    cmp-long v11, v0, v17

    if-ltz v11, :cond_6

    long-to-int v1, v0

    .line 398
    invoke-virtual {v8, v9, v13, v1}, Ljava/io/BufferedOutputStream;->write([BII)V

    const/16 v0, 0x400

    move-object/from16 v1, p0

    goto :goto_9

    .line 405
    :cond_6
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1
    :try_end_c
    .catch Ljava/net/ProtocolException; {:try_start_c .. :try_end_c} :catch_c
    .catch Ljava/net/MalformedURLException; {:try_start_c .. :try_end_c} :catch_10
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_e
    .catchall {:try_start_c .. :try_end_c} :catchall_2

    .line 407
    :try_start_d
    sget-object v0, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "doInBack \u041a\u043e\u0434\u041e\u0442\u0432\u0435\u0442\u0430 \u041f\u041e\u0421\u041b\u0415 output.close() "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v9}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_d
    .catch Ljava/net/ProtocolException; {:try_start_d .. :try_end_d} :catch_b
    .catch Ljava/net/MalformedURLException; {:try_start_d .. :try_end_d} :catch_a
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_9
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    move-object/from16 v16, v8

    goto/16 :goto_17

    :catch_9
    move-object/from16 v16, v8

    move v13, v15

    goto/16 :goto_12

    :catch_a
    move/from16 v21, v1

    goto :goto_b

    :catch_b
    move-exception v0

    move/from16 v21, v1

    goto :goto_c

    :catchall_2
    move-exception v0

    goto :goto_a

    :catch_c
    move-exception v0

    goto :goto_c

    :catchall_3
    move-exception v0

    move-object/from16 v20, v11

    :goto_a
    move-object v1, v0

    move-object/from16 v16, v8

    move v13, v15

    move-object/from16 v8, p0

    goto/16 :goto_39

    :catch_d
    move-object/from16 v20, v11

    :catch_e
    move-object/from16 v16, v8

    move v13, v15

    move/from16 v1, v21

    goto/16 :goto_12

    :catch_f
    move-object/from16 v20, v11

    :catch_10
    :goto_b
    move v13, v12

    move-object v1, v14

    move v12, v15

    move-object/from16 v16, v20

    move-object v14, v8

    goto/16 :goto_14

    :catch_11
    move-exception v0

    move-object/from16 v20, v11

    :goto_c
    move v13, v12

    move-object v1, v14

    move v12, v15

    move-object/from16 v16, v20

    move-object v14, v8

    goto/16 :goto_16

    :catchall_4
    move-exception v0

    move-object/from16 v20, v11

    const/16 v16, 0x0

    move-object/from16 v8, p0

    move-object v1, v0

    move v13, v15

    goto/16 :goto_39

    :catch_12
    move-object/from16 v20, v11

    const/16 v16, 0x0

    move-object/from16 v8, p0

    move v13, v15

    move/from16 v1, v21

    goto/16 :goto_25

    :catch_13
    move-object/from16 v20, v11

    move-object/from16 v8, p0

    move v13, v12

    move-object v1, v14

    move v12, v15

    goto :goto_d

    :catch_14
    move-exception v0

    move-object/from16 v20, v11

    move-object/from16 v8, p0

    move v13, v12

    move-object v1, v14

    move v12, v15

    goto :goto_e

    :catchall_5
    move-exception v0

    move-object/from16 v20, v11

    move/from16 v19, v13

    const/4 v13, 0x0

    const/4 v12, 0x0

    const/16 v16, 0x0

    goto/16 :goto_10

    :catch_15
    move-object/from16 v20, v11

    move/from16 v21, v12

    move/from16 v19, v13

    const/4 v13, 0x0

    move/from16 v1, v21

    const/4 v12, 0x0

    const/16 v16, 0x0

    goto/16 :goto_12

    :catch_16
    move-object/from16 v20, v11

    move/from16 v21, v12

    move/from16 v19, v13

    const/4 v13, 0x0

    const/4 v12, 0x0

    move-object/from16 v8, p0

    move-object v1, v14

    :goto_d
    move-object/from16 v16, v20

    const/4 v14, 0x0

    goto/16 :goto_2c

    :catch_17
    move-exception v0

    move-object/from16 v20, v11

    move/from16 v21, v12

    move/from16 v19, v13

    const/4 v13, 0x0

    const/4 v12, 0x0

    move-object/from16 v8, p0

    move-object v1, v14

    :goto_e
    move-object/from16 v16, v20

    const/4 v14, 0x0

    goto/16 :goto_33

    :catchall_6
    move-exception v0

    move/from16 v19, v13

    const/4 v13, 0x0

    const/4 v12, 0x0

    goto :goto_f

    :catch_18
    move/from16 v21, v12

    move/from16 v19, v13

    const/4 v13, 0x0

    move/from16 v1, v21

    const/4 v12, 0x0

    goto :goto_11

    :catch_19
    move/from16 v21, v12

    move/from16 v19, v13

    const/4 v13, 0x0

    move-object v1, v14

    goto :goto_13

    :catch_1a
    move-exception v0

    move/from16 v21, v12

    move/from16 v19, v13

    const/4 v13, 0x0

    move-object v1, v14

    goto :goto_15

    :catchall_7
    move-exception v0

    move/from16 v19, v13

    const/4 v13, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    :goto_f
    const/16 v16, 0x0

    const/16 v20, 0x0

    :goto_10
    move-object/from16 v8, p0

    goto/16 :goto_2

    :catch_1b
    move/from16 v21, v12

    move/from16 v19, v13

    const/4 v13, 0x0

    move/from16 v1, v21

    const/4 v12, 0x0

    const/4 v14, 0x0

    :goto_11
    const/16 v16, 0x0

    const/16 v20, 0x0

    :goto_12
    move-object/from16 v8, p0

    goto/16 :goto_25

    :catch_1c
    move/from16 v21, v12

    move/from16 v19, v13

    const/4 v13, 0x0

    const/4 v1, 0x0

    :goto_13
    const/4 v12, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    :goto_14
    move-object/from16 v8, p0

    goto/16 :goto_2c

    :catch_1d
    move-exception v0

    move/from16 v21, v12

    move/from16 v19, v13

    const/4 v13, 0x0

    const/4 v1, 0x0

    :goto_15
    const/4 v12, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    :goto_16
    move-object/from16 v8, p0

    goto/16 :goto_33

    :cond_7
    move/from16 v21, v12

    move/from16 v19, v13

    const/4 v13, 0x0

    move/from16 v1, v21

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v20, 0x0

    .line 423
    :goto_17
    sget-object v0, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    invoke-static {v0, v5}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v16, :cond_8

    .line 427
    :try_start_e
    invoke-virtual/range {v16 .. v16}, Ljava/io/BufferedOutputStream;->flush()V

    .line 428
    invoke-virtual/range {v16 .. v16}, Ljava/io/BufferedOutputStream;->close()V

    goto :goto_18

    :catch_1e
    move-exception v0

    goto :goto_19

    :cond_8
    :goto_18
    if-eqz v20, :cond_9

    .line 431
    invoke-virtual/range {v20 .. v20}, Ljava/io/OutputStream;->flush()V

    .line 432
    invoke-virtual/range {v20 .. v20}, Ljava/io/OutputStream;->close()V

    :cond_9
    if-eqz v14, :cond_a

    .line 435
    invoke-virtual {v14}, Ljava/io/InputStream;->close()V

    :cond_a
    if-eqz v10, :cond_b

    .line 437
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_1e

    goto :goto_1a

    .line 440
    :goto_19
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_b
    :goto_1a
    move-object/from16 v8, p0

    .line 443
    iget-object v0, v8, Ling/galgaev/quran/service/PNG_Paper_Service$Potok;->this$0:Ling/galgaev/quran/service/PNG_Paper_Service;

    invoke-static {v0}, Ling/galgaev/quran/service/PNG_Paper_Service;->access$400(Ling/galgaev/quran/service/PNG_Paper_Service;)V

    if-lez v15, :cond_12

    .line 447
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 449
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v9

    add-int/lit16 v5, v12, -0x400

    int-to-long v13, v5

    cmp-long v5, v9, v13

    if-gez v5, :cond_c

    .line 451
    iget-object v1, v8, Ling/galgaev/quran/service/PNG_Paper_Service$Potok;->this$0:Ling/galgaev/quran/service/PNG_Paper_Service;

    invoke-static {v1}, Ling/galgaev/quran/service/PNG_Paper_Service;->access$200(Ling/galgaev/quran/service/PNG_Paper_Service;)Ling/galgaev/quran/download/MyFileChecker;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v4

    invoke-virtual {v1, v7, v4, v5}, Ling/galgaev/quran/download/MyFileChecker;->saveHashBrokenFile(Ljava/lang/String;J)V

    .line 452
    sget-object v1, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    :goto_1b
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :goto_1c
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v1, -0x3e8

    return v1

    :cond_c
    if-eqz v19, :cond_12

    .line 458
    iget-object v3, v8, Ling/galgaev/quran/service/PNG_Paper_Service$Potok;->this$0:Ling/galgaev/quran/service/PNG_Paper_Service;

    invoke-static {v3}, Ling/galgaev/quran/service/PNG_Paper_Service;->access$200(Ling/galgaev/quran/service/PNG_Paper_Service;)Ling/galgaev/quran/download/MyFileChecker;

    move-result-object v3

    invoke-virtual {v3, v7}, Ling/galgaev/quran/download/MyFileChecker;->deleteDatafromPref_FileRecovered(Ljava/lang/String;)V

    .line 459
    sget-object v3, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    goto/16 :goto_29

    :catch_1f
    move-object v8, v1

    move/from16 v21, v12

    move/from16 v19, v13

    const/4 v13, 0x0

    move/from16 v1, v21

    goto/16 :goto_22

    :catch_20
    move-object v8, v1

    move/from16 v21, v12

    move/from16 v19, v13

    const/4 v13, 0x0

    goto :goto_1d

    :catch_21
    move-exception v0

    move-object v8, v1

    move/from16 v21, v12

    move/from16 v19, v13

    const/4 v13, 0x0

    goto :goto_1f

    :catch_22
    move-object v8, v1

    move/from16 v19, v13

    const/4 v13, 0x0

    move v1, v12

    goto :goto_22

    :catch_23
    move-object v8, v1

    move/from16 v19, v13

    const/4 v13, 0x0

    move/from16 v21, v12

    :goto_1d
    const/4 v1, 0x0

    const/4 v12, 0x0

    :goto_1e
    const/4 v14, 0x0

    const/16 v16, 0x0

    goto/16 :goto_2c

    :catch_24
    move-exception v0

    move-object v8, v1

    move/from16 v19, v13

    const/4 v13, 0x0

    move/from16 v21, v12

    :goto_1f
    const/4 v1, 0x0

    const/4 v12, 0x0

    :goto_20
    const/4 v14, 0x0

    const/16 v16, 0x0

    goto/16 :goto_33

    :catchall_8
    move-exception v0

    move-object v8, v1

    move/from16 v19, v13

    const/4 v13, 0x0

    move-object v1, v0

    goto :goto_21

    :catch_25
    move-object v8, v1

    move/from16 v19, v13

    const/4 v13, 0x0

    const/4 v1, 0x0

    goto :goto_22

    :catch_26
    move-object v8, v1

    move/from16 v19, v13

    const/4 v13, 0x0

    const/4 v1, 0x0

    goto/16 :goto_2a

    :catch_27
    move-exception v0

    move-object v8, v1

    move/from16 v19, v13

    const/4 v13, 0x0

    const/4 v1, 0x0

    goto/16 :goto_31

    :catchall_9
    move-exception v0

    move-object v8, v1

    move/from16 v19, v13

    const/4 v13, 0x0

    move-object v1, v0

    const/4 v10, 0x0

    :goto_21
    const/4 v12, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v20, 0x0

    goto/16 :goto_39

    :catch_28
    move-object v8, v1

    move/from16 v19, v13

    const/4 v13, 0x0

    const/4 v1, 0x0

    const/4 v10, 0x0

    :goto_22
    const/4 v12, 0x0

    :goto_23
    const/4 v14, 0x0

    :goto_24
    const/16 v16, 0x0

    const/16 v20, 0x0

    .line 423
    :goto_25
    sget-object v0, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    invoke-static {v0, v5}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v16, :cond_d

    .line 427
    :try_start_f
    invoke-virtual/range {v16 .. v16}, Ljava/io/BufferedOutputStream;->flush()V

    .line 428
    invoke-virtual/range {v16 .. v16}, Ljava/io/BufferedOutputStream;->close()V

    goto :goto_26

    :catch_29
    move-exception v0

    goto :goto_27

    :cond_d
    :goto_26
    if-eqz v20, :cond_e

    .line 431
    invoke-virtual/range {v20 .. v20}, Ljava/io/OutputStream;->flush()V

    .line 432
    invoke-virtual/range {v20 .. v20}, Ljava/io/OutputStream;->close()V

    :cond_e
    if-eqz v14, :cond_f

    .line 435
    invoke-virtual {v14}, Ljava/io/InputStream;->close()V

    :cond_f
    if-eqz v10, :cond_10

    .line 437
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_f} :catch_29

    goto :goto_28

    .line 440
    :goto_27
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 443
    :cond_10
    :goto_28
    iget-object v0, v8, Ling/galgaev/quran/service/PNG_Paper_Service$Potok;->this$0:Ling/galgaev/quran/service/PNG_Paper_Service;

    invoke-static {v0}, Ling/galgaev/quran/service/PNG_Paper_Service;->access$400(Ling/galgaev/quran/service/PNG_Paper_Service;)V

    if-lez v13, :cond_12

    .line 447
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 449
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v9

    add-int/lit16 v5, v12, -0x400

    int-to-long v13, v5

    cmp-long v5, v9, v13

    if-gez v5, :cond_11

    .line 451
    iget-object v1, v8, Ling/galgaev/quran/service/PNG_Paper_Service$Potok;->this$0:Ling/galgaev/quran/service/PNG_Paper_Service;

    invoke-static {v1}, Ling/galgaev/quran/service/PNG_Paper_Service;->access$200(Ling/galgaev/quran/service/PNG_Paper_Service;)Ling/galgaev/quran/download/MyFileChecker;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v4

    invoke-virtual {v1, v7, v4, v5}, Ling/galgaev/quran/download/MyFileChecker;->saveHashBrokenFile(Ljava/lang/String;J)V

    .line 452
    sget-object v1, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    goto/16 :goto_1b

    :cond_11
    if-eqz v19, :cond_12

    .line 458
    iget-object v3, v8, Ling/galgaev/quran/service/PNG_Paper_Service$Potok;->this$0:Ling/galgaev/quran/service/PNG_Paper_Service;

    invoke-static {v3}, Ling/galgaev/quran/service/PNG_Paper_Service;->access$200(Ling/galgaev/quran/service/PNG_Paper_Service;)Ling/galgaev/quran/download/MyFileChecker;

    move-result-object v3

    invoke-virtual {v3, v7}, Ling/galgaev/quran/download/MyFileChecker;->deleteDatafromPref_FileRecovered(Ljava/lang/String;)V

    .line 459
    sget-object v3, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    :goto_29
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v9

    invoke-virtual {v5, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 464
    :cond_12
    sget-object v0, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    invoke-static {v0, v4}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_38

    :catch_2a
    move-object v8, v1

    move/from16 v19, v13

    const/4 v13, 0x0

    const/4 v1, 0x0

    const/4 v10, 0x0

    :goto_2a
    const/4 v12, 0x0

    :goto_2b
    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v21, 0x0

    .line 415
    :goto_2c
    :try_start_10
    sget-object v0, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    const-string v9, "doInBack = MalformedURLException"

    invoke-static {v0, v9}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_a

    .line 423
    sget-object v0, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    invoke-static {v0, v5}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v14, :cond_13

    .line 427
    :try_start_11
    invoke-virtual {v14}, Ljava/io/BufferedOutputStream;->flush()V

    .line 428
    invoke-virtual {v14}, Ljava/io/BufferedOutputStream;->close()V

    goto :goto_2d

    :catch_2b
    move-exception v0

    goto :goto_2e

    :cond_13
    :goto_2d
    if-eqz v16, :cond_14

    .line 431
    invoke-virtual/range {v16 .. v16}, Ljava/io/OutputStream;->flush()V

    .line 432
    invoke-virtual/range {v16 .. v16}, Ljava/io/OutputStream;->close()V

    :cond_14
    if-eqz v1, :cond_15

    .line 435
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    :cond_15
    if-eqz v10, :cond_16

    .line 437
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_11} :catch_2b

    goto :goto_2f

    .line 440
    :goto_2e
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 443
    :cond_16
    :goto_2f
    iget-object v0, v8, Ling/galgaev/quran/service/PNG_Paper_Service$Potok;->this$0:Ling/galgaev/quran/service/PNG_Paper_Service;

    invoke-static {v0}, Ling/galgaev/quran/service/PNG_Paper_Service;->access$400(Ling/galgaev/quran/service/PNG_Paper_Service;)V

    if-lez v12, :cond_1d

    .line 447
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 449
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v9

    add-int/lit16 v1, v13, -0x400

    int-to-long v11, v1

    cmp-long v1, v9, v11

    if-gez v1, :cond_17

    .line 451
    iget-object v1, v8, Ling/galgaev/quran/service/PNG_Paper_Service$Potok;->this$0:Ling/galgaev/quran/service/PNG_Paper_Service;

    invoke-static {v1}, Ling/galgaev/quran/service/PNG_Paper_Service;->access$200(Ling/galgaev/quran/service/PNG_Paper_Service;)Ling/galgaev/quran/download/MyFileChecker;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v4

    invoke-virtual {v1, v7, v4, v5}, Ling/galgaev/quran/download/MyFileChecker;->saveHashBrokenFile(Ljava/lang/String;J)V

    .line 452
    sget-object v1, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    :goto_30
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto/16 :goto_1c

    :cond_17
    if-eqz v19, :cond_1d

    .line 458
    iget-object v1, v8, Ling/galgaev/quran/service/PNG_Paper_Service$Potok;->this$0:Ling/galgaev/quran/service/PNG_Paper_Service;

    invoke-static {v1}, Ling/galgaev/quran/service/PNG_Paper_Service;->access$200(Ling/galgaev/quran/service/PNG_Paper_Service;)Ling/galgaev/quran/download/MyFileChecker;

    move-result-object v1

    invoke-virtual {v1, v7}, Ling/galgaev/quran/download/MyFileChecker;->deleteDatafromPref_FileRecovered(Ljava/lang/String;)V

    .line 459
    sget-object v1, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    goto/16 :goto_37

    :catch_2c
    move-exception v0

    move-object v8, v1

    move/from16 v19, v13

    const/4 v13, 0x0

    const/4 v1, 0x0

    const/4 v10, 0x0

    :goto_31
    const/4 v12, 0x0

    :goto_32
    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v21, 0x0

    :goto_33
    :try_start_12
    const-string v9, "doInBack = "

    .line 412
    invoke-virtual {v0}, Ljava/net/ProtocolException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Ling/galgaev/quran/common/Log;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_a

    .line 423
    sget-object v0, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    invoke-static {v0, v5}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v14, :cond_18

    .line 427
    :try_start_13
    invoke-virtual {v14}, Ljava/io/BufferedOutputStream;->flush()V

    .line 428
    invoke-virtual {v14}, Ljava/io/BufferedOutputStream;->close()V

    goto :goto_34

    :catch_2d
    move-exception v0

    goto :goto_35

    :cond_18
    :goto_34
    if-eqz v16, :cond_19

    .line 431
    invoke-virtual/range {v16 .. v16}, Ljava/io/OutputStream;->flush()V

    .line 432
    invoke-virtual/range {v16 .. v16}, Ljava/io/OutputStream;->close()V

    :cond_19
    if-eqz v1, :cond_1a

    .line 435
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    :cond_1a
    if-eqz v10, :cond_1b

    .line 437
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_13} :catch_2d

    goto :goto_36

    .line 440
    :goto_35
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 443
    :cond_1b
    :goto_36
    iget-object v0, v8, Ling/galgaev/quran/service/PNG_Paper_Service$Potok;->this$0:Ling/galgaev/quran/service/PNG_Paper_Service;

    invoke-static {v0}, Ling/galgaev/quran/service/PNG_Paper_Service;->access$400(Ling/galgaev/quran/service/PNG_Paper_Service;)V

    if-lez v12, :cond_1d

    .line 447
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 449
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v9

    add-int/lit16 v1, v13, -0x400

    int-to-long v11, v1

    cmp-long v1, v9, v11

    if-gez v1, :cond_1c

    .line 451
    iget-object v1, v8, Ling/galgaev/quran/service/PNG_Paper_Service$Potok;->this$0:Ling/galgaev/quran/service/PNG_Paper_Service;

    invoke-static {v1}, Ling/galgaev/quran/service/PNG_Paper_Service;->access$200(Ling/galgaev/quran/service/PNG_Paper_Service;)Ling/galgaev/quran/download/MyFileChecker;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v4

    invoke-virtual {v1, v7, v4, v5}, Ling/galgaev/quran/download/MyFileChecker;->saveHashBrokenFile(Ljava/lang/String;J)V

    .line 452
    sget-object v1, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    goto/16 :goto_30

    :cond_1c
    if-eqz v19, :cond_1d

    .line 458
    iget-object v1, v8, Ling/galgaev/quran/service/PNG_Paper_Service$Potok;->this$0:Ling/galgaev/quran/service/PNG_Paper_Service;

    invoke-static {v1}, Ling/galgaev/quran/service/PNG_Paper_Service;->access$200(Ling/galgaev/quran/service/PNG_Paper_Service;)Ling/galgaev/quran/download/MyFileChecker;

    move-result-object v1

    invoke-virtual {v1, v7}, Ling/galgaev/quran/download/MyFileChecker;->deleteDatafromPref_FileRecovered(Ljava/lang/String;)V

    .line 459
    sget-object v1, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    :goto_37
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v9

    invoke-virtual {v3, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 464
    :cond_1d
    sget-object v0, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    invoke-static {v0, v4}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    move/from16 v1, v21

    :goto_38
    return v1

    :catchall_a
    move-exception v0

    move-object/from16 v20, v16

    move-object/from16 v16, v14

    move-object v14, v1

    move-object v1, v0

    move/from16 v22, v13

    move v13, v12

    move/from16 v12, v22

    .line 423
    :goto_39
    sget-object v0, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    invoke-static {v0, v5}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v16, :cond_1e

    .line 427
    :try_start_14
    invoke-virtual/range {v16 .. v16}, Ljava/io/BufferedOutputStream;->flush()V

    .line 428
    invoke-virtual/range {v16 .. v16}, Ljava/io/BufferedOutputStream;->close()V

    goto :goto_3a

    :catch_2e
    move-exception v0

    goto :goto_3b

    :cond_1e
    :goto_3a
    if-eqz v20, :cond_1f

    .line 431
    invoke-virtual/range {v20 .. v20}, Ljava/io/OutputStream;->flush()V

    .line 432
    invoke-virtual/range {v20 .. v20}, Ljava/io/OutputStream;->close()V

    :cond_1f
    if-eqz v14, :cond_20

    .line 435
    invoke-virtual {v14}, Ljava/io/InputStream;->close()V

    :cond_20
    if-eqz v10, :cond_21

    .line 437
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_14} :catch_2e

    goto :goto_3c

    .line 440
    :goto_3b
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 443
    :cond_21
    :goto_3c
    iget-object v0, v8, Ling/galgaev/quran/service/PNG_Paper_Service$Potok;->this$0:Ling/galgaev/quran/service/PNG_Paper_Service;

    invoke-static {v0}, Ling/galgaev/quran/service/PNG_Paper_Service;->access$400(Ling/galgaev/quran/service/PNG_Paper_Service;)V

    if-lez v13, :cond_23

    .line 447
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 449
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v9

    add-int/lit16 v5, v12, -0x400

    int-to-long v13, v5

    cmp-long v5, v9, v13

    if-gez v5, :cond_22

    .line 451
    iget-object v1, v8, Ling/galgaev/quran/service/PNG_Paper_Service$Potok;->this$0:Ling/galgaev/quran/service/PNG_Paper_Service;

    invoke-static {v1}, Ling/galgaev/quran/service/PNG_Paper_Service;->access$200(Ling/galgaev/quran/service/PNG_Paper_Service;)Ling/galgaev/quran/download/MyFileChecker;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v4

    invoke-virtual {v1, v7, v4, v5}, Ling/galgaev/quran/download/MyFileChecker;->saveHashBrokenFile(Ljava/lang/String;J)V

    .line 452
    sget-object v1, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    goto/16 :goto_1b

    :cond_22
    if-eqz v19, :cond_23

    .line 458
    iget-object v3, v8, Ling/galgaev/quran/service/PNG_Paper_Service$Potok;->this$0:Ling/galgaev/quran/service/PNG_Paper_Service;

    invoke-static {v3}, Ling/galgaev/quran/service/PNG_Paper_Service;->access$200(Ling/galgaev/quran/service/PNG_Paper_Service;)Ling/galgaev/quran/download/MyFileChecker;

    move-result-object v3

    invoke-virtual {v3, v7}, Ling/galgaev/quran/download/MyFileChecker;->deleteDatafromPref_FileRecovered(Ljava/lang/String;)V

    .line 459
    sget-object v3, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v9

    invoke-virtual {v5, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 464
    :cond_23
    sget-object v0, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    invoke-static {v0, v4}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 465
    goto :goto_3e

    :goto_3d
    throw v1

    :goto_3e
    goto :goto_3d
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 262
    iget-object v0, p0, Ling/galgaev/quran/service/PNG_Paper_Service$Potok;->this$0:Ling/galgaev/quran/service/PNG_Paper_Service;

    invoke-static {v0}, Ling/galgaev/quran/service/PNG_Paper_Service;->access$000(Ling/galgaev/quran/service/PNG_Paper_Service;)Z

    move-result v0

    iget-object v1, p0, Ling/galgaev/quran/service/PNG_Paper_Service$Potok;->this$0:Ling/galgaev/quran/service/PNG_Paper_Service;

    invoke-static {v1}, Ling/galgaev/quran/service/PNG_Paper_Service;->access$100(Ling/galgaev/quran/service/PNG_Paper_Service;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    .line 264
    invoke-direct {p0}, Ling/galgaev/quran/service/PNG_Paper_Service$Potok;->newZapros()I

    :cond_0
    return-void
.end method
