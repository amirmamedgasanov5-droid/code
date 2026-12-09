.class Ling/galgaev/quran/Q_PaperPage$2;
.super Landroid/content/BroadcastReceiver;
.source "Q_PaperPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/Q_PaperPage;->broadcast_Connection()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/Q_PaperPage;


# direct methods
.method constructor <init>(Ling/galgaev/quran/Q_PaperPage;)V
    .locals 0

    .line 438
    iput-object p1, p0, Ling/galgaev/quran/Q_PaperPage$2;->this$0:Ling/galgaev/quran/Q_PaperPage;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 6

    const/4 p1, 0x0

    const-string v0, "status"

    .line 442
    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    const-string v1, "result"

    .line 443
    invoke-virtual {p2, v1, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    const/4 v2, 0x1

    const-string v3, "myLogs"

    if-ne v0, v2, :cond_0

    const-string v4, "ListMiX MP_STATE_PLAYING"

    .line 447
    invoke-static {v3, v4}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 448
    iget-object v4, p0, Ling/galgaev/quran/Q_PaperPage$2;->this$0:Ling/galgaev/quran/Q_PaperPage;

    invoke-static {v4}, Ling/galgaev/quran/Q_PaperPage;->access$100(Ling/galgaev/quran/Q_PaperPage;)V

    :cond_0
    const/4 v4, 0x2

    if-ne v0, v4, :cond_1

    const-string v4, "ListMiX MP_STATE_PAUSING"

    .line 452
    invoke-static {v3, v4}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 453
    iget-object v4, p0, Ling/galgaev/quran/Q_PaperPage$2;->this$0:Ling/galgaev/quran/Q_PaperPage;

    invoke-static {v4}, Ling/galgaev/quran/Q_PaperPage;->access$200(Ling/galgaev/quran/Q_PaperPage;)V

    :cond_1
    const/16 v4, 0x9

    const-string v5, "result_2"

    if-ne v0, v4, :cond_2

    const-string v4, "ListMiX MP_STATE_END"

    .line 457
    invoke-static {v3, v4}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 458
    iget-object v4, p0, Ling/galgaev/quran/Q_PaperPage$2;->this$0:Ling/galgaev/quran/Q_PaperPage;

    invoke-static {v4}, Ling/galgaev/quran/Q_PaperPage;->access$200(Ling/galgaev/quran/Q_PaperPage;)V

    .line 459
    invoke-virtual {p2, v5, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    :cond_2
    const/4 v4, 0x6

    if-ne v0, v4, :cond_3

    const-string v4, "ListMiX MP_PUSH_STOP"

    .line 477
    invoke-static {v3, v4}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 479
    iget-object v4, p0, Ling/galgaev/quran/Q_PaperPage$2;->this$0:Ling/galgaev/quran/Q_PaperPage;

    invoke-virtual {v4}, Ling/galgaev/quran/Q_PaperPage;->unBindService()V

    .line 481
    invoke-virtual {p2, v5, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    :cond_3
    const/16 v4, 0xc

    if-ne v0, v4, :cond_4

    const-string v4, "ListMiX MP_UI_HIDE_PLAY_PANEL"

    .line 494
    invoke-static {v3, v4}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    const/16 v4, 0xb

    if-ne v0, v4, :cond_5

    const-string v0, "ListMiX MP_UI_NEXT_STEP"

    .line 499
    invoke-static {v3, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "MP_TEXT_PLAYING"

    .line 501
    invoke-virtual {p2, v0, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    .line 502
    invoke-virtual {p2, v5, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 503
    invoke-virtual {p2, v1, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 508
    iget-object p2, p0, Ling/galgaev/quran/Q_PaperPage$2;->this$0:Ling/galgaev/quran/Q_PaperPage;

    iget-object v1, p2, Ling/galgaev/quran/Q_PaperPage;->mViewPager:Ling/galgaev/quran/Q_PaperPage$Content;

    invoke-virtual {v1}, Ling/galgaev/quran/Q_PaperPage$Content;->getCurrentItem()I

    move-result v1

    add-int/2addr v1, v2

    invoke-virtual {p2, v1}, Ling/galgaev/quran/Q_PaperPage;->reverseNumPager(I)I

    move-result v1

    invoke-virtual {p2, v1, v0, p1}, Ling/galgaev/quran/Q_PaperPage;->audioNextStep(III)V

    :cond_5
    return-void
.end method
