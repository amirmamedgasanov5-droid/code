.class public final LR0/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LR0/e;


# static fields
.field public static final D:Ljava/util/concurrent/atomic/AtomicBoolean;


# instance fields
.field public A:Z

.field public B:Z

.field public C:LG0/a;

.field public final b:LO0/t;

.field public final c:LQ0/b;

.field public final d:Landroid/view/RenderNode;

.field public e:J

.field public f:Landroid/graphics/Paint;

.field public g:Landroid/graphics/Matrix;

.field public h:Z

.field public i:J

.field public j:I

.field public k:I

.field public l:LO0/n;

.field public m:F

.field public n:Z

.field public o:F

.field public p:F

.field public q:F

.field public r:F

.field public s:F

.field public t:J

.field public u:J

.field public v:F

.field public w:F

.field public x:F

.field public y:F

.field public z:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, LR0/f;->D:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method public constructor <init>(Lh1/v;LO0/t;LQ0/b;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, LR0/f;->b:LO0/t;

    iput-object p3, p0, LR0/f;->c:LQ0/b;

    const-string p2, "Compose"

    invoke-static {p2, p1}, Landroid/view/RenderNode;->create(Ljava/lang/String;Landroid/view/View;)Landroid/view/RenderNode;

    move-result-object p1

    iput-object p1, p0, LR0/f;->d:Landroid/view/RenderNode;

    const-wide/16 p2, 0x0

    iput-wide p2, p0, LR0/f;->e:J

    iput-wide p2, p0, LR0/f;->i:J

    sget-object p2, LR0/f;->D:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-virtual {p1}, Landroid/view/RenderNode;->getScaleX()F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/RenderNode;->setScaleX(F)Z

    invoke-virtual {p1}, Landroid/view/RenderNode;->getScaleY()F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/RenderNode;->setScaleY(F)Z

    invoke-virtual {p1}, Landroid/view/RenderNode;->getTranslationX()F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/RenderNode;->setTranslationX(F)Z

    invoke-virtual {p1}, Landroid/view/RenderNode;->getTranslationY()F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/RenderNode;->setTranslationY(F)Z

    invoke-virtual {p1}, Landroid/view/RenderNode;->getElevation()F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/RenderNode;->setElevation(F)Z

    invoke-virtual {p1}, Landroid/view/RenderNode;->getRotation()F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/RenderNode;->setRotation(F)Z

    invoke-virtual {p1}, Landroid/view/RenderNode;->getRotationX()F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/RenderNode;->setRotationX(F)Z

    invoke-virtual {p1}, Landroid/view/RenderNode;->getRotationY()F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/RenderNode;->setRotationY(F)Z

    invoke-virtual {p1}, Landroid/view/RenderNode;->getCameraDistance()F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/RenderNode;->setCameraDistance(F)Z

    invoke-virtual {p1}, Landroid/view/RenderNode;->getPivotX()F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/RenderNode;->setPivotX(F)Z

    invoke-virtual {p1}, Landroid/view/RenderNode;->getPivotY()F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/RenderNode;->setPivotY(F)Z

    invoke-virtual {p1}, Landroid/view/RenderNode;->getClipToOutline()Z

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/RenderNode;->setClipToOutline(Z)Z

    invoke-virtual {p1, p3}, Landroid/view/RenderNode;->setClipToBounds(Z)Z

    invoke-virtual {p1}, Landroid/view/RenderNode;->getAlpha()F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/RenderNode;->setAlpha(F)Z

    invoke-virtual {p1}, Landroid/view/RenderNode;->isValid()Z

    invoke-virtual {p1, p3, p3, p3, p3}, Landroid/view/RenderNode;->setLeftTopRightBottom(IIII)Z

    invoke-virtual {p1, p3}, Landroid/view/RenderNode;->offsetLeftAndRight(I)Z

    invoke-virtual {p1, p3}, Landroid/view/RenderNode;->offsetTopAndBottom(I)Z

    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1c

    if-lt p2, v0, :cond_0

    invoke-static {p1}, LR0/l;->a(Landroid/view/RenderNode;)I

    move-result p2

    invoke-static {p1, p2}, LR0/l;->c(Landroid/view/RenderNode;I)V

    invoke-static {p1}, LR0/l;->b(Landroid/view/RenderNode;)I

    move-result p2

    invoke-static {p1, p2}, LR0/l;->d(Landroid/view/RenderNode;I)V

    :cond_0
    invoke-static {p1}, LR0/k;->a(Landroid/view/RenderNode;)V

    invoke-virtual {p1, p3}, Landroid/view/RenderNode;->setLayerType(I)Z

    invoke-virtual {p1}, Landroid/view/RenderNode;->hasOverlappingRendering()Z

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/RenderNode;->setHasOverlappingRendering(Z)Z

    :cond_1
    invoke-virtual {p1, p3}, Landroid/view/RenderNode;->setClipToBounds(Z)Z

    invoke-virtual {p0, p3}, LR0/f;->Q(I)V

    iput p3, p0, LR0/f;->j:I

    const/4 p1, 0x3

    iput p1, p0, LR0/f;->k:I

    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, LR0/f;->m:F

    iput p1, p0, LR0/f;->o:F

    iput p1, p0, LR0/f;->p:F

    sget p1, LO0/u;->h:I

    invoke-static {}, LO0/q;->v()J

    move-result-wide p1

    iput-wide p1, p0, LR0/f;->t:J

    invoke-static {}, LO0/q;->v()J

    move-result-wide p1

    iput-wide p1, p0, LR0/f;->u:J

    const/high16 p1, 0x41000000    # 8.0f

    iput p1, p0, LR0/f;->y:F

    return-void
.end method


# virtual methods
.method public final A(IIJ)V
    .locals 5

    iget-object v0, p0, LR0/f;->d:Landroid/view/RenderNode;

    const/16 v1, 0x20

    shr-long v1, p3, v1

    long-to-int v1, v1

    add-int v2, p1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v3, p3

    long-to-int v3, v3

    add-int v4, p2, v3

    invoke-virtual {v0, p1, p2, v2, v4}, Landroid/view/RenderNode;->setLeftTopRightBottom(IIII)Z

    iget-wide p1, p0, LR0/f;->e:J

    invoke-static {p1, p2, p3, p4}, LD1/l;->a(JJ)Z

    move-result p1

    if-nez p1, :cond_1

    iget-boolean p1, p0, LR0/f;->n:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, LR0/f;->d:Landroid/view/RenderNode;

    int-to-float p2, v1

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p2, v0

    invoke-virtual {p1, p2}, Landroid/view/RenderNode;->setPivotX(F)Z

    iget-object p1, p0, LR0/f;->d:Landroid/view/RenderNode;

    int-to-float p2, v3

    div-float/2addr p2, v0

    invoke-virtual {p1, p2}, Landroid/view/RenderNode;->setPivotY(F)Z

    :cond_0
    iput-wide p3, p0, LR0/f;->e:J

    :cond_1
    return-void
.end method

.method public final B()F
    .locals 1

    iget v0, p0, LR0/f;->w:F

    return v0
.end method

.method public final C(LD1/c;LD1/m;LR0/c;LG1/e;)V
    .locals 16

    move-object/from16 v1, p0

    iget-object v0, v1, LR0/f;->d:Landroid/view/RenderNode;

    iget-wide v2, v1, LR0/f;->e:J

    const/16 v4, 0x20

    shr-long/2addr v2, v4

    long-to-int v2, v2

    iget-wide v5, v1, LR0/f;->i:J

    shr-long v3, v5, v4

    long-to-int v3, v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget-wide v3, v1, LR0/f;->e:J

    const-wide v5, 0xffffffffL

    and-long/2addr v3, v5

    long-to-int v3, v3

    iget-wide v7, v1, LR0/f;->i:J

    and-long v4, v7, v5

    long-to-int v4, v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-virtual {v0, v2, v3}, Landroid/view/RenderNode;->start(II)Landroid/view/DisplayListCanvas;

    move-result-object v2

    :try_start_0
    iget-object v0, v1, LR0/f;->b:LO0/t;

    invoke-virtual {v0}, LO0/t;->a()LO0/b;

    move-result-object v3

    invoke-virtual {v3}, LO0/b;->u()Landroid/graphics/Canvas;

    move-result-object v3

    invoke-virtual {v0}, LO0/t;->a()LO0/b;

    move-result-object v4

    move-object v5, v2

    check-cast v5, Landroid/graphics/Canvas;

    invoke-virtual {v4, v5}, LO0/b;->v(Landroid/graphics/Canvas;)V

    invoke-virtual {v0}, LO0/t;->a()LO0/b;

    move-result-object v4

    iget-object v5, v1, LR0/f;->c:LQ0/b;

    iget-wide v6, v1, LR0/f;->e:J

    invoke-static {v6, v7}, LO3/C;->a(J)J

    move-result-wide v6

    invoke-virtual {v5}, LQ0/b;->B0()LB/d;

    move-result-object v8

    invoke-virtual {v8}, LB/d;->m()LD1/c;

    move-result-object v8

    invoke-virtual {v5}, LQ0/b;->B0()LB/d;

    move-result-object v9

    invoke-virtual {v9}, LB/d;->r()LD1/m;

    move-result-object v9

    invoke-virtual {v5}, LQ0/b;->B0()LB/d;

    move-result-object v10

    invoke-virtual {v10}, LB/d;->j()LO0/s;

    move-result-object v10

    invoke-virtual {v5}, LQ0/b;->B0()LB/d;

    move-result-object v11

    invoke-virtual {v11}, LB/d;->s()J

    move-result-wide v11

    invoke-virtual {v5}, LQ0/b;->B0()LB/d;

    move-result-object v13

    invoke-virtual {v13}, LB/d;->q()LR0/c;

    move-result-object v13

    invoke-virtual {v5}, LQ0/b;->B0()LB/d;

    move-result-object v14

    move-object/from16 v15, p1

    invoke-virtual {v14, v15}, LB/d;->D(LD1/c;)V

    move-object/from16 v15, p2

    invoke-virtual {v14, v15}, LB/d;->F(LD1/m;)V

    invoke-virtual {v14, v4}, LB/d;->C(LO0/s;)V

    invoke-virtual {v14, v6, v7}, LB/d;->G(J)V

    move-object/from16 v6, p3

    invoke-virtual {v14, v6}, LB/d;->E(LR0/c;)V

    invoke-virtual {v4}, LO0/b;->g()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object/from16 v6, p4

    :try_start_1
    invoke-virtual {v6, v5}, LG1/e;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-virtual {v4}, LO0/b;->b()V

    invoke-virtual {v5}, LQ0/b;->B0()LB/d;

    move-result-object v4

    invoke-virtual {v4, v8}, LB/d;->D(LD1/c;)V

    invoke-virtual {v4, v9}, LB/d;->F(LD1/m;)V

    invoke-virtual {v4, v10}, LB/d;->C(LO0/s;)V

    invoke-virtual {v4, v11, v12}, LB/d;->G(J)V

    invoke-virtual {v4, v13}, LB/d;->E(LR0/c;)V

    invoke-virtual {v0}, LO0/t;->a()LO0/b;

    move-result-object v0

    invoke-virtual {v0, v3}, LO0/b;->v(Landroid/graphics/Canvas;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    iget-object v0, v1, LR0/f;->d:Landroid/view/RenderNode;

    invoke-virtual {v0, v2}, Landroid/view/RenderNode;->end(Landroid/view/DisplayListCanvas;)V

    return-void

    :catchall_0
    move-exception v0

    goto :goto_0

    :catchall_1
    move-exception v0

    move-object v3, v0

    :try_start_3
    invoke-virtual {v4}, LO0/b;->b()V

    invoke-virtual {v5}, LQ0/b;->B0()LB/d;

    move-result-object v0

    invoke-virtual {v0, v8}, LB/d;->D(LD1/c;)V

    invoke-virtual {v0, v9}, LB/d;->F(LD1/m;)V

    invoke-virtual {v0, v10}, LB/d;->C(LO0/s;)V

    invoke-virtual {v0, v11, v12}, LB/d;->G(J)V

    invoke-virtual {v0, v13}, LB/d;->E(LR0/c;)V

    throw v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_0
    iget-object v3, v1, LR0/f;->d:Landroid/view/RenderNode;

    invoke-virtual {v3, v2}, Landroid/view/RenderNode;->end(Landroid/view/DisplayListCanvas;)V

    throw v0
.end method

.method public final D()J
    .locals 2

    iget-wide v0, p0, LR0/f;->u:J

    return-wide v0
.end method

.method public final E()F
    .locals 1

    iget v0, p0, LR0/f;->s:F

    return v0
.end method

.method public final F()Z
    .locals 1

    iget-object v0, p0, LR0/f;->d:Landroid/view/RenderNode;

    invoke-virtual {v0}, Landroid/view/RenderNode;->isValid()Z

    move-result v0

    return v0
.end method

.method public final G(Landroid/graphics/Outline;J)V
    .locals 0

    iput-wide p2, p0, LR0/f;->i:J

    iget-object p2, p0, LR0/f;->d:Landroid/view/RenderNode;

    invoke-virtual {p2, p1}, Landroid/view/RenderNode;->setOutline(Landroid/graphics/Outline;)Z

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, LR0/f;->h:Z

    invoke-virtual {p0}, LR0/f;->a()V

    return-void
.end method

.method public final H()F
    .locals 1

    iget v0, p0, LR0/f;->y:F

    return v0
.end method

.method public final I()F
    .locals 1

    iget v0, p0, LR0/f;->x:F

    return v0
.end method

.method public final J(J)V
    .locals 6

    const-wide v0, 0x7fffffff7fffffffL

    and-long/2addr v0, p1

    const-wide v2, 0x7fc000007fc00000L    # 2.247117487993712E307

    cmp-long v0, v0, v2

    const-wide v1, 0xffffffffL

    const/16 v3, 0x20

    if-nez v0, :cond_0

    const/4 p1, 0x1

    iput-boolean p1, p0, LR0/f;->n:Z

    iget-object p1, p0, LR0/f;->d:Landroid/view/RenderNode;

    iget-wide v4, p0, LR0/f;->e:J

    shr-long v3, v4, v3

    long-to-int p2, v3

    int-to-float p2, p2

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p2, v0

    invoke-virtual {p1, p2}, Landroid/view/RenderNode;->setPivotX(F)Z

    iget-object p1, p0, LR0/f;->d:Landroid/view/RenderNode;

    iget-wide v3, p0, LR0/f;->e:J

    and-long/2addr v1, v3

    long-to-int p2, v1

    int-to-float p2, p2

    div-float/2addr p2, v0

    invoke-virtual {p1, p2}, Landroid/view/RenderNode;->setPivotY(F)Z

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, LR0/f;->n:Z

    iget-object v0, p0, LR0/f;->d:Landroid/view/RenderNode;

    shr-long v3, p1, v3

    long-to-int v3, v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    invoke-virtual {v0, v3}, Landroid/view/RenderNode;->setPivotX(F)Z

    iget-object v0, p0, LR0/f;->d:Landroid/view/RenderNode;

    and-long/2addr p1, v1

    long-to-int p1, p1

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/view/RenderNode;->setPivotY(F)Z

    :goto_0
    return-void
.end method

.method public final K()J
    .locals 2

    iget-wide v0, p0, LR0/f;->t:J

    return-wide v0
.end method

.method public final L(LO0/s;)V
    .locals 1

    invoke-static {p1}, LO0/c;->a(LO0/s;)Landroid/graphics/Canvas;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type android.view.DisplayListCanvas"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/view/DisplayListCanvas;

    iget-object v0, p0, LR0/f;->d:Landroid/view/RenderNode;

    invoke-virtual {p1, v0}, Landroid/view/DisplayListCanvas;->drawRenderNode(Landroid/view/RenderNode;)V

    return-void
.end method

.method public final M()V
    .locals 1

    iget-object v0, p0, LR0/f;->d:Landroid/view/RenderNode;

    invoke-static {v0}, LR0/k;->a(Landroid/view/RenderNode;)V

    return-void
.end method

.method public final N()F
    .locals 1

    iget v0, p0, LR0/f;->q:F

    return v0
.end method

.method public final O()I
    .locals 1

    iget v0, p0, LR0/f;->j:I

    return v0
.end method

.method public final P()F
    .locals 1

    iget v0, p0, LR0/f;->v:F

    return v0
.end method

.method public final Q(I)V
    .locals 4

    iget-object v0, p0, LR0/f;->d:Landroid/view/RenderNode;

    const/4 v1, 0x1

    invoke-static {p1, v1}, LO3/C3;->a(II)Z

    move-result v2

    const/4 v3, 0x2

    if-eqz v2, :cond_0

    invoke-virtual {v0, v3}, Landroid/view/RenderNode;->setLayerType(I)Z

    iget-object p1, p0, LR0/f;->f:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/view/RenderNode;->setLayerPaint(Landroid/graphics/Paint;)Z

    invoke-virtual {v0, v1}, Landroid/view/RenderNode;->setHasOverlappingRendering(Z)Z

    goto :goto_0

    :cond_0
    invoke-static {p1, v3}, LO3/C3;->a(II)Z

    move-result p1

    const/4 v2, 0x0

    if-eqz p1, :cond_1

    invoke-virtual {v0, v2}, Landroid/view/RenderNode;->setLayerType(I)Z

    iget-object p1, p0, LR0/f;->f:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/view/RenderNode;->setLayerPaint(Landroid/graphics/Paint;)Z

    invoke-virtual {v0, v2}, Landroid/view/RenderNode;->setHasOverlappingRendering(Z)Z

    goto :goto_0

    :cond_1
    invoke-virtual {v0, v2}, Landroid/view/RenderNode;->setLayerType(I)Z

    iget-object p1, p0, LR0/f;->f:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/view/RenderNode;->setLayerPaint(Landroid/graphics/Paint;)Z

    invoke-virtual {v0, v1}, Landroid/view/RenderNode;->setHasOverlappingRendering(Z)Z

    :goto_0
    return-void
.end method

.method public final R()V
    .locals 3

    iget v0, p0, LR0/f;->j:I

    const/4 v1, 0x1

    invoke-static {v0, v1}, LO3/C3;->a(II)Z

    move-result v0

    if-nez v0, :cond_1

    iget v0, p0, LR0/f;->k:I

    const/4 v2, 0x3

    invoke-static {v0, v2}, LO0/q;->p(II)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, LR0/f;->l:LO0/n;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget v0, p0, LR0/f;->j:I

    invoke-virtual {p0, v0}, LR0/f;->Q(I)V

    goto :goto_1

    :cond_1
    :goto_0
    invoke-virtual {p0, v1}, LR0/f;->Q(I)V

    :goto_1
    return-void
.end method

.method public final a()V
    .locals 4

    iget-boolean v0, p0, LR0/f;->z:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    iget-boolean v3, p0, LR0/f;->h:Z

    if-nez v3, :cond_0

    move v3, v2

    goto :goto_0

    :cond_0
    move v3, v1

    :goto_0
    if-eqz v0, :cond_1

    iget-boolean v0, p0, LR0/f;->h:Z

    if-eqz v0, :cond_1

    move v1, v2

    :cond_1
    iget-boolean v0, p0, LR0/f;->A:Z

    if-eq v3, v0, :cond_2

    iput-boolean v3, p0, LR0/f;->A:Z

    iget-object v0, p0, LR0/f;->d:Landroid/view/RenderNode;

    invoke-virtual {v0, v3}, Landroid/view/RenderNode;->setClipToBounds(Z)Z

    :cond_2
    iget-boolean v0, p0, LR0/f;->B:Z

    if-eq v1, v0, :cond_3

    iput-boolean v1, p0, LR0/f;->B:Z

    iget-object v0, p0, LR0/f;->d:Landroid/view/RenderNode;

    invoke-virtual {v0, v1}, Landroid/view/RenderNode;->setClipToOutline(Z)Z

    :cond_3
    return-void
.end method

.method public final b(F)V
    .locals 1

    iput p1, p0, LR0/f;->w:F

    iget-object v0, p0, LR0/f;->d:Landroid/view/RenderNode;

    invoke-virtual {v0, p1}, Landroid/view/RenderNode;->setRotationY(F)Z

    return-void
.end method

.method public final c()F
    .locals 1

    iget v0, p0, LR0/f;->m:F

    return v0
.end method

.method public final d(F)V
    .locals 1

    iput p1, p0, LR0/f;->q:F

    iget-object v0, p0, LR0/f;->d:Landroid/view/RenderNode;

    invoke-virtual {v0, p1}, Landroid/view/RenderNode;->setTranslationX(F)Z

    return-void
.end method

.method public final e(J)V
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_0

    iput-wide p1, p0, LR0/f;->u:J

    iget-object v0, p0, LR0/f;->d:Landroid/view/RenderNode;

    invoke-static {p1, p2}, LO0/q;->J(J)I

    move-result p1

    invoke-static {v0, p1}, LR0/l;->d(Landroid/view/RenderNode;I)V

    :cond_0
    return-void
.end method

.method public final f(F)V
    .locals 1

    iput p1, p0, LR0/f;->m:F

    iget-object v0, p0, LR0/f;->d:Landroid/view/RenderNode;

    invoke-virtual {v0, p1}, Landroid/view/RenderNode;->setAlpha(F)Z

    return-void
.end method

.method public final g()F
    .locals 1

    iget v0, p0, LR0/f;->o:F

    return v0
.end method

.method public final h(F)V
    .locals 1

    iput p1, p0, LR0/f;->p:F

    iget-object v0, p0, LR0/f;->d:Landroid/view/RenderNode;

    invoke-virtual {v0, p1}, Landroid/view/RenderNode;->setScaleY(F)Z

    return-void
.end method

.method public final i(F)V
    .locals 1

    iput p1, p0, LR0/f;->s:F

    iget-object v0, p0, LR0/f;->d:Landroid/view/RenderNode;

    invoke-virtual {v0, p1}, Landroid/view/RenderNode;->setElevation(F)Z

    return-void
.end method

.method public final j()I
    .locals 1

    iget v0, p0, LR0/f;->k:I

    return v0
.end method

.method public final k(LO0/n;)V
    .locals 2

    iput-object p1, p0, LR0/f;->l:LO0/n;

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, LR0/f;->Q(I)V

    iget-object v0, p0, LR0/f;->d:Landroid/view/RenderNode;

    iget-object v1, p0, LR0/f;->f:Landroid/graphics/Paint;

    if-nez v1, :cond_0

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, LR0/f;->f:Landroid/graphics/Paint;

    :cond_0
    invoke-static {p1}, LO0/q;->l(LO0/n;)Landroid/graphics/ColorFilter;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    invoke-virtual {v0, v1}, Landroid/view/RenderNode;->setLayerPaint(Landroid/graphics/Paint;)Z

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, LR0/f;->R()V

    :goto_0
    return-void
.end method

.method public final l(F)V
    .locals 1

    iput p1, p0, LR0/f;->x:F

    iget-object v0, p0, LR0/f;->d:Landroid/view/RenderNode;

    invoke-virtual {v0, p1}, Landroid/view/RenderNode;->setRotation(F)Z

    return-void
.end method

.method public final m()LO0/n;
    .locals 1

    iget-object v0, p0, LR0/f;->l:LO0/n;

    return-object v0
.end method

.method public final n(F)V
    .locals 1

    iput p1, p0, LR0/f;->r:F

    iget-object v0, p0, LR0/f;->d:Landroid/view/RenderNode;

    invoke-virtual {v0, p1}, Landroid/view/RenderNode;->setTranslationY(F)Z

    return-void
.end method

.method public final o(J)V
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_0

    iput-wide p1, p0, LR0/f;->t:J

    iget-object v0, p0, LR0/f;->d:Landroid/view/RenderNode;

    invoke-static {p1, p2}, LO0/q;->J(J)I

    move-result p1

    invoke-static {v0, p1}, LR0/l;->c(Landroid/view/RenderNode;I)V

    :cond_0
    return-void
.end method

.method public final p(F)V
    .locals 1

    iput p1, p0, LR0/f;->y:F

    iget-object v0, p0, LR0/f;->d:Landroid/view/RenderNode;

    neg-float p1, p1

    invoke-virtual {v0, p1}, Landroid/view/RenderNode;->setCameraDistance(F)Z

    return-void
.end method

.method public final q(I)V
    .locals 0

    iput p1, p0, LR0/f;->j:I

    invoke-virtual {p0}, LR0/f;->R()V

    return-void
.end method

.method public final r()F
    .locals 1

    iget v0, p0, LR0/f;->p:F

    return v0
.end method

.method public final s(F)V
    .locals 1

    iput p1, p0, LR0/f;->o:F

    iget-object v0, p0, LR0/f;->d:Landroid/view/RenderNode;

    invoke-virtual {v0, p1}, Landroid/view/RenderNode;->setScaleX(F)Z

    return-void
.end method

.method public final t(F)V
    .locals 1

    iput p1, p0, LR0/f;->v:F

    iget-object v0, p0, LR0/f;->d:Landroid/view/RenderNode;

    invoke-virtual {v0, p1}, Landroid/view/RenderNode;->setRotationX(F)Z

    return-void
.end method

.method public final u(I)V
    .locals 2

    iget v0, p0, LR0/f;->k:I

    invoke-static {v0, p1}, LO0/q;->p(II)Z

    move-result v0

    if-nez v0, :cond_1

    iput p1, p0, LR0/f;->k:I

    iget-object v0, p0, LR0/f;->f:Landroid/graphics/Paint;

    if-nez v0, :cond_0

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, LR0/f;->f:Landroid/graphics/Paint;

    :cond_0
    new-instance v1, Landroid/graphics/PorterDuffXfermode;

    invoke-static {p1}, LO0/q;->N(I)Landroid/graphics/PorterDuff$Mode;

    move-result-object p1

    invoke-direct {v1, p1}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    invoke-virtual {p0}, LR0/f;->R()V

    :cond_1
    return-void
.end method

.method public final v(LG0/a;)V
    .locals 0

    iput-object p1, p0, LR0/f;->C:LG0/a;

    return-void
.end method

.method public final w(Z)V
    .locals 0

    iput-boolean p1, p0, LR0/f;->z:Z

    invoke-virtual {p0}, LR0/f;->a()V

    return-void
.end method

.method public final x()Landroid/graphics/Matrix;
    .locals 2

    iget-object v0, p0, LR0/f;->g:Landroid/graphics/Matrix;

    if-nez v0, :cond_0

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, LR0/f;->g:Landroid/graphics/Matrix;

    :cond_0
    iget-object v1, p0, LR0/f;->d:Landroid/view/RenderNode;

    invoke-virtual {v1, v0}, Landroid/view/RenderNode;->getMatrix(Landroid/graphics/Matrix;)V

    return-object v0
.end method

.method public final y()F
    .locals 1

    iget v0, p0, LR0/f;->r:F

    return v0
.end method

.method public final z()LG0/a;
    .locals 1

    iget-object v0, p0, LR0/f;->C:LG0/a;

    return-object v0
.end method
