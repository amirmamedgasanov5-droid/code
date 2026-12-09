.class Ling/galgaev/quran/common/PlayHadis_Zubri$4;
.super Ljava/lang/Object;
.source "PlayHadis_Zubri.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 709
    iput-object p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri$4;->this$0:Ling/galgaev/quran/common/PlayHadis_Zubri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 716
    iget-object p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri$4;->this$0:Ling/galgaev/quran/common/PlayHadis_Zubri;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayHadis_Zubri;->access$400(Ling/galgaev/quran/common/PlayHadis_Zubri;)I

    move-result p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_3

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 735
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri$4;->this$0:Ling/galgaev/quran/common/PlayHadis_Zubri;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayHadis_Zubri;->access$600(Ling/galgaev/quran/common/PlayHadis_Zubri;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 736
    iget-object p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri$4;->this$0:Ling/galgaev/quran/common/PlayHadis_Zubri;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayHadis_Zubri;->access$700(Ling/galgaev/quran/common/PlayHadis_Zubri;)V

    .line 737
    iget-object p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri$4;->this$0:Ling/galgaev/quran/common/PlayHadis_Zubri;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayHadis_Zubri;->access$800(Ling/galgaev/quran/common/PlayHadis_Zubri;)V

    goto :goto_0

    .line 739
    :cond_1
    iget-object p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri$4;->this$0:Ling/galgaev/quran/common/PlayHadis_Zubri;

    iget p1, p1, Ling/galgaev/quran/common/PlayHadis_Zubri;->mPlayerMODE:I

    const/4 v1, 0x0

    if-eq p1, v0, :cond_2

    .line 740
    iget-object p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri$4;->this$0:Ling/galgaev/quran/common/PlayHadis_Zubri;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayHadis_Zubri;->access$000(Ling/galgaev/quran/common/PlayHadis_Zubri;)Landroid/content/Context;

    move-result-object p1

    const-string v0, "\u041d\u0438\u0447\u0435\u0433\u043e \u043d\u0435 \u0432\u044b\u0431\u0440\u0430\u043d\u043e"

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 741
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 743
    :cond_2
    iget-object p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri$4;->this$0:Ling/galgaev/quran/common/PlayHadis_Zubri;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayHadis_Zubri;->access$000(Ling/galgaev/quran/common/PlayHadis_Zubri;)Landroid/content/Context;

    move-result-object p1

    const-string v0, "\u041d\u0430\u0436\u043c\u0438\u0442\u0435 \u043d\u0430 \u0442\u0435\u043a\u0441\u0442 \u0445\u0430\u0434\u0438\u0441\u0430"

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 744
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 725
    :cond_3
    iget-object p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri$4;->this$0:Ling/galgaev/quran/common/PlayHadis_Zubri;

    iget-object p1, p1, Ling/galgaev/quran/common/PlayHadis_Zubri;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz p1, :cond_4

    .line 726
    iget-object p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri$4;->this$0:Ling/galgaev/quran/common/PlayHadis_Zubri;

    iget-object p1, p1, Ling/galgaev/quran/common/PlayHadis_Zubri;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->pause()V

    .line 727
    iget-object p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri$4;->this$0:Ling/galgaev/quran/common/PlayHadis_Zubri;

    iget-object p1, p1, Ling/galgaev/quran/common/PlayHadis_Zubri;->h:Landroid/os/Handler;

    iget-object v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri$4;->this$0:Ling/galgaev/quran/common/PlayHadis_Zubri;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayHadis_Zubri;->currentAudioPositionMP:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 728
    iget-object p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri$4;->this$0:Ling/galgaev/quran/common/PlayHadis_Zubri;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayHadis_Zubri;->access$500(Ling/galgaev/quran/common/PlayHadis_Zubri;)V

    :cond_4
    :goto_0
    return-void
.end method
