.class Ling/galgaev/quran/service/Quran_Audio_Service_rel$8;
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

    .line 1724
    iput-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$8;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1729
    :try_start_0
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$8;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget-object v0, v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_2

    .line 1732
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$8;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget-object v0, v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$8;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget v1, v1, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->soundVolume:F

    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$8;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget v2, v2, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->soundVolume:F

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaPlayer;->setVolume(FF)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_1

    .line 1737
    :try_start_1
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$8;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget-object v0, v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_1

    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$8;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget-object v0, v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$8;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget v1, v1, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->soundVolume:F

    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$8;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-static {v2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$2100(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)F

    move-result v2

    cmpg-float v1, v1, v2

    if-gez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    and-int/2addr v0, v1

    if-eqz v0, :cond_1

    .line 1738
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->sleep(J)V

    .line 1739
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$8;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    new-instance v1, Ljava/lang/Thread;

    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$8;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget-object v2, v2, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->volumeInSoftTime:Ljava/lang/Runnable;

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v1, v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->volUpper:Ljava/lang/Thread;

    .line 1740
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$8;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget-object v0, v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->volUpper:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_0
    move-exception v0

    .line 1745
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 1749
    :cond_1
    :goto_1
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$8;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget v1, v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->soundVolume:F

    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$8;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget v2, v2, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->volumeIST_CURVE:F

    add-float/2addr v1, v2

    iput v1, v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->soundVolume:F

    .line 1751
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$8;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    const v1, 0x3dcccccd    # 0.1f

    iput v1, v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->volumeIST_CURVE:F
    :try_end_2
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_2

    :catch_1
    const-string v0, "myLogs"

    const-string v1, "\u041e\u0448\u0431\u0438\u043a\u0430 \u0441\u043e\u0441\u0442\u043e\u044f\u043d\u0438\u044f \u041f\u041b\u0415\u0415\u0420\u0410 "

    .line 1755
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_2
    return-void
.end method
