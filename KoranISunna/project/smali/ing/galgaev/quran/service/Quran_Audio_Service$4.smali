.class Ling/galgaev/quran/service/Quran_Audio_Service$4;
.super Ljava/lang/Object;
.source "Quran_Audio_Service.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/service/Quran_Audio_Service;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/service/Quran_Audio_Service;


# direct methods
.method constructor <init>(Ling/galgaev/quran/service/Quran_Audio_Service;)V
    .locals 0

    .line 1239
    iput-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service$4;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 1243
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$4;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    const/4 v1, -0x1

    iput v1, v0, Ling/galgaev/quran/service/Quran_Audio_Service;->playingNowPosInRun:I

    .line 1249
    iget-object v0, v0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    const-string v1, "myLogs"

    if-eqz v0, :cond_a

    .line 1251
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$4;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    iget-object v2, v0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v2

    iput v2, v0, Ling/galgaev/quran/service/Quran_Audio_Service;->playingNowPosInRun:I

    .line 1268
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$4;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$300(Ling/galgaev/quran/service/Quran_Audio_Service;)I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v0, v2, v3}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$1100(Ling/galgaev/quran/service/Quran_Audio_Service;IZ)I

    move-result v0

    .line 1272
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service$4;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    iget v2, v2, Ling/galgaev/quran/service/Quran_Audio_Service;->playingNowPosInRun:I

    iget-object v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service$4;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {v4}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$1200(Ling/galgaev/quran/service/Quran_Audio_Service;)I

    move-result v4

    add-int/2addr v4, v0

    if-lt v2, v4, :cond_4

    const/16 v2, -0x64

    if-ne v0, v2, :cond_0

    .line 1275
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$4;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$900(Ling/galgaev/quran/service/Quran_Audio_Service;)V

    .line 1276
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$4;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$1000(Ling/galgaev/quran/service/Quran_Audio_Service;)V

    return-void

    .line 1280
    :cond_0
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service$4;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {v2}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$1300(Ling/galgaev/quran/service/Quran_Audio_Service;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1281
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service$4;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {v2}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$1400(Ling/galgaev/quran/service/Quran_Audio_Service;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-void

    :cond_1
    const/4 v2, -0x5

    if-ne v0, v2, :cond_2

    .line 1288
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service$4;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {v2}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$600(Ling/galgaev/quran/service/Quran_Audio_Service;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " == TIMING_SWITCH_FILE"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1289
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$4;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    iget-object v0, v0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service$4;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {v1}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$1500(Ling/galgaev/quran/service/Quran_Audio_Service;)Landroid/media/MediaPlayer$OnCompletionListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    return-void

    :cond_2
    const/16 v1, -0xb

    if-ne v0, v1, :cond_3

    .line 1295
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$4;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    iget-object v0, v0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service$4;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {v1}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$1600(Ling/galgaev/quran/service/Quran_Audio_Service;)Landroid/media/MediaPlayer$OnCompletionListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    return-void

    .line 1306
    :cond_3
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$4;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$1700(Ling/galgaev/quran/service/Quran_Audio_Service;)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 1311
    :cond_4
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service$4;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    iget v2, v2, Ling/galgaev/quran/service/Quran_Audio_Service;->playingNowPosInRun:I

    iget-object v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service$4;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    iget v4, v4, Ling/galgaev/quran/service/Quran_Audio_Service;->lastPlayPos:I

    const/4 v5, 0x0

    if-ne v2, v4, :cond_6

    .line 1333
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service$4;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    iget v4, v2, Ling/galgaev/quran/service/Quran_Audio_Service;->chetTimeShojdenii_NowPos_lastPos:I

    add-int/2addr v4, v3

    iput v4, v2, Ling/galgaev/quran/service/Quran_Audio_Service;->chetTimeShojdenii_NowPos_lastPos:I

    .line 1336
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service$4;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    iget v2, v2, Ling/galgaev/quran/service/Quran_Audio_Service;->chetTimeShojdenii_NowPos_lastPos:I

    const/16 v3, 0x14

    if-le v2, v3, :cond_5

    const-string v0, "\u041f\u0420\u0415\u0414\u041e\u0425\u0420\u0410\u041d\u0418\u0422\u0415\u041b\u042c \u041e\u0422 (\u0412\u0435\u0447\u043d\u043e\u0433\u043e) \u0425\u042d\u041d\u0414\u041b\u0415\u0420\u0410"

    .line 1337
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1339
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$4;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$900(Ling/galgaev/quran/service/Quran_Audio_Service;)V

    .line 1341
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$4;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$1000(Ling/galgaev/quran/service/Quran_Audio_Service;)V

    .line 1342
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$4;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    iput v5, v0, Ling/galgaev/quran/service/Quran_Audio_Service;->chetTimeShojdenii_NowPos_lastPos:I

    return-void

    .line 1349
    :cond_5
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service$4;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    iget v2, v2, Ling/galgaev/quran/service/Quran_Audio_Service;->chetTimeShojdenii_NowPos_lastPos:I

    const/4 v3, 0x7

    if-le v2, v3, :cond_7

    .line 1350
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service$4;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    iget v2, v2, Ling/galgaev/quran/service/Quran_Audio_Service;->playingNowPosInRun:I

    iget-object v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service$4;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {v3}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$1200(Ling/galgaev/quran/service/Quran_Audio_Service;)I

    move-result v3

    add-int/2addr v0, v3

    add-int/lit16 v0, v0, -0x15e

    if-lt v2, v0, :cond_7

    const-string v0, "(getAyaTime(posAya) - 350) \u0412\u041e\u0417\u041c\u041e\u0416\u041d\u041e \u041f\u041e\u0421\u041b\u0415\u0414\u041d\u0418\u0419 \u0410\u042f\u0422"

    .line 1351
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1352
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$4;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    iput v5, v0, Ling/galgaev/quran/service/Quran_Audio_Service;->chetTimeShojdenii_NowPos_lastPos:I

    .line 1353
    invoke-static {v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$1700(Ling/galgaev/quran/service/Quran_Audio_Service;)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 1361
    :cond_6
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$4;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    iput v5, v0, Ling/galgaev/quran/service/Quran_Audio_Service;->chetTimeShojdenii_NowPos_lastPos:I

    .line 1364
    :cond_7
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$4;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    iget v1, v0, Ling/galgaev/quran/service/Quran_Audio_Service;->playingNowPosInRun:I

    iput v1, v0, Ling/galgaev/quran/service/Quran_Audio_Service;->lastPlayPos:I

    .line 1369
    :try_start_0
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$4;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$1800(Ling/galgaev/quran/service/Quran_Audio_Service;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 1370
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x33

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->sleep(J)V

    .line 1374
    :cond_8
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$4;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$1800(Ling/galgaev/quran/service/Quran_Audio_Service;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 1375
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$4;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    new-instance v1, Ljava/lang/Thread;

    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service$4;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    iget-object v2, v2, Ling/galgaev/quran/service/Quran_Audio_Service;->currentAudioPositionMP:Ljava/lang/Runnable;

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v1, v0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioThread:Ljava/lang/Thread;

    .line 1376
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$4;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    iget-object v0, v0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalThreadStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1381
    invoke-virtual {v0}, Ljava/lang/IllegalThreadStateException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception v0

    .line 1379
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :cond_9
    :goto_0
    return-void

    .line 1257
    :cond_a
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$4;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$900(Ling/galgaev/quran/service/Quran_Audio_Service;)V

    .line 1259
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$4;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$1000(Ling/galgaev/quran/service/Quran_Audio_Service;)V

    .line 1260
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041f\u0440\u0435\u0440\u044b\u0432\u0430\u0435\u043c  - Runnable currentAudioPos - \u0441\u0442\u0430\u0432\u0438\u043c state_PAUSE()playingNowPos "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service$4;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    iget v2, v2, Ling/galgaev/quran/service/Quran_Audio_Service;->playingNowPosInRun:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
