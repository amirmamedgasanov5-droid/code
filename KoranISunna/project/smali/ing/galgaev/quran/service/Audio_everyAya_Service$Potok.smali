.class Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;
.super Ljava/lang/Object;
.source "Audio_everyAya_Service.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/service/Audio_everyAya_Service;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "Potok"
.end annotation


# instance fields
.field indxPotok:I

.field final synthetic this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;


# direct methods
.method public constructor <init>(Ling/galgaev/quran/service/Audio_everyAya_Service;I)V
    .locals 0

    .line 225
    iput-object p1, p0, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 226
    iput p2, p0, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->indxPotok:I

    .line 227
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "zapros Index# "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->indxPotok:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " create"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "myLogs"

    invoke-static {p2, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private chekOnlineBrokenFile(Ljava/lang/String;)V
    .locals 6

    const-string v0, "myLogs"

    const-string v1, "chekOnlineBrokenFile "

    .line 247
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 250
    :try_start_0
    new-instance v2, Ljava/net/URL;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    invoke-static {v4}, Ling/galgaev/quran/service/Audio_everyAya_Service;->access$000(Ling/galgaev/quran/service/Audio_everyAya_Service;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v4, v4, Ling/galgaev/quran/service/Audio_everyAya_Service;->listAdresEnd:Ljava/util/ArrayList;

    iget v5, p0, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->indxPotok:I

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    const-string v1, "HEAD"

    .line 251
    invoke-virtual {v2, v1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 252
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    .line 253
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result v1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 258
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_2

    :catchall_0
    move-exception p1

    move-object v1, v2

    goto :goto_0

    :catch_0
    move-object v1, v2

    goto :goto_1

    :catchall_1
    move-exception p1

    :goto_0
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 259
    throw p1

    :catch_1
    :goto_1
    const/4 v2, -0x1

    .line 258
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    const/4 v1, -0x1

    .line 261
    :goto_2
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 263
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u041f\u043e\u0438\u0441\u043a \u0431\u0438\u0442\u043e\u0433\u043e \u0424\u0430\u0439\u043b\u0430  "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 264
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    add-int/lit16 v1, v1, -0x400

    int-to-long v0, v1

    cmp-long v5, v3, v0

    if-gez v5, :cond_0

    .line 266
    iget-object v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v0, v0, Ling/galgaev/quran/service/Audio_everyAya_Service;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Ling/galgaev/quran/download/MyFileChecker;->saveHashBrokenFile(Ljava/lang/String;J)V

    .line 267
    iget-object p1, p0, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "(ServerCheck) \u0424\u0430\u0439\u043b \u0431\u0438\u0442\u044b\u0439  - "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v1, v1, Ling/galgaev/quran/service/Audio_everyAya_Service;->listAdresEnd:Ljava/util/ArrayList;

    iget v2, p0, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->indxPotok:I

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->access$100(Ling/galgaev/quran/service/Audio_everyAya_Service;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private newZagruz()V
    .locals 32

    move-object/from16 v1, p0

    const-string v2, "\u041e\u0448\u0438\u0431\u043a\u0430 "

    const-string v3, "\u041e\u0448\u0438\u0431\u043a\u0430 \u0432\u043e\u0441\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f \u0443\u0434\u0430\u043b\u044f\u044e \u0444\u0430\u0439\u043b, \u043f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u0435\u0449\u0435 \u0440\u0430\u0437"

    const-string v4, "\u041f\u043e\u0442\u0435\u0440\u044f\u043d\u043e \u0441\u043e\u0435\u0434\u0438\u043d\u0435\u043d\u0438\u0435 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c "

    const-string v5, "\u0424\u0430\u0439\u043b \u0432\u043e\u0441\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d "

    const-string v6, "\u041f\u0440\u043e\u043f\u0430\u043b\u043e \u0441\u0435\u0442\u0435\u0432\u043e\u0435 \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0435 "

    const-string v7, " - - finally finally finally finally - -"

    .line 277
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    invoke-static {v0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->access$208(Ling/galgaev/quran/service/Audio_everyAya_Service;)I

    const/4 v8, 0x0

    .line 279
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 284
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v10, v10, Ling/galgaev/quran/service/Audio_everyAya_Service;->vaiFolder:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v10, v10, Ling/galgaev/quran/service/Audio_everyAya_Service;->localFolderName:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "/"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v10, v10, Ling/galgaev/quran/service/Audio_everyAya_Service;->listAdresEnd:Ljava/util/ArrayList;

    iget v11, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->indxPotok:I

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 286
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "C\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c \u0412"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const-string v11, "myLogs"

    invoke-static {v11, v10}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 288
    new-instance v10, Ljava/io/File;

    invoke-direct {v10, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 291
    iget-object v12, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-boolean v12, v12, Ling/galgaev/quran/service/Audio_everyAya_Service;->isOnLineCheck:Z

    invoke-virtual {v10}, Ljava/io/File;->exists()Z

    move-result v13

    and-int/2addr v12, v13

    if-eqz v12, :cond_0

    .line 292
    invoke-direct {v1, v9}, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->chekOnlineBrokenFile(Ljava/lang/String;)V

    .line 296
    :cond_0
    iget-object v12, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v12, v12, Ling/galgaev/quran/service/Audio_everyAya_Service;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    invoke-virtual {v12, v9}, Ling/galgaev/quran/download/MyFileChecker;->checkHashFile(Ljava/lang/String;)J

    move-result-wide v12

    const-wide/16 v14, -0x1

    const-wide/16 v16, 0x0

    const/4 v8, 0x1

    cmp-long v19, v12, v14

    if-lez v19, :cond_1

    const-string v0, " ____---|---____ \u0414\u043e\u0433\u0440\u0443\u0436\u0430\u044e \u0431\u0438\u0442\u044b\u0439 \u0444\u0430\u0439\u043b "

    .line 299
    invoke-static {v11, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 301
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 303
    iget-object v14, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u0424\u0430\u0439\u043b \u043f\u043e\u0432\u0440\u0435\u0436\u0434\u0435\u043d, \u043f\u0440\u043e\u0431\u0443\u044e \u0432\u043e\u0441\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c "

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v8, v8, Ling/galgaev/quran/service/Audio_everyAya_Service;->listAdresEnd:Ljava/util/ArrayList;

    move-object/from16 v20, v0

    iget v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->indxPotok:I

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->access$100(Ling/galgaev/quran/service/Audio_everyAya_Service;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    move-object/from16 v20, v0

    move-wide/from16 v12, v16

    .line 307
    :goto_0
    invoke-virtual {v10}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v8, 0x1

    xor-int/2addr v0, v8

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    or-int/2addr v0, v8

    const-string v8, "result"

    const-string v14, "status"

    if-eqz v0, :cond_2e

    .line 317
    :try_start_0
    new-instance v0, Ljava/net/URL;
    :try_end_0
    .catch Ljava/net/ProtocolException; {:try_start_0 .. :try_end_0} :catch_39
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_37
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_33
    .catchall {:try_start_0 .. :try_end_0} :catchall_f

    :try_start_1
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_1
    .catch Ljava/net/ProtocolException; {:try_start_1 .. :try_end_1} :catch_32
    .catch Ljava/net/MalformedURLException; {:try_start_1 .. :try_end_1} :catch_31
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_33
    .catchall {:try_start_1 .. :try_end_1} :catchall_f

    move-object/from16 v22, v3

    :try_start_2
    iget-object v3, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    invoke-static {v3}, Ling/galgaev/quran/service/Audio_everyAya_Service;->access$000(Ling/galgaev/quran/service/Audio_everyAya_Service;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v3, v3, Ling/galgaev/quran/service/Audio_everyAya_Service;->listAdresEnd:Ljava/util/ArrayList;
    :try_end_2
    .catch Ljava/net/ProtocolException; {:try_start_2 .. :try_end_2} :catch_30
    .catch Ljava/net/MalformedURLException; {:try_start_2 .. :try_end_2} :catch_2f
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_34
    .catchall {:try_start_2 .. :try_end_2} :catchall_e

    move-object/from16 v23, v5

    :try_start_3
    iget v5, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->indxPotok:I

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 320
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v3

    move-object v15, v3

    check-cast v15, Ljava/net/HttpURLConnection;
    :try_end_3
    .catch Ljava/net/ProtocolException; {:try_start_3 .. :try_end_3} :catch_2e
    .catch Ljava/net/MalformedURLException; {:try_start_3 .. :try_end_3} :catch_2d
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_35
    .catchall {:try_start_3 .. :try_end_3} :catchall_d

    const/16 v3, 0x2710

    .line 321
    :try_start_4
    invoke-virtual {v15, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v3, 0x2710

    .line 322
    invoke-virtual {v15, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const-string v3, "GET"

    .line 323
    invoke-virtual {v15, v3}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const-string v3, "Range"

    .line 324
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_4
    .catch Ljava/net/ProtocolException; {:try_start_4 .. :try_end_4} :catch_2c
    .catch Ljava/net/MalformedURLException; {:try_start_4 .. :try_end_4} :catch_2b
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2a
    .catchall {:try_start_4 .. :try_end_4} :catchall_c

    move-object/from16 v24, v2

    :try_start_5
    const-string v2, "bytes="

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "-"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v15, v3, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 325
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->connect()V

    .line 326
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0417\u0430\u043f\u0440\u0430\u0448\u0438\u0432\u0430\u0435\u043c\u044b\u0439 \u0430\u0434\u0440\u0435\u0441 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 330
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    .line 332
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "declamationDownload_Service \u041a\u043e\u0434\u041e\u0442\u0432\u0435\u0442\u0430 \u0414\u041e "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v11, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/net/ProtocolException; {:try_start_5 .. :try_end_5} :catch_29
    .catch Ljava/net/MalformedURLException; {:try_start_5 .. :try_end_5} :catch_28
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2a
    .catchall {:try_start_5 .. :try_end_5} :catchall_c

    const/16 v2, 0xce

    if-ne v0, v2, :cond_2

    const/4 v2, 0x1

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    :goto_1
    const/16 v3, 0xc8

    if-ne v0, v3, :cond_3

    const/4 v0, 0x1

    goto :goto_2

    :cond_3
    const/4 v0, 0x0

    :goto_2
    or-int/2addr v0, v2

    if-eqz v0, :cond_8

    .line 338
    :try_start_6
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result v2
    :try_end_6
    .catch Ljava/net/ProtocolException; {:try_start_6 .. :try_end_6} :catch_26
    .catch Ljava/net/MalformedURLException; {:try_start_6 .. :try_end_6} :catch_25
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_24
    .catchall {:try_start_6 .. :try_end_6} :catchall_b

    .line 339
    :try_start_7
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_7
    .catch Ljava/net/ProtocolException; {:try_start_7 .. :try_end_7} :catch_23
    .catch Ljava/net/MalformedURLException; {:try_start_7 .. :try_end_7} :catch_22
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_21
    .catchall {:try_start_7 .. :try_end_7} :catchall_a

    if-nez v0, :cond_4

    .line 340
    :try_start_8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0420\u0430\u0437\u043c\u0435\u0440 \u0444\u0430\u0439\u043b\u0430 1 \u043e\u0431\u0440\u0430\u0449\u0435\u043d\u0438\u0435 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_8
    .catch Ljava/net/ProtocolException; {:try_start_8 .. :try_end_8} :catch_2
    .catch Ljava/net/MalformedURLException; {:try_start_8 .. :try_end_8} :catch_1
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    goto :goto_7

    :catchall_0
    move-exception v0

    move-object v5, v6

    const/4 v12, 0x0

    const/16 v18, 0x0

    const/16 v21, 0x0

    const/16 v29, 0x0

    move v6, v2

    goto/16 :goto_44

    :catch_0
    move-object v5, v6

    move-object v3, v14

    const/4 v12, 0x0

    const/16 v21, 0x0

    const/16 v29, 0x0

    move v6, v2

    :goto_3
    move-object v2, v15

    :goto_4
    const/4 v15, 0x0

    goto/16 :goto_2a

    :catch_1
    move-exception v0

    move-object v5, v6

    move-object/from16 v16, v8

    move-object v3, v14

    const/4 v6, 0x0

    const/16 v21, 0x0

    const/16 v29, 0x0

    move v8, v2

    move-object v2, v15

    :goto_5
    const/4 v15, 0x0

    goto/16 :goto_33

    :catch_2
    move-exception v0

    move-object v5, v6

    move-object/from16 v16, v8

    move-object v3, v14

    move-object/from16 v14, v24

    const/4 v6, 0x0

    const/16 v21, 0x0

    const/16 v29, 0x0

    move v8, v2

    move-object v2, v15

    :goto_6
    const/4 v15, 0x0

    goto/16 :goto_3c

    .line 344
    :cond_4
    :goto_7
    :try_start_9
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_9
    .catch Ljava/net/ProtocolException; {:try_start_9 .. :try_end_9} :catch_20
    .catch Ljava/net/MalformedURLException; {:try_start_9 .. :try_end_9} :catch_1f
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_1e
    .catchall {:try_start_9 .. :try_end_9} :catchall_9

    move-object v3, v6

    if-eqz v0, :cond_5

    int-to-long v5, v2

    add-long/2addr v5, v12

    long-to-int v0, v5

    move v5, v0

    goto :goto_8

    :cond_5
    move v5, v2

    :goto_8
    :try_start_a
    const-string v0, " \u0414\u041e  new BufferedInputStream(conection.getInputStream()"

    .line 351
    invoke-static {v11, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 353
    new-instance v6, Ljava/io/BufferedInputStream;

    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-direct {v6, v0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_a
    .catch Ljava/net/ProtocolException; {:try_start_a .. :try_end_a} :catch_1d
    .catch Ljava/net/MalformedURLException; {:try_start_a .. :try_end_a} :catch_1c
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_1b
    .catchall {:try_start_a .. :try_end_a} :catchall_8

    cmp-long v0, v12, v16

    if-nez v0, :cond_6

    .line 356
    :try_start_b
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v10}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_b
    .catch Ljava/net/ProtocolException; {:try_start_b .. :try_end_b} :catch_5
    .catch Ljava/net/MalformedURLException; {:try_start_b .. :try_end_b} :catch_4
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_3
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    move/from16 v25, v2

    goto :goto_9

    :catchall_1
    move-exception v0

    move v12, v5

    move-object/from16 v29, v6

    const/16 v18, 0x0

    const/16 v21, 0x0

    move v6, v2

    move-object v5, v3

    goto/16 :goto_44

    :catch_3
    move v12, v5

    move-object/from16 v29, v6

    const/16 v21, 0x0

    move v6, v2

    move-object v5, v3

    move-object v3, v14

    goto :goto_3

    :catch_4
    move-exception v0

    move-object/from16 v29, v6

    move-object/from16 v16, v8

    const/16 v21, 0x0

    move v8, v2

    move v6, v5

    move-object v2, v15

    const/4 v15, 0x0

    move-object v5, v3

    move-object v3, v14

    goto/16 :goto_33

    :catch_5
    move-exception v0

    move-object/from16 v29, v6

    move-object/from16 v16, v8

    const/16 v21, 0x0

    move v8, v2

    move v6, v5

    move-object v2, v15

    const/4 v15, 0x0

    move-object v5, v3

    move-object v3, v14

    move-object/from16 v14, v24

    goto/16 :goto_3c

    :cond_6
    :try_start_c
    new-instance v0, Ljava/io/FileOutputStream;
    :try_end_c
    .catch Ljava/net/ProtocolException; {:try_start_c .. :try_end_c} :catch_1a
    .catch Ljava/net/MalformedURLException; {:try_start_c .. :try_end_c} :catch_19
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_17
    .catchall {:try_start_c .. :try_end_c} :catchall_7

    move/from16 v25, v2

    const/4 v2, 0x1

    :try_start_d
    invoke-direct {v0, v10, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_d
    .catch Ljava/net/ProtocolException; {:try_start_d .. :try_end_d} :catch_16
    .catch Ljava/net/MalformedURLException; {:try_start_d .. :try_end_d} :catch_15
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_18
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    :goto_9
    move-object v2, v0

    :try_start_e
    const-string v0, " \u0414\u041e   new BufferedOutputStream"

    .line 359
    invoke-static {v11, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    move-wide/from16 v26, v12

    .line 360
    new-instance v12, Ljava/io/BufferedOutputStream;

    const/16 v13, 0x400

    invoke-direct {v12, v2, v13}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V
    :try_end_e
    .catch Ljava/net/ProtocolException; {:try_start_e .. :try_end_e} :catch_14
    .catch Ljava/net/MalformedURLException; {:try_start_e .. :try_end_e} :catch_13
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_12
    .catchall {:try_start_e .. :try_end_e} :catchall_5

    :try_start_f
    new-array v0, v13, [B

    const-string v13, " \u0414\u041e   total = input.read("

    .line 365
    invoke-static {v11, v13}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_f
    .catch Ljava/net/ProtocolException; {:try_start_f .. :try_end_f} :catch_11
    .catch Ljava/net/MalformedURLException; {:try_start_f .. :try_end_f} :catch_10
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_c
    .catchall {:try_start_f .. :try_end_f} :catchall_4

    move-object/from16 v18, v2

    move-object/from16 v28, v3

    :goto_a
    const/16 v2, 0x400

    const/4 v13, 0x0

    .line 366
    :try_start_10
    invoke-virtual {v6, v0, v13, v2}, Ljava/io/InputStream;->read([BII)I

    move-result v3
    :try_end_10
    .catch Ljava/net/ProtocolException; {:try_start_10 .. :try_end_10} :catch_b
    .catch Ljava/net/MalformedURLException; {:try_start_10 .. :try_end_10} :catch_a
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_d
    .catchall {:try_start_10 .. :try_end_10} :catchall_3

    int-to-long v2, v3

    cmp-long v21, v2, v16

    if-ltz v21, :cond_7

    move-object/from16 v29, v6

    long-to-int v6, v2

    .line 368
    :try_start_11
    invoke-virtual {v12, v0, v13, v6}, Ljava/io/BufferedOutputStream;->write([BII)V

    add-long v26, v26, v2

    .line 372
    iget-object v2, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v2, v2, Ling/galgaev/quran/service/Audio_everyAya_Service;->intent:Landroid/content/Intent;

    const/16 v3, 0x14d

    invoke-virtual {v2, v14, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 373
    iget-object v2, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v2, v2, Ling/galgaev/quran/service/Audio_everyAya_Service;->intent:Landroid/content/Intent;
    :try_end_11
    .catch Ljava/net/ProtocolException; {:try_start_11 .. :try_end_11} :catch_7
    .catch Ljava/net/MalformedURLException; {:try_start_11 .. :try_end_11} :catch_6
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_e
    .catchall {:try_start_11 .. :try_end_11} :catchall_2

    const-wide/16 v30, 0x64

    mul-long v30, v30, v26

    move-object v3, v14

    int-to-long v13, v5

    :try_start_12
    div-long v13, v30, v13

    long-to-int v14, v13

    invoke-virtual {v2, v8, v14}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 374
    iget-object v2, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v13, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v13, v13, Ling/galgaev/quran/service/Audio_everyAya_Service;->intent:Landroid/content/Intent;

    invoke-virtual {v2, v13}, Ling/galgaev/quran/service/Audio_everyAya_Service;->sendBroadcast(Landroid/content/Intent;)V

    move-object v14, v3

    move-object/from16 v6, v29

    goto :goto_a

    :catchall_2
    move-exception v0

    goto :goto_b

    :catch_6
    move-exception v0

    goto/16 :goto_d

    :catch_7
    move-exception v0

    goto/16 :goto_10

    :cond_7
    move-object/from16 v29, v6

    move-object v3, v14

    .line 377
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "doInBack \u041a\u043e\u0434\u041e\u0442\u0432\u0435\u0442\u0430 \u041f\u041e\u0421\u041b\u0415 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_12
    .catch Ljava/net/ProtocolException; {:try_start_12 .. :try_end_12} :catch_9
    .catch Ljava/net/MalformedURLException; {:try_start_12 .. :try_end_12} :catch_8
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_f
    .catchall {:try_start_12 .. :try_end_12} :catchall_2

    move-object/from16 v21, v12

    move/from16 v6, v25

    goto/16 :goto_17

    :catch_8
    move-exception v0

    goto :goto_e

    :catch_9
    move-exception v0

    goto/16 :goto_11

    :catchall_3
    move-exception v0

    move-object/from16 v29, v6

    :goto_b
    move-object v2, v0

    move-object/from16 v21, v12

    move/from16 v6, v25

    move v12, v5

    move-object/from16 v5, v28

    goto/16 :goto_45

    :catch_a
    move-exception v0

    goto :goto_c

    :catch_b
    move-exception v0

    goto :goto_f

    :catchall_4
    move-exception v0

    move-object/from16 v18, v2

    move-object/from16 v29, v6

    move-object v2, v0

    move-object/from16 v21, v12

    move/from16 v6, v25

    move v12, v5

    goto/16 :goto_16

    :catch_c
    move-object/from16 v18, v2

    move-object/from16 v28, v3

    :catch_d
    move-object/from16 v29, v6

    :catch_e
    move-object v3, v14

    :catch_f
    move-object v2, v15

    move-object/from16 v21, v18

    move/from16 v6, v25

    move-object v15, v12

    move v12, v5

    move-object/from16 v5, v28

    goto/16 :goto_2a

    :catch_10
    move-exception v0

    move-object/from16 v18, v2

    move-object/from16 v28, v3

    :goto_c
    move-object/from16 v29, v6

    :goto_d
    move-object v3, v14

    :goto_e
    move v6, v5

    move-object/from16 v16, v8

    move-object v2, v15

    move-object/from16 v21, v18

    move/from16 v8, v25

    move-object/from16 v5, v28

    move-object v15, v12

    goto/16 :goto_33

    :catch_11
    move-exception v0

    move-object/from16 v18, v2

    move-object/from16 v28, v3

    :goto_f
    move-object/from16 v29, v6

    :goto_10
    move-object v3, v14

    :goto_11
    move v6, v5

    move-object/from16 v16, v8

    move-object v2, v15

    move-object/from16 v21, v18

    move-object/from16 v14, v24

    move/from16 v8, v25

    move-object/from16 v5, v28

    move-object v15, v12

    goto/16 :goto_3c

    :catchall_5
    move-exception v0

    move-object/from16 v18, v2

    move-object/from16 v29, v6

    move-object v2, v0

    move v12, v5

    move/from16 v6, v25

    goto/16 :goto_13

    :catch_12
    move-object/from16 v18, v2

    move-object/from16 v28, v3

    move-object/from16 v29, v6

    move-object v3, v14

    move v12, v5

    move-object v2, v15

    move-object/from16 v21, v18

    move/from16 v6, v25

    move-object/from16 v5, v28

    goto/16 :goto_4

    :catch_13
    move-exception v0

    move-object/from16 v18, v2

    move-object/from16 v28, v3

    move-object/from16 v29, v6

    move-object v3, v14

    move v6, v5

    move-object/from16 v16, v8

    move-object v2, v15

    move-object/from16 v21, v18

    move/from16 v8, v25

    move-object/from16 v5, v28

    goto/16 :goto_5

    :catch_14
    move-exception v0

    move-object/from16 v18, v2

    move-object/from16 v28, v3

    move-object/from16 v29, v6

    move-object v3, v14

    move v6, v5

    move-object/from16 v16, v8

    move-object v2, v15

    move-object/from16 v21, v18

    move-object/from16 v14, v24

    move/from16 v8, v25

    move-object/from16 v5, v28

    goto/16 :goto_6

    :catchall_6
    move-exception v0

    goto :goto_12

    :catch_15
    move-exception v0

    goto :goto_14

    :catch_16
    move-exception v0

    goto :goto_15

    :catchall_7
    move-exception v0

    move/from16 v25, v2

    :goto_12
    move-object/from16 v29, v6

    move-object v2, v0

    move v12, v5

    move/from16 v6, v25

    const/16 v18, 0x0

    :goto_13
    const/16 v21, 0x0

    goto :goto_16

    :catch_17
    move/from16 v25, v2

    :catch_18
    move-object/from16 v28, v3

    move-object/from16 v29, v6

    move-object v3, v14

    move v12, v5

    move-object v2, v15

    move/from16 v6, v25

    move-object/from16 v5, v28

    const/4 v15, 0x0

    const/16 v21, 0x0

    goto/16 :goto_2a

    :catch_19
    move-exception v0

    move/from16 v25, v2

    :goto_14
    move-object/from16 v28, v3

    move-object/from16 v29, v6

    move-object v3, v14

    move v6, v5

    move-object/from16 v16, v8

    move-object v2, v15

    move/from16 v8, v25

    move-object/from16 v5, v28

    const/4 v15, 0x0

    const/16 v21, 0x0

    goto/16 :goto_33

    :catch_1a
    move-exception v0

    move/from16 v25, v2

    :goto_15
    move-object/from16 v28, v3

    move-object/from16 v29, v6

    move-object v3, v14

    move v6, v5

    move-object/from16 v16, v8

    move-object v2, v15

    move-object/from16 v14, v24

    move/from16 v8, v25

    move-object/from16 v5, v28

    const/4 v15, 0x0

    const/16 v21, 0x0

    goto/16 :goto_3c

    :catchall_8
    move-exception v0

    move/from16 v25, v2

    move-object v2, v0

    move v12, v5

    move/from16 v6, v25

    const/16 v18, 0x0

    const/16 v21, 0x0

    const/16 v29, 0x0

    :goto_16
    move-object v5, v3

    goto/16 :goto_45

    :catch_1b
    move/from16 v25, v2

    move-object/from16 v28, v3

    move-object v3, v14

    move v12, v5

    move-object v2, v15

    move/from16 v6, v25

    move-object/from16 v5, v28

    goto/16 :goto_29

    :catch_1c
    move-exception v0

    move/from16 v25, v2

    move-object/from16 v28, v3

    move-object v3, v14

    move v6, v5

    move-object/from16 v16, v8

    move-object v2, v15

    move/from16 v8, v25

    move-object/from16 v5, v28

    goto/16 :goto_32

    :catch_1d
    move-exception v0

    move/from16 v25, v2

    move-object/from16 v28, v3

    move-object v3, v14

    move v6, v5

    move-object/from16 v16, v8

    move-object v2, v15

    move-object/from16 v14, v24

    move/from16 v8, v25

    move-object/from16 v5, v28

    goto/16 :goto_3b

    :catchall_9
    move-exception v0

    move/from16 v25, v2

    move-object v2, v0

    move-object v5, v6

    move/from16 v6, v25

    move v12, v6

    goto/16 :goto_26

    :catch_1e
    move/from16 v25, v2

    move-object v3, v14

    move-object v5, v6

    move-object v2, v15

    move/from16 v6, v25

    move v12, v6

    goto/16 :goto_29

    :catch_1f
    move-exception v0

    move/from16 v25, v2

    move-object v3, v14

    move-object v5, v6

    move-object/from16 v16, v8

    move-object v2, v15

    move/from16 v6, v25

    move v8, v6

    goto/16 :goto_32

    :catch_20
    move-exception v0

    move/from16 v25, v2

    move-object v3, v14

    move-object v5, v6

    move-object/from16 v16, v8

    move-object v2, v15

    move-object/from16 v14, v24

    move/from16 v6, v25

    move v8, v6

    goto/16 :goto_3b

    :catchall_a
    move-exception v0

    move/from16 v25, v2

    move-object/from16 v28, v6

    move-object v2, v0

    move/from16 v6, v25

    move-object/from16 v5, v28

    goto/16 :goto_1e

    :catch_21
    move/from16 v25, v2

    move-object/from16 v28, v6

    move-object v3, v14

    move-object v2, v15

    move/from16 v6, v25

    move-object/from16 v5, v28

    goto/16 :goto_28

    :catch_22
    move-exception v0

    move/from16 v25, v2

    move-object/from16 v28, v6

    move-object v3, v14

    move-object/from16 v16, v8

    move-object v2, v15

    move/from16 v8, v25

    move-object/from16 v5, v28

    const/4 v6, 0x0

    goto/16 :goto_32

    :catch_23
    move-exception v0

    move/from16 v25, v2

    move-object/from16 v28, v6

    move-object v3, v14

    move-object/from16 v16, v8

    move-object v2, v15

    move-object/from16 v14, v24

    move/from16 v8, v25

    move-object/from16 v5, v28

    const/4 v6, 0x0

    goto/16 :goto_3b

    :catchall_b
    move-exception v0

    move-object/from16 v28, v6

    move-object v2, v0

    move-object/from16 v5, v28

    goto/16 :goto_1d

    :catch_24
    move-object/from16 v28, v6

    move-object v3, v14

    move-object v2, v15

    move-object/from16 v5, v28

    goto/16 :goto_27

    :catch_25
    move-exception v0

    move-object/from16 v28, v6

    move-object v3, v14

    move-object/from16 v16, v8

    move-object v2, v15

    move-object/from16 v5, v28

    goto/16 :goto_31

    :catch_26
    move-exception v0

    move-object/from16 v28, v6

    move-object v3, v14

    move-object/from16 v16, v8

    move-object v2, v15

    move-object/from16 v14, v24

    move-object/from16 v5, v28

    goto/16 :goto_3a

    :cond_8
    move-object/from16 v28, v6

    move-object v3, v14

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v18, 0x0

    const/16 v21, 0x0

    const/16 v29, 0x0

    .line 403
    :goto_17
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget v2, v0, Ling/galgaev/quran/service/Audio_everyAya_Service;->fileDownloadedCout:I

    const/4 v12, 0x1

    add-int/2addr v2, v12

    iput v2, v0, Ling/galgaev/quran/service/Audio_everyAya_Service;->fileDownloadedCout:I

    .line 406
    invoke-static {v11, v7}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v21, :cond_9

    .line 409
    :try_start_13
    invoke-virtual/range {v21 .. v21}, Ljava/io/BufferedOutputStream;->flush()V

    .line 410
    invoke-virtual/range {v21 .. v21}, Ljava/io/BufferedOutputStream;->close()V

    goto :goto_18

    :catch_27
    move-exception v0

    goto :goto_19

    :cond_9
    :goto_18
    if-eqz v18, :cond_a

    .line 413
    invoke-virtual/range {v18 .. v18}, Ljava/io/OutputStream;->flush()V

    .line 414
    invoke-virtual/range {v18 .. v18}, Ljava/io/OutputStream;->close()V

    :cond_a
    if-eqz v29, :cond_b

    .line 417
    invoke-virtual/range {v29 .. v29}, Ljava/io/InputStream;->close()V

    :cond_b
    if-eqz v15, :cond_c

    .line 419
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_13} :catch_27

    goto :goto_1a

    .line 423
    :goto_19
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_c
    :goto_1a
    if-lez v6, :cond_f

    .line 433
    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v6

    add-int/lit16 v0, v5, -0x400

    int-to-long v12, v0

    cmp-long v0, v6, v12

    if-gez v0, :cond_d

    .line 436
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v0, v0, Ling/galgaev/quran/service/Audio_everyAya_Service;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v5

    invoke-virtual {v0, v9, v5, v6}, Ling/galgaev/quran/download/MyFileChecker;->saveHashBrokenFile(Ljava/lang/String;J)V

    .line 439
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v4, v4, Ling/galgaev/quran/service/Audio_everyAya_Service;->listAdresEnd:Ljava/util/ArrayList;

    iget v5, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->indxPotok:I

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Ling/galgaev/quran/service/Audio_everyAya_Service;->access$100(Ling/galgaev/quran/service/Audio_everyAya_Service;Ljava/lang/String;)V

    goto :goto_1c

    .line 445
    :cond_d
    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v6

    const/16 v2, 0x400

    add-int/2addr v5, v2

    int-to-long v4, v5

    cmp-long v0, v6, v4

    if-lez v0, :cond_e

    .line 449
    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    move-object/from16 v0, v22

    goto :goto_1b

    :cond_e
    move-object/from16 v0, v23

    .line 453
    :goto_1b
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_f

    .line 454
    iget-object v2, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v2, v2, Ling/galgaev/quran/service/Audio_everyAya_Service;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    invoke-virtual {v2, v9}, Ling/galgaev/quran/download/MyFileChecker;->deleteDatafromPref_FileRecovered(Ljava/lang/String;)V

    .line 455
    iget-object v2, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v0, v0, Ling/galgaev/quran/service/Audio_everyAya_Service;->listAdresEnd:Ljava/util/ArrayList;

    iget v5, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->indxPotok:I

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->access$100(Ling/galgaev/quran/service/Audio_everyAya_Service;Ljava/lang/String;)V

    .line 463
    :cond_f
    :goto_1c
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    invoke-static {v0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->access$300(Ling/galgaev/quran/service/Audio_everyAya_Service;)Z

    move-result v2

    iput-boolean v2, v0, Ling/galgaev/quran/service/Audio_everyAya_Service;->internetEst:Z

    .line 464
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-boolean v0, v0, Ling/galgaev/quran/service/Audio_everyAya_Service;->internetEst:Z

    if-nez v0, :cond_10

    .line 465
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    invoke-virtual {v0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->cancelPotoki()V

    .line 466
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v5, v28

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v4, v4, Ling/galgaev/quran/service/Audio_everyAya_Service;->listAdresEnd:Ljava/util/ArrayList;

    iget v5, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->indxPotok:I

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Ling/galgaev/quran/service/Audio_everyAya_Service;->access$100(Ling/galgaev/quran/service/Audio_everyAya_Service;Ljava/lang/String;)V

    :cond_10
    move-object/from16 v16, v8

    goto/16 :goto_4b

    :catch_28
    move-exception v0

    goto :goto_1f

    :catch_29
    move-exception v0

    move-object v5, v6

    move-object v3, v14

    move-object/from16 v16, v8

    move-object v2, v15

    move-object/from16 v14, v24

    goto/16 :goto_3a

    :catchall_c
    move-exception v0

    move-object v5, v6

    move-object v2, v0

    :goto_1d
    const/4 v6, 0x0

    :goto_1e
    const/4 v12, 0x0

    goto/16 :goto_26

    :catch_2a
    move-object v5, v6

    move-object v3, v14

    move-object v2, v15

    goto/16 :goto_27

    :catch_2b
    move-exception v0

    move-object/from16 v24, v2

    :goto_1f
    move-object v5, v6

    move-object v3, v14

    move-object/from16 v16, v8

    move-object v2, v15

    goto/16 :goto_31

    :catch_2c
    move-exception v0

    move-object v5, v6

    move-object v3, v14

    move-object v14, v2

    move-object/from16 v16, v8

    move-object v2, v15

    goto/16 :goto_3a

    :catchall_d
    move-exception v0

    goto :goto_25

    :catch_2d
    move-exception v0

    move-object/from16 v24, v2

    goto :goto_21

    :catch_2e
    move-exception v0

    goto :goto_23

    :catchall_e
    move-exception v0

    goto :goto_24

    :catch_2f
    move-exception v0

    move-object/from16 v24, v2

    goto :goto_20

    :catch_30
    move-exception v0

    goto :goto_22

    :catch_31
    move-exception v0

    move-object/from16 v24, v2

    move-object/from16 v22, v3

    :goto_20
    move-object/from16 v23, v5

    :goto_21
    move-object v5, v6

    move-object v3, v14

    move-object/from16 v16, v8

    goto/16 :goto_30

    :catch_32
    move-exception v0

    move-object/from16 v22, v3

    :goto_22
    move-object/from16 v23, v5

    :goto_23
    move-object v5, v6

    move-object v3, v14

    move-object v14, v2

    move-object/from16 v16, v8

    goto/16 :goto_39

    :catchall_f
    move-exception v0

    move-object/from16 v22, v3

    :goto_24
    move-object/from16 v23, v5

    :goto_25
    move-object v5, v6

    move-object v2, v0

    const/4 v6, 0x0

    const/4 v12, 0x0

    const/4 v15, 0x0

    :goto_26
    const/16 v18, 0x0

    const/16 v21, 0x0

    const/16 v29, 0x0

    goto/16 :goto_45

    :catch_33
    move-object/from16 v22, v3

    :catch_34
    move-object/from16 v23, v5

    :catch_35
    move-object v5, v6

    move-object v3, v14

    const/4 v2, 0x0

    :goto_27
    const/4 v6, 0x0

    :goto_28
    const/4 v12, 0x0

    :goto_29
    const/4 v15, 0x0

    const/16 v21, 0x0

    const/16 v29, 0x0

    :goto_2a
    :try_start_14
    const-string v0, " - - Exception e - -"

    .line 400
    invoke-static {v11, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 401
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "\u041e\u0448\u0438\u0431\u043a\u0430 - Exception "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v14, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v14, v14, Ling/galgaev/quran/service/Audio_everyAya_Service;->listAdresEnd:Ljava/util/ArrayList;

    move-object/from16 v16, v8

    iget v8, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->indxPotok:I

    invoke-virtual {v14, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Ling/galgaev/quran/service/Audio_everyAya_Service;->access$100(Ling/galgaev/quran/service/Audio_everyAya_Service;Ljava/lang/String;)V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_10

    .line 403
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget v8, v0, Ling/galgaev/quran/service/Audio_everyAya_Service;->fileDownloadedCout:I

    const/4 v13, 0x1

    add-int/2addr v8, v13

    iput v8, v0, Ling/galgaev/quran/service/Audio_everyAya_Service;->fileDownloadedCout:I

    .line 406
    invoke-static {v11, v7}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v15, :cond_11

    .line 409
    :try_start_15
    invoke-virtual {v15}, Ljava/io/BufferedOutputStream;->flush()V

    .line 410
    invoke-virtual {v15}, Ljava/io/BufferedOutputStream;->close()V

    goto :goto_2b

    :catch_36
    move-exception v0

    goto :goto_2c

    :cond_11
    :goto_2b
    if-eqz v21, :cond_12

    .line 413
    invoke-virtual/range {v21 .. v21}, Ljava/io/OutputStream;->flush()V

    .line 414
    invoke-virtual/range {v21 .. v21}, Ljava/io/OutputStream;->close()V

    :cond_12
    if-eqz v29, :cond_13

    .line 417
    invoke-virtual/range {v29 .. v29}, Ljava/io/InputStream;->close()V

    :cond_13
    if-eqz v2, :cond_14

    .line 419
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_15
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_15} :catch_36

    goto :goto_2d

    .line 423
    :goto_2c
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_14
    :goto_2d
    if-lez v6, :cond_17

    .line 433
    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v6

    add-int/lit16 v0, v12, -0x400

    int-to-long v13, v0

    cmp-long v0, v6, v13

    if-gez v0, :cond_15

    .line 436
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v0, v0, Ling/galgaev/quran/service/Audio_everyAya_Service;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v6

    invoke-virtual {v0, v9, v6, v7}, Ling/galgaev/quran/download/MyFileChecker;->saveHashBrokenFile(Ljava/lang/String;J)V

    .line 439
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v4, v4, Ling/galgaev/quran/service/Audio_everyAya_Service;->listAdresEnd:Ljava/util/ArrayList;

    iget v6, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->indxPotok:I

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Ling/galgaev/quran/service/Audio_everyAya_Service;->access$100(Ling/galgaev/quran/service/Audio_everyAya_Service;Ljava/lang/String;)V

    goto :goto_2f

    .line 445
    :cond_15
    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v6

    const/16 v2, 0x400

    add-int/2addr v12, v2

    int-to-long v12, v12

    cmp-long v0, v6, v12

    if-lez v0, :cond_16

    .line 449
    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    move-object/from16 v0, v22

    goto :goto_2e

    :cond_16
    move-object/from16 v0, v23

    .line 453
    :goto_2e
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_17

    .line 454
    iget-object v2, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v2, v2, Ling/galgaev/quran/service/Audio_everyAya_Service;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    invoke-virtual {v2, v9}, Ling/galgaev/quran/download/MyFileChecker;->deleteDatafromPref_FileRecovered(Ljava/lang/String;)V

    .line 455
    iget-object v2, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v0, v0, Ling/galgaev/quran/service/Audio_everyAya_Service;->listAdresEnd:Ljava/util/ArrayList;

    iget v6, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->indxPotok:I

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->access$100(Ling/galgaev/quran/service/Audio_everyAya_Service;Ljava/lang/String;)V

    .line 463
    :cond_17
    :goto_2f
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    invoke-static {v0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->access$300(Ling/galgaev/quran/service/Audio_everyAya_Service;)Z

    move-result v2

    iput-boolean v2, v0, Ling/galgaev/quran/service/Audio_everyAya_Service;->internetEst:Z

    .line 464
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-boolean v0, v0, Ling/galgaev/quran/service/Audio_everyAya_Service;->internetEst:Z

    if-nez v0, :cond_2f

    .line 465
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    invoke-virtual {v0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->cancelPotoki()V

    .line 466
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    goto/16 :goto_42

    :catchall_10
    move-exception v0

    goto/16 :goto_43

    :catch_37
    move-exception v0

    move-object/from16 v24, v2

    move-object/from16 v22, v3

    move-object/from16 v23, v5

    move-object v5, v6

    move-object/from16 v16, v8

    move-object v3, v14

    :goto_30
    const/4 v2, 0x0

    :goto_31
    const/4 v6, 0x0

    const/4 v8, 0x0

    :goto_32
    const/4 v15, 0x0

    const/16 v21, 0x0

    const/16 v29, 0x0

    :goto_33
    :try_start_16
    const-string v12, "MalformedURL - \u041f\u043e\u0442\u043e\u043a "

    .line 396
    invoke-virtual {v0}, Ljava/net/MalformedURLException;->getMessage()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Ling/galgaev/quran/common/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 397
    iget-object v12, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v14, v24

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/net/MalformedURLException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->access$100(Ling/galgaev/quran/service/Audio_everyAya_Service;Ljava/lang/String;)V
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_11

    .line 403
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget v12, v0, Ling/galgaev/quran/service/Audio_everyAya_Service;->fileDownloadedCout:I

    const/4 v13, 0x1

    add-int/2addr v12, v13

    iput v12, v0, Ling/galgaev/quran/service/Audio_everyAya_Service;->fileDownloadedCout:I

    .line 406
    invoke-static {v11, v7}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v15, :cond_18

    .line 409
    :try_start_17
    invoke-virtual {v15}, Ljava/io/BufferedOutputStream;->flush()V

    .line 410
    invoke-virtual {v15}, Ljava/io/BufferedOutputStream;->close()V

    goto :goto_34

    :catch_38
    move-exception v0

    goto :goto_35

    :cond_18
    :goto_34
    if-eqz v21, :cond_19

    .line 413
    invoke-virtual/range {v21 .. v21}, Ljava/io/OutputStream;->flush()V

    .line 414
    invoke-virtual/range {v21 .. v21}, Ljava/io/OutputStream;->close()V

    :cond_19
    if-eqz v29, :cond_1a

    .line 417
    invoke-virtual/range {v29 .. v29}, Ljava/io/InputStream;->close()V

    :cond_1a
    if-eqz v2, :cond_1b

    .line 419
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_17} :catch_38

    goto :goto_36

    .line 423
    :goto_35
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_1b
    :goto_36
    if-lez v8, :cond_1e

    .line 433
    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v7

    add-int/lit16 v0, v6, -0x400

    int-to-long v12, v0

    cmp-long v0, v7, v12

    if-gez v0, :cond_1c

    .line 436
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v0, v0, Ling/galgaev/quran/service/Audio_everyAya_Service;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v6

    invoke-virtual {v0, v9, v6, v7}, Ling/galgaev/quran/download/MyFileChecker;->saveHashBrokenFile(Ljava/lang/String;J)V

    .line 439
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v4, v4, Ling/galgaev/quran/service/Audio_everyAya_Service;->listAdresEnd:Ljava/util/ArrayList;

    iget v6, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->indxPotok:I

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Ling/galgaev/quran/service/Audio_everyAya_Service;->access$100(Ling/galgaev/quran/service/Audio_everyAya_Service;Ljava/lang/String;)V

    goto :goto_38

    .line 445
    :cond_1c
    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v7

    const/16 v2, 0x400

    add-int/2addr v6, v2

    int-to-long v12, v6

    cmp-long v0, v7, v12

    if-lez v0, :cond_1d

    .line 449
    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    move-object/from16 v0, v22

    goto :goto_37

    :cond_1d
    move-object/from16 v0, v23

    .line 453
    :goto_37
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_1e

    .line 454
    iget-object v2, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v2, v2, Ling/galgaev/quran/service/Audio_everyAya_Service;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    invoke-virtual {v2, v9}, Ling/galgaev/quran/download/MyFileChecker;->deleteDatafromPref_FileRecovered(Ljava/lang/String;)V

    .line 455
    iget-object v2, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v0, v0, Ling/galgaev/quran/service/Audio_everyAya_Service;->listAdresEnd:Ljava/util/ArrayList;

    iget v6, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->indxPotok:I

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->access$100(Ling/galgaev/quran/service/Audio_everyAya_Service;Ljava/lang/String;)V

    .line 463
    :cond_1e
    :goto_38
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    invoke-static {v0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->access$300(Ling/galgaev/quran/service/Audio_everyAya_Service;)Z

    move-result v2

    iput-boolean v2, v0, Ling/galgaev/quran/service/Audio_everyAya_Service;->internetEst:Z

    .line 464
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-boolean v0, v0, Ling/galgaev/quran/service/Audio_everyAya_Service;->internetEst:Z

    if-nez v0, :cond_2f

    .line 465
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    invoke-virtual {v0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->cancelPotoki()V

    .line 466
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    goto/16 :goto_42

    :catch_39
    move-exception v0

    move-object/from16 v22, v3

    move-object/from16 v23, v5

    move-object v5, v6

    move-object/from16 v16, v8

    move-object v3, v14

    move-object v14, v2

    :goto_39
    const/4 v2, 0x0

    :goto_3a
    const/4 v6, 0x0

    const/4 v8, 0x0

    :goto_3b
    const/4 v15, 0x0

    const/16 v21, 0x0

    const/16 v29, 0x0

    :goto_3c
    :try_start_18
    const-string v12, "Protocol - \u041f\u043e\u0442\u043e\u043a  = "

    .line 392
    invoke-virtual {v0}, Ljava/net/ProtocolException;->getMessage()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Ling/galgaev/quran/common/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 393
    iget-object v12, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/net/ProtocolException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->access$100(Ling/galgaev/quran/service/Audio_everyAya_Service;Ljava/lang/String;)V
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_11

    .line 403
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget v12, v0, Ling/galgaev/quran/service/Audio_everyAya_Service;->fileDownloadedCout:I

    const/4 v13, 0x1

    add-int/2addr v12, v13

    iput v12, v0, Ling/galgaev/quran/service/Audio_everyAya_Service;->fileDownloadedCout:I

    .line 406
    invoke-static {v11, v7}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v15, :cond_1f

    .line 409
    :try_start_19
    invoke-virtual {v15}, Ljava/io/BufferedOutputStream;->flush()V

    .line 410
    invoke-virtual {v15}, Ljava/io/BufferedOutputStream;->close()V

    goto :goto_3d

    :catch_3a
    move-exception v0

    goto :goto_3e

    :cond_1f
    :goto_3d
    if-eqz v21, :cond_20

    .line 413
    invoke-virtual/range {v21 .. v21}, Ljava/io/OutputStream;->flush()V

    .line 414
    invoke-virtual/range {v21 .. v21}, Ljava/io/OutputStream;->close()V

    :cond_20
    if-eqz v29, :cond_21

    .line 417
    invoke-virtual/range {v29 .. v29}, Ljava/io/InputStream;->close()V

    :cond_21
    if-eqz v2, :cond_22

    .line 419
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_19
    .catch Ljava/io/IOException; {:try_start_19 .. :try_end_19} :catch_3a

    goto :goto_3f

    .line 423
    :goto_3e
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_22
    :goto_3f
    if-lez v8, :cond_25

    .line 433
    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v7

    add-int/lit16 v0, v6, -0x400

    int-to-long v12, v0

    cmp-long v0, v7, v12

    if-gez v0, :cond_23

    .line 436
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v0, v0, Ling/galgaev/quran/service/Audio_everyAya_Service;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v6

    invoke-virtual {v0, v9, v6, v7}, Ling/galgaev/quran/download/MyFileChecker;->saveHashBrokenFile(Ljava/lang/String;J)V

    .line 439
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v4, v4, Ling/galgaev/quran/service/Audio_everyAya_Service;->listAdresEnd:Ljava/util/ArrayList;

    iget v6, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->indxPotok:I

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Ling/galgaev/quran/service/Audio_everyAya_Service;->access$100(Ling/galgaev/quran/service/Audio_everyAya_Service;Ljava/lang/String;)V

    goto :goto_41

    .line 445
    :cond_23
    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v7

    const/16 v2, 0x400

    add-int/2addr v6, v2

    int-to-long v12, v6

    cmp-long v0, v7, v12

    if-lez v0, :cond_24

    .line 449
    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    move-object/from16 v0, v22

    goto :goto_40

    :cond_24
    move-object/from16 v0, v23

    .line 453
    :goto_40
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_25

    .line 454
    iget-object v2, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v2, v2, Ling/galgaev/quran/service/Audio_everyAya_Service;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    invoke-virtual {v2, v9}, Ling/galgaev/quran/download/MyFileChecker;->deleteDatafromPref_FileRecovered(Ljava/lang/String;)V

    .line 455
    iget-object v2, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v0, v0, Ling/galgaev/quran/service/Audio_everyAya_Service;->listAdresEnd:Ljava/util/ArrayList;

    iget v6, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->indxPotok:I

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->access$100(Ling/galgaev/quran/service/Audio_everyAya_Service;Ljava/lang/String;)V

    .line 463
    :cond_25
    :goto_41
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    invoke-static {v0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->access$300(Ling/galgaev/quran/service/Audio_everyAya_Service;)Z

    move-result v2

    iput-boolean v2, v0, Ling/galgaev/quran/service/Audio_everyAya_Service;->internetEst:Z

    .line 464
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-boolean v0, v0, Ling/galgaev/quran/service/Audio_everyAya_Service;->internetEst:Z

    if-nez v0, :cond_2f

    .line 465
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    invoke-virtual {v0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->cancelPotoki()V

    .line 466
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    :goto_42
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v4, v4, Ling/galgaev/quran/service/Audio_everyAya_Service;->listAdresEnd:Ljava/util/ArrayList;

    iget v5, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->indxPotok:I

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Ling/galgaev/quran/service/Audio_everyAya_Service;->access$100(Ling/galgaev/quran/service/Audio_everyAya_Service;Ljava/lang/String;)V

    goto/16 :goto_4b

    :catchall_11
    move-exception v0

    move v12, v6

    move v6, v8

    :goto_43
    move-object/from16 v18, v21

    move-object/from16 v21, v15

    move-object v15, v2

    :goto_44
    move-object v2, v0

    .line 403
    :goto_45
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget v3, v0, Ling/galgaev/quran/service/Audio_everyAya_Service;->fileDownloadedCout:I

    const/4 v8, 0x1

    add-int/2addr v3, v8

    iput v3, v0, Ling/galgaev/quran/service/Audio_everyAya_Service;->fileDownloadedCout:I

    .line 406
    invoke-static {v11, v7}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v21, :cond_26

    .line 409
    :try_start_1a
    invoke-virtual/range {v21 .. v21}, Ljava/io/BufferedOutputStream;->flush()V

    .line 410
    invoke-virtual/range {v21 .. v21}, Ljava/io/BufferedOutputStream;->close()V

    goto :goto_46

    :catch_3b
    move-exception v0

    goto :goto_47

    :cond_26
    :goto_46
    if-eqz v18, :cond_27

    .line 413
    invoke-virtual/range {v18 .. v18}, Ljava/io/OutputStream;->flush()V

    .line 414
    invoke-virtual/range {v18 .. v18}, Ljava/io/OutputStream;->close()V

    :cond_27
    if-eqz v29, :cond_28

    .line 417
    invoke-virtual/range {v29 .. v29}, Ljava/io/InputStream;->close()V

    :cond_28
    if-eqz v15, :cond_29

    .line 419
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_1a .. :try_end_1a} :catch_3b

    goto :goto_48

    .line 423
    :goto_47
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_29
    :goto_48
    if-lez v6, :cond_2c

    .line 433
    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v6

    add-int/lit16 v0, v12, -0x400

    int-to-long v13, v0

    cmp-long v0, v6, v13

    if-gez v0, :cond_2a

    .line 436
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v0, v0, Ling/galgaev/quran/service/Audio_everyAya_Service;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v6

    invoke-virtual {v0, v9, v6, v7}, Ling/galgaev/quran/download/MyFileChecker;->saveHashBrokenFile(Ljava/lang/String;J)V

    .line 439
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v4, v4, Ling/galgaev/quran/service/Audio_everyAya_Service;->listAdresEnd:Ljava/util/ArrayList;

    iget v6, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->indxPotok:I

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Ling/galgaev/quran/service/Audio_everyAya_Service;->access$100(Ling/galgaev/quran/service/Audio_everyAya_Service;Ljava/lang/String;)V

    goto :goto_4a

    .line 445
    :cond_2a
    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v3

    const/16 v6, 0x400

    add-int/2addr v12, v6

    int-to-long v6, v12

    cmp-long v0, v3, v6

    if-lez v0, :cond_2b

    .line 449
    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    move-object/from16 v0, v22

    goto :goto_49

    :cond_2b
    move-object/from16 v0, v23

    .line 453
    :goto_49
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_2c

    .line 454
    iget-object v3, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v3, v3, Ling/galgaev/quran/service/Audio_everyAya_Service;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    invoke-virtual {v3, v9}, Ling/galgaev/quran/download/MyFileChecker;->deleteDatafromPref_FileRecovered(Ljava/lang/String;)V

    .line 455
    iget-object v3, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v0, v0, Ling/galgaev/quran/service/Audio_everyAya_Service;->listAdresEnd:Ljava/util/ArrayList;

    iget v6, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->indxPotok:I

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->access$100(Ling/galgaev/quran/service/Audio_everyAya_Service;Ljava/lang/String;)V

    .line 463
    :cond_2c
    :goto_4a
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    invoke-static {v0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->access$300(Ling/galgaev/quran/service/Audio_everyAya_Service;)Z

    move-result v3

    iput-boolean v3, v0, Ling/galgaev/quran/service/Audio_everyAya_Service;->internetEst:Z

    .line 464
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-boolean v0, v0, Ling/galgaev/quran/service/Audio_everyAya_Service;->internetEst:Z

    if-nez v0, :cond_2d

    .line 465
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    invoke-virtual {v0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->cancelPotoki()V

    .line 466
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v4, v4, Ling/galgaev/quran/service/Audio_everyAya_Service;->listAdresEnd:Ljava/util/ArrayList;

    iget v5, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->indxPotok:I

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Ling/galgaev/quran/service/Audio_everyAya_Service;->access$100(Ling/galgaev/quran/service/Audio_everyAya_Service;Ljava/lang/String;)V

    .line 469
    :cond_2d
    throw v2

    :cond_2e
    move-object/from16 v16, v8

    move-object v3, v14

    .line 472
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0424\u0430\u0439\u043b \u0441\u0443\u0449\u0435\u0441\u0442\u0432\u0443\u0435\u0442 \u043d\u0435 \u043a\u0430\u0447\u0430\u044e "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v4, v4, Ling/galgaev/quran/service/Audio_everyAya_Service;->listAdresEnd:Ljava/util/ArrayList;

    iget v5, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->indxPotok:I

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Ling/galgaev/quran/service/Audio_everyAya_Service;->access$100(Ling/galgaev/quran/service/Audio_everyAya_Service;Ljava/lang/String;)V

    .line 475
    :cond_2f
    :goto_4b
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v0, v0, Ling/galgaev/quran/service/Audio_everyAya_Service;->intent:Landroid/content/Intent;

    const/16 v2, 0x1bc

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 476
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v0, v0, Ling/galgaev/quran/service/Audio_everyAya_Service;->intent:Landroid/content/Intent;

    iget-object v2, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    invoke-static {v2}, Ling/galgaev/quran/service/Audio_everyAya_Service;->access$200(Ling/galgaev/quran/service/Audio_everyAya_Service;)I

    move-result v2

    move-object/from16 v4, v16

    invoke-virtual {v0, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 477
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v2, v0, Ling/galgaev/quran/service/Audio_everyAya_Service;->intent:Landroid/content/Intent;

    invoke-virtual {v0, v2}, Ling/galgaev/quran/service/Audio_everyAya_Service;->sendBroadcast(Landroid/content/Intent;)V

    .line 481
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    invoke-static {v0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->access$400(Ling/galgaev/quran/service/Audio_everyAya_Service;)I

    move-result v0

    iget-object v2, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget v2, v2, Ling/galgaev/quran/service/Audio_everyAya_Service;->fileDownloadedCout:I

    if-gt v0, v2, :cond_30

    .line 482
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v0, v0, Ling/galgaev/quran/service/Audio_everyAya_Service;->intent:Landroid/content/Intent;

    const/16 v2, 0x22b

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 483
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v0, v0, Ling/galgaev/quran/service/Audio_everyAya_Service;->intent:Landroid/content/Intent;

    iget-object v2, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    invoke-static {v2}, Ling/galgaev/quran/service/Audio_everyAya_Service;->access$200(Ling/galgaev/quran/service/Audio_everyAya_Service;)I

    move-result v2

    invoke-virtual {v0, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 484
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v0, v0, Ling/galgaev/quran/service/Audio_everyAya_Service;->intent:Landroid/content/Intent;

    const-string v2, "message"

    const-string v3, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043e\u043a\u043e\u043d\u0447\u0435\u043d\u0430"

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 485
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-object v2, v0, Ling/galgaev/quran/service/Audio_everyAya_Service;->intent:Landroid/content/Intent;

    invoke-virtual {v0, v2}, Ling/galgaev/quran/service/Audio_everyAya_Service;->sendBroadcast(Landroid/content/Intent;)V

    .line 487
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041e\u043a\u043e\u043d\u0447\u0430\u043d\u0438\u0435 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0438 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    invoke-static {v3}, Ling/galgaev/quran/service/Audio_everyAya_Service;->access$400(Ling/galgaev/quran/service/Audio_everyAya_Service;)I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 488
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    invoke-static {v0, v2}, Ling/galgaev/quran/service/Audio_everyAya_Service;->access$100(Ling/galgaev/quran/service/Audio_everyAya_Service;Ljava/lang/String;)V

    .line 489
    iget-object v0, v1, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    invoke-virtual {v0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->stop()V

    :cond_30
    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 235
    iget-object v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->this$0:Ling/galgaev/quran/service/Audio_everyAya_Service;

    iget-boolean v0, v0, Ling/galgaev/quran/service/Audio_everyAya_Service;->isNeedCancelExecutor:Z

    if-nez v0, :cond_0

    .line 236
    invoke-direct {p0}, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;->newZagruz()V

    :cond_0
    return-void
.end method
