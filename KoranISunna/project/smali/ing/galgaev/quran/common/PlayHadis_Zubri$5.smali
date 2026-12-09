.class Ling/galgaev/quran/common/PlayHadis_Zubri$5;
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

    .line 752
    iput-object p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri$5;->this$0:Ling/galgaev/quran/common/PlayHadis_Zubri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 757
    iget-object p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri$5;->this$0:Ling/galgaev/quran/common/PlayHadis_Zubri;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayHadis_Zubri;->access$900(Ling/galgaev/quran/common/PlayHadis_Zubri;)V

    .line 759
    iget-object p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri$5;->this$0:Ling/galgaev/quran/common/PlayHadis_Zubri;

    iget-object p1, p1, Ling/galgaev/quran/common/PlayHadis_Zubri;->adapter:Landroid/widget/BaseAdapter;

    invoke-virtual {p1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    .line 760
    iget-object p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri$5;->this$0:Ling/galgaev/quran/common/PlayHadis_Zubri;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Ling/galgaev/quran/common/PlayHadis_Zubri;->access$602(Ling/galgaev/quran/common/PlayHadis_Zubri;Z)Z

    .line 761
    iget-object p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri$5;->this$0:Ling/galgaev/quran/common/PlayHadis_Zubri;

    iget-object p1, p1, Ling/galgaev/quran/common/PlayHadis_Zubri;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz p1, :cond_0

    .line 762
    iget-object p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri$5;->this$0:Ling/galgaev/quran/common/PlayHadis_Zubri;

    iget-object p1, p1, Ling/galgaev/quran/common/PlayHadis_Zubri;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->pause()V

    .line 763
    iget-object p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri$5;->this$0:Ling/galgaev/quran/common/PlayHadis_Zubri;

    iget-object p1, p1, Ling/galgaev/quran/common/PlayHadis_Zubri;->h:Landroid/os/Handler;

    iget-object v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri$5;->this$0:Ling/galgaev/quran/common/PlayHadis_Zubri;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayHadis_Zubri;->currentAudioPositionMP:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 764
    iget-object p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri$5;->this$0:Ling/galgaev/quran/common/PlayHadis_Zubri;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayHadis_Zubri;->access$500(Ling/galgaev/quran/common/PlayHadis_Zubri;)V

    :cond_0
    return-void
.end method
