.class Ling/galgaev/quran/common/PlayQuran_Zubri_Native$MyTimerTask;
.super Ljava/util/TimerTask;
.source "PlayQuran_Zubri_Native.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/common/PlayQuran_Zubri_Native;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "MyTimerTask"
.end annotation


# instance fields
.field ayaPlayAfterDownloding:I

.field taskDownloading:Ling/galgaev/quran/download/DownloadInetFile;

.field final synthetic this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

.field timer:Ljava/util/Timer;


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;Ljava/util/Timer;Ling/galgaev/quran/download/DownloadInetFile;I)V
    .locals 0

    .line 1115
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$MyTimerTask;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    .line 1116
    iput-object p2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$MyTimerTask;->timer:Ljava/util/Timer;

    .line 1117
    iput-object p3, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$MyTimerTask;->taskDownloading:Ling/galgaev/quran/download/DownloadInetFile;

    .line 1118
    iput p4, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$MyTimerTask;->ayaPlayAfterDownloding:I

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1128
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " \u0441\u043e\u0441\u0442\u043e\u044f\u043d\u0438\u0435 \u0417\u0410\u0414\u0410\u0427\u0418(\u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0441 \u0438\u043d\u0435\u0442\u0430) "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$MyTimerTask;->taskDownloading:Ling/galgaev/quran/download/DownloadInetFile;

    .line 1129
    invoke-virtual {v1}, Ling/galgaev/quran/download/DownloadInetFile;->getStatus()Landroid/os/AsyncTask$Status;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/AsyncTask$Status;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    .line 1128
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1132
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$MyTimerTask;->taskDownloading:Ling/galgaev/quran/download/DownloadInetFile;

    invoke-virtual {v0}, Ling/galgaev/quran/download/DownloadInetFile;->getStatus()Landroid/os/AsyncTask$Status;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/AsyncTask$Status;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "FINISHED"

    if-ne v0, v2, :cond_0

    .line 1136
    :try_start_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$MyTimerTask;->taskDownloading:Ling/galgaev/quran/download/DownloadInetFile;

    invoke-virtual {v0}, Ling/galgaev/quran/download/DownloadInetFile;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 1140
    invoke-virtual {v0}, Ljava/util/concurrent/ExecutionException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception v0

    .line 1138
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_0
    const/4 v0, 0x0

    .line 1144
    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0420\u0435\u0437\u0443\u043b\u044c\u0442\u0430\u0442 \u0432 onPostExecute "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " \u043d\u043e\u043c\u0435\u0440 \u0430\u044f\u0442\u0430 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$MyTimerTask;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    .line 1145
    invoke-static {v3}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$300(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1144
    invoke-static {v1, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1148
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$MyTimerTask;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-static {v1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$000(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)Landroid/content/Context;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    new-instance v2, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$MyTimerTask$1;

    invoke-direct {v2, p0, v0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$MyTimerTask$1;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri_Native$MyTimerTask;I)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1180
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$MyTimerTask;->timer:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    .line 1181
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$MyTimerTask;->timer:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->purge()I

    :cond_0
    return-void
.end method
