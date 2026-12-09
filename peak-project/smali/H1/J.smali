.class public final LH1/J;
.super Lh1/a;
.source "SourceFile"


# instance fields
.field public Q:LK4/a;

.field public R:LH1/N;

.field public S:Ljava/lang/String;

.field public final T:Landroid/view/View;

.field public final U:LH1/L;

.field public final V:Landroid/view/WindowManager;

.field public final W:Landroid/view/WindowManager$LayoutParams;

.field public a0:LH1/M;

.field public b0:LD1/m;

.field public final c0:Lv0/g0;

.field public final d0:Lv0/g0;

.field public e0:LD1/k;

.field public final f0:Lv0/E;

.field public final g0:Landroid/graphics/Rect;

.field public final h0:LF0/z;

.field public i0:LH1/w;

.field public final j0:Lv0/g0;

.field public k0:Z

.field public final l0:[I


# direct methods
.method public constructor <init>(LK4/a;LH1/N;Ljava/lang/String;Landroid/view/View;LD1/c;LH1/M;Ljava/util/UUID;)V
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_0

    new-instance v0, LH1/K;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    goto :goto_0

    :cond_0
    new-instance v0, LH1/L;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    :goto_0
    invoke-virtual {p4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {p0, v1}, Lh1/a;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, LH1/J;->Q:LK4/a;

    iput-object p2, p0, LH1/J;->R:LH1/N;

    iput-object p3, p0, LH1/J;->S:Ljava/lang/String;

    iput-object p4, p0, LH1/J;->T:Landroid/view/View;

    iput-object v0, p0, LH1/J;->U:LH1/L;

    invoke-virtual {p4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string p2, "window"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    const-string p2, "null cannot be cast to non-null type android.view.WindowManager"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/view/WindowManager;

    iput-object p1, p0, LH1/J;->V:Landroid/view/WindowManager;

    new-instance p1, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {p1}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    const p2, 0x800033

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    iget-object p2, p0, LH1/J;->R:LH1/N;

    invoke-static {p4}, LH1/t;->b(Landroid/view/View;)Z

    move-result p3

    iget-boolean v0, p2, LH1/N;->b:Z

    iget p2, p2, LH1/N;->a:I

    if-eqz v0, :cond_1

    if-eqz p3, :cond_1

    or-int/lit16 p2, p2, 0x2000

    goto :goto_1

    :cond_1
    if-eqz v0, :cond_2

    if-nez p3, :cond_2

    and-int/lit16 p2, p2, -0x2001

    :cond_2
    :goto_1
    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/16 p2, 0x3ea

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->type:I

    invoke-virtual {p4}, Landroid/view/View;->getApplicationWindowToken()Landroid/os/IBinder;

    move-result-object p2

    iput-object p2, p1, Landroid/view/WindowManager$LayoutParams;->token:Landroid/os/IBinder;

    const/4 p2, -0x2

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    const/4 p2, -0x3

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->format:I

    invoke-virtual {p4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f0e003c

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    iput-object p1, p0, LH1/J;->W:Landroid/view/WindowManager$LayoutParams;

    iput-object p6, p0, LH1/J;->a0:LH1/M;

    sget-object p1, LD1/m;->I:LD1/m;

    iput-object p1, p0, LH1/J;->b0:LD1/m;

    const/4 p1, 0x0

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p2

    iput-object p2, p0, LH1/J;->c0:Lv0/g0;

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p1

    iput-object p1, p0, LH1/J;->d0:Lv0/g0;

    new-instance p1, LH1/G;

    const/4 p2, 0x0

    invoke-direct {p1, p2, p0}, LH1/G;-><init>(ILjava/lang/Object;)V

    invoke-static {p1}, Lv0/b;->m(LK4/a;)Lv0/E;

    move-result-object p1

    iput-object p1, p0, LH1/J;->f0:Lv0/E;

    const/16 p1, 0x8

    int-to-float p1, p1

    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    iput-object p2, p0, LH1/J;->g0:Landroid/graphics/Rect;

    new-instance p2, LF0/z;

    new-instance p3, LH1/o;

    const/4 p6, 0x2

    invoke-direct {p3, p0, p6}, LH1/o;-><init>(LH1/J;I)V

    invoke-direct {p2, p3}, LF0/z;-><init>(LK4/c;)V

    iput-object p2, p0, LH1/J;->h0:LF0/z;

    const p2, 0x1020002

    invoke-virtual {p0, p2}, Landroid/view/View;->setId(I)V

    invoke-static {p4}, Landroidx/lifecycle/Q;->e(Landroid/view/View;)Landroidx/lifecycle/u;

    move-result-object p2

    invoke-static {p0, p2}, Landroidx/lifecycle/Q;->h(Landroid/view/View;Landroidx/lifecycle/u;)V

    invoke-static {p4}, Landroidx/lifecycle/Q;->f(Landroid/view/View;)Landroidx/lifecycle/d0;

    move-result-object p2

    const p3, 0x7f0900cb

    invoke-virtual {p0, p3, p2}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    invoke-static {p4}, LO3/k;->a(Landroid/view/View;)LA2/f;

    move-result-object p2

    const p3, 0x7f0900ca

    invoke-virtual {p0, p3, p2}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Popup:"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const p3, 0x7f09004d

    invoke-virtual {p0, p3, p2}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    const/4 p2, 0x0

    invoke-virtual {p0, p2}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    invoke-interface {p5, p1}, LD1/c;->o0(F)F

    move-result p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setElevation(F)V

    new-instance p1, LH1/E;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, LH1/E;-><init>(I)V

    invoke-virtual {p0, p1}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    sget-object p1, LH1/A;->a:LD0/g;

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p1

    iput-object p1, p0, LH1/J;->j0:Lv0/g0;

    const/4 p1, 0x2

    new-array p1, p1, [I

    iput-object p1, p0, LH1/J;->l0:[I

    return-void
.end method

.method private final getContent()LK4/e;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "LK4/e;"
        }
    .end annotation

    iget-object v0, p0, LH1/J;->j0:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LK4/e;

    return-object v0
.end method

.method public static synthetic getParams$ui_release$annotations()V
    .locals 0

    return-void
.end method

.method private final getParentLayoutCoordinates()Le1/v;
    .locals 1

    iget-object v0, p0, LH1/J;->d0:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Le1/v;

    return-object v0
.end method

.method private final getVisibleDisplayBounds()LD1/k;
    .locals 5

    iget-object v0, p0, LH1/J;->U:LH1/L;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, LH1/J;->T:Landroid/view/View;

    iget-object v1, p0, LH1/J;->g0:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    new-instance v0, LD1/k;

    iget v2, v1, Landroid/graphics/Rect;->left:I

    iget v3, v1, Landroid/graphics/Rect;->top:I

    iget v4, v1, Landroid/graphics/Rect;->right:I

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    invoke-direct {v0, v2, v3, v4, v1}, LD1/k;-><init>(IIII)V

    return-object v0
.end method

.method public static final synthetic h(LH1/J;)Le1/v;
    .locals 0

    invoke-direct {p0}, LH1/J;->getParentLayoutCoordinates()Le1/v;

    move-result-object p0

    return-object p0
.end method

.method private final setContent(LK4/e;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "LK4/e;",
            ")V"
        }
    .end annotation

    iget-object v0, p0, LH1/J;->j0:Lv0/g0;

    invoke-virtual {v0, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method private final setParentLayoutCoordinates(Le1/v;)V
    .locals 1

    iget-object v0, p0, LH1/J;->d0:Lv0/g0;

    invoke-virtual {v0, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public final a(ILv0/r;)V
    .locals 5

    const v0, -0x331e2520

    invoke-virtual {p2, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p1, 0x6

    const/4 v1, 0x2

    if-nez v0, :cond_1

    invoke-virtual {p2, p0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    or-int/2addr v0, p1

    goto :goto_1

    :cond_1
    move v0, p1

    :goto_1
    and-int/lit8 v2, v0, 0x3

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq v2, v1, :cond_2

    move v1, v4

    goto :goto_2

    :cond_2
    move v1, v3

    :goto_2
    and-int/2addr v0, v4

    invoke-virtual {p2, v0, v1}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-direct {p0}, LH1/J;->getContent()LK4/e;

    move-result-object v0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, p2, v1}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :cond_3
    invoke-virtual {p2}, Lv0/r;->U()V

    :goto_3
    invoke-virtual {p2}, Lv0/r;->t()Lv0/p0;

    move-result-object p2

    if-eqz p2, :cond_4

    new-instance v0, LH1/B;

    const/4 v1, 0x1

    invoke-direct {v0, p1, v1, p0}, LH1/B;-><init>(IILjava/lang/Object;)V

    iput-object v0, p2, Lv0/p0;->d:LK4/e;

    :cond_4
    return-void
.end method

.method public final d(ZIIII)V
    .locals 0

    invoke-super/range {p0 .. p5}, Lh1/a;->d(ZIIII)V

    iget-object p1, p0, LH1/J;->R:LH1/N;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object p2, p0, LH1/J;->W:Landroid/view/WindowManager$LayoutParams;

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result p3

    iput p3, p2, Landroid/view/WindowManager$LayoutParams;->width:I

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    iput p1, p2, Landroid/view/WindowManager$LayoutParams;->height:I

    iget-object p1, p0, LH1/J;->U:LH1/L;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, p0, LH1/J;->V:Landroid/view/WindowManager;

    invoke-interface {p1, p0, p2}, Landroid/view/ViewManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public final dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 3

    iget-object v0, p0, LH1/J;->R:LH1/N;

    iget-boolean v0, v0, LH1/N;->c:Z

    if-nez v0, :cond_0

    invoke-super {p0, p1}, Landroid/view/View;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1

    :cond_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_1

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v1, 0x6f

    if-ne v0, v1, :cond_5

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getKeyDispatcherState()Landroid/view/KeyEvent$DispatcherState;

    move-result-object v0

    if-nez v0, :cond_2

    invoke-super {p0, p1}, Landroid/view/View;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1

    :cond_2
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_3

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {v0, p1, p0}, Landroid/view/KeyEvent$DispatcherState;->startTracking(Landroid/view/KeyEvent;Ljava/lang/Object;)V

    return v2

    :cond_3
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    if-ne v1, v2, :cond_5

    invoke-virtual {v0, p1}, Landroid/view/KeyEvent$DispatcherState;->isTracking(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {p1}, Landroid/view/KeyEvent;->isCanceled()Z

    move-result v0

    if-nez v0, :cond_5

    iget-object p1, p0, LH1/J;->Q:LK4/a;

    if-eqz p1, :cond_4

    invoke-interface {p1}, LK4/a;->invoke()Ljava/lang/Object;

    :cond_4
    return v2

    :cond_5
    invoke-super {p0, p1}, Landroid/view/View;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public final f(II)V
    .locals 2

    iget-object p1, p0, LH1/J;->R:LH1/N;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {p0}, LH1/J;->getVisibleDisplayBounds()LD1/k;

    move-result-object p1

    iget p2, p1, LD1/k;->c:I

    iget v0, p1, LD1/k;->a:I

    sub-int/2addr p2, v0

    const/high16 v0, -0x80000000

    invoke-static {p2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    iget v1, p1, LD1/k;->d:I

    iget p1, p1, LD1/k;->b:I

    sub-int/2addr v1, p1

    invoke-static {v1, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    invoke-super {p0, p2, p1}, Lh1/a;->f(II)V

    return-void
.end method

.method public final getCanCalculatePosition()Z
    .locals 1

    iget-object v0, p0, LH1/J;->f0:Lv0/E;

    invoke-virtual {v0}, Lv0/E;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public final getParams$ui_release()Landroid/view/WindowManager$LayoutParams;
    .locals 1

    iget-object v0, p0, LH1/J;->W:Landroid/view/WindowManager$LayoutParams;

    return-object v0
.end method

.method public final getParentLayoutDirection()LD1/m;
    .locals 1

    iget-object v0, p0, LH1/J;->b0:LD1/m;

    return-object v0
.end method

.method public final getPopupContentSize-bOM6tXw()LD1/l;
    .locals 1

    iget-object v0, p0, LH1/J;->c0:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LD1/l;

    return-object v0
.end method

.method public final getPositionProvider()LH1/M;
    .locals 1

    iget-object v0, p0, LH1/J;->a0:LH1/M;

    return-object v0
.end method

.method public getShouldCreateCompositionOnAttachedToWindow()Z
    .locals 1

    iget-boolean v0, p0, LH1/J;->k0:Z

    return v0
.end method

.method public getSubCompositionView()Lh1/a;
    .locals 0

    return-object p0
.end method

.method public final getTestTag()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, LH1/J;->S:Ljava/lang/String;

    return-object v0
.end method

.method public bridge synthetic getViewRoot()Landroid/view/View;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public final i(Lv0/u;LK4/e;)V
    .locals 0

    invoke-virtual {p0, p1}, Lh1/a;->setParentCompositionContext(Lv0/u;)V

    invoke-direct {p0, p2}, LH1/J;->setContent(LK4/e;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, LH1/J;->k0:Z

    return-void
.end method

.method public final j(LK4/a;LH1/N;Ljava/lang/String;LD1/m;)V
    .locals 1

    iput-object p1, p0, LH1/J;->Q:LK4/a;

    iput-object p3, p0, LH1/J;->S:Ljava/lang/String;

    iget-object p1, p0, LH1/J;->R:LH1/N;

    invoke-static {p1, p2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, p0, LH1/J;->W:Landroid/view/WindowManager$LayoutParams;

    iput-object p2, p0, LH1/J;->R:LH1/N;

    iget-object p3, p0, LH1/J;->T:Landroid/view/View;

    invoke-static {p3}, LH1/t;->b(Landroid/view/View;)Z

    move-result p3

    iget-boolean v0, p2, LH1/N;->b:Z

    iget p2, p2, LH1/N;->a:I

    if-eqz v0, :cond_1

    if-eqz p3, :cond_1

    or-int/lit16 p2, p2, 0x2000

    goto :goto_0

    :cond_1
    if-eqz v0, :cond_2

    if-nez p3, :cond_2

    and-int/lit16 p2, p2, -0x2001

    :cond_2
    :goto_0
    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->flags:I

    iget-object p2, p0, LH1/J;->U:LH1/L;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p2, p0, LH1/J;->V:Landroid/view/WindowManager;

    invoke-interface {p2, p0, p1}, Landroid/view/ViewManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_1
    invoke-virtual {p4}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    if-eqz p1, :cond_4

    const/4 p2, 0x1

    if-ne p1, p2, :cond_3

    goto :goto_2

    :cond_3
    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :cond_4
    const/4 p2, 0x0

    :goto_2
    invoke-super {p0, p2}, Landroid/view/View;->setLayoutDirection(I)V

    return-void
.end method

.method public final k()V
    .locals 11

    invoke-direct {p0}, LH1/J;->getParentLayoutCoordinates()Le1/v;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-interface {v0}, Le1/v;->T()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-interface {v0}, Le1/v;->e0()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    invoke-interface {v0, v3, v4}, Le1/v;->O(J)J

    move-result-wide v3

    const/16 v0, 0x20

    shr-long v5, v3, v0

    long-to-int v5, v5

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    const-wide v6, 0xffffffffL

    and-long/2addr v3, v6

    long-to-int v3, v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    int-to-long v4, v5

    shl-long/2addr v4, v0

    int-to-long v8, v3

    and-long/2addr v8, v6

    or-long v3, v4, v8

    new-instance v5, LD1/k;

    shr-long v8, v3, v0

    long-to-int v8, v8

    and-long/2addr v3, v6

    long-to-int v3, v3

    shr-long v9, v1, v0

    long-to-int v0, v9

    add-int/2addr v0, v8

    and-long/2addr v1, v6

    long-to-int v1, v1

    add-int/2addr v1, v3

    invoke-direct {v5, v8, v3, v0, v1}, LD1/k;-><init>(IIII)V

    iget-object v0, p0, LH1/J;->e0:LD1/k;

    invoke-virtual {v5, v0}, LD1/k;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    iput-object v5, p0, LH1/J;->e0:LD1/k;

    invoke-virtual {p0}, LH1/J;->m()V

    :cond_2
    :goto_1
    return-void
.end method

.method public final l(Le1/v;)V
    .locals 0

    invoke-direct {p0, p1}, LH1/J;->setParentLayoutCoordinates(Le1/v;)V

    invoke-virtual {p0}, LH1/J;->k()V

    return-void
.end method

.method public final m()V
    .locals 18

    move-object/from16 v8, p0

    iget-object v3, v8, LH1/J;->e0:LD1/k;

    if-nez v3, :cond_0

    return-void

    :cond_0
    invoke-virtual/range {p0 .. p0}, LH1/J;->getPopupContentSize-bOM6tXw()LD1/l;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-direct/range {p0 .. p0}, LH1/J;->getVisibleDisplayBounds()LD1/k;

    move-result-object v1

    iget v2, v1, LD1/k;->c:I

    iget v4, v1, LD1/k;->a:I

    sub-int/2addr v2, v4

    iget v4, v1, LD1/k;->d:I

    iget v1, v1, LD1/k;->b:I

    sub-int/2addr v4, v1

    int-to-long v1, v2

    const/16 v9, 0x20

    shl-long/2addr v1, v9

    int-to-long v4, v4

    const-wide v10, 0xffffffffL

    and-long/2addr v4, v10

    or-long v12, v1, v4

    new-instance v14, Lkotlin/jvm/internal/t;

    invoke-direct {v14}, Ljava/lang/Object;-><init>()V

    const-wide/16 v1, 0x0

    iput-wide v1, v14, Lkotlin/jvm/internal/t;->I:J

    sget-object v15, LH1/f;->O:LH1/f;

    new-instance v6, LH1/I;

    iget-wide v4, v0, LD1/l;->a:J

    move-object v0, v6

    move-object v1, v14

    move-object/from16 v2, p0

    move-wide/from16 v16, v4

    move-wide v4, v12

    move-object v10, v6

    move-wide/from16 v6, v16

    invoke-direct/range {v0 .. v7}, LH1/I;-><init>(Lkotlin/jvm/internal/t;LH1/J;LD1/k;JJ)V

    iget-object v0, v8, LH1/J;->h0:LF0/z;

    invoke-virtual {v0, v8, v15, v10}, LF0/z;->d(Ljava/lang/Object;LK4/c;LK4/a;)V

    iget-object v0, v8, LH1/J;->W:Landroid/view/WindowManager$LayoutParams;

    iget-wide v1, v14, Lkotlin/jvm/internal/t;->I:J

    shr-long v3, v1, v9

    long-to-int v3, v3

    iput v3, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    long-to-int v1, v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    iget-object v1, v8, LH1/J;->R:LH1/N;

    iget-boolean v1, v1, LH1/N;->e:Z

    iget-object v2, v8, LH1/J;->U:LH1/L;

    if-eqz v1, :cond_1

    shr-long v3, v12, v9

    long-to-int v1, v3

    const-wide v3, 0xffffffffL

    and-long/2addr v3, v12

    long-to-int v3, v3

    invoke-virtual {v2, v8, v1, v3}, LH1/L;->a(LH1/J;II)V

    :cond_1
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v8, LH1/J;->V:Landroid/view/WindowManager;

    invoke-interface {v1, v8, v0}, Landroid/view/ViewManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_2
    return-void
.end method

.method public final onAttachedToWindow()V
    .locals 3

    invoke-super {p0}, Lh1/a;->onAttachedToWindow()V

    iget-object v0, p0, LH1/J;->h0:LF0/z;

    invoke-virtual {v0}, LF0/z;->e()V

    iget-object v0, p0, LH1/J;->R:LH1/N;

    iget-boolean v0, v0, LH1/N;->c:Z

    if-eqz v0, :cond_2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-ge v0, v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, LH1/J;->i0:LH1/w;

    if-nez v0, :cond_1

    iget-object v0, p0, LH1/J;->Q:LK4/a;

    new-instance v1, LH1/w;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v0}, LH1/w;-><init>(ILjava/lang/Object;)V

    iput-object v1, p0, LH1/J;->i0:LH1/w;

    :cond_1
    iget-object v0, p0, LH1/J;->i0:LH1/w;

    invoke-static {p0, v0}, LH1/x;->d(LH1/J;LH1/w;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public final onDetachedFromWindow()V
    .locals 2

    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    iget-object v0, p0, LH1/J;->h0:LF0/z;

    iget-object v1, v0, LF0/z;->h:LC/e;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, LC/e;->e()V

    :cond_0
    invoke-virtual {v0}, LF0/z;->a()V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_1

    iget-object v0, p0, LH1/J;->i0:LH1/w;

    invoke-static {p0, v0}, LH1/x;->e(LH1/J;LH1/w;)V

    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, LH1/J;->i0:LH1/w;

    return-void
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    iget-object v0, p0, LH1/J;->R:LH1/N;

    iget-boolean v0, v0, LH1/N;->d:Z

    if-nez v0, :cond_0

    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    :cond_0
    const/4 v0, 0x1

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    if-ltz v1, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v3

    int-to-float v3, v3

    cmpl-float v1, v1, v3

    if-gez v1, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    cmpg-float v1, v1, v2

    if-ltz v1, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v2

    int-to-float v2, v2

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_3

    :cond_1
    iget-object p1, p0, LH1/J;->Q:LK4/a;

    if-eqz p1, :cond_2

    invoke-interface {p1}, LK4/a;->invoke()Ljava/lang/Object;

    :cond_2
    return v0

    :cond_3
    if-eqz p1, :cond_5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    const/4 v2, 0x4

    if-ne v1, v2, :cond_5

    iget-object p1, p0, LH1/J;->Q:LK4/a;

    if-eqz p1, :cond_4

    invoke-interface {p1}, LK4/a;->invoke()Ljava/lang/Object;

    :cond_4
    return v0

    :cond_5
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public setLayoutDirection(I)V
    .locals 0

    return-void
.end method

.method public final setParentLayoutDirection(LD1/m;)V
    .locals 0

    iput-object p1, p0, LH1/J;->b0:LD1/m;

    return-void
.end method

.method public final setPopupContentSize-fhxjrPA(LD1/l;)V
    .locals 1

    iget-object v0, p0, LH1/J;->c0:Lv0/g0;

    invoke-virtual {v0, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final setPositionProvider(LH1/M;)V
    .locals 0

    iput-object p1, p0, LH1/J;->a0:LH1/M;

    return-void
.end method

.method public final setTestTag(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, LH1/J;->S:Ljava/lang/String;

    return-void
.end method
