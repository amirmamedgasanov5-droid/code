.class public final LH1/F;
.super Lb/o;
.source "SourceFile"


# instance fields
.field public L:LK4/a;

.field public M:LH1/D;

.field public final N:Landroid/view/View;

.field public final O:LH1/C;

.field public P:Z


# direct methods
.method public constructor <init>(LK4/a;LH1/D;Landroid/view/View;LD1/m;LD1/c;Ljava/util/UUID;)V
    .locals 5

    new-instance v0, Landroid/view/ContextThemeWrapper;

    invoke-virtual {p3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-boolean v2, p2, LH1/D;->e:Z

    if-eqz v2, :cond_0

    const v2, 0x7f0f00a8

    goto :goto_0

    :cond_0
    const v2, 0x7f0f00ab

    :goto_0
    invoke-direct {v0, v1, v2}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lb/o;-><init>(Landroid/content/Context;I)V

    iput-object p1, p0, LH1/F;->L:LK4/a;

    iput-object p2, p0, LH1/F;->M:LH1/D;

    iput-object p3, p0, LH1/F;->N:Landroid/view/View;

    const/16 p1, 0x8

    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    if-eqz p2, :cond_6

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Landroid/view/Window;->requestFeature(I)Z

    const v2, 0x106000d

    invoke-virtual {p2, v2}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    iget-object v2, p0, LH1/F;->M:LH1/D;

    iget-boolean v2, v2, LH1/D;->e:Z

    invoke-static {p2, v2}, LO3/Z3;->a(Landroid/view/Window;Z)V

    const/16 v2, 0x11

    invoke-virtual {p2, v2}, Landroid/view/Window;->setGravity(I)V

    iget-object v2, p0, LH1/F;->M:LH1/D;

    iget-boolean v2, v2, LH1/D;->e:Z

    if-nez v2, :cond_3

    const v2, 0x10100

    invoke-virtual {p2, v2}, Landroid/view/Window;->addFlags(I)V

    invoke-virtual {p2}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1c

    if-lt v3, v4, :cond_1

    sget-object v4, LH1/u;->a:LH1/u;

    invoke-virtual {v4, v2}, LH1/u;->a(Landroid/view/WindowManager$LayoutParams;)V

    :cond_1
    const/16 v4, 0x1e

    if-lt v3, v4, :cond_2

    sget-object v3, LH1/v;->a:LH1/v;

    invoke-virtual {v3, v2, v1}, LH1/v;->a(Landroid/view/WindowManager$LayoutParams;I)V

    invoke-virtual {v3, v2, v1}, LH1/v;->b(Landroid/view/WindowManager$LayoutParams;I)V

    :cond_2
    invoke-virtual {p2, v2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    :cond_3
    new-instance v2, LH1/C;

    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3, p2}, LH1/C;-><init>(Landroid/content/Context;Landroid/view/Window;)V

    iget-object v3, p0, LH1/F;->M:LH1/D;

    iget-object v3, v3, LH1/D;->f:Ljava/lang/String;

    invoke-virtual {p0, v3}, Landroid/app/Dialog;->setTitle(Ljava/lang/CharSequence;)V

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Dialog:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p6

    const v3, 0x7f09004d

    invoke-virtual {v2, v3, p6}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    invoke-interface {p5, p1}, LD1/c;->o0(F)F

    move-result p1

    invoke-virtual {v2, p1}, Landroid/view/View;->setElevation(F)V

    new-instance p1, LH1/E;

    const/4 p5, 0x0

    invoke-direct {p1, p5}, LH1/E;-><init>(I)V

    invoke-virtual {v2, p1}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    iput-object v2, p0, LH1/F;->O:LH1/C;

    invoke-virtual {p2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    instance-of p2, p1, Landroid/view/ViewGroup;

    if-eqz p2, :cond_4

    check-cast p1, Landroid/view/ViewGroup;

    goto :goto_1

    :cond_4
    const/4 p1, 0x0

    :goto_1
    if-eqz p1, :cond_5

    invoke-static {p1}, LH1/F;->f(Landroid/view/ViewGroup;)V

    :cond_5
    invoke-virtual {p0, v2}, Lb/o;->setContentView(Landroid/view/View;)V

    invoke-static {p3}, Landroidx/lifecycle/Q;->e(Landroid/view/View;)Landroidx/lifecycle/u;

    move-result-object p1

    invoke-static {v2, p1}, Landroidx/lifecycle/Q;->h(Landroid/view/View;Landroidx/lifecycle/u;)V

    invoke-static {p3}, Landroidx/lifecycle/Q;->f(Landroid/view/View;)Landroidx/lifecycle/d0;

    move-result-object p1

    const p2, 0x7f0900cb

    invoke-virtual {v2, p2, p1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    invoke-static {p3}, LO3/k;->a(Landroid/view/View;)LA2/f;

    move-result-object p1

    const p2, 0x7f0900ca

    invoke-virtual {v2, p2, p1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    iget-object p1, p0, LH1/F;->L:LK4/a;

    iget-object p2, p0, LH1/F;->M:LH1/D;

    invoke-virtual {p0, p1, p2, p4}, LH1/F;->g(LK4/a;LH1/D;LD1/m;)V

    iget-object p1, p0, Lb/o;->K:Lb/D;

    new-instance p2, LH1/c;

    const/4 p3, 0x1

    invoke-direct {p2, p0, p3}, LH1/c;-><init>(LH1/F;I)V

    const-string p3, "<this>"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p3, Lb/E;

    invoke-direct {p3, v0, p2}, Lb/E;-><init>(ZLH1/c;)V

    invoke-virtual {p1, p0, p3}, Lb/D;->a(Landroidx/lifecycle/u;Lb/v;)V

    return-void

    :cond_6
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Dialog has no window"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static final f(Landroid/view/ViewGroup;)V
    .locals 4

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    instance-of v1, p0, LH1/C;

    if-eqz v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    :goto_0
    if-ge v0, v1, :cond_3

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_1

    check-cast v2, Landroid/view/ViewGroup;

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    if-eqz v2, :cond_2

    invoke-static {v2}, LH1/F;->f(Landroid/view/ViewGroup;)V

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method


# virtual methods
.method public final cancel()V
    .locals 0

    return-void
.end method

.method public final g(LK4/a;LH1/D;LD1/m;)V
    .locals 6

    iput-object p1, p0, LH1/F;->L:LK4/a;

    iput-object p2, p0, LH1/F;->M:LH1/D;

    iget-object p1, p2, LH1/D;->c:LH1/O;

    iget-object v0, p0, LH1/F;->N:Landroid/view/View;

    invoke-static {v0}, LH1/t;->b(Landroid/view/View;)Z

    move-result v0

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p1, :cond_2

    if-eq p1, v1, :cond_1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :cond_1
    move v0, v1

    :cond_2
    :goto_0
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    const/16 v3, 0x2000

    if-eqz v0, :cond_3

    move v0, v3

    goto :goto_1

    :cond_3
    const/16 v0, -0x2001

    :goto_1
    invoke-virtual {p1, v0, v3}, Landroid/view/Window;->setFlags(II)V

    invoke-virtual {p3}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    if-eqz p1, :cond_5

    if-ne p1, v1, :cond_4

    move p1, v1

    goto :goto_2

    :cond_4
    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :cond_5
    move p1, v2

    :goto_2
    iget-object p3, p0, LH1/F;->O:LH1/C;

    invoke-virtual {p3, p1}, Landroid/view/View;->setLayoutDirection(I)V

    iget-boolean p1, p3, LH1/C;->U:Z

    iget-boolean v0, p2, LH1/D;->e:Z

    iget-boolean v3, p2, LH1/D;->d:Z

    if-eqz p1, :cond_7

    iget-boolean p1, p3, LH1/C;->S:Z

    if-ne v3, p1, :cond_7

    iget-boolean p1, p3, LH1/C;->T:Z

    if-eq v0, p1, :cond_6

    goto :goto_3

    :cond_6
    move p1, v2

    goto :goto_4

    :cond_7
    :goto_3
    move p1, v1

    :goto_4
    iput-boolean v3, p3, LH1/C;->S:Z

    iput-boolean v0, p3, LH1/C;->T:Z

    if-eqz p1, :cond_a

    iget-object p1, p3, LH1/C;->Q:Landroid/view/Window;

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v4

    const/4 v5, -0x2

    if-eqz v3, :cond_8

    move v3, v5

    goto :goto_5

    :cond_8
    const/4 v3, -0x1

    :goto_5
    iget v4, v4, Landroid/view/WindowManager$LayoutParams;->width:I

    if-ne v3, v4, :cond_9

    iget-boolean v4, p3, LH1/C;->U:Z

    if-nez v4, :cond_a

    :cond_9
    invoke-virtual {p1, v3, v5}, Landroid/view/Window;->setLayout(II)V

    iput-boolean v1, p3, LH1/C;->U:Z

    :cond_a
    iget-boolean p1, p2, LH1/D;->b:Z

    invoke-virtual {p0, p1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-eqz p1, :cond_d

    if-eqz v0, :cond_b

    goto :goto_6

    :cond_b
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p3, 0x1f

    if-ge p2, p3, :cond_c

    const/16 v2, 0x10

    goto :goto_6

    :cond_c
    const/16 v2, 0x30

    :goto_6
    invoke-virtual {p1, v2}, Landroid/view/Window;->setSoftInputMode(I)V

    :cond_d
    return-void
.end method

.method public final onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 1

    iget-object v0, p0, LH1/F;->M:LH1/D;

    iget-boolean v0, v0, LH1/D;->a:Z

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Landroid/view/KeyEvent;->isTracking()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Landroid/view/KeyEvent;->isCanceled()Z

    move-result v0

    if-nez v0, :cond_0

    const/16 v0, 0x6f

    if-ne p1, v0, :cond_0

    iget-object p1, p0, LH1/F;->L:LK4/a;

    invoke-interface {p1}, LK4/a;->invoke()Ljava/lang/Object;

    const/4 p1, 0x1

    return p1

    :cond_0
    invoke-super {p0, p1, p2}, Landroid/app/Dialog;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 9

    invoke-super {p0, p1}, Landroid/app/Dialog;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    iget-object v1, p0, LH1/F;->M:LH1/D;

    iget-boolean v1, v1, LH1/D;->b:Z

    const/4 v2, 0x3

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v1, :cond_5

    iget-object v1, p0, LH1/F;->O:LH1/C;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    invoke-static {v5}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v6

    if-nez v6, :cond_1

    invoke-static {v5}, Ljava/lang/Float;->isNaN(F)Z

    move-result v5

    if-nez v5, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    invoke-static {v5}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v6

    if-nez v6, :cond_1

    invoke-static {v5}, Ljava/lang/Float;->isNaN(F)Z

    move-result v5

    if-nez v5, :cond_1

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    if-nez v5, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v6

    invoke-virtual {v5}, Landroid/view/View;->getLeft()I

    move-result v7

    add-int/2addr v7, v6

    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v6

    add-int/2addr v6, v7

    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v1

    invoke-virtual {v5}, Landroid/view/View;->getTop()I

    move-result v8

    add-int/2addr v8, v1

    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    move-result v1

    add-int/2addr v1, v8

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    invoke-static {v5}, LM4/a;->f(F)I

    move-result v5

    if-gt v7, v5, :cond_1

    if-gt v5, v6, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    invoke-static {v5}, LM4/a;->f(F)I

    move-result v5

    if-gt v8, v5, :cond_1

    if-gt v5, v1, :cond_1

    goto :goto_2

    :cond_1
    :goto_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-eqz p1, :cond_4

    if-eq p1, v4, :cond_3

    if-eq p1, v2, :cond_2

    goto :goto_3

    :cond_2
    iput-boolean v3, p0, LH1/F;->P:Z

    goto :goto_3

    :cond_3
    iget-boolean p1, p0, LH1/F;->P:Z

    if-eqz p1, :cond_7

    iget-object p1, p0, LH1/F;->L:LK4/a;

    invoke-interface {p1}, LK4/a;->invoke()Ljava/lang/Object;

    iput-boolean v3, p0, LH1/F;->P:Z

    :goto_1
    move v0, v4

    goto :goto_3

    :cond_4
    iput-boolean v4, p0, LH1/F;->P:Z

    goto :goto_1

    :cond_5
    :goto_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-eqz p1, :cond_6

    if-eq p1, v4, :cond_6

    if-eq p1, v2, :cond_6

    goto :goto_3

    :cond_6
    iput-boolean v3, p0, LH1/F;->P:Z

    :cond_7
    :goto_3
    return v0
.end method
