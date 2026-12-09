.class Ling/galgaev/quran/activity/Names_Activity$6;
.super Landroid/content/BroadcastReceiver;
.source "Names_Activity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/activity/Names_Activity;->Broadcast_Connection()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/activity/Names_Activity;


# direct methods
.method constructor <init>(Ling/galgaev/quran/activity/Names_Activity;)V
    .locals 0

    .line 430
    iput-object p1, p0, Ling/galgaev/quran/activity/Names_Activity$6;->this$0:Ling/galgaev/quran/activity/Names_Activity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 5

    const/4 p1, 0x0

    const-string v0, "status"

    .line 434
    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    const-string v1, "result"

    const-wide/16 v2, 0x0

    .line 435
    invoke-virtual {p2, v1, v2, v3}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v1

    long-to-int p2, v1

    const/16 v1, 0x64

    if-ne v0, v1, :cond_0

    .line 439
    iget-object v1, p0, Ling/galgaev/quran/activity/Names_Activity$6;->this$0:Ling/galgaev/quran/activity/Names_Activity;

    invoke-static {v1}, Ling/galgaev/quran/activity/Names_Activity;->access$100(Ling/galgaev/quran/activity/Names_Activity;)V

    :cond_0
    const/16 v1, 0x65

    if-ne v0, v1, :cond_1

    .line 444
    iget-object v1, p0, Ling/galgaev/quran/activity/Names_Activity$6;->this$0:Ling/galgaev/quran/activity/Names_Activity;

    invoke-static {v1}, Ling/galgaev/quran/activity/Names_Activity;->access$200(Ling/galgaev/quran/activity/Names_Activity;)Landroid/widget/SeekBar;

    move-result-object v1

    invoke-virtual {v1, p2}, Landroid/widget/SeekBar;->setMax(I)V

    :cond_1
    const/16 v1, 0xcd

    const/16 v2, 0x8

    if-ne v0, v1, :cond_2

    .line 450
    iget-object v1, p0, Ling/galgaev/quran/activity/Names_Activity$6;->this$0:Ling/galgaev/quran/activity/Names_Activity;

    const/4 v3, 0x1

    invoke-static {v1, v3}, Ling/galgaev/quran/activity/Names_Activity;->access$302(Ling/galgaev/quran/activity/Names_Activity;Z)Z

    .line 451
    iget-object v1, p0, Ling/galgaev/quran/activity/Names_Activity$6;->this$0:Ling/galgaev/quran/activity/Names_Activity;

    invoke-static {v1}, Ling/galgaev/quran/activity/Names_Activity;->access$400(Ling/galgaev/quran/activity/Names_Activity;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 452
    iget-object v1, p0, Ling/galgaev/quran/activity/Names_Activity$6;->this$0:Ling/galgaev/quran/activity/Names_Activity;

    const/4 v4, 0x2

    new-array v4, v4, [I

    aput p2, v4, p1

    aput p1, v4, v3

    invoke-virtual {v1, v4}, Ling/galgaev/quran/activity/Names_Activity;->playNewPos([I)V

    :cond_2
    const/16 v1, 0xc8

    if-ne v0, v1, :cond_3

    .line 457
    iget-object v1, p0, Ling/galgaev/quran/activity/Names_Activity$6;->this$0:Ling/galgaev/quran/activity/Names_Activity;

    invoke-static {v1, p1}, Ling/galgaev/quran/activity/Names_Activity;->access$302(Ling/galgaev/quran/activity/Names_Activity;Z)Z

    .line 458
    iget-object v1, p0, Ling/galgaev/quran/activity/Names_Activity$6;->this$0:Ling/galgaev/quran/activity/Names_Activity;

    invoke-static {v1}, Ling/galgaev/quran/activity/Names_Activity;->access$400(Ling/galgaev/quran/activity/Names_Activity;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_3
    const/16 v1, 0xc9

    if-ne v0, v1, :cond_4

    .line 463
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0417\u0430\u0433\u0440\u0443\u0436\u0435\u043d\u043e \u043d\u0430 "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "myLogs"

    invoke-static {v3, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 464
    iget-object v1, p0, Ling/galgaev/quran/activity/Names_Activity$6;->this$0:Ling/galgaev/quran/activity/Names_Activity;

    invoke-static {v1}, Ling/galgaev/quran/activity/Names_Activity;->access$500(Ling/galgaev/quran/activity/Names_Activity;)Landroid/widget/ProgressBar;

    move-result-object v1

    invoke-virtual {v1, p2}, Landroid/widget/ProgressBar;->setProgress(I)V

    :cond_4
    const/16 v1, 0x66

    if-ne v0, v1, :cond_5

    .line 469
    iget-object v1, p0, Ling/galgaev/quran/activity/Names_Activity$6;->this$0:Ling/galgaev/quran/activity/Names_Activity;

    invoke-static {v1}, Ling/galgaev/quran/activity/Names_Activity;->access$200(Ling/galgaev/quran/activity/Names_Activity;)Landroid/widget/SeekBar;

    move-result-object v1

    invoke-virtual {v1, p2}, Landroid/widget/SeekBar;->setProgress(I)V

    :cond_5
    const/16 p2, 0xbe

    if-ne v0, p2, :cond_6

    .line 473
    iget-object p2, p0, Ling/galgaev/quran/activity/Names_Activity$6;->this$0:Ling/galgaev/quran/activity/Names_Activity;

    invoke-static {p2}, Ling/galgaev/quran/activity/Names_Activity;->access$600(Ling/galgaev/quran/activity/Names_Activity;)V

    :cond_6
    const/16 p2, 0xc7

    if-ne v0, p2, :cond_7

    .line 477
    iget-object p2, p0, Ling/galgaev/quran/activity/Names_Activity$6;->this$0:Ling/galgaev/quran/activity/Names_Activity;

    iget-object p2, p2, Ling/galgaev/quran/activity/Names_Activity;->playerPanel:Landroid/widget/RelativeLayout;

    invoke-virtual {p2, v2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 478
    iget-object p2, p0, Ling/galgaev/quran/activity/Names_Activity$6;->this$0:Ling/galgaev/quran/activity/Names_Activity;

    iput-boolean p1, p2, Ling/galgaev/quran/activity/Names_Activity;->isPlayerAlive:Z

    .line 479
    invoke-virtual {p2}, Ling/galgaev/quran/activity/Names_Activity;->killPlayer()V

    :cond_7
    const/16 p1, 0x97

    if-ne v0, p1, :cond_8

    .line 483
    iget-object p1, p0, Ling/galgaev/quran/activity/Names_Activity$6;->this$0:Ling/galgaev/quran/activity/Names_Activity;

    invoke-static {p1}, Ling/galgaev/quran/activity/Names_Activity;->access$700(Ling/galgaev/quran/activity/Names_Activity;)Landroid/widget/ImageView;

    move-result-object p1

    const p2, 0x7f0801ac

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_8
    const/16 p1, 0x96

    if-ne v0, p1, :cond_9

    .line 487
    iget-object p1, p0, Ling/galgaev/quran/activity/Names_Activity$6;->this$0:Ling/galgaev/quran/activity/Names_Activity;

    invoke-static {p1}, Ling/galgaev/quran/activity/Names_Activity;->access$700(Ling/galgaev/quran/activity/Names_Activity;)Landroid/widget/ImageView;

    move-result-object p1

    const p2, 0x7f0801ad

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_9
    return-void
.end method
