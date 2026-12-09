.class Ling/galgaev/quran/adapters/QTxtPageObjectAdapter$1;
.super Ljava/lang/Object;
.source "QTxtPageObjectAdapter.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;)V
    .locals 0

    .line 440
    iput-object p1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter$1;->this$0:Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 8

    .line 445
    check-cast p1, Lcom/mta/tehreer/widget/TLabel;

    .line 447
    invoke-virtual {p1}, Lcom/mta/tehreer/widget/TLabel;->getSpanned()Landroid/text/Spanned;

    move-result-object v0

    if-nez v0, :cond_0

    .line 449
    invoke-virtual {p1}, Lcom/mta/tehreer/widget/TLabel;->getText()Ljava/lang/String;

    move-result-object v0

    .line 451
    :cond_0
    invoke-static {}, Landroid/text/Spannable$Factory;->getInstance()Landroid/text/Spannable$Factory;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/text/Spannable$Factory;->newSpannable(Ljava/lang/CharSequence;)Landroid/text/Spannable;

    move-result-object v0

    .line 453
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v1, v3, :cond_1

    if-nez v1, :cond_3

    .line 456
    :cond_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    float-to-int v4, v4

    .line 457
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    float-to-int p2, p2

    .line 459
    invoke-virtual {p1}, Lcom/mta/tehreer/widget/TLabel;->getScrollX()I

    move-result v5

    add-int/2addr v4, v5

    .line 460
    invoke-virtual {p1}, Lcom/mta/tehreer/widget/TLabel;->getScrollY()I

    move-result v5

    add-int/2addr p2, v5

    int-to-float v5, v4

    int-to-float v6, p2

    .line 462
    invoke-virtual {p1, v5, v6}, Lcom/mta/tehreer/widget/TLabel;->hitTestPosition(FF)I

    move-result v5

    .line 463
    const-class v6, Landroid/text/style/URLSpan;

    invoke-interface {v0, v5, v5, v6}, Landroid/text/Spannable;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/text/style/URLSpan;

    .line 465
    array-length v5, v0

    if-eqz v5, :cond_3

    if-ne v1, v3, :cond_2

    const/4 v1, 0x2

    new-array v5, v1, [I

    .line 472
    invoke-virtual {p1, v5}, Lcom/mta/tehreer/widget/TLabel;->getLocationOnScreen([I)V

    .line 473
    aget p1, v5, v2

    .line 474
    aget v5, v5, v3

    .line 476
    iget-object v6, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter$1;->this$0:Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;

    invoke-static {v6}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->access$000(Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;)Landroid/content/Context;

    move-result-object v7

    check-cast v7, Landroid/app/Activity;

    new-array v1, v1, [I

    add-int/2addr v4, p1

    aput v4, v1, v2

    add-int/2addr p2, v5

    aput p2, v1, v3

    aget-object p1, v0, v2

    invoke-virtual {p1}, Landroid/text/style/URLSpan;->getURL()Ljava/lang/String;

    move-result-object p1

    invoke-static {v6, v7, v1, p1}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->access$100(Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;Landroid/app/Activity;[ILjava/lang/String;)V

    :cond_2
    const/4 v2, 0x1

    :cond_3
    return v2
.end method
