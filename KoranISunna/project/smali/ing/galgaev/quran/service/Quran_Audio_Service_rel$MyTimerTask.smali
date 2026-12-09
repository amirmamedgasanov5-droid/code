.class Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyTimerTask;
.super Ljava/util/TimerTask;
.source "Quran_Audio_Service_rel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/service/Quran_Audio_Service_rel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyTimerTask"
.end annotation


# instance fields
.field msg:Ljava/lang/String;

.field taskDownloading:Ling/galgaev/quran/download/DownloadInetFile;

.field final synthetic this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;


# direct methods
.method constructor <init>(Ling/galgaev/quran/service/Quran_Audio_Service_rel;Ljava/util/Timer;Ling/galgaev/quran/download/DownloadInetFile;)V
    .locals 1

    .line 2305
    iput-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyTimerTask;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    const-string v0, "EMPTY"

    .line 2303
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyTimerTask;->msg:Ljava/lang/String;

    .line 2307
    iput-object p2, p1, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->timerDownloading:Ljava/util/Timer;

    .line 2308
    iput-object p3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyTimerTask;->taskDownloading:Ling/galgaev/quran/download/DownloadInetFile;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 2317
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MyTimerTask \u0441\u043e\u0441\u0442\u043e\u044f\u043d\u0438\u0435 \u0417\u0410\u0414\u0410\u0427\u0418(\u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0441 \u0438\u043d\u0435\u0442\u0430) "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyTimerTask;->taskDownloading:Ling/galgaev/quran/download/DownloadInetFile;

    invoke-virtual {v1}, Ling/galgaev/quran/download/DownloadInetFile;->getStatus()Landroid/os/AsyncTask$Status;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/AsyncTask$Status;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2320
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyTimerTask;->taskDownloading:Ling/galgaev/quran/download/DownloadInetFile;

    invoke-virtual {v0}, Ling/galgaev/quran/download/DownloadInetFile;->getStatus()Landroid/os/AsyncTask$Status;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/AsyncTask$Status;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "FINISHED"

    if-ne v0, v2, :cond_9

    const/4 v0, 0x0

    .line 2324
    :try_start_0
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyTimerTask;->taskDownloading:Ling/galgaev/quran/download/DownloadInetFile;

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

    .line 2328
    invoke-virtual {v2}, Ljava/util/concurrent/ExecutionException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception v2

    .line 2326
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_0
    const/4 v2, 0x0

    .line 2332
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

    if-eqz v5, :cond_2

    .line 2339
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyTimerTask;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-virtual {v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->playNOW()V

    goto :goto_5

    :cond_2
    const/16 v5, 0x194

    if-ne v2, v5, :cond_3

    const-string v0, "\u0422\u0430\u043a\u043e\u0433\u043e \u0410\u044f\u0442\u0430(\u0434\u0430\u043d\u043d\u043e\u0433\u043e \u0447\u0442\u0435\u0446\u0430) \u043d\u0435\u0442 \u043d\u0430 \u0441\u0435\u0440\u0432\u0435\u0440\u0435"

    .line 2343
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyTimerTask;->msg:Ljava/lang/String;

    .line 2344
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyTimerTask;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-static {v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$1100(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V

    goto :goto_5

    :cond_3
    const/16 v6, -0x3e8

    if-ne v2, v6, :cond_4

    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0431\u044b\u043b\u0430 \u043f\u0440\u0435\u0440\u0432\u0430\u043d\u0430. \u041d\u0435\u0441\u0442\u0430\u0431\u0438\u043b\u044c\u043d\u043e\u0435 \u0441\u043e\u0435\u0434\u0438\u043d\u0435\u043d\u0438\u0435!"

    .line 2348
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyTimerTask;->msg:Ljava/lang/String;

    .line 2349
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyTimerTask;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-static {v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$1100(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V

    goto :goto_5

    :cond_4
    if-eq v2, v5, :cond_5

    const/4 v5, 0x1

    goto :goto_4

    :cond_5
    const/4 v5, 0x0

    :goto_4
    if-eq v2, v3, :cond_6

    const/4 v0, 0x1

    :cond_6
    and-int/2addr v0, v5

    if-eqz v0, :cond_7

    .line 2354
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u041e\u0448\u0438\u0431\u043a\u0430 \u0441\u043e\u0435\u0434\u0438\u043d\u0435\u043d\u0438\u044f - "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyTimerTask;->msg:Ljava/lang/String;

    .line 2355
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyTimerTask;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-static {v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$1100(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V

    .line 2360
    :cond_7
    :goto_5
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyTimerTask;->msg:Ljava/lang/String;

    const-string v2, "EMPTY"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 2361
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyTimerTask;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget-object v0, v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->handler:Landroid/os/Handler;

    new-instance v2, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyTimerTask$1;

    invoke-direct {v2, p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyTimerTask$1;-><init>(Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyTimerTask;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_8
    const-string v0, "timerDownloading \u0434\u043e\u0448\u0435\u043b \u0434\u043e \u043b\u043e\u0433\u0438\u0447\u0435\u0441\u043a\u043e\u0433\u043e \u043a\u043e\u043d\u0446\u0430"

    .line 2370
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2371
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyTimerTask;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-virtual {v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->timerDownloadKill()V

    :cond_9
    return-void
.end method
