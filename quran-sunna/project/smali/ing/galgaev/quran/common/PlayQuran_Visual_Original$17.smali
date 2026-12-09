.class Ling/galgaev/quran/common/PlayQuran_Visual_Original$17;
.super Ljava/lang/Object;
.source "PlayQuran_Visual_Original.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/common/PlayQuran_Visual_Original;->reverChangeInEndRealTime(Landroid/media/MediaPlayer;Landroid/media/audiofx/EnvironmentalReverb;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

.field final synthetic val$eReverb:Landroid/media/audiofx/EnvironmentalReverb;


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/PlayQuran_Visual_Original;Landroid/media/audiofx/EnvironmentalReverb;)V
    .locals 0

    .line 1682
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$17;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iput-object p2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$17;->val$eReverb:Landroid/media/audiofx/EnvironmentalReverb;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    const-string v0, "myLogs"

    :cond_0
    :try_start_0
    const-string v1, " do while "

    .line 1687
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1690
    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0xc8

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/TimeUnit;->sleep(J)V

    .line 1692
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$17;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {v1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$200(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 1696
    :cond_1
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$17;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-virtual {v1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->getAyaCurrentPos()I

    move-result v1

    iget-object v4, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$17;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-virtual {v4}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->getDurationAya()I

    move-result v4

    add-int/lit16 v4, v4, -0x76c

    if-lt v1, v4, :cond_0

    .line 1700
    :goto_0
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$17;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {v1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$200(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)Z

    move-result v1

    if-eqz v1, :cond_2

    return-void

    .line 1703
    :cond_2
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$17;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-object v1, v1, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->h:Landroid/os/Handler;

    new-instance v4, Ling/galgaev/quran/common/PlayQuran_Visual_Original$17$1;

    invoke-direct {v4, p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original$17$1;-><init>(Ling/galgaev/quran/common/PlayQuran_Visual_Original$17;)V

    invoke-virtual {v1, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1712
    :goto_1
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$17;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget v1, v1, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->rever:I

    const/4 v4, 0x1

    if-ge v1, v4, :cond_3

    .line 1717
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$17;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget v4, v1, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->rever:I

    add-int/lit16 v4, v4, 0x3e8

    iput v4, v1, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->rever:I

    .line 1719
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$17;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-object v1, v1, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->h:Landroid/os/Handler;

    new-instance v4, Ling/galgaev/quran/common/PlayQuran_Visual_Original$17$2;

    invoke-direct {v4, p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original$17$2;-><init>(Ling/galgaev/quran/common/PlayQuran_Visual_Original$17;)V

    invoke-virtual {v1, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1728
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0420\u0435\u0432\u0435\u0440\u0431\u0430\u0446\u0438\u044f "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$17;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget v4, v4, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->rever:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1729
    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/TimeUnit;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_2

    :catch_1
    move-exception v0

    goto :goto_3

    .line 1735
    :goto_2
    invoke-virtual {v0}, Ljava/lang/RuntimeException;->printStackTrace()V

    goto :goto_4

    .line 1733
    :goto_3
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :cond_3
    :goto_4
    return-void
.end method
