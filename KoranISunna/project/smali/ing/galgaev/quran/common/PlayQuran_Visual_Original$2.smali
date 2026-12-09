.class Ling/galgaev/quran/common/PlayQuran_Visual_Original$2;
.super Ljava/lang/Object;
.source "PlayQuran_Visual_Original.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/common/PlayQuran_Visual_Original;->playSURA()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V
    .locals 0

    .line 332
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$2;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 337
    :try_start_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$2;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->timingList:Ljava/util/List;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$2;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {v1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$100(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0x64

    .line 342
    :cond_0
    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$2;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-object v2, v2, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v2, v0}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 343
    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$2;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-object v2, v2, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->start()V

    .line 345
    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    int-to-long v3, v1

    invoke-virtual {v2, v3, v4}, Ljava/util/concurrent/TimeUnit;->sleep(J)V

    .line 347
    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$2;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {v2}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$200(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    const-string v2, "myLogs"

    .line 350
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " time : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$2;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-object v4, v4, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v4}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "  <  "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x64

    const/16 v2, 0x1388

    if-ne v1, v2, :cond_2

    .line 356
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$2;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->h:Landroid/os/Handler;

    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Visual_Original$2$1;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original$2$1;-><init>(Ling/galgaev/quran/common/PlayQuran_Visual_Original$2;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 365
    :cond_2
    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$2;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-object v2, v2, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v2

    if-le v2, v0, :cond_0

    .line 367
    :goto_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$2;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->h:Landroid/os/Handler;

    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Visual_Original$2$2;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original$2$2;-><init>(Ling/galgaev/quran/common/PlayQuran_Visual_Original$2;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 375
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_1
    return-void
.end method
