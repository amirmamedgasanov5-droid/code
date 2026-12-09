.class Ling/galgaev/quran/Q_ListMiX$4;
.super Ljava/lang/Object;
.source "Q_ListMiX.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/Q_ListMiX;->onScrollStateChanged(Landroid/widget/AbsListView;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/Q_ListMiX;


# direct methods
.method constructor <init>(Ling/galgaev/quran/Q_ListMiX;)V
    .locals 0

    .line 693
    iput-object p1, p0, Ling/galgaev/quran/Q_ListMiX$4;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 8

    const-string p1, "myLogs"

    .line 698
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX$4;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-static {v0, v1}, Ling/galgaev/quran/Q_ListMiX;->access$1302(Ling/galgaev/quran/Q_ListMiX;F)F

    .line 702
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX$4;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-static {v0}, Ling/galgaev/quran/Q_ListMiX;->access$1400(Ling/galgaev/quran/Q_ListMiX;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX$4;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-static {v0}, Ling/galgaev/quran/Q_ListMiX;->access$1500(Ling/galgaev/quran/Q_ListMiX;)F

    move-result v0

    const/high16 v2, -0x40800000    # -1.0f

    cmpl-float v0, v0, v2

    if-nez v0, :cond_0

    .line 703
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX$4;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-static {v0}, Ling/galgaev/quran/Q_ListMiX;->access$1300(Ling/galgaev/quran/Q_ListMiX;)F

    move-result v2

    invoke-static {v0, v2}, Ling/galgaev/quran/Q_ListMiX;->access$1502(Ling/galgaev/quran/Q_ListMiX;F)F

    .line 704
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX$4;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-static {v0}, Ling/galgaev/quran/Q_ListMiX;->access$1300(Ling/galgaev/quran/Q_ListMiX;)F

    move-result v2

    iput v2, v0, Ling/galgaev/quran/Q_ListMiX;->lis:F

    .line 705
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX$4;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-static {v0, v1}, Ling/galgaev/quran/Q_ListMiX;->access$1402(Ling/galgaev/quran/Q_ListMiX;Z)Z

    .line 709
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    .line 710
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v2

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-ne v2, v3, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    .line 712
    :goto_0
    iget-object v5, p0, Ling/galgaev/quran/Q_ListMiX$4;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-static {v5}, Ling/galgaev/quran/Q_ListMiX;->access$1600(Ling/galgaev/quran/Q_ListMiX;)Z

    move-result v5

    and-int/2addr v2, v5

    if-eqz v2, :cond_4

    .line 713
    iget-object v2, p0, Ling/galgaev/quran/Q_ListMiX$4;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-static {v2}, Ling/galgaev/quran/Q_ListMiX;->access$1204(Ling/galgaev/quran/Q_ListMiX;)I

    move-result v2

    const/16 v5, 0x17

    if-ge v2, v5, :cond_2

    return v1

    .line 715
    :cond_2
    iget-object v2, p0, Ling/galgaev/quran/Q_ListMiX$4;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v2, v2, Ling/galgaev/quran/Q_ListMiX;->myHandler:Landroid/os/Handler;

    iget-object v5, p0, Ling/galgaev/quran/Q_ListMiX$4;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v5, v5, Ling/galgaev/quran/Q_ListMiX;->myRunnable:Ljava/lang/Runnable;

    invoke-virtual {v2, v5}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 716
    iget-object v2, p0, Ling/galgaev/quran/Q_ListMiX$4;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v2, v2, Ling/galgaev/quran/Q_ListMiX;->myHandler:Landroid/os/Handler;

    iget-object v5, p0, Ling/galgaev/quran/Q_ListMiX$4;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v5, v5, Ling/galgaev/quran/Q_ListMiX;->myRunnable:Ljava/lang/Runnable;

    const-wide/16 v6, 0x3e8

    invoke-virtual {v2, v5, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    and-int/lit8 v2, v0, 0x8

    .line 722
    invoke-virtual {p2, v2}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v2

    .line 732
    iget-object v5, p0, Ling/galgaev/quran/Q_ListMiX$4;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget v6, v5, Ling/galgaev/quran/Q_ListMiX;->propuskTochChangeFontSize:I

    add-int/2addr v6, v4

    iput v6, v5, Ling/galgaev/quran/Q_ListMiX;->propuskTochChangeFontSize:I

    .line 733
    iget-object v5, p0, Ling/galgaev/quran/Q_ListMiX$4;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget v5, v5, Ling/galgaev/quran/Q_ListMiX;->propuskTochChangeFontSize:I

    if-le v5, v3, :cond_3

    .line 734
    iget-object v5, p0, Ling/galgaev/quran/Q_ListMiX$4;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iput v1, v5, Ling/galgaev/quran/Q_ListMiX;->propuskTochChangeFontSize:I

    :cond_3
    if-ne v0, v3, :cond_4

    const/4 v5, -0x1

    if-eq v2, v5, :cond_4

    .line 747
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, ", \u0420\u0430\u0437\u043d\u0438\u0446\u0430 = "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result v5

    invoke-virtual {p2, v4}, Landroid/view/MotionEvent;->getY(I)F

    move-result v6

    sub-float/2addr v5, v6

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 748
    iget-object v2, p0, Ling/galgaev/quran/Q_ListMiX$4;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-virtual {p2, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result v5

    invoke-virtual {p2, v4}, Landroid/view/MotionEvent;->getY(I)F

    move-result p2

    sub-float/2addr v5, p2

    invoke-static {v2, v5}, Ling/galgaev/quran/Q_ListMiX;->access$1700(Ling/galgaev/quran/Q_ListMiX;F)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    const-string p2, ", IllegalArgumentException"

    .line 761
    invoke-static {p1, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_1
    if-eqz v0, :cond_9

    if-eq v0, v3, :cond_5

    goto/16 :goto_2

    .line 786
    :cond_5
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX$4;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget p1, p1, Ling/galgaev/quran/Q_ListMiX;->lis:F

    iget-object p2, p0, Ling/galgaev/quran/Q_ListMiX$4;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-static {p2}, Ling/galgaev/quran/Q_ListMiX;->access$1300(Ling/galgaev/quran/Q_ListMiX;)F

    move-result p2

    const/high16 v0, 0x42c80000    # 100.0f

    cmpl-float p1, p1, p2

    if-lez p1, :cond_7

    .line 788
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX$4;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object p1, p1, Ling/galgaev/quran/Q_ListMiX;->TafsirVisibility:Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iget-object p2, p0, Ling/galgaev/quran/Q_ListMiX$4;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object p2, p2, Ling/galgaev/quran/Q_ListMiX;->pngVisibility:Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    or-int/2addr p1, p2

    if-eqz p1, :cond_6

    .line 789
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX$4;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iput-boolean v4, p1, Ling/galgaev/quran/Q_ListMiX;->isCrutimUp:Z

    .line 796
    :cond_6
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX$4;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-static {p1}, Ling/galgaev/quran/Q_ListMiX;->access$1500(Ling/galgaev/quran/Q_ListMiX;)F

    move-result p1

    sub-float/2addr p1, v0

    iget-object p2, p0, Ling/galgaev/quran/Q_ListMiX$4;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-static {p2}, Ling/galgaev/quran/Q_ListMiX;->access$1300(Ling/galgaev/quran/Q_ListMiX;)F

    move-result p2

    cmpl-float p1, p1, p2

    if-lez p1, :cond_a

    .line 797
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX$4;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-static {p1}, Ling/galgaev/quran/Q_ListMiX;->access$1800(Ling/galgaev/quran/Q_ListMiX;)V

    goto :goto_2

    .line 803
    :cond_7
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX$4;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object p1, p1, Ling/galgaev/quran/Q_ListMiX;->TafsirVisibility:Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iget-object p2, p0, Ling/galgaev/quran/Q_ListMiX$4;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object p2, p2, Ling/galgaev/quran/Q_ListMiX;->pngVisibility:Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    or-int/2addr p1, p2

    if-eqz p1, :cond_8

    .line 804
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX$4;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iput-boolean v1, p1, Ling/galgaev/quran/Q_ListMiX;->isCrutimUp:Z

    .line 807
    :cond_8
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX$4;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-static {p1}, Ling/galgaev/quran/Q_ListMiX;->access$1500(Ling/galgaev/quran/Q_ListMiX;)F

    move-result p1

    add-float/2addr p1, v0

    iget-object p2, p0, Ling/galgaev/quran/Q_ListMiX$4;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-static {p2}, Ling/galgaev/quran/Q_ListMiX;->access$1300(Ling/galgaev/quran/Q_ListMiX;)F

    move-result p2

    cmpg-float p1, p1, p2

    if-gez p1, :cond_a

    .line 808
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX$4;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-static {p1}, Ling/galgaev/quran/Q_ListMiX;->access$1900(Ling/galgaev/quran/Q_ListMiX;)V

    goto :goto_2

    .line 778
    :cond_9
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX$4;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-static {p1}, Ling/galgaev/quran/Q_ListMiX;->access$1300(Ling/galgaev/quran/Q_ListMiX;)F

    move-result p2

    iput p2, p1, Ling/galgaev/quran/Q_ListMiX;->lis:F

    .line 779
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX$4;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-static {p1}, Ling/galgaev/quran/Q_ListMiX;->access$1300(Ling/galgaev/quran/Q_ListMiX;)F

    move-result p2

    invoke-static {p1, p2}, Ling/galgaev/quran/Q_ListMiX;->access$1502(Ling/galgaev/quran/Q_ListMiX;F)F

    .line 819
    :cond_a
    :goto_2
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX$4;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-static {p1}, Ling/galgaev/quran/Q_ListMiX;->access$1300(Ling/galgaev/quran/Q_ListMiX;)F

    move-result p2

    iput p2, p1, Ling/galgaev/quran/Q_ListMiX;->lis:F

    return v1
.end method
