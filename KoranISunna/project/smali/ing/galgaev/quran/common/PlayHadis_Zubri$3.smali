.class Ling/galgaev/quran/common/PlayHadis_Zubri$3;
.super Ljava/lang/Object;
.source "PlayHadis_Zubri.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/common/PlayHadis_Zubri;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/common/PlayHadis_Zubri;


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/PlayHadis_Zubri;)V
    .locals 0

    .line 312
    iput-object p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri$3;->this$0:Ling/galgaev/quran/common/PlayHadis_Zubri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 315
    iget-object v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri$3;->this$0:Ling/galgaev/quran/common/PlayHadis_Zubri;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayHadis_Zubri;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v0

    .line 316
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0442\u0435\u043a \u043f\u043e\u0437 \u0430\u0443\u0434\u0438\u043e "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "myLogs"

    invoke-static {v2, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 319
    iget-object v1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri$3;->this$0:Ling/galgaev/quran/common/PlayHadis_Zubri;

    iget-object v1, v1, Ling/galgaev/quran/common/PlayHadis_Zubri;->h:Landroid/os/Handler;

    iget-object v3, p0, Ling/galgaev/quran/common/PlayHadis_Zubri$3;->this$0:Ling/galgaev/quran/common/PlayHadis_Zubri;

    iget-object v3, v3, Ling/galgaev/quran/common/PlayHadis_Zubri;->currentAudioPositionMP:Ljava/lang/Runnable;

    const-wide/16 v4, 0x190

    invoke-virtual {v1, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 323
    iget-object v1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri$3;->this$0:Ling/galgaev/quran/common/PlayHadis_Zubri;

    invoke-static {v1}, Ling/galgaev/quran/common/PlayHadis_Zubri;->access$100(Ling/galgaev/quran/common/PlayHadis_Zubri;)I

    move-result v1

    add-int/lit16 v1, v1, -0xc8

    if-gt v1, v0, :cond_0

    .line 325
    iget-object v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri$3;->this$0:Ling/galgaev/quran/common/PlayHadis_Zubri;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayHadis_Zubri;->access$200(Ling/galgaev/quran/common/PlayHadis_Zubri;)V

    const-string v0, "\u0423\u0431\u0438\u0440\u0430\u0435\u043c \u043f\u043e\u0442\u043e\u043a, \u0441\u0442\u0430\u0432\u0438\u043c \u041f\u0430\u0443\u0437\u0443"

    .line 327
    invoke-static {v2, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 328
    iget-object v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri$3;->this$0:Ling/galgaev/quran/common/PlayHadis_Zubri;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayHadis_Zubri;->h:Landroid/os/Handler;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri$3;->this$0:Ling/galgaev/quran/common/PlayHadis_Zubri;

    iget-object v1, v1, Ling/galgaev/quran/common/PlayHadis_Zubri;->currentAudioPositionMP:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 329
    iget-object v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri$3;->this$0:Ling/galgaev/quran/common/PlayHadis_Zubri;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayHadis_Zubri;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V

    .line 333
    iget-object v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri$3;->this$0:Ling/galgaev/quran/common/PlayHadis_Zubri;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayHadis_Zubri;->access$300(Ling/galgaev/quran/common/PlayHadis_Zubri;)V

    :cond_0
    return-void
.end method
