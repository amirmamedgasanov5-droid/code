.class Ling/galgaev/quran/common/PlayQuran_Visual_Original$7;
.super Ljava/lang/Object;
.source "PlayQuran_Visual_Original.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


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

    .line 672
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$7;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 6

    const-string p1, "myLogs"

    const-string v0, "---\u041e\u041a\u041e\u041d\u0427\u0410\u041d\u0418\u0415"

    .line 676
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "---\u041f\u041b\u0415\u0415\u0420 \u041d\u0415 \u041c\u0415\u041d\u042f\u041b\u0421\u042f---"

    .line 677
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 681
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$7;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-object v0, p1, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    iput-object v0, p1, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayerToRelease:Landroid/media/MediaPlayer;

    .line 683
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$7;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    const/4 v0, 0x0

    iput-object v0, p1, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 687
    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$100(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)I

    move-result p1

    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$7;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->kol_ayatov:[I

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$7;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {v1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$700(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    aget v0, v0, v1

    if-lt p1, v0, :cond_0

    .line 689
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$7;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$1100(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V

    .line 690
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$7;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-virtual {p1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->releaseOldMP()V

    return-void

    .line 696
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$7;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$108(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)I

    .line 699
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$7;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-boolean p1, p1, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->isSomeChanges:Z

    if-nez p1, :cond_2

    .line 700
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$7;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-object p1, p1, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->predvaritDownload:Ling/galgaev/quran/download/DownloadInetFile;

    if-nez p1, :cond_1

    .line 701
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$7;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$1200(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V

    goto :goto_0

    .line 706
    :cond_1
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    .line 707
    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Visual_Original$MyTimerTask;

    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$7;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-object v2, p1, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->predvaritDownload:Ling/galgaev/quran/download/DownloadInetFile;

    invoke-direct {v1, p1, v0, v2}, Ling/galgaev/quran/common/PlayQuran_Visual_Original$MyTimerTask;-><init>(Ling/galgaev/quran/common/PlayQuran_Visual_Original;Ljava/util/Timer;Ling/galgaev/quran/download/DownloadInetFile;)V

    const-wide/16 v2, 0x1f4

    const-wide/16 v4, 0x3e8

    .line 711
    invoke-virtual/range {v0 .. v5}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    goto :goto_0

    .line 718
    :cond_2
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$7;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$000(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V

    .line 721
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$7;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    const/4 v0, 0x0

    iput-boolean v0, p1, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->isSomeChanges:Z

    :goto_0
    return-void
.end method
