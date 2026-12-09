.class Ling/galgaev/quran/common/PlayQuran_Zubri_Native$2;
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

    .line 438
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$2;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 442
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$2;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 444
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$2;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 446
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$2;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v0

    .line 447
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$2;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-static {v1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$100(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)Landroid/widget/SeekBar;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 449
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$2;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mHandler:Landroid/os/Handler;

    const-wide/16 v1, 0x46

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method
