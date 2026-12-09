.class Ling/galgaev/quran/common/PlayQuran_Zubri$26;
.super Ljava/lang/Object;
.source "PlayQuran_Zubri.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/common/PlayQuran_Zubri;->stateStop()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/PlayQuran_Zubri;)V
    .locals 0

    .line 2031
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$26;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 2034
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$26;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Zubri;->btPlayPause:Landroid/widget/ImageView;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$26;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    iget v1, v1, Ling/galgaev/quran/common/PlayQuran_Zubri;->ic_play_res_id:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 2035
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$26;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$2102(Ling/galgaev/quran/common/PlayQuran_Zubri;I)I

    const-string v0, "myLogs"

    const-string v2, "Bottom state: STOP (icon Play)"

    .line 2036
    invoke-static {v0, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2038
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$26;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$900(Ling/galgaev/quran/common/PlayQuran_Zubri;)Landroid/widget/SeekBar;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 2040
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$26;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Zubri;->adapter:Ling/galgaev/quran/intrface/PlayerSyncUiFace;

    invoke-interface {v0}, Ling/galgaev/quran/intrface/PlayerSyncUiFace;->wordBoxClear()V

    .line 2042
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$26;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    iget v0, v0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mPlayerMODE:I

    if-eq v0, v1, :cond_0

    .line 2043
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$26;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$3500(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    :cond_0
    return-void
.end method
