.class Ling/galgaev/quran/service/BonusPlayerHelper$4;
.super Ljava/lang/Object;
.source "BonusPlayerHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/service/BonusPlayerHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/service/BonusPlayerHelper;


# direct methods
.method constructor <init>(Ling/galgaev/quran/service/BonusPlayerHelper;)V
    .locals 0

    .line 352
    iput-object p1, p0, Ling/galgaev/quran/service/BonusPlayerHelper$4;->this$0:Ling/galgaev/quran/service/BonusPlayerHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 356
    iget-object v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper$4;->this$0:Ling/galgaev/quran/service/BonusPlayerHelper;

    invoke-static {v0}, Ling/galgaev/quran/service/BonusPlayerHelper;->access$200(Ling/galgaev/quran/service/BonusPlayerHelper;)Landroid/media/MediaPlayer;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 357
    iget-object v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper$4;->this$0:Ling/galgaev/quran/service/BonusPlayerHelper;

    invoke-static {v0}, Ling/galgaev/quran/service/BonusPlayerHelper;->access$200(Ling/galgaev/quran/service/BonusPlayerHelper;)Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 359
    iget-object v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper$4;->this$0:Ling/galgaev/quran/service/BonusPlayerHelper;

    const/16 v1, 0x66

    invoke-static {v0}, Ling/galgaev/quran/service/BonusPlayerHelper;->access$200(Ling/galgaev/quran/service/BonusPlayerHelper;)Landroid/media/MediaPlayer;

    move-result-object v2

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v2

    int-to-long v2, v2

    invoke-static {v0, v1, v2, v3}, Ling/galgaev/quran/service/BonusPlayerHelper;->access$300(Ling/galgaev/quran/service/BonusPlayerHelper;IJ)V

    .line 360
    iget-object v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper$4;->this$0:Ling/galgaev/quran/service/BonusPlayerHelper;

    iget-object v0, v0, Ling/galgaev/quran/service/BonusPlayerHelper;->mHandler:Landroid/os/Handler;

    const-wide/16 v1, 0x32

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method
