.class Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapterOLD$GetImageTask;
.super Landroid/os/AsyncTask;
.source "PapperAyaPageObjectAdapterOLD.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapterOLD;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "GetImageTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/String;",
        "Ljava/lang/Integer;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field pagePos:I

.field position:I

.field final synthetic this$0:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapterOLD;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapterOLD;II)V
    .locals 0

    .line 344
    iput-object p1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapterOLD$GetImageTask;->this$0:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapterOLD;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 345
    iput p3, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapterOLD$GetImageTask;->pagePos:I

    .line 346
    iput p2, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapterOLD$GetImageTask;->position:I

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 339
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapterOLD$GetImageTask;->doInBackground([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/String;)Ljava/lang/String;
    .locals 13

    .line 356
    iget-object v0, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapterOLD$GetImageTask;->this$0:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapterOLD;

    iget v1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapterOLD$GetImageTask;->pagePos:I

    invoke-static {v0, v1}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapterOLD;->access$100(Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapterOLD;I)Ljava/lang/String;

    move-result-object v0

    .line 358
    new-instance v1, Ljava/io/File;

    sget-object v2, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapterOLD;->vaiPNGdir:Ljava/lang/String;

    invoke-direct {v1, v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 361
    :try_start_0
    new-instance v2, Ljava/net/URL;

    const/4 v3, 0x0

    aget-object p1, p1, v3

    invoke-direct {v2, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 362
    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    .line 363
    invoke-virtual {p1}, Ljava/net/URLConnection;->connect()V

    .line 364
    invoke-virtual {p1}, Ljava/net/URLConnection;->getContentLength()I

    move-result p1

    .line 366
    new-instance v4, Ljava/io/BufferedInputStream;

    invoke-virtual {v2}, Ljava/net/URL;->openStream()Ljava/io/InputStream;

    move-result-object v2

    invoke-direct {v4, v2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 367
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const-string v1, "myLogs"

    .line 369
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043f\u043e\u0448\u043b\u0430 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " position "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapterOLD$GetImageTask;->position:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v1, 0x400

    new-array v1, v1, [B

    const-wide/16 v5, 0x0

    .line 374
    :goto_0
    invoke-virtual {v4, v1}, Ljava/io/InputStream;->read([B)I

    move-result v7

    const/4 v8, -0x1

    if-eq v7, v8, :cond_0

    int-to-long v8, v7

    add-long/2addr v5, v8

    const/4 v8, 0x1

    new-array v8, v8, [Ljava/lang/Integer;

    const-wide/16 v9, 0x64

    mul-long v9, v9, v5

    int-to-long v11, p1

    .line 376
    div-long/2addr v9, v11

    long-to-int v10, v9

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v3

    invoke-virtual {p0, v8}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapterOLD$GetImageTask;->publishProgress([Ljava/lang/Object;)V

    .line 377
    invoke-virtual {v2, v1, v3, v7}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    .line 380
    :cond_0
    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V

    .line 381
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    .line 382
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 385
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return-object v0
.end method

.method protected onCancelled()V
    .locals 0

    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 339
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapterOLD$GetImageTask;->onPostExecute(Ljava/lang/String;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/String;)V
    .locals 1

    .line 408
    iget-object p1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapterOLD$GetImageTask;->this$0:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapterOLD;

    iget v0, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapterOLD$GetImageTask;->pagePos:I

    invoke-static {p1, v0}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapterOLD;->access$200(Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapterOLD;I)V

    .line 410
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043e\u043a\u043e\u043d\u0447\u0435\u043d\u0430 "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapterOLD$GetImageTask;->position:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "myLogs"

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 2

    .line 350
    iget-object v0, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapterOLD$GetImageTask;->this$0:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapterOLD;

    invoke-static {v0}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapterOLD;->access$000(Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapterOLD;)Landroid/widget/ProgressBar;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    return-void
.end method

.method protected varargs onProgressUpdate([Ljava/lang/Integer;)V
    .locals 0

    return-void
.end method

.method protected bridge synthetic onProgressUpdate([Ljava/lang/Object;)V
    .locals 0

    .line 339
    check-cast p1, [Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapterOLD$GetImageTask;->onProgressUpdate([Ljava/lang/Integer;)V

    return-void
.end method
