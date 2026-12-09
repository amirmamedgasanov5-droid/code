.class Ling/galgaev/quran/service/Quran_Audio_Service_rel$5;
.super Ljava/lang/Object;
.source "Quran_Audio_Service_rel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/service/Quran_Audio_Service_rel;->playSURA()V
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

    .line 981
    iput-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$5;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 986
    :try_start_0
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$5;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$5;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-static {v1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$500(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-static {v0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$600(Ling/galgaev/quran/service/Quran_Audio_Service_rel;I)I

    move-result v0

    const/16 v1, 0x64

    .line 991
    :cond_0
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$5;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-static {v2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$700(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    .line 994
    :cond_1
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$5;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget-object v2, v2, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v2, v0}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 995
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$5;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget-object v2, v2, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->start()V

    .line 997
    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    int-to-long v3, v1

    invoke-virtual {v2, v3, v4}, Ljava/util/concurrent/TimeUnit;->sleep(J)V

    add-int/lit8 v1, v1, 0x64

    const/16 v2, 0x640

    if-ne v1, v2, :cond_2

    .line 1001
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$5;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget-object v0, v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->handler:Landroid/os/Handler;

    new-instance v1, Ling/galgaev/quran/service/Quran_Audio_Service_rel$5$1;

    invoke-direct {v1, p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel$5$1;-><init>(Ling/galgaev/quran/service/Quran_Audio_Service_rel$5;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1009
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$5;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-virtual {v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->killPlayer()V

    goto :goto_0

    :cond_2
    const-string v2, "myLogs"

    .line 1016
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " time : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$5;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget-object v4, v4, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v4}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "  <  "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1018
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$5;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget-object v2, v2, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v2, :cond_3

    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$5;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget-object v2, v2, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v2

    if-le v2, v0, :cond_0

    .line 1021
    :cond_3
    :goto_0
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$5;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-static {v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$900(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 1025
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_1
    return-void
.end method
