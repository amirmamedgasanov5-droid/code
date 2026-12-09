.class public final Lh1/v0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lg1/r0;


# instance fields
.field public I:LR0/c;

.field public final J:LO0/z;

.field public final K:Lh1/v;

.field public L:LK4/e;

.field public M:Lg1/g0;

.field public N:J

.field public O:Z

.field public final P:[F

.field public Q:[F

.field public R:Z

.field public S:LD1/c;

.field public T:LD1/m;

.field public final U:LQ0/b;

.field public V:I

.field public W:J

.field public X:LO0/q;

.field public Y:Z

.field public Z:Z

.field public a0:Z

.field public b0:Z

.field public final c0:LG1/e;


# direct methods
.method public constructor <init>(LR0/c;LO0/z;Lh1/v;LK4/e;Lg1/g0;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh1/v0;->I:LR0/c;

    iput-object p2, p0, Lh1/v0;->J:LO0/z;

    iput-object p3, p0, Lh1/v0;->K:Lh1/v;

    iput-object p4, p0, Lh1/v0;->L:LK4/e;

    iput-object p5, p0, Lh1/v0;->M:Lg1/g0;

    const p1, 0x7fffffff

    int-to-long p1, p1

    const/16 p3, 0x20

    shl-long p3, p1, p3

    const-wide v0, 0xffffffffL

    and-long/2addr p1, v0

    or-long/2addr p1, p3

    iput-wide p1, p0, Lh1/v0;->N:J

    invoke-static {}, LO0/G;->a()[F

    move-result-object p1

    iput-object p1, p0, Lh1/v0;->P:[F

    invoke-static {}, LO3/y;->a()LD1/d;

    move-result-object p1

    iput-object p1, p0, Lh1/v0;->S:LD1/c;

    sget-object p1, LD1/m;->I:LD1/m;

    iput-object p1, p0, Lh1/v0;->T:LD1/m;

    new-instance p1, LQ0/b;

    invoke-direct {p1}, LQ0/b;-><init>()V

    iput-object p1, p0, Lh1/v0;->U:LQ0/b;

    sget-wide p1, LO0/T;->b:J

    iput-wide p1, p0, Lh1/v0;->W:J

    const/4 p1, 0x1

    iput-boolean p1, p0, Lh1/v0;->a0:Z

    new-instance p1, LG1/e;

    const/16 p2, 0x17

    invoke-direct {p1, p2, p0}, LG1/e;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Lh1/v0;->c0:LG1/e;

    return-void
.end method


# virtual methods
.method public final a()[F
    .locals 5

    iget-object v0, p0, Lh1/v0;->Q:[F

    if-nez v0, :cond_0

    invoke-static {}, LO0/G;->a()[F

    move-result-object v0

    iput-object v0, p0, Lh1/v0;->Q:[F

    :cond_0
    iget-boolean v1, p0, Lh1/v0;->Z:Z

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-nez v1, :cond_2

    aget v1, v0, v3

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-eqz v1, :cond_1

    return-object v2

    :cond_1
    return-object v0

    :cond_2
    iput-boolean v3, p0, Lh1/v0;->Z:Z

    invoke-virtual {p0}, Lh1/v0;->b()[F

    move-result-object v1

    iget-boolean v4, p0, Lh1/v0;->a0:Z

    if-eqz v4, :cond_3

    move-object v0, v1

    goto :goto_0

    :cond_3
    invoke-static {v1, v0}, Lh1/J;->o([F[F)Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_0

    :cond_4
    const/high16 v1, 0x7fc00000    # Float.NaN

    aput v1, v0, v3

    move-object v0, v2

    :goto_0
    return-object v0
.end method

.method public final b()[F
    .locals 24

    move-object/from16 v0, p0

    iget-boolean v1, v0, Lh1/v0;->Y:Z

    iget-object v2, v0, Lh1/v0;->P:[F

    if-eqz v1, :cond_2

    iget-object v1, v0, Lh1/v0;->I:LR0/c;

    iget-wide v3, v1, LR0/c;->v:J

    const-wide v5, 0x7fffffff7fffffffL

    and-long/2addr v5, v3

    const-wide v7, 0x7fc000007fc00000L    # 2.247117487993712E307

    cmp-long v5, v5, v7

    if-nez v5, :cond_0

    iget-wide v3, v0, Lh1/v0;->N:J

    invoke-static {v3, v4}, LO3/C;->a(J)J

    move-result-wide v3

    invoke-static {v3, v4}, LO3/a3;->b(J)J

    move-result-wide v3

    :cond_0
    const/16 v5, 0x20

    shr-long v5, v3, v5

    long-to-int v5, v5

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    const-wide v6, 0xffffffffL

    and-long/2addr v3, v6

    long-to-int v3, v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    iget-object v1, v1, LR0/c;->a:LR0/e;

    invoke-interface {v1}, LR0/e;->N()F

    move-result v4

    invoke-interface {v1}, LR0/e;->y()F

    move-result v6

    invoke-interface {v1}, LR0/e;->P()F

    move-result v7

    invoke-interface {v1}, LR0/e;->B()F

    move-result v8

    invoke-interface {v1}, LR0/e;->I()F

    move-result v9

    invoke-interface {v1}, LR0/e;->g()F

    move-result v10

    invoke-interface {v1}, LR0/e;->r()F

    move-result v1

    float-to-double v11, v7

    const-wide v13, 0x3f91df46a2529d39L    # 0.017453292519943295

    mul-double/2addr v11, v13

    invoke-static {v11, v12}, Ljava/lang/Math;->sin(D)D

    move-result-wide v13

    double-to-float v7, v13

    invoke-static {v11, v12}, Ljava/lang/Math;->cos(D)D

    move-result-wide v11

    double-to-float v11, v11

    neg-float v12, v7

    mul-float v13, v6, v11

    const/high16 v14, 0x3f800000    # 1.0f

    mul-float v17, v14, v7

    sub-float v13, v13, v17

    mul-float/2addr v6, v7

    mul-float v17, v14, v11

    add-float v17, v17, v6

    float-to-double v14, v8

    const-wide v18, 0x3f91df46a2529d39L    # 0.017453292519943295

    mul-double v20, v14, v18

    move v8, v7

    invoke-static/range {v20 .. v21}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v6, v6

    invoke-static/range {v20 .. v21}, Ljava/lang/Math;->cos(D)D

    move-result-wide v14

    double-to-float v14, v14

    neg-float v15, v6

    mul-float v16, v8, v6

    mul-float/2addr v8, v14

    mul-float v20, v11, v6

    mul-float v21, v11, v14

    mul-float v22, v4, v14

    mul-float v23, v17, v6

    add-float v23, v23, v22

    neg-float v4, v4

    mul-float/2addr v4, v6

    mul-float v17, v17, v14

    add-float v17, v17, v4

    move v4, v8

    float-to-double v7, v9

    const-wide v18, 0x3f91df46a2529d39L    # 0.017453292519943295

    mul-double v7, v7, v18

    move v9, v5

    invoke-static {v7, v8}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    double-to-float v5, v5

    invoke-static {v7, v8}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v6, v6

    neg-float v7, v5

    mul-float v8, v7, v14

    mul-float v19, v6, v16

    add-float v19, v19, v8

    mul-float/2addr v14, v6

    mul-float v16, v16, v5

    add-float v16, v16, v14

    mul-float v8, v5, v11

    mul-float/2addr v11, v6

    mul-float/2addr v7, v15

    mul-float v14, v6, v4

    add-float/2addr v14, v7

    mul-float/2addr v6, v15

    mul-float/2addr v5, v4

    add-float/2addr v5, v6

    mul-float v16, v16, v10

    mul-float/2addr v8, v10

    mul-float/2addr v5, v10

    mul-float v19, v19, v1

    mul-float/2addr v11, v1

    mul-float/2addr v14, v1

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float v20, v20, v1

    mul-float/2addr v12, v1

    mul-float v21, v21, v1

    array-length v1, v2

    const/16 v4, 0x10

    const/4 v7, 0x0

    if-ge v1, v4, :cond_1

    goto :goto_0

    :cond_1
    aput v16, v2, v7

    const/4 v1, 0x1

    aput v8, v2, v1

    const/4 v1, 0x2

    aput v5, v2, v1

    const/4 v1, 0x3

    const/4 v4, 0x0

    aput v4, v2, v1

    const/4 v1, 0x4

    aput v19, v2, v1

    const/4 v1, 0x5

    aput v11, v2, v1

    const/4 v1, 0x6

    aput v14, v2, v1

    const/4 v1, 0x7

    aput v4, v2, v1

    const/16 v1, 0x8

    aput v20, v2, v1

    const/16 v1, 0x9

    aput v12, v2, v1

    const/16 v1, 0xa

    aput v21, v2, v1

    const/16 v1, 0xb

    aput v4, v2, v1

    neg-float v1, v9

    mul-float v16, v16, v1

    mul-float v19, v19, v3

    sub-float v16, v16, v19

    add-float v16, v16, v23

    add-float v16, v16, v9

    const/16 v4, 0xc

    aput v16, v2, v4

    mul-float/2addr v8, v1

    mul-float/2addr v11, v3

    sub-float/2addr v8, v11

    add-float/2addr v8, v13

    add-float/2addr v8, v3

    const/16 v4, 0xd

    aput v8, v2, v4

    mul-float/2addr v1, v5

    mul-float/2addr v3, v14

    sub-float/2addr v1, v3

    add-float v1, v1, v17

    const/16 v3, 0xe

    aput v1, v2, v3

    const/16 v1, 0xf

    const/high16 v3, 0x3f800000    # 1.0f

    aput v3, v2, v1

    :goto_0
    iput-boolean v7, v0, Lh1/v0;->Y:Z

    invoke-static {v2}, LO0/q;->y([F)Z

    move-result v1

    iput-boolean v1, v0, Lh1/v0;->a0:Z

    :cond_2
    return-object v2
.end method

.method public final c(JZ)J
    .locals 1

    if-eqz p3, :cond_0

    invoke-virtual {p0}, Lh1/v0;->a()[F

    move-result-object p3

    if-nez p3, :cond_1

    const-wide p1, 0x7f8000007f800000L    # 1.404448428688076E306

    return-wide p1

    :cond_0
    invoke-virtual {p0}, Lh1/v0;->b()[F

    move-result-object p3

    :cond_1
    iget-boolean v0, p0, Lh1/v0;->a0:Z

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    invoke-static {p1, p2, p3}, LO0/G;->b(J[F)J

    move-result-wide p1

    :goto_0
    return-wide p1
.end method

.method public final d(J)V
    .locals 7

    iget-object v0, p0, Lh1/v0;->K:Lh1/v;

    iget-boolean v1, v0, Lh1/v;->N:Z

    if-eqz v1, :cond_0

    const/high16 v1, -0x3f800000    # -4.0f

    invoke-virtual {v0, v1}, Lh1/v;->J(F)V

    :cond_0
    iget-object v1, p0, Lh1/v0;->I:LR0/c;

    iget-wide v2, v1, LR0/c;->t:J

    invoke-static {v2, v3, p1, p2}, LD1/j;->b(JJ)Z

    move-result v2

    if-nez v2, :cond_1

    iput-wide p1, v1, LR0/c;->t:J

    iget-wide v2, v1, LR0/c;->u:J

    const/16 v4, 0x20

    shr-long v4, p1, v4

    long-to-int v4, v4

    const-wide v5, 0xffffffffL

    and-long/2addr p1, v5

    long-to-int p1, p1

    iget-object p2, v1, LR0/c;->a:LR0/e;

    invoke-interface {p2, v4, p1, v2, v3}, LR0/e;->A(IIJ)V

    :cond_1
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-interface {p1, v0, v0}, Landroid/view/ViewParent;->onDescendantInvalidated(Landroid/view/View;Landroid/view/View;)V

    :cond_2
    return-void
.end method

.method public final e(J)V
    .locals 2

    iget-wide v0, p0, Lh1/v0;->N:J

    invoke-static {p1, p2, v0, v1}, LD1/l;->a(JJ)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lh1/v0;->K:Lh1/v;

    iget-boolean v1, v0, Lh1/v;->N:Z

    if-eqz v1, :cond_0

    const/high16 v1, -0x3f800000    # -4.0f

    invoke-virtual {v0, v1}, Lh1/v;->J(F)V

    :cond_0
    iput-wide p1, p0, Lh1/v0;->N:J

    iget-boolean p1, p0, Lh1/v0;->R:Z

    if-nez p1, :cond_1

    iget-boolean p1, p0, Lh1/v0;->O:Z

    if-nez p1, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    iget-boolean p1, p0, Lh1/v0;->R:Z

    const/4 p2, 0x1

    if-eq p2, p1, :cond_1

    iput-boolean p2, p0, Lh1/v0;->R:Z

    invoke-virtual {v0, p0, p2}, Lh1/v;->u(Lg1/r0;Z)V

    :cond_1
    return-void
.end method

.method public final f()V
    .locals 10

    iget-object v0, p0, Lh1/v0;->K:Lh1/v;

    iget-boolean v1, v0, Lh1/v;->N:Z

    iget-boolean v1, p0, Lh1/v0;->R:Z

    if-eqz v1, :cond_1

    iget-wide v1, p0, Lh1/v0;->W:J

    sget-wide v3, LO0/T;->b:J

    invoke-static {v1, v2, v3, v4}, LO0/T;->a(JJ)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lh1/v0;->I:LR0/c;

    iget-wide v1, v1, LR0/c;->u:J

    iget-wide v3, p0, Lh1/v0;->N:J

    invoke-static {v1, v2, v3, v4}, LD1/l;->a(JJ)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lh1/v0;->I:LR0/c;

    iget-wide v2, p0, Lh1/v0;->W:J

    invoke-static {v2, v3}, LO0/T;->b(J)F

    move-result v2

    iget-wide v3, p0, Lh1/v0;->N:J

    const/16 v5, 0x20

    shr-long/2addr v3, v5

    long-to-int v3, v3

    int-to-float v3, v3

    mul-float/2addr v2, v3

    iget-wide v3, p0, Lh1/v0;->W:J

    invoke-static {v3, v4}, LO0/T;->c(J)F

    move-result v3

    iget-wide v6, p0, Lh1/v0;->N:J

    const-wide v8, 0xffffffffL

    and-long/2addr v6, v8

    long-to-int v4, v6

    int-to-float v4, v4

    mul-float/2addr v3, v4

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v6, v2

    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v2, v2

    shl-long v4, v6, v5

    and-long/2addr v2, v8

    or-long/2addr v2, v4

    iget-wide v4, v1, LR0/c;->v:J

    invoke-static {v4, v5, v2, v3}, LN0/b;->c(JJ)Z

    move-result v4

    if-nez v4, :cond_0

    iput-wide v2, v1, LR0/c;->v:J

    iget-object v1, v1, LR0/c;->a:LR0/e;

    invoke-interface {v1, v2, v3}, LR0/e;->J(J)V

    :cond_0
    iget-object v4, p0, Lh1/v0;->I:LR0/c;

    iget-object v5, p0, Lh1/v0;->S:LD1/c;

    iget-object v6, p0, Lh1/v0;->T:LD1/m;

    iget-wide v7, p0, Lh1/v0;->N:J

    iget-object v9, p0, Lh1/v0;->c0:LG1/e;

    invoke-virtual/range {v4 .. v9}, LR0/c;->f(LD1/c;LD1/m;JLK4/c;)V

    iget-boolean v1, p0, Lh1/v0;->R:Z

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    iput-boolean v1, p0, Lh1/v0;->R:Z

    invoke-virtual {v0, p0, v1}, Lh1/v;->u(Lg1/r0;Z)V

    :cond_1
    return-void
.end method

.method public final invalidate()V
    .locals 3

    iget-boolean v0, p0, Lh1/v0;->R:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lh1/v0;->O:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lh1/v0;->K:Lh1/v;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    iget-boolean v1, p0, Lh1/v0;->R:Z

    const/4 v2, 0x1

    if-eq v2, v1, :cond_0

    iput-boolean v2, p0, Lh1/v0;->R:Z

    invoke-virtual {v0, p0, v2}, Lh1/v;->u(Lg1/r0;Z)V

    :cond_0
    return-void
.end method
