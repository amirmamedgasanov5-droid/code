.class final Ling/galgaev/quran/adapters/QuranNaizustListAdapter$1;
.super Ljava/lang/Object;
.source "QuranNaizustListAdapter.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/QuranNaizustListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 341
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 6

    .line 345
    check-cast p1, Lcom/mta/tehreer/widget/TLabel;

    invoke-virtual {p1}, Lcom/mta/tehreer/widget/TLabel;->getSpanned()Landroid/text/Spanned;

    move-result-object v0

    if-nez v0, :cond_0

    .line 347
    invoke-virtual {p1}, Lcom/mta/tehreer/widget/TLabel;->getText()Ljava/lang/String;

    move-result-object v0

    .line 349
    :cond_0
    invoke-static {}, Landroid/text/Spannable$Factory;->getInstance()Landroid/text/Spannable$Factory;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/text/Spannable$Factory;->newSpannable(Ljava/lang/CharSequence;)Landroid/text/Spannable;

    move-result-object v0

    .line 351
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v1, v3, :cond_1

    if-nez v1, :cond_3

    .line 354
    :cond_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    float-to-int v4, v4

    .line 355
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    float-to-int p2, p2

    .line 357
    invoke-virtual {p1}, Lcom/mta/tehreer/widget/TLabel;->getScrollX()I

    move-result v5

    add-int/2addr v4, v5

    .line 358
    invoke-virtual {p1}, Lcom/mta/tehreer/widget/TLabel;->getScrollY()I

    move-result v5

    add-int/2addr p2, v5

    int-to-float v4, v4

    int-to-float p2, p2

    .line 360
    invoke-virtual {p1, v4, p2}, Lcom/mta/tehreer/widget/TLabel;->hitTestPosition(FF)I

    move-result p2

    .line 361
    const-class v4, Landroid/text/style/ClickableSpan;

    invoke-interface {v0, p2, p2, v4}, Landroid/text/Spannable;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Landroid/text/style/ClickableSpan;

    .line 363
    array-length v0, p2

    if-eqz v0, :cond_3

    if-ne v1, v3, :cond_2

    .line 365
    aget-object p2, p2, v2

    invoke-virtual {p2, p1}, Landroid/text/style/ClickableSpan;->onClick(Landroid/view/View;)V

    :cond_2
    const/4 v2, 0x1

    :cond_3
    return v2
.end method
