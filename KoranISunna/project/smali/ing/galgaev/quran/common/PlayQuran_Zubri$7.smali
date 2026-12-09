.class Ling/galgaev/quran/common/PlayQuran_Zubri$7;
.super Ljava/lang/Object;
.source "PlayQuran_Zubri.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/common/PlayQuran_Zubri;->seekBarReset()V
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

    .line 732
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$7;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 736
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$7;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$7;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$1200(Ling/galgaev/quran/common/PlayQuran_Zubri;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 737
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$7;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$900(Ling/galgaev/quran/common/PlayQuran_Zubri;)Landroid/widget/SeekBar;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    return-void
.end method
