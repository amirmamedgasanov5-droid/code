.class Ling/galgaev/quran/service/Quran_Audio_Service$MyTimerTask;
.super Ljava/util/TimerTask;
.source "Quran_Audio_Service.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/service/Quran_Audio_Service;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyTimerTask"
.end annotation


# instance fields
.field msg:Ljava/lang/String;

.field taskDownloading:Ling/galgaev/quran/download/DownloadInetFile;

.field final synthetic this$0:Ling/galgaev/quran/service/Quran_Audio_Service;


# direct methods
.method constructor <init>(Ling/galgaev/quran/service/Quran_Audio_Service;Ljava/util/Timer;Ling/galgaev/quran/download/DownloadInetFile;)V
    .locals 1

    .line 2443
    iput-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service$MyTimerTask;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    const-string v0, "EMPTY"

    .line 2441
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$MyTimerTask;->msg:Ljava/lang/String;

    .line 2445
    iput-object p2, p1, Ling/galgaev/quran/service/Quran_Audio_Service;->timerDownloading:Ljava/util/Timer;

    .line 2446
    iput-object p3, p0, Ling/galgaev/quran/service/Quran_Audio_Service$MyTimerTask;->taskDownloading:Ling/galgaev/quran/download/DownloadInetFile;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 2453
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MyTimerTask \u0441\u043e\u0441\u0442\u043e\u044f\u043d\u0438\u0435 \u0417\u0410\u0414\u0410\u0427\u0418(\u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0441 \u0438\u043d\u0435\u0442\u0430) "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service$MyTimerTask;->taskDownloading:Ling/galgaev/quran/download/DownloadInetFile;

    invoke-virtual {v1}, Ling/galgaev/quran/download/DownloadInetFile;->getStatus()Landroid/os/AsyncTask$Status;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/AsyncTask$Status;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2456
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$MyTimerTask;->taskDownloading:Ling/galgaev/quran/download/DownloadInetFile;

    invoke-virtual {v0}, Ling/galgaev/quran/download/DownloadInetFile;->getStatus()Landroid/os/AsyncTask$Status;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/AsyncTask$Status;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "FINISHED"

    if-ne v0, v2, :cond_b

    const/4 v0, 0x0

    .line 2460
    :try_start_0
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service$MyTimerTask;->taskDownloading:Ling/galgaev/quran/download/DownloadInetFile;

    invoke-virtual {v2}, Ling/galgaev/quran/download/DownloadInetFile;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 2464
    invoke-virtual {v2}, Ljava/util/concurrent/ExecutionException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception v2

    .line 2462
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_0
    const/4 v2, 0x0

    .line 2468
    :goto_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "MyTimerTask \u0420\u0435\u0437\u0443\u043b\u044c\u0442\u0430\u0442 \u0432 onPostExecute "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v3, 0xc8

    const/4 v4, 0x1

    if-ne v2, v3, :cond_0

    const/4 v5, 0x1

    goto :goto_2

    :cond_0
    const/4 v5, 0x0

    :goto_2
    const/16 v6, 0xce

    if-ne v2, v6, :cond_1

    const/4 v6, 0x1

    goto :goto_3

    :cond_1
    const/4 v6, 0x0

    :goto_3
    or-int/2addr v5, v6

    const-string v6, "EMPTY"

    if-eqz v5, :cond_2

    .line 2475
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$MyTimerTask;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-virtual {v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->playNOW()V

    goto/16 :goto_5

    :cond_2
    const/16 v5, 0x194

    if-ne v2, v5, :cond_4

    .line 2480
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$MyTimerTask;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$1000(Ling/galgaev/quran/service/Quran_Audio_Service;)V

    .line 2482
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$MyTimerTask;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$2500(Ling/galgaev/quran/service/Quran_Audio_Service;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 2483
    iput-object v6, p0, Ling/galgaev/quran/service/Quran_Audio_Service$MyTimerTask;->msg:Ljava/lang/String;

    goto/16 :goto_5

    :cond_3
    const-string v0, "\u0422\u0430\u043a\u043e\u0433\u043e \u0410\u044f\u0442\u0430(\u0434\u0430\u043d\u043d\u043e\u0433\u043e \u0447\u0442\u0435\u0446\u0430) \u043d\u0435\u0442 \u043d\u0430 \u0441\u0435\u0440\u0432\u0435\u0440\u0435"

    .line 2485
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$MyTimerTask;->msg:Ljava/lang/String;

    goto/16 :goto_5

    :cond_4
    const/16 v7, -0x3e8

    if-ne v2, v7, :cond_5

    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0431\u044b\u043b\u0430 \u043f\u0440\u0435\u0440\u0432\u0430\u043d\u0430. \u041d\u0435\u0441\u0442\u0430\u0431\u0438\u043b\u044c\u043d\u043e\u0435 \u0441\u043e\u0435\u0434\u0438\u043d\u0435\u043d\u0438\u0435!"

    .line 2489
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$MyTimerTask;->msg:Ljava/lang/String;

    .line 2490
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$MyTimerTask;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$1000(Ling/galgaev/quran/service/Quran_Audio_Service;)V

    goto/16 :goto_5

    :cond_5
    const/16 v7, 0x566a    # 3.1E-41f

    if-ne v2, v7, :cond_6

    .line 2496
    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Ling/galgaev/quran/service/Quran_Audio_Service;->vaiQURANdir:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service$MyTimerTask;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {v3}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$2200(Ling/galgaev/quran/service/Quran_Audio_Service;)I

    move-result v4

    iget-object v5, p0, Ling/galgaev/quran/service/Quran_Audio_Service$MyTimerTask;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {v5}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$300(Ling/galgaev/quran/service/Quran_Audio_Service;)I

    move-result v5

    invoke-static {v3, v4, v5}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$2600(Ling/galgaev/quran/service/Quran_Audio_Service;II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2497
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 2498
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$MyTimerTask;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    iget-object v0, v0, Ling/galgaev/quran/service/Quran_Audio_Service;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Ling/galgaev/quran/service/Quran_Audio_Service;->vaiQURANdir:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service$MyTimerTask;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {v3}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$2200(Ling/galgaev/quran/service/Quran_Audio_Service;)I

    move-result v4

    iget-object v5, p0, Ling/galgaev/quran/service/Quran_Audio_Service$MyTimerTask;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {v5}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$300(Ling/galgaev/quran/service/Quran_Audio_Service;)I

    move-result v5

    invoke-static {v3, v4, v5}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$2600(Ling/galgaev/quran/service/Quran_Audio_Service;II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ling/galgaev/quran/download/MyFileChecker;->deleteDatafromPref_FileRecovered(Ljava/lang/String;)V

    const-string v0, "\u041e\u0448\u0438\u0431\u043a\u0430 \u0444\u0430\u0439\u043b\u0430, \u043f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u0441\u043d\u043e\u0432\u0430"

    .line 2501
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$MyTimerTask;->msg:Ljava/lang/String;

    .line 2502
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$MyTimerTask;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$1000(Ling/galgaev/quran/service/Quran_Audio_Service;)V

    goto :goto_5

    :cond_6
    if-eq v2, v5, :cond_7

    const/4 v5, 0x1

    goto :goto_4

    :cond_7
    const/4 v5, 0x0

    :goto_4
    if-eq v2, v3, :cond_8

    const/4 v0, 0x1

    :cond_8
    and-int/2addr v0, v5

    if-eqz v0, :cond_9

    .line 2508
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u041e\u0448\u0438\u0431\u043a\u0430 \u0441\u043e\u0435\u0434\u0438\u043d\u0435\u043d\u0438\u044f - "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$MyTimerTask;->msg:Ljava/lang/String;

    .line 2509
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$MyTimerTask;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$1000(Ling/galgaev/quran/service/Quran_Audio_Service;)V

    .line 2515
    :cond_9
    :goto_5
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$MyTimerTask;->msg:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 2517
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$MyTimerTask;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service$MyTimerTask;->msg:Ljava/lang/String;

    invoke-static {v0, v2}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$700(Ling/galgaev/quran/service/Quran_Audio_Service;Ljava/lang/String;)V

    :cond_a
    const-string v0, "timerDownloading \u0434\u043e\u0448\u0435\u043b \u0434\u043e \u043b\u043e\u0433\u0438\u0447\u0435\u0441\u043a\u043e\u0433\u043e \u043a\u043e\u043d\u0446\u0430"

    .line 2527
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2528
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$MyTimerTask;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-virtual {v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->timerDownloadKill()V

    :cond_b
    return-void
.end method
