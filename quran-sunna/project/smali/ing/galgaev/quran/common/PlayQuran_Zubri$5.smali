.class Ling/galgaev/quran/common/PlayQuran_Zubri$5;
.super Ljava/lang/Object;
.source "PlayQuran_Zubri.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/common/PlayQuran_Zubri;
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

    .line 678
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$5;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 684
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$5;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$700(Ling/galgaev/quran/common/PlayQuran_Zubri;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 686
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$5;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$800(Ling/galgaev/quran/common/PlayQuran_Zubri;)I

    move-result v0

    .line 687
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$5;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$900(Ling/galgaev/quran/common/PlayQuran_Zubri;)Landroid/widget/SeekBar;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 689
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$5;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mHandler:Landroid/os/Handler;

    const-wide/16 v1, 0x46

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method
