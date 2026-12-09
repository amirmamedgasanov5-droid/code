.class Ling/galgaev/quran/service/Quran_Audio_Service_rel$15;
.super Ljava/lang/Object;
.source "Quran_Audio_Service_rel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/service/Quran_Audio_Service_rel;->reverChangeInEndRealTime(Landroid/media/MediaPlayer;Landroid/media/audiofx/EnvironmentalReverb;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

.field final synthetic val$eReverb:Landroid/media/audiofx/EnvironmentalReverb;


# direct methods
.method constructor <init>(Ling/galgaev/quran/service/Quran_Audio_Service_rel;Landroid/media/audiofx/EnvironmentalReverb;)V
    .locals 0

    .line 3643
    iput-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$15;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iput-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$15;->val$eReverb:Landroid/media/audiofx/EnvironmentalReverb;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 3649
    :cond_0
    :try_start_0
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->sleep(J)V

    .line 3653
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$15;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget-boolean v0, v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->bez_interval:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$15;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-virtual {v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getAyaCurrentPos()I

    move-result v0

    iget-object v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$15;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-virtual {v3}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getDurationAya()I

    move-result v3

    add-int/lit16 v3, v3, -0x7d0

    if-lt v0, v3, :cond_0

    .line 3655
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$15;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget-boolean v0, v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->bez_interval:Z

    if-nez v0, :cond_2

    return-void

    .line 3659
    :cond_2
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$15;->val$eReverb:Landroid/media/audiofx/EnvironmentalReverb;

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/media/audiofx/EnvironmentalReverb;->setEnabled(Z)I

    .line 3662
    :goto_0
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$15;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget v0, v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->rever:I

    if-gez v0, :cond_4

    .line 3668
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$15;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget v3, v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->rever:I

    add-int/lit16 v3, v3, 0x3e8

    iput v3, v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->rever:I

    .line 3669
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$15;->val$eReverb:Landroid/media/audiofx/EnvironmentalReverb;

    if-eqz v0, :cond_3

    .line 3670
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$15;->val$eReverb:Landroid/media/audiofx/EnvironmentalReverb;

    iget-object v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$15;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget v3, v3, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->rever:I

    int-to-short v3, v3

    invoke-virtual {v0, v3}, Landroid/media/audiofx/EnvironmentalReverb;->setReverbLevel(S)V

    :cond_3
    const-string v0, "myLogs"

    .line 3672
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0420\u0435\u0432\u0435\u0440\u0431\u0430\u0446\u0438\u044f "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$15;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget v4, v4, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->rever:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 3673
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 3681
    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->printStackTrace()V

    return-void

    :catch_1
    move-exception v0

    .line 3679
    invoke-virtual {v0}, Ljava/lang/UnsupportedOperationException;->printStackTrace()V

    goto :goto_1

    :catch_2
    move-exception v0

    .line 3677
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :cond_4
    :goto_1
    return-void
.end method
