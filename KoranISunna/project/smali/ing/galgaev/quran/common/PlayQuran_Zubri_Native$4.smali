.class Ling/galgaev/quran/common/PlayQuran_Zubri_Native$4;
.super Ljava/lang/Object;
.source "PlayQuran_Zubri_Native.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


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

    .line 908
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$4;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 6

    .line 912
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$4;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$800(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V

    .line 914
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$4;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-virtual {p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->releaseMP()V

    .line 916
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$4;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$300(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    invoke-static {p1, v0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$900(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;I)V

    .line 919
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$4;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$1000(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 922
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$4;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    iget-object p1, p1, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->predvaritDownloadPotok:Ling/galgaev/quran/download/DownloadInetFile;

    if-nez p1, :cond_0

    .line 923
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$4;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$1100(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V

    goto :goto_0

    .line 927
    :cond_0
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    .line 928
    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$MyTimerTask;

    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$4;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    iget-object v2, p1, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->predvaritDownloadPotok:Ling/galgaev/quran/download/DownloadInetFile;

    iget-object v3, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$4;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    .line 929
    invoke-static {v3}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$1200(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)I

    move-result v3

    invoke-direct {v1, p1, v0, v2, v3}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$MyTimerTask;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;Ljava/util/Timer;Ling/galgaev/quran/download/DownloadInetFile;I)V

    const-wide/16 v2, 0x1f4

    const-wide/16 v4, 0x3e8

    .line 932
    invoke-virtual/range {v0 .. v5}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    goto :goto_0

    .line 938
    :cond_1
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$4;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    const/4 v0, 0x0

    iput-object v0, p1, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    .line 940
    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$1100(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V

    .line 944
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$4;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-static {p1, v1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$1002(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;Z)Z

    :goto_0
    return-void
.end method
