.class Ling/galgaev/quran/activity/Krepost_Activity$1;
.super Ljava/lang/Object;
.source "Krepost_Activity.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/activity/Krepost_Activity;->salhashButtonInit()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/activity/Krepost_Activity;


# direct methods
.method constructor <init>(Ling/galgaev/quran/activity/Krepost_Activity;)V
    .locals 0

    .line 232
    iput-object p1, p0, Ling/galgaev/quran/activity/Krepost_Activity$1;->this$0:Ling/galgaev/quran/activity/Krepost_Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 8

    .line 236
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    .line 238
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 239
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v2

    const/4 v3, 0x0

    const v4, 0x7f090064

    if-eq v2, v4, :cond_0

    return v3

    :cond_0
    const-string v2, "myLogs"

    const/4 v4, 0x1

    if-eqz v0, :cond_6

    const/4 v5, 0x2

    if-eq v0, v4, :cond_3

    if-eq v0, v5, :cond_1

    goto/16 :goto_0

    :cond_1
    const-string v0, "ACTION_MOVE"

    .line 243
    invoke-static {v2, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 245
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity$1;->this$0:Ling/galgaev/quran/activity/Krepost_Activity;

    iget v3, v0, Ling/galgaev/quran/activity/Krepost_Activity;->isMovingDetectCount:I

    add-int/2addr v3, v4

    iput v3, v0, Ling/galgaev/quran/activity/Krepost_Activity;->isMovingDetectCount:I

    .line 246
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isMovingDetectCount"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Ling/galgaev/quran/activity/Krepost_Activity$1;->this$0:Ling/galgaev/quran/activity/Krepost_Activity;

    iget v3, v3, Ling/galgaev/quran/activity/Krepost_Activity;->isMovingDetectCount:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 248
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity$1;->this$0:Ling/galgaev/quran/activity/Krepost_Activity;

    iget v0, v0, Ling/galgaev/quran/activity/Krepost_Activity;->isMovingDetectCount:I

    const/16 v2, 0xf

    if-le v0, v2, :cond_7

    .line 249
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity$1;->this$0:Ling/galgaev/quran/activity/Krepost_Activity;

    iget v0, v0, Ling/galgaev/quran/activity/Krepost_Activity;->isMovingDetectCount:I

    const/16 v2, 0x11

    if-ge v0, v2, :cond_2

    .line 250
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity$1;->this$0:Ling/galgaev/quran/activity/Krepost_Activity;

    iget-object v0, v0, Ling/galgaev/quran/activity/Krepost_Activity;->vibrator:Landroid/os/Vibrator;

    const-wide/16 v2, 0x32

    invoke-virtual {v0, v2, v3}, Landroid/os/Vibrator;->vibrate(J)V

    .line 252
    :cond_2
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity$1;->this$0:Ling/galgaev/quran/activity/Krepost_Activity;

    invoke-static {v0, v4}, Ling/galgaev/quran/activity/Krepost_Activity;->access$002(Ling/galgaev/quran/activity/Krepost_Activity;Z)Z

    .line 254
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity$1;->this$0:Ling/galgaev/quran/activity/Krepost_Activity;

    invoke-static {v0}, Ling/galgaev/quran/activity/Krepost_Activity;->access$100(Ling/galgaev/quran/activity/Krepost_Activity;)I

    move-result v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    float-to-int v2, v2

    sub-int/2addr v0, v2

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v2

    div-int/2addr v2, v5

    sub-int/2addr v0, v2

    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 255
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity$1;->this$0:Ling/galgaev/quran/activity/Krepost_Activity;

    invoke-static {v0}, Ling/galgaev/quran/activity/Krepost_Activity;->access$200(Ling/galgaev/quran/activity/Krepost_Activity;)I

    move-result v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p2

    float-to-int p2, p2

    sub-int/2addr v0, p2

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p2

    div-int/2addr p2, v5

    sub-int/2addr v0, p2

    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 256
    invoke-virtual {p1, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_0

    :cond_3
    const-string v0, "ACTION_UP"

    .line 263
    invoke-static {v2, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 266
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity$1;->this$0:Ling/galgaev/quran/activity/Krepost_Activity;

    invoke-static {v0}, Ling/galgaev/quran/activity/Krepost_Activity;->access$000(Ling/galgaev/quran/activity/Krepost_Activity;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 267
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity$1;->this$0:Ling/galgaev/quran/activity/Krepost_Activity;

    invoke-static {v0}, Ling/galgaev/quran/activity/Krepost_Activity;->access$300(Ling/galgaev/quran/activity/Krepost_Activity;)Landroid/widget/Button;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Ling/galgaev/quran/activity/Krepost_Activity$1;->this$0:Ling/galgaev/quran/activity/Krepost_Activity;

    iget v7, v6, Ling/galgaev/quran/activity/Krepost_Activity;->chetkiCount:I

    sub-int/2addr v7, v4

    iput v7, v6, Ling/galgaev/quran/activity/Krepost_Activity;->chetkiCount:I

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ""

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 268
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity$1;->this$0:Ling/galgaev/quran/activity/Krepost_Activity;

    iget v0, v0, Ling/galgaev/quran/activity/Krepost_Activity;->chetkiCount:I

    if-nez v0, :cond_4

    .line 269
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity$1;->this$0:Ling/galgaev/quran/activity/Krepost_Activity;

    iget-object v0, v0, Ling/galgaev/quran/activity/Krepost_Activity;->vibrator:Landroid/os/Vibrator;

    const-wide/16 v6, 0x12c

    invoke-virtual {v0, v6, v7}, Landroid/os/Vibrator;->vibrate(J)V

    .line 270
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity$1;->this$0:Ling/galgaev/quran/activity/Krepost_Activity;

    invoke-static {v0}, Ling/galgaev/quran/activity/Krepost_Activity;->access$400(Ling/galgaev/quran/activity/Krepost_Activity;)Landroidx/viewpager/widget/ViewPager;

    move-result-object v0

    iget-object v2, p0, Ling/galgaev/quran/activity/Krepost_Activity$1;->this$0:Ling/galgaev/quran/activity/Krepost_Activity;

    iget v2, v2, Ling/galgaev/quran/activity/Krepost_Activity;->curentPagePos:I

    add-int/2addr v2, v4

    invoke-virtual {v0, v2}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    .line 275
    :cond_4
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity$1;->this$0:Ling/galgaev/quran/activity/Krepost_Activity;

    invoke-static {v0}, Ling/galgaev/quran/activity/Krepost_Activity;->access$000(Ling/galgaev/quran/activity/Krepost_Activity;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 276
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity$1;->this$0:Ling/galgaev/quran/activity/Krepost_Activity;

    invoke-static {v0}, Ling/galgaev/quran/activity/Krepost_Activity;->access$100(Ling/galgaev/quran/activity/Krepost_Activity;)I

    move-result v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    float-to-int v2, v2

    sub-int/2addr v0, v2

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v2

    div-int/2addr v2, v5

    sub-int/2addr v0, v2

    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 277
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity$1;->this$0:Ling/galgaev/quran/activity/Krepost_Activity;

    invoke-static {v0}, Ling/galgaev/quran/activity/Krepost_Activity;->access$200(Ling/galgaev/quran/activity/Krepost_Activity;)I

    move-result v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p2

    float-to-int p2, p2

    sub-int/2addr v0, p2

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p2

    div-int/2addr p2, v5

    sub-int/2addr v0, p2

    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 278
    invoke-virtual {p1, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 279
    iget-object p1, p0, Ling/galgaev/quran/activity/Krepost_Activity$1;->this$0:Ling/galgaev/quran/activity/Krepost_Activity;

    invoke-static {p1, v3}, Ling/galgaev/quran/activity/Krepost_Activity;->access$002(Ling/galgaev/quran/activity/Krepost_Activity;Z)Z

    .line 283
    :cond_5
    iget-object p1, p0, Ling/galgaev/quran/activity/Krepost_Activity$1;->this$0:Ling/galgaev/quran/activity/Krepost_Activity;

    iput v3, p1, Ling/galgaev/quran/activity/Krepost_Activity;->isMovingDetectCount:I

    goto :goto_0

    :cond_6
    const-string p2, "ACTION_DOWN"

    .line 288
    invoke-static {v2, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 290
    iget-object p2, p0, Ling/galgaev/quran/activity/Krepost_Activity$1;->this$0:Ling/galgaev/quran/activity/Krepost_Activity;

    invoke-static {p2}, Ling/galgaev/quran/activity/Krepost_Activity;->access$000(Ling/galgaev/quran/activity/Krepost_Activity;)Z

    move-result p2

    if-eqz p2, :cond_7

    .line 291
    invoke-virtual {p1, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_7
    :goto_0
    return v4
.end method
