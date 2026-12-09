.class final Ling/galgaev/quran/Q_ListMiX$1;
.super Ljava/lang/Object;
.source "Q_ListMiX.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/Q_ListMiX;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 535
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 7

    const-string v0, "myLogs"

    const-string v1, "\u041d\u0430\u0436\u0430\u0442\u0438\u0435 TL "

    .line 539
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 541
    check-cast p1, Lcom/mta/tehreer/widget/TLabel;

    invoke-virtual {p1}, Lcom/mta/tehreer/widget/TLabel;->getSpanned()Landroid/text/Spanned;

    move-result-object v1

    if-nez v1, :cond_0

    .line 543
    invoke-virtual {p1}, Lcom/mta/tehreer/widget/TLabel;->getText()Ljava/lang/String;

    move-result-object v1

    .line 545
    :cond_0
    invoke-static {}, Landroid/text/Spannable$Factory;->getInstance()Landroid/text/Spannable$Factory;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/text/Spannable$Factory;->newSpannable(Ljava/lang/CharSequence;)Landroid/text/Spannable;

    move-result-object v1

    .line 547
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq v2, v4, :cond_1

    if-nez v2, :cond_4

    .line 550
    :cond_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    float-to-int v5, v5

    .line 551
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    float-to-int p2, p2

    const-string v6, "\u041d\u0430\u0436\u0430\u0442\u0438\u0435 TL MotionEvent.ACTION_UP || action == MotionEvent.ACTION_DOWN"

    .line 553
    invoke-static {v0, v6}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 555
    invoke-virtual {p1}, Lcom/mta/tehreer/widget/TLabel;->getScrollX()I

    move-result v6

    add-int/2addr v5, v6

    .line 556
    invoke-virtual {p1}, Lcom/mta/tehreer/widget/TLabel;->getScrollY()I

    move-result v6

    add-int/2addr p2, v6

    int-to-float v5, v5

    int-to-float p2, p2

    .line 558
    invoke-virtual {p1, v5, p2}, Lcom/mta/tehreer/widget/TLabel;->hitTestPosition(FF)I

    move-result p2

    .line 559
    const-class v5, Landroid/text/style/ClickableSpan;

    invoke-interface {v1, p2, p2, v5}, Landroid/text/Spannable;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Landroid/text/style/ClickableSpan;

    .line 561
    array-length v1, p2

    if-eqz v1, :cond_3

    if-ne v2, v4, :cond_2

    .line 563
    aget-object p2, p2, v3

    invoke-virtual {p2, p1}, Landroid/text/style/ClickableSpan;->onClick(Landroid/view/View;)V

    const-string p1, "\u041d\u0430\u0436\u0430\u0442\u0438\u0435 TL  onClick Event start"

    .line 564
    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    const-string p1, "\u041d\u0430\u0436\u0430\u0442\u0438\u0435 TL  action != MotionEvent.ACTION_UP"

    .line 567
    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    const/4 v3, 0x1

    goto :goto_1

    :cond_3
    const-string p1, "\u041d\u0430\u0436\u0430\u0442\u0438\u0435 TL  link.length == 0"

    .line 570
    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_1
    return v3
.end method
