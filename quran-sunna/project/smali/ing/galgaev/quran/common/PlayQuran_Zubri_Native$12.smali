.class Ling/galgaev/quran/common/PlayQuran_Zubri_Native$12;
.super Ljava/lang/Object;
.source "PlayQuran_Zubri_Native.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 1746
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$12;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 1751
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onClick posAya: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$12;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$300(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "myLogs"

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1753
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$12;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$1500(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)I

    move-result p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_5

    const/4 v1, 0x2

    if-eq p1, v1, :cond_2

    const/4 v1, 0x3

    if-eq p1, v1, :cond_0

    goto/16 :goto_0

    .line 1758
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$12;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    iget-object p1, p1, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz p1, :cond_6

    .line 1760
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$12;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    iget-object p1, p1, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result p1

    if-nez p1, :cond_1

    .line 1761
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$12;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$1600(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V

    .line 1762
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$12;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$1700(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V

    .line 1766
    :cond_1
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$12;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$300(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)I

    move-result v1

    sub-int/2addr v1, v0

    invoke-static {p1, v1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$1800(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;I)V

    .line 1768
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$12;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$1900(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V

    .line 1769
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$12;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$2000(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V

    goto :goto_0

    .line 1788
    :cond_2
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$12;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-static {p1, v0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$302(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;I)I

    .line 1791
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$12;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$2300(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 1794
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$12;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$1300(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V

    .line 1796
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$12;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-virtual {p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->firstPlayBottom()V

    .line 1797
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$12;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$2000(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V

    goto :goto_0

    .line 1800
    :cond_3
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$12;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    iget p1, p1, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mPlayerMODE:I

    const/4 v0, 0x0

    const/16 v2, 0x11

    if-eq p1, v1, :cond_4

    .line 1801
    new-instance p1, Ling/galgaev/quran/saview/VaiToast;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$12;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-static {v1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$000(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)Landroid/content/Context;

    move-result-object v1

    const-string v3, "\u041d\u0438\u0447\u0435\u0433\u043e \u043d\u0435 \u0432\u044b\u0431\u0440\u0430\u043d\u043e"

    invoke-direct {p1, v1, v3, v2, v0}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    goto :goto_0

    .line 1803
    :cond_4
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$12;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-virtual {p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->stateStop()V

    .line 1804
    new-instance p1, Ling/galgaev/quran/saview/VaiToast;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$12;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-static {v1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$000(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)Landroid/content/Context;

    move-result-object v1

    const-string v3, "\u041d\u0430\u0436\u043c\u0438\u0442\u0435 \u043d\u0430 \u0410\u044f\u0442"

    invoke-direct {p1, v1, v3, v2, v0}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    goto :goto_0

    .line 1775
    :cond_5
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$12;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    iget-object p1, p1, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz p1, :cond_6

    .line 1776
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$12;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$2100(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V

    .line 1779
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$12;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri_Native;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->access$2200(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V

    :cond_6
    :goto_0
    return-void
.end method
