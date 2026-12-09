.class Ling/galgaev/quran/service/Quran_Audio_Service$10;
.super Ljava/lang/Object;
.source "Quran_Audio_Service.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/service/Quran_Audio_Service;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/service/Quran_Audio_Service;


# direct methods
.method constructor <init>(Ling/galgaev/quran/service/Quran_Audio_Service;)V
    .locals 0

    .line 2222
    iput-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service$10;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 6

    .line 2230
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service$10;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    iget-object v0, p1, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    iput-object v0, p1, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerToRelease:Landroid/media/MediaPlayer;

    .line 2232
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service$10;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    const/4 v0, 0x0

    iput-object v0, p1, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 2236
    invoke-static {p1}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$300(Ling/galgaev/quran/service/Quran_Audio_Service;)I

    move-result p1

    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$10;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    iget-object v0, v0, Ling/galgaev/quran/service/Quran_Audio_Service;->kol_ayatov:[I

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service$10;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {v1}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$2200(Ling/galgaev/quran/service/Quran_Audio_Service;)I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    aget v0, v0, v1

    if-lt p1, v0, :cond_0

    .line 2238
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service$10;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {p1, v2}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$302(Ling/galgaev/quran/service/Quran_Audio_Service;I)I

    .line 2241
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service$10;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {p1}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$1000(Ling/galgaev/quran/service/Quran_Audio_Service;)V

    .line 2242
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service$10;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-virtual {p1}, Ling/galgaev/quran/service/Quran_Audio_Service;->releaseOldMP()V

    .line 2244
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service$10;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    const/16 v0, 0x1f4

    const/16 v1, 0x9

    invoke-virtual {p1, v0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service;->vSendBroadcast(II)V

    return-void

    .line 2250
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service$10;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {p1}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$308(Ling/galgaev/quran/service/Quran_Audio_Service;)I

    .line 2253
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service$10;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {p1}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$2300(Ling/galgaev/quran/service/Quran_Audio_Service;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 2254
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service$10;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    iget-object p1, p1, Ling/galgaev/quran/service/Quran_Audio_Service;->predvaritDownload:Ling/galgaev/quran/download/DownloadInetFile;

    if-nez p1, :cond_1

    .line 2256
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service$10;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-virtual {p1}, Ling/galgaev/quran/service/Quran_Audio_Service;->playNOW()V

    goto :goto_0

    .line 2259
    :cond_1
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service$10;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {p1}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$2400(Ling/galgaev/quran/service/Quran_Audio_Service;)V

    .line 2262
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    .line 2263
    new-instance v1, Ling/galgaev/quran/service/Quran_Audio_Service$MyTimerTask;

    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service$10;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    iget-object v2, p1, Ling/galgaev/quran/service/Quran_Audio_Service;->predvaritDownload:Ling/galgaev/quran/download/DownloadInetFile;

    invoke-direct {v1, p1, v0, v2}, Ling/galgaev/quran/service/Quran_Audio_Service$MyTimerTask;-><init>(Ling/galgaev/quran/service/Quran_Audio_Service;Ljava/util/Timer;Ling/galgaev/quran/download/DownloadInetFile;)V

    const-wide/16 v2, 0x1f4

    const-wide/16 v4, 0x3e8

    .line 2267
    invoke-virtual/range {v0 .. v5}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    goto :goto_0

    .line 2274
    :cond_2
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service$10;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {p1}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$200(Ling/galgaev/quran/service/Quran_Audio_Service;)V

    .line 2276
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service$10;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {p1, v2}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$2302(Ling/galgaev/quran/service/Quran_Audio_Service;Z)Z

    .line 2280
    :goto_0
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service$10;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-virtual {p1}, Ling/galgaev/quran/service/Quran_Audio_Service;->releaseOldMP()V

    return-void
.end method
