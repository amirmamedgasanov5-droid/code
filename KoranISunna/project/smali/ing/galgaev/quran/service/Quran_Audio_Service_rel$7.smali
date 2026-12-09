.class Ling/galgaev/quran/service/Quran_Audio_Service_rel$7;
.super Ljava/lang/Object;
.source "Quran_Audio_Service_rel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/service/Quran_Audio_Service_rel;->beforeSwitch_Pause()V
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

    .line 1432
    iput-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$7;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const-string v0, "myLogs"

    .line 1437
    :try_start_0
    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0xfa0

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/TimeUnit;->sleep(J)V

    .line 1438
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$7;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget-object v1, v1, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    if-eqz v1, :cond_0

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$7;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-static {v1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$2000(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_0

    .line 1441
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$7;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget-object v1, v1, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->pause()V

    const-string v1, "\u2192\u2192\u2192\u2192beforeSwitch_Pause END AUDIO_QURAN   "

    .line 1442
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1447
    :catch_0
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$7;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget-object v1, v1, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->pause()V

    const-string v1, "InterruptedException beforeSwitch_Pause AUDIO_QURAN"

    .line 1448
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method
