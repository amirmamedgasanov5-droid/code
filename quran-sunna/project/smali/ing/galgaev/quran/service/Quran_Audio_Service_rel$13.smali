.class Ling/galgaev/quran/service/Quran_Audio_Service_rel$13;
.super Ljava/lang/Object;
.source "Quran_Audio_Service_rel.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/service/Quran_Audio_Service_rel;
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

    .line 2086
    iput-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$13;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 6

    .line 2094
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$13;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget-object v0, p1, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    iput-object v0, p1, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerToRelease:Landroid/media/MediaPlayer;

    .line 2096
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$13;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    const/4 v0, 0x0

    iput-object v0, p1, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 2100
    invoke-static {p1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$500(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)I

    move-result p1

    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$13;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget-object v0, v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->kol_ayatov:[I

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$13;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-static {v1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$400(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    aget v0, v0, v1

    if-lt p1, v0, :cond_0

    .line 2102
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$13;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-static {p1, v2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$502(Ling/galgaev/quran/service/Quran_Audio_Service_rel;I)I

    .line 2105
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$13;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-static {p1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$1100(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V

    .line 2106
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$13;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-virtual {p1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->releaseOldMP()V

    .line 2108
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$13;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    const/16 v0, 0x1f4

    const-wide/16 v1, 0x9

    invoke-virtual {p1, v0, v1, v2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->vSendBroadcast(IJ)V

    return-void

    .line 2114
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$13;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-static {p1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$508(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)I

    .line 2117
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$13;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-static {p1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$2400(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 2118
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$13;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget-object p1, p1, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->predvaritDownload:Ling/galgaev/quran/download/DownloadInetFile;

    if-nez p1, :cond_1

    .line 2120
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$13;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-virtual {p1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->playNOW()V

    goto :goto_0

    .line 2123
    :cond_1
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$13;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-static {p1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$2500(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V

    .line 2126
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    .line 2127
    new-instance v1, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyTimerTask;

    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$13;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    iget-object v2, p1, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->predvaritDownload:Ling/galgaev/quran/download/DownloadInetFile;

    invoke-direct {v1, p1, v0, v2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyTimerTask;-><init>(Ling/galgaev/quran/service/Quran_Audio_Service_rel;Ljava/util/Timer;Ling/galgaev/quran/download/DownloadInetFile;)V

    const-wide/16 v2, 0x1f4

    const-wide/16 v4, 0x3e8

    .line 2131
    invoke-virtual/range {v0 .. v5}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    goto :goto_0

    .line 2138
    :cond_2
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$13;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-static {p1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$300(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V

    .line 2140
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$13;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-static {p1, v2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$2402(Ling/galgaev/quran/service/Quran_Audio_Service_rel;Z)Z

    .line 2144
    :goto_0
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$13;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-virtual {p1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->releaseOldMP()V

    return-void
.end method
