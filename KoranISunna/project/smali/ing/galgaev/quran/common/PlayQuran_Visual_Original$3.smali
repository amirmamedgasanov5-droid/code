.class Ling/galgaev/quran/common/PlayQuran_Visual_Original$3;
.super Ljava/lang/Object;
.source "PlayQuran_Visual_Original.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/common/PlayQuran_Visual_Original;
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

    .line 433
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 436
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    const-string v1, "myLogs"

    if-eqz v0, :cond_5

    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 438
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v0

    .line 446
    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {v2}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$100(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)I

    move-result v2

    if-gez v2, :cond_0

    return-void

    .line 450
    :cond_0
    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-object v2, v2, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->timingList:Ljava/util/List;

    iget-object v3, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {v3}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$100(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)I

    move-result v3

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    add-int/lit16 v2, v2, -0x12c

    if-lt v0, v2, :cond_4

    .line 452
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$500(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)I

    move-result v0

    const/4 v2, -0x1

    if-eq v0, v2, :cond_1

    .line 453
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$600(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 458
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-boolean v0, v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->isSomeChanges:Z

    if-eqz v0, :cond_2

    .line 459
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    const/4 v1, 0x0

    iput-boolean v1, v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->isSomeChanges:Z

    .line 461
    invoke-virtual {v0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->releaseMP()V

    .line 462
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$108(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)I

    .line 463
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$000(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V

    return-void

    .line 468
    :cond_2
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->kol_ayatov:[I

    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {v2}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$700(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    aget v0, v0, v2

    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {v2}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$100(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    if-lt v0, v2, :cond_3

    .line 470
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$108(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)I

    .line 471
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$800(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V

    goto :goto_0

    .line 476
    :cond_3
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {v2}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$900(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)Landroid/media/MediaPlayer$OnCompletionListener;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 478
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-virtual {v0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->stopHandler()V

    :goto_0
    const-string v0, "new Runnable() currentAudioPositionMP  END "

    .line 482
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 487
    :cond_4
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->h:Landroid/os/Handler;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-object v1, v1, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->currentAudioPositionMP:Ljava/lang/Runnable;

    const-wide/16 v2, 0x190

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_5
    const-string v0, "\u041f\u0440\u0435\u0440\u044b\u0432\u0430\u0435\u043c  - currentAudioPositionMP"

    .line 442
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
