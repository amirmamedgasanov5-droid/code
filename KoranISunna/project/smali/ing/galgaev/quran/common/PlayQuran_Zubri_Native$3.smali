.class Ling/galgaev/quran/common/PlayQuran_Zubri_Native$3;
.super Ljava/lang/Object;
.source "PlayQuran_Zubri_Native.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/common/PlayQuran_Zubri_Native;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V
    .locals 0

    .line 636
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const-string v0, "thread"

    .line 639
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    const/4 v2, -0x1

    invoke-static {v1, v2}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$202(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;I)I

    .line 645
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    iget-object v1, v1, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v1, :cond_3

    .line 647
    :try_start_0
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    iget-object v3, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    iget-object v3, v3, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v3}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v3

    invoke-static {v1, v3}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$202(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;I)I
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 649
    invoke-virtual {v1}, Ljava/lang/IllegalStateException;->printStackTrace()V

    .line 661
    :goto_0
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-virtual {v1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->getWordTime()I

    move-result v1

    if-ne v1, v2, :cond_0

    return-void

    .line 667
    :cond_0
    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-static {v2}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$200(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)I

    move-result v2

    if-le v2, v1, :cond_1

    .line 669
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    iget-object v1, v1, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->adapter:Ling/galgaev/quran/intrface/PlayerSyncUiFace;

    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-static {v2}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$300(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)I

    move-result v2

    iget-object v3, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    iget v3, v3, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->inxWord:I

    invoke-interface {v1, v2, v3}, Ling/galgaev/quran/intrface/PlayerSyncUiFace;->setWordIndx(II)V

    .line 671
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-static {v1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$000(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)Landroid/content/Context;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    new-instance v2, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$3$1;

    invoke-direct {v2, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$3$1;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri_Native$3;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 684
    :cond_1
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-static {v1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$200(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)I

    move-result v2

    invoke-static {v1, v2}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$502(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;I)I

    .line 688
    :try_start_1
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-static {v1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$600(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 689
    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x1e

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/TimeUnit;->sleep(J)V

    goto :goto_1

    :cond_2
    const-string v1, "\u0421\u0422\u041e\u041f \u041f\u041e\u0422\u041e\u041a  isStopNextWordPotok"

    .line 691
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 693
    :goto_1
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-static {v1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$600(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 694
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    new-instance v2, Ljava/lang/Thread;

    iget-object v3, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    iget-object v3, v3, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->currentWordPositionMP:Ljava/lang/Runnable;

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-static {v1, v2}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$702(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;Ljava/lang/Thread;)Ljava/lang/Thread;

    .line 695
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$3;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-static {v1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$700(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception v1

    .line 698
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    const-string v1, "\u041e\u0428\u0418\u0411\u041a\u0410"

    .line 699
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_2
    return-void
.end method
