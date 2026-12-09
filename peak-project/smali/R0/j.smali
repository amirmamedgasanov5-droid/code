.class public final LR0/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LR0/e;


# static fields
.field public static final D:LR0/i;


# instance fields
.field public A:F

.field public B:F

.field public C:LG0/a;

.field public final b:LS0/a;

.field public final c:LO0/t;

.field public final d:LR0/m;

.field public final e:Landroid/content/res/Resources;

.field public final f:Landroid/graphics/Rect;

.field public g:Landroid/graphics/Paint;

.field public h:I

.field public i:I

.field public j:J

.field public k:Z

.field public l:Z

.field public m:Z

.field public n:I

.field public o:LO0/n;

.field public p:I

.field public q:F

.field public r:Z

.field public s:F

.field public t:F

.field public u:F

.field public v:F

.field public w:F

.field public x:J

.field public y:J

.field public z:F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, LR0/i;

    invoke-direct {v0}, Landroid/graphics/Canvas;-><init>()V

    sput-object v0, LR0/j;->D:LR0/i;

    return-void
.end method

.method public constructor <init>(LS0/a;)V
    .locals 3

    new-instance v0, LO0/t;

    invoke-direct {v0}, LO0/t;-><init>()V

    new-instance v1, LQ0/b;

    invoke-direct {v1}, LQ0/b;-><init>()V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LR0/j;->b:LS0/a;

    iput-object v0, p0, LR0/j;->c:LO0/t;

    new-instance v2, LR0/m;

    invoke-direct {v2, p1, v0, v1}, LR0/m;-><init>(LS0/a;LO0/t;LQ0/b;)V

    iput-object v2, p0, LR0/j;->d:LR0/m;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iput-object v0, p0, LR0/j;->e:Landroid/content/res/Resources;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, LR0/j;->f:Landroid/graphics/Rect;

    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/4 p1, 0x0

    invoke-virtual {v2, p1}, Landroid/view/View;->setClipBounds(Landroid/graphics/Rect;)V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, LR0/j;->j:J

    invoke-static {}, Landroid/view/View;->generateViewId()I

    const/4 p1, 0x3

    iput p1, p0, LR0/j;->n:I

    const/4 p1, 0x0

    iput p1, p0, LR0/j;->p:I

    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, LR0/j;->q:F

    iput p1, p0, LR0/j;->s:F

    iput p1, p0, LR0/j;->t:F

    sget-wide v0, LO0/u;->b:J

    iput-wide v0, p0, LR0/j;->x:J

    iput-wide v0, p0, LR0/j;->y:J

    return-void
.end method


# virtual methods
.method public final A(IIJ)V
    .locals 5

    iget-wide v0, p0, LR0/j;->j:J

    invoke-static {v0, v1, p3, p4}, LD1/l;->a(JJ)Z

    move-result v0

    iget-object v1, p0, LR0/j;->d:LR0/m;

    if-nez v0, :cond_1

    invoke-virtual {p0}, LR0/j;->Q()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, LR0/j;->k:Z

    :cond_0
    const/16 v0, 0x20

    shr-long v2, p3, v0

    long-to-int v0, v2

    add-int v2, p1, v0

    const-wide v3, 0xffffffffL

    and-long/2addr v3, p3

    long-to-int v3, v3

    add-int v4, p2, v3

    invoke-virtual {v1, p1, p2, v2, v4}, Landroid/view/View;->layout(IIII)V

    iput-wide p3, p0, LR0/j;->j:J

    iget-boolean p3, p0, LR0/j;->r:Z

    if-eqz p3, :cond_3

    int-to-float p3, v0

    const/high16 p4, 0x40000000    # 2.0f

    div-float/2addr p3, p4

    invoke-virtual {v1, p3}, Landroid/view/View;->setPivotX(F)V

    int-to-float p3, v3

    div-float/2addr p3, p4

    invoke-virtual {v1, p3}, Landroid/view/View;->setPivotY(F)V

    goto :goto_0

    :cond_1
    iget p3, p0, LR0/j;->h:I

    if-eq p3, p1, :cond_2

    sub-int p3, p1, p3

    invoke-virtual {v1, p3}, Landroid/view/View;->offsetLeftAndRight(I)V

    :cond_2
    iget p3, p0, LR0/j;->i:I

    if-eq p3, p2, :cond_3

    sub-int p3, p2, p3

    invoke-virtual {v1, p3}, Landroid/view/View;->offsetTopAndBottom(I)V

    :cond_3
    :goto_0
    iput p1, p0, LR0/j;->h:I

    iput p2, p0, LR0/j;->i:I

    return-void
.end method

.method public final B()F
    .locals 1

    iget v0, p0, LR0/j;->A:F

    return v0
.end method

.method public final C(LD1/c;LD1/m;LR0/c;LG1/e;)V
    .locals 5

    iget-object v0, p0, LR0/j;->d:LR0/m;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    iget-object v2, p0, LR0/j;->b:LS0/a;

    if-nez v1, :cond_0

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_0
    iput-object p1, v0, LR0/m;->O:LD1/c;

    iput-object p2, v0, LR0/m;->P:LD1/m;

    iput-object p4, v0, LR0/m;->Q:Lkotlin/jvm/internal/l;

    iput-object p3, v0, LR0/m;->R:LR0/c;

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x4

    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    :try_start_0
    iget-object p1, p0, LR0/j;->c:LO0/t;

    sget-object p2, LR0/j;->D:LR0/i;

    iget-object p3, p1, LO0/t;->a:LO0/b;

    iget-object p4, p3, LO0/b;->a:Landroid/graphics/Canvas;

    iput-object p2, p3, LO0/b;->a:Landroid/graphics/Canvas;

    invoke-virtual {v0}, Landroid/view/View;->getDrawingTime()J

    move-result-wide v3

    invoke-virtual {v2, p3, v0, v3, v4}, LS0/a;->a(LO0/s;Landroid/view/View;J)V

    iget-object p1, p1, LO0/t;->a:LO0/b;

    iput-object p4, p1, LO0/b;->a:Landroid/graphics/Canvas;
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void
.end method

.method public final D()J
    .locals 2

    iget-wide v0, p0, LR0/j;->y:J

    return-wide v0
.end method

.method public final E()F
    .locals 1

    iget v0, p0, LR0/j;->w:F

    return v0
.end method

.method public final G(Landroid/graphics/Outline;J)V
    .locals 2

    iget-object p2, p0, LR0/j;->d:LR0/m;

    iput-object p1, p2, LR0/m;->M:Landroid/graphics/Outline;

    invoke-virtual {p2}, Landroid/view/View;->invalidateOutline()V

    invoke-virtual {p0}, LR0/j;->Q()Z

    move-result p3

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p3, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual {p2, v1}, Landroid/view/View;->setClipToOutline(Z)V

    iget-boolean p2, p0, LR0/j;->m:Z

    if-eqz p2, :cond_0

    iput-boolean v0, p0, LR0/j;->m:Z

    iput-boolean v1, p0, LR0/j;->k:Z

    :cond_0
    if-eqz p1, :cond_1

    move v0, v1

    :cond_1
    iput-boolean v0, p0, LR0/j;->l:Z

    return-void
.end method

.method public final H()F
    .locals 2

    iget-object v0, p0, LR0/j;->d:LR0/m;

    invoke-virtual {v0}, Landroid/view/View;->getCameraDistance()F

    move-result v0

    iget-object v1, p0, LR0/j;->e:Landroid/content/res/Resources;

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->densityDpi:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    return v0
.end method

.method public final I()F
    .locals 1

    iget v0, p0, LR0/j;->B:F

    return v0
.end method

.method public final J(J)V
    .locals 7

    const-wide v0, 0x7fffffff7fffffffL

    and-long/2addr v0, p1

    const-wide v2, 0x7fc000007fc00000L    # 2.247117487993712E307

    cmp-long v0, v0, v2

    const-wide v1, 0xffffffffL

    const/16 v3, 0x20

    iget-object v4, p0, LR0/j;->d:LR0/m;

    if-nez v0, :cond_1

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x1c

    if-lt p1, p2, :cond_0

    invoke-static {v4}, LI0/h;->q(Landroid/view/View;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    iput-boolean p1, p0, LR0/j;->r:Z

    iget-wide p1, p0, LR0/j;->j:J

    shr-long/2addr p1, v3

    long-to-int p1, p1

    int-to-float p1, p1

    const/high16 p2, 0x40000000    # 2.0f

    div-float/2addr p1, p2

    invoke-virtual {v4, p1}, Landroid/view/View;->setPivotX(F)V

    iget-wide v5, p0, LR0/j;->j:J

    and-long v0, v5, v1

    long-to-int p1, v0

    int-to-float p1, p1

    div-float/2addr p1, p2

    invoke-virtual {v4, p1}, Landroid/view/View;->setPivotY(F)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, LR0/j;->r:Z

    shr-long v5, p1, v3

    long-to-int v0, v5

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    invoke-virtual {v4, v0}, Landroid/view/View;->setPivotX(F)V

    and-long/2addr p1, v1

    long-to-int p1, p1

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    invoke-virtual {v4, p1}, Landroid/view/View;->setPivotY(F)V

    :goto_0
    return-void
.end method

.method public final K()J
    .locals 2

    iget-wide v0, p0, LR0/j;->x:J

    return-wide v0
.end method

.method public final L(LO0/s;)V
    .locals 4

    iget-boolean v0, p0, LR0/j;->k:Z

    iget-object v1, p0, LR0/j;->d:LR0/m;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, LR0/j;->Q()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, LR0/j;->l:Z

    if-nez v0, :cond_0

    iget-object v0, p0, LR0/j;->f:Landroid/graphics/Rect;

    const/4 v2, 0x0

    iput v2, v0, Landroid/graphics/Rect;->left:I

    iput v2, v0, Landroid/graphics/Rect;->top:I

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v2

    iput v2, v0, Landroid/graphics/Rect;->right:I

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v2

    iput v2, v0, Landroid/graphics/Rect;->bottom:I

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v1, v0}, Landroid/view/View;->setClipBounds(Landroid/graphics/Rect;)V

    :cond_1
    invoke-static {p1}, LO0/c;->a(LO0/s;)Landroid/graphics/Canvas;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {v1}, Landroid/view/View;->getDrawingTime()J

    move-result-wide v2

    iget-object v0, p0, LR0/j;->b:LS0/a;

    invoke-virtual {v0, p1, v1, v2, v3}, LS0/a;->a(LO0/s;Landroid/view/View;J)V

    :cond_2
    return-void
.end method

.method public final M()V
    .locals 2

    iget-object v0, p0, LR0/j;->b:LS0/a;

    iget-object v1, p0, LR0/j;->d:LR0/m;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeViewInLayout(Landroid/view/View;)V

    return-void
.end method

.method public final N()F
    .locals 1

    iget v0, p0, LR0/j;->u:F

    return v0
.end method

.method public final O()I
    .locals 1

    iget v0, p0, LR0/j;->p:I

    return v0
.end method

.method public final P()F
    .locals 1

    iget v0, p0, LR0/j;->z:F

    return v0
.end method

.method public final Q()Z
    .locals 1

    iget-boolean v0, p0, LR0/j;->m:Z

    if-nez v0, :cond_1

    iget-object v0, p0, LR0/j;->d:LR0/m;

    invoke-virtual {v0}, Landroid/view/View;->getClipToOutline()Z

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

.method public final R()V
    .locals 3

    iget v0, p0, LR0/j;->p:I

    const/4 v1, 0x1

    invoke-static {v0, v1}, LO3/C3;->a(II)Z

    move-result v0

    if-nez v0, :cond_1

    iget v0, p0, LR0/j;->n:I

    const/4 v2, 0x3

    invoke-static {v0, v2}, LO0/q;->p(II)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, LR0/j;->o:LO0/n;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget v0, p0, LR0/j;->p:I

    invoke-virtual {p0, v0}, LR0/j;->a(I)V

    goto :goto_1

    :cond_1
    :goto_0
    invoke-virtual {p0, v1}, LR0/j;->a(I)V

    :goto_1
    return-void
.end method

.method public final a(I)V
    .locals 4

    const/4 v0, 0x1

    invoke-static {p1, v0}, LO3/C3;->a(II)Z

    move-result v1

    const/4 v2, 0x2

    iget-object v3, p0, LR0/j;->d:LR0/m;

    if-eqz v1, :cond_0

    iget-object p1, p0, LR0/j;->g:Landroid/graphics/Paint;

    invoke-virtual {v3, v2, p1}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    goto :goto_0

    :cond_0
    invoke-static {p1, v2}, LO3/C3;->a(II)Z

    move-result p1

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    iget-object p1, p0, LR0/j;->g:Landroid/graphics/Paint;

    invoke-virtual {v3, v1, p1}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    move v0, v1

    goto :goto_0

    :cond_1
    iget-object p1, p0, LR0/j;->g:Landroid/graphics/Paint;

    invoke-virtual {v3, v1, p1}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    :goto_0
    invoke-virtual {v3, v0}, LR0/m;->setCanUseCompositingLayer$ui_graphics_release(Z)V

    return-void
.end method

.method public final b(F)V
    .locals 1

    iput p1, p0, LR0/j;->A:F

    iget-object v0, p0, LR0/j;->d:LR0/m;

    invoke-virtual {v0, p1}, Landroid/view/View;->setRotationY(F)V

    return-void
.end method

.method public final c()F
    .locals 1

    iget v0, p0, LR0/j;->q:F

    return v0
.end method

.method public final d(F)V
    .locals 1

    iput p1, p0, LR0/j;->u:F

    iget-object v0, p0, LR0/j;->d:LR0/m;

    invoke-virtual {v0, p1}, Landroid/view/View;->setTranslationX(F)V

    return-void
.end method

.method public final e(J)V
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_0

    iput-wide p1, p0, LR0/j;->y:J

    invoke-static {p1, p2}, LO0/q;->J(J)I

    move-result p1

    iget-object p2, p0, LR0/j;->d:LR0/m;

    invoke-static {p2, p1}, LI0/h;->r(Landroid/view/View;I)V

    :cond_0
    return-void
.end method

.method public final f(F)V
    .locals 1

    iput p1, p0, LR0/j;->q:F

    iget-object v0, p0, LR0/j;->d:LR0/m;

    invoke-virtual {v0, p1}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method

.method public final g()F
    .locals 1

    iget v0, p0, LR0/j;->s:F

    return v0
.end method

.method public final h(F)V
    .locals 1

    iput p1, p0, LR0/j;->t:F

    iget-object v0, p0, LR0/j;->d:LR0/m;

    invoke-virtual {v0, p1}, Landroid/view/View;->setScaleY(F)V

    return-void
.end method

.method public final i(F)V
    .locals 1

    iput p1, p0, LR0/j;->w:F

    iget-object v0, p0, LR0/j;->d:LR0/m;

    invoke-virtual {v0, p1}, Landroid/view/View;->setElevation(F)V

    return-void
.end method

.method public final j()I
    .locals 1

    iget v0, p0, LR0/j;->n:I

    return v0
.end method

.method public final k(LO0/n;)V
    .locals 1

    iput-object p1, p0, LR0/j;->o:LO0/n;

    iget-object v0, p0, LR0/j;->g:Landroid/graphics/Paint;

    if-nez v0, :cond_0

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, LR0/j;->g:Landroid/graphics/Paint;

    :cond_0
    if-eqz p1, :cond_1

    iget-object p1, p1, LO0/n;->a:Landroid/graphics/ColorFilter;

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    invoke-virtual {p0}, LR0/j;->R()V

    return-void
.end method

.method public final l(F)V
    .locals 1

    iput p1, p0, LR0/j;->B:F

    iget-object v0, p0, LR0/j;->d:LR0/m;

    invoke-virtual {v0, p1}, Landroid/view/View;->setRotation(F)V

    return-void
.end method

.method public final m()LO0/n;
    .locals 1

    iget-object v0, p0, LR0/j;->o:LO0/n;

    return-object v0
.end method

.method public final n(F)V
    .locals 1

    iput p1, p0, LR0/j;->v:F

    iget-object v0, p0, LR0/j;->d:LR0/m;

    invoke-virtual {v0, p1}, Landroid/view/View;->setTranslationY(F)V

    return-void
.end method

.method public final o(J)V
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_0

    iput-wide p1, p0, LR0/j;->x:J

    invoke-static {p1, p2}, LO0/q;->J(J)I

    move-result p1

    iget-object p2, p0, LR0/j;->d:LR0/m;

    invoke-static {p2, p1}, LI0/h;->B(Landroid/view/View;I)V

    :cond_0
    return-void
.end method

.method public final p(F)V
    .locals 1

    iget-object v0, p0, LR0/j;->e:Landroid/content/res/Resources;

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->densityDpi:I

    int-to-float v0, v0

    mul-float/2addr p1, v0

    iget-object v0, p0, LR0/j;->d:LR0/m;

    invoke-virtual {v0, p1}, Landroid/view/View;->setCameraDistance(F)V

    return-void
.end method

.method public final q(I)V
    .locals 0

    iput p1, p0, LR0/j;->p:I

    invoke-virtual {p0}, LR0/j;->R()V

    return-void
.end method

.method public final r()F
    .locals 1

    iget v0, p0, LR0/j;->t:F

    return v0
.end method

.method public final s(F)V
    .locals 1

    iput p1, p0, LR0/j;->s:F

    iget-object v0, p0, LR0/j;->d:LR0/m;

    invoke-virtual {v0, p1}, Landroid/view/View;->setScaleX(F)V

    return-void
.end method

.method public final t(F)V
    .locals 1

    iput p1, p0, LR0/j;->z:F

    iget-object v0, p0, LR0/j;->d:LR0/m;

    invoke-virtual {v0, p1}, Landroid/view/View;->setRotationX(F)V

    return-void
.end method

.method public final u(I)V
    .locals 2

    iput p1, p0, LR0/j;->n:I

    iget-object v0, p0, LR0/j;->g:Landroid/graphics/Paint;

    if-nez v0, :cond_0

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, LR0/j;->g:Landroid/graphics/Paint;

    :cond_0
    new-instance v1, Landroid/graphics/PorterDuffXfermode;

    invoke-static {p1}, LO0/q;->N(I)Landroid/graphics/PorterDuff$Mode;

    move-result-object p1

    invoke-direct {v1, p1}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    invoke-virtual {p0}, LR0/j;->R()V

    return-void
.end method

.method public final v(LG0/a;)V
    .locals 2

    iput-object p1, p0, LR0/j;->C:LG0/a;

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, LG0/a;->a()Landroid/graphics/RenderEffect;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iget-object v0, p0, LR0/j;->d:LR0/m;

    invoke-static {v0, p1}, LJ0/b;->z(Landroid/view/View;Landroid/graphics/RenderEffect;)V

    :cond_1
    return-void
.end method

.method public final w(Z)V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_0

    iget-boolean v2, p0, LR0/j;->l:Z

    if-nez v2, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    move v2, v0

    :goto_0
    iput-boolean v2, p0, LR0/j;->m:Z

    iput-boolean v1, p0, LR0/j;->k:Z

    if-eqz p1, :cond_1

    iget-boolean p1, p0, LR0/j;->l:Z

    if-eqz p1, :cond_1

    move v0, v1

    :cond_1
    iget-object p1, p0, LR0/j;->d:LR0/m;

    invoke-virtual {p1, v0}, Landroid/view/View;->setClipToOutline(Z)V

    return-void
.end method

.method public final x()Landroid/graphics/Matrix;
    .locals 1

    iget-object v0, p0, LR0/j;->d:LR0/m;

    invoke-virtual {v0}, Landroid/view/View;->getMatrix()Landroid/graphics/Matrix;

    move-result-object v0

    return-object v0
.end method

.method public final y()F
    .locals 1

    iget v0, p0, LR0/j;->v:F

    return v0
.end method

.method public final z()LG0/a;
    .locals 1

    iget-object v0, p0, LR0/j;->C:LG0/a;

    return-object v0
.end method
