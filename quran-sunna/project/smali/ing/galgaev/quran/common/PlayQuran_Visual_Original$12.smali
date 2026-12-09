.class Ling/galgaev/quran/common/PlayQuran_Visual_Original$12;
.super Ljava/lang/Object;
.source "PlayQuran_Visual_Original.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 1060
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$12;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1064
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u0421\u043e\u0441\u0442\u043e\u044f\u043d\u0438\u0435 \u043f\u0440\u043e\u0438\u0433\u0440\u044b\u0432\u0430\u0442\u0435\u043b\u044f "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$12;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$1500(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "myLogs"

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1066
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$12;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$1500(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)I

    move-result p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_4

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    goto :goto_1

    .line 1076
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$12;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-virtual {p1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->waiting()V

    goto :goto_1

    .line 1094
    :cond_1
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$12;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-object p1, p1, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz p1, :cond_2

    .line 1096
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$12;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-object p1, p1, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result p1

    if-nez p1, :cond_3

    .line 1097
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$12;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-object p1, p1, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    .line 1098
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$12;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$1400(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V

    .line 1101
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$12;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-boolean p1, p1, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->bez_interval:Z

    if-eqz p1, :cond_3

    .line 1102
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$12;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-object p1, p1, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->h:Landroid/os/Handler;

    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$12;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->currentAudioPositionMP:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 1107
    :cond_2
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$12;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$000(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V

    .line 1109
    :cond_3
    :goto_0
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$12;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-object p1, p1, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    invoke-virtual {p1}, Ling/galgaev/quran/Q_VisualAya;->clickedPlay()V

    goto :goto_1

    .line 1081
    :cond_4
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$12;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-object p1, p1, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz p1, :cond_5

    .line 1084
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$12;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-object p1, p1, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 1085
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$12;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-object p1, p1, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->pause()V

    .line 1086
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$12;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$1300(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V

    .line 1087
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$12;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-object p1, p1, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    invoke-virtual {p1}, Ling/galgaev/quran/Q_VisualAya;->clickedPause()V

    :cond_5
    :goto_1
    return-void
.end method
