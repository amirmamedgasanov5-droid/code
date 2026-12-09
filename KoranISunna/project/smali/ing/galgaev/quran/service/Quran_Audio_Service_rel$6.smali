.class Ling/galgaev/quran/service/Quran_Audio_Service_rel$6;
.super Ljava/lang/Object;
.source "Quran_Audio_Service_rel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/service/Quran_Audio_Service_rel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;


# direct methods
.method constructor <init>(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V
    .locals 0

    .line 1113
    iput-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$6;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 1117
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$6;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    const/4 v1, -0x1

    iput v1, v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->playingNowPosInRun:I

    .line 1123
    iget-object v0, v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    const-string v1, "myLogs"

    if-eqz v0, :cond_9

    .line 1125
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$6;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget-object v2, v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v2

    iput v2, v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->playingNowPosInRun:I

    .line 1142
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$6;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-static {v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$500(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v0, v2, v3}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$1200(Ling/galgaev/quran/service/Quran_Audio_Service_rel;IZ)I

    move-result v0

    .line 1146
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$6;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget v2, v2, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->playingNowPosInRun:I

    iget-object v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$6;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-static {v4}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$1300(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)I

    move-result v4

    add-int/2addr v4, v0

    if-lt v2, v4, :cond_3

    .line 1149
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$6;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-static {v2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$1400(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1150
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$6;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-static {v2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$1500(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-void

    :cond_0
    const/4 v2, -0x5

    if-ne v0, v2, :cond_1

    .line 1157
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$6;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-static {v2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$800(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " == TIMING_SWITCH_FILE"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1158
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$6;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget-object v0, v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$6;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-static {v1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$1600(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)Landroid/media/MediaPlayer$OnCompletionListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    return-void

    :cond_1
    const/16 v1, -0xb

    if-ne v0, v1, :cond_2

    .line 1164
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$6;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget-object v0, v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$6;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-static {v1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$1700(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)Landroid/media/MediaPlayer$OnCompletionListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    return-void

    .line 1175
    :cond_2
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$6;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-static {v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$1800(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)Z

    move-result v0

    if-nez v0, :cond_6

    return-void

    .line 1180
    :cond_3
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$6;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget v2, v2, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->playingNowPosInRun:I

    iget-object v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$6;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget v4, v4, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->lastPlayPos:I

    const/4 v5, 0x0

    if-ne v2, v4, :cond_5

    .line 1202
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$6;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget v4, v2, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chetTimeShojdenii_NowPos_lastPos:I

    add-int/2addr v4, v3

    iput v4, v2, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chetTimeShojdenii_NowPos_lastPos:I

    .line 1205
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$6;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget v2, v2, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chetTimeShojdenii_NowPos_lastPos:I

    const/16 v3, 0x14

    if-le v2, v3, :cond_4

    const-string v0, "\u041f\u0420\u0415\u0414\u041e\u0425\u0420\u0410\u041d\u0418\u0422\u0415\u041b\u042c \u041e\u0422 (\u0412\u0435\u0447\u043d\u043e\u0433\u043e) \u0425\u042d\u041d\u0414\u041b\u0415\u0420\u0410"

    .line 1206
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1208
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$6;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-static {v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$1000(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V

    .line 1210
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$6;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-static {v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$1100(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V

    .line 1211
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$6;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iput v5, v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chetTimeShojdenii_NowPos_lastPos:I

    return-void

    .line 1218
    :cond_4
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$6;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget v2, v2, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chetTimeShojdenii_NowPos_lastPos:I

    const/4 v3, 0x7

    if-le v2, v3, :cond_6

    .line 1219
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$6;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget v2, v2, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->playingNowPosInRun:I

    iget-object v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$6;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-static {v3}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$1300(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)I

    move-result v3

    add-int/2addr v0, v3

    add-int/lit16 v0, v0, -0x15e

    if-lt v2, v0, :cond_6

    const-string v0, "(getAyaTime(posAya) - 350) \u0412\u041e\u0417\u041c\u041e\u0416\u041d\u041e \u041f\u041e\u0421\u041b\u0415\u0414\u041d\u0418\u0419 \u0410\u042f\u0422"

    .line 1220
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1221
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$6;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iput v5, v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chetTimeShojdenii_NowPos_lastPos:I

    .line 1222
    invoke-static {v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$1800(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)Z

    move-result v0

    if-nez v0, :cond_6

    return-void

    .line 1230
    :cond_5
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$6;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iput v5, v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chetTimeShojdenii_NowPos_lastPos:I

    .line 1233
    :cond_6
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$6;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget v1, v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->playingNowPosInRun:I

    iput v1, v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->lastPlayPos:I

    .line 1239
    :try_start_0
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$6;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-static {v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$1900(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 1240
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x32

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->sleep(J)V

    .line 1243
    :cond_7
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$6;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-static {v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$1900(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 1244
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$6;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    new-instance v1, Ljava/lang/Thread;

    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$6;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget-object v2, v2, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->currentAudioPositionMP:Ljava/lang/Runnable;

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v1, v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioThread:Ljava/lang/Thread;

    .line 1245
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$6;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget-object v0, v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1248
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :cond_8
    :goto_0
    return-void

    .line 1131
    :cond_9
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$6;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-static {v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$1000(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V

    .line 1133
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$6;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-static {v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$1100(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V

    .line 1134
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041f\u0440\u0435\u0440\u044b\u0432\u0430\u0435\u043c  - Runnable currentAudioPos - \u0441\u0442\u0430\u0432\u0438\u043c state_PAUSE()playingNowPos "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$6;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget v2, v2, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->playingNowPosInRun:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
