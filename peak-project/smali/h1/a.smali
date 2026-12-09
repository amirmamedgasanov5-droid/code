.class public abstract Lh1/a;
.super Landroid/view/ViewGroup;
.source "SourceFile"


# instance fields
.field public I:Ljava/lang/ref/WeakReference;

.field public J:Landroid/os/IBinder;

.field public K:Lh1/f1;

.field public L:Lv0/u;

.field public M:Lh1/M0;

.field public N:Z

.field public O:Z

.field public P:Z


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1
    invoke-direct {p0, p1, v1, v0}, Lh1/a;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 2
    invoke-direct {p0, p1, p2, p3}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 3
    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    .line 4
    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    const/4 p1, 0x1

    .line 5
    invoke-virtual {p0, p1}, Landroid/view/View;->setImportantForAccessibility(I)V

    .line 6
    new-instance p1, LO0/e;

    const/4 p2, 0x2

    invoke-direct {p1, p2, p0}, LO0/e;-><init>(ILjava/lang/Object;)V

    .line 7
    invoke-virtual {p0, p1}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 8
    new-instance p2, LD/c;

    const/16 p3, 0xc

    invoke-direct {p2, p3}, LD/c;-><init>(I)V

    .line 9
    invoke-static {p0}, LO3/C4;->a(Landroid/view/View;)Lg2/a;

    move-result-object p3

    .line 10
    iget-object p3, p3, Lg2/a;->a:Ljava/util/ArrayList;

    invoke-virtual {p3, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 11
    new-instance p3, Lh1/M0;

    invoke-direct {p3, p0, p1, p2}, Lh1/M0;-><init>(Lh1/a;LO0/e;LD/c;)V

    .line 12
    iput-object p3, p0, Lh1/a;->M:Lh1/M0;

    return-void
.end method

.method private static synthetic getDisposeViewCompositionStrategy$annotations()V
    .locals 0

    return-void
.end method

.method public static synthetic getShowLayoutBounds$annotations()V
    .locals 0

    return-void
.end method

.method private final setParentContext(Lv0/u;)V
    .locals 1

    iget-object v0, p0, Lh1/a;->L:Lv0/u;

    if-eq v0, p1, :cond_1

    iput-object p1, p0, Lh1/a;->L:Lv0/u;

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    iput-object v0, p0, Lh1/a;->I:Ljava/lang/ref/WeakReference;

    :cond_0
    iget-object p1, p0, Lh1/a;->K:Lh1/f1;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lh1/f1;->a()V

    iput-object v0, p0, Lh1/a;->K:Lh1/f1;

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lh1/a;->c()V

    :cond_1
    return-void
.end method

.method private final setPreviousAttachedWindowToken(Landroid/os/IBinder;)V
    .locals 1

    iget-object v0, p0, Lh1/a;->J:Landroid/os/IBinder;

    if-eq v0, p1, :cond_0

    iput-object p1, p0, Lh1/a;->J:Landroid/os/IBinder;

    const/4 p1, 0x0

    iput-object p1, p0, Lh1/a;->I:Ljava/lang/ref/WeakReference;

    :cond_0
    return-void
.end method


# virtual methods
.method public abstract a(ILv0/r;)V
.end method

.method public final addView(Landroid/view/View;)V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lh1/a;->b()V

    .line 2
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void
.end method

.method public final addView(Landroid/view/View;I)V
    .locals 0

    .line 3
    invoke-virtual {p0}, Lh1/a;->b()V

    .line 4
    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    return-void
.end method

.method public final addView(Landroid/view/View;II)V
    .locals 0

    .line 5
    invoke-virtual {p0}, Lh1/a;->b()V

    .line 6
    invoke-super {p0, p1, p2, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;II)V

    return-void
.end method

.method public final addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    .locals 0

    .line 9
    invoke-virtual {p0}, Lh1/a;->b()V

    .line 10
    invoke-super {p0, p1, p2, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public final addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .locals 0

    .line 7
    invoke-virtual {p0}, Lh1/a;->b()V

    .line 8
    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public final addViewInLayout(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)Z
    .locals 0

    .line 1
    invoke-virtual {p0}, Lh1/a;->b()V

    .line 2
    invoke-super {p0, p1, p2, p3}, Landroid/view/ViewGroup;->addViewInLayout(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)Z

    move-result p1

    return p1
.end method

.method public final addViewInLayout(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;Z)Z
    .locals 0

    .line 3
    invoke-virtual {p0}, Lh1/a;->b()V

    .line 4
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/ViewGroup;->addViewInLayout(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;Z)Z

    move-result p1

    return p1
.end method

.method public final b()V
    .locals 3

    iget-boolean v0, p0, Lh1/a;->O:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Cannot add views to "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "; only Compose content is supported"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final c()V
    .locals 6

    iget-object v0, p0, Lh1/a;->K:Lh1/f1;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    const/4 v1, 0x1

    :try_start_0
    iput-boolean v1, p0, Lh1/a;->O:Z

    invoke-virtual {p0}, Lh1/a;->g()Lv0/u;

    move-result-object v2

    new-instance v3, LH0/m;

    const/4 v4, 0x6

    invoke-direct {v3, v4, p0}, LH0/m;-><init>(ILjava/lang/Object;)V

    new-instance v4, LD0/g;

    const v5, -0x271bffc0

    invoke-direct {v4, v5, v3, v1}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    invoke-static {p0, v2, v4}, Lh1/g1;->a(Lh1/a;Lv0/u;LD0/g;)Lh1/f1;

    move-result-object v1

    iput-object v1, p0, Lh1/a;->K:Lh1/f1;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iput-boolean v0, p0, Lh1/a;->O:Z

    goto :goto_0

    :catchall_0
    move-exception v1

    iput-boolean v0, p0, Lh1/a;->O:Z

    throw v1

    :cond_0
    :goto_0
    return-void
.end method

.method public d(ZIIII)V
    .locals 2

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v1

    sub-int/2addr p4, p2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result p2

    sub-int/2addr p4, p2

    sub-int/2addr p5, p3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result p2

    sub-int/2addr p5, p2

    invoke-virtual {p1, v0, v1, p4, p5}, Landroid/view/View;->layout(IIII)V

    :cond_0
    return-void
.end method

.method public f(II)V
    .locals 5

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    return-void

    :cond_0
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v4

    sub-int/2addr v3, v4

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v4

    sub-int/2addr v3, v4

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result p1

    invoke-static {v2, p1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result p2

    invoke-static {v0, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    invoke-virtual {v1, p1, p2}, Landroid/view/View;->measure(II)V

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result p1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result p2

    add-int/2addr p2, p1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result p1

    add-int/2addr p1, p2

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v0

    add-int/2addr v0, p2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result p2

    add-int/2addr p2, v0

    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V

    return-void
.end method

.method public final g()Lv0/u;
    .locals 12

    const/4 v0, 0x2

    const/4 v1, 0x3

    const/4 v2, 0x0

    iget-object v3, p0, Lh1/a;->L:Lv0/u;

    if-nez v3, :cond_e

    invoke-static {p0}, Lh1/b1;->c(Landroid/view/View;)Lv0/u;

    move-result-object v3

    if-eqz v3, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    :goto_0
    if-nez v3, :cond_1

    instance-of v5, v4, Landroid/view/View;

    if-eqz v5, :cond_1

    check-cast v4, Landroid/view/View;

    invoke-static {v4}, Lh1/b1;->c(Landroid/view/View;)Lv0/u;

    move-result-object v3

    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    goto :goto_0

    :cond_1
    :goto_1
    sget-object v4, Lv0/q0;->J:Lv0/q0;

    if-eqz v3, :cond_4

    instance-of v5, v3, Lv0/v0;

    if-eqz v5, :cond_3

    move-object v5, v3

    check-cast v5, Lv0/v0;

    iget-object v5, v5, Lv0/v0;->t:LX4/P;

    invoke-virtual {v5}, LX4/P;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lv0/q0;

    invoke-virtual {v5, v4}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v5

    if-lez v5, :cond_2

    goto :goto_2

    :cond_2
    move-object v5, v2

    goto :goto_3

    :cond_3
    :goto_2
    move-object v5, v3

    :goto_3
    if-eqz v5, :cond_5

    new-instance v6, Ljava/lang/ref/WeakReference;

    invoke-direct {v6, v5}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v6, p0, Lh1/a;->I:Ljava/lang/ref/WeakReference;

    goto :goto_4

    :cond_4
    move-object v3, v2

    :cond_5
    :goto_4
    if-nez v3, :cond_e

    iget-object v3, p0, Lh1/a;->I:Ljava/lang/ref/WeakReference;

    if-eqz v3, :cond_6

    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lv0/u;

    if-eqz v3, :cond_6

    instance-of v5, v3, Lv0/v0;

    if-eqz v5, :cond_7

    move-object v5, v3

    check-cast v5, Lv0/v0;

    iget-object v5, v5, Lv0/v0;->t:LX4/P;

    invoke-virtual {v5}, LX4/P;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lv0/q0;

    invoke-virtual {v5, v4}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v5

    if-lez v5, :cond_6

    goto :goto_5

    :cond_6
    move-object v3, v2

    :cond_7
    :goto_5
    if-nez v3, :cond_e

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v3

    if-nez v3, :cond_8

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "Cannot locate windowRecomposer; View "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " is not attached to a window"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_8
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    move-object v5, p0

    :goto_6
    instance-of v6, v3, Landroid/view/View;

    if-eqz v6, :cond_a

    check-cast v3, Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getId()I

    move-result v6

    const v7, 0x1020002

    if-ne v6, v7, :cond_9

    goto :goto_7

    :cond_9
    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    move-object v11, v5

    move-object v5, v3

    move-object v3, v11

    goto :goto_6

    :cond_a
    :goto_7
    invoke-static {v5}, Lh1/b1;->c(Landroid/view/View;)Lv0/u;

    move-result-object v3

    if-nez v3, :cond_b

    sget-object v3, Lh1/U0;->a:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LL2/a;

    iget v3, v3, LL2/a;->a:I

    packed-switch v3, :pswitch_data_0

    invoke-static {v5, v2, v1}, Lh1/b1;->b(Landroid/view/View;LL2/b;I)Lv0/v0;

    move-result-object v3

    goto :goto_8

    :pswitch_0
    sget-object v3, LL2/b;->I:LL2/b;

    invoke-static {v5, v3, v0}, Lh1/b1;->b(Landroid/view/View;LL2/b;I)Lv0/v0;

    move-result-object v3

    :goto_8
    const v6, 0x7f09003f

    invoke-virtual {v5, v6, v3}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    sget-object v6, LU4/Q;->I:LU4/Q;

    invoke-virtual {v5}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object v7

    sget v8, LV4/e;->a:I

    new-instance v8, LV4/d;

    const/4 v9, 0x0

    const-string v10, "windowRecomposer cleanup"

    invoke-direct {v8, v7, v10, v9}, LV4/d;-><init>(Landroid/os/Handler;Ljava/lang/String;Z)V

    new-instance v7, Lh1/T0;

    invoke-direct {v7, v3, v5, v2}, Lh1/T0;-><init>(Lv0/v0;Landroid/view/View;LB4/d;)V

    iget-object v8, v8, LV4/d;->N:LV4/d;

    invoke-static {v6, v8, v2, v7, v0}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    move-result-object v0

    new-instance v6, LO0/e;

    invoke-direct {v6, v1, v0}, LO0/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v5, v6}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    goto :goto_9

    :cond_b
    instance-of v0, v3, Lv0/v0;

    if-eqz v0, :cond_d

    check-cast v3, Lv0/v0;

    :goto_9
    iget-object v0, v3, Lv0/v0;->t:LX4/P;

    invoke-virtual {v0}, LX4/P;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lv0/q0;

    invoke-virtual {v0, v4}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v0

    if-lez v0, :cond_c

    move-object v2, v3

    :cond_c
    if-eqz v2, :cond_e

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lh1/a;->I:Ljava/lang/ref/WeakReference;

    goto :goto_a

    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "root viewTreeParentCompositionContext is not a Recomposer"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_e
    :goto_a
    return-object v3

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final getHasComposition()Z
    .locals 1

    iget-object v0, p0, Lh1/a;->K:Lh1/f1;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getShouldCreateCompositionOnAttachedToWindow()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public final getShowLayoutBounds()Z
    .locals 1

    iget-boolean v0, p0, Lh1/a;->N:Z

    return v0
.end method

.method public final isTransitionGroup()Z
    .locals 1

    iget-boolean v0, p0, Lh1/a;->P:Z

    if-eqz v0, :cond_1

    invoke-super {p0}, Landroid/view/ViewGroup;->isTransitionGroup()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public onAttachedToWindow()V
    .locals 1

    invoke-super {p0}, Landroid/view/ViewGroup;->onAttachedToWindow()V

    invoke-virtual {p0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    invoke-direct {p0, v0}, Lh1/a;->setPreviousAttachedWindowToken(Landroid/os/IBinder;)V

    invoke-virtual {p0}, Lh1/a;->getShouldCreateCompositionOnAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lh1/a;->c()V

    :cond_0
    return-void
.end method

.method public final onLayout(ZIIII)V
    .locals 0

    invoke-virtual/range {p0 .. p5}, Lh1/a;->d(ZIIII)V

    return-void
.end method

.method public final onMeasure(II)V
    .locals 0

    invoke-virtual {p0}, Lh1/a;->c()V

    invoke-virtual {p0, p1, p2}, Lh1/a;->f(II)V

    return-void
.end method

.method public final onRtlPropertiesChanged(I)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Landroid/view/View;->setLayoutDirection(I)V

    :cond_0
    return-void
.end method

.method public final setParentCompositionContext(Lv0/u;)V
    .locals 0

    invoke-direct {p0, p1}, Lh1/a;->setParentContext(Lv0/u;)V

    return-void
.end method

.method public final setShowLayoutBounds(Z)V
    .locals 1

    iput-boolean p1, p0, Lh1/a;->N:Z

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    check-cast v0, Lg1/s0;

    check-cast v0, Lh1/v;

    invoke-virtual {v0, p1}, Lh1/v;->setShowLayoutBounds(Z)V

    :cond_0
    return-void
.end method

.method public setTransitionGroup(Z)V
    .locals 0

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->setTransitionGroup(Z)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lh1/a;->P:Z

    return-void
.end method

.method public final setViewCompositionStrategy(Lh1/N0;)V
    .locals 2

    iget-object v0, p0, Lh1/a;->M:Lh1/M0;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lh1/M0;->invoke()Ljava/lang/Object;

    :cond_0
    check-cast p1, Lh1/J;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p1, LO0/e;

    const/4 v0, 0x2

    invoke-direct {p1, v0, p0}, LO0/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p0, p1}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    new-instance v0, LD/c;

    const/16 v1, 0xc

    invoke-direct {v0, v1}, LD/c;-><init>(I)V

    invoke-static {p0}, LO3/C4;->a(Landroid/view/View;)Lg2/a;

    move-result-object v1

    iget-object v1, v1, Lg2/a;->a:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Lh1/M0;

    invoke-direct {v1, p0, p1, v0}, Lh1/M0;-><init>(Lh1/a;LO0/e;LD/c;)V

    iput-object v1, p0, Lh1/a;->M:Lh1/M0;

    return-void
.end method

.method public final shouldDelayChildPressedState()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
