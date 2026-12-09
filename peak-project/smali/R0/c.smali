.class public final LR0/c;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LR0/e;

.field public b:LD1/c;

.field public c:LD1/m;

.field public d:LK4/c;

.field public final e:LG1/e;

.field public f:Landroid/graphics/Outline;

.field public g:Z

.field public h:J

.field public i:J

.field public j:F

.field public k:LO0/q;

.field public l:LO0/j;

.field public m:LO0/j;

.field public n:Z

.field public o:LQ0/b;

.field public p:LO0/h;

.field public q:I

.field public final r:LR0/a;

.field public s:Z

.field public t:J

.field public u:J

.field public v:J

.field public w:Z

.field public x:Landroid/graphics/RectF;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    sget-object v0, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "toLowerCase(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "robolectric"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    return-void
.end method

.method public constructor <init>(LR0/e;)V
    .locals 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LR0/c;->a:LR0/e;

    sget-object v0, LQ0/c;->a:LD1/d;

    iput-object v0, p0, LR0/c;->b:LD1/c;

    sget-object v0, LD1/m;->I:LD1/m;

    iput-object v0, p0, LR0/c;->c:LD1/m;

    sget-object v0, LR0/b;->J:LR0/b;

    iput-object v0, p0, LR0/c;->d:LK4/c;

    new-instance v0, LG1/e;

    const/16 v1, 0xb

    invoke-direct {v0, v1, p0}, LG1/e;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, LR0/c;->e:LG1/e;

    const/4 v0, 0x1

    iput-boolean v0, p0, LR0/c;->g:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, LR0/c;->h:J

    const-wide v2, 0x7fc000007fc00000L    # 2.247117487993712E307

    iput-wide v2, p0, LR0/c;->i:J

    new-instance v4, LR0/a;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    iput-object v4, p0, LR0/c;->r:LR0/a;

    const/4 v4, 0x0

    invoke-interface {p1, v4}, LR0/e;->w(Z)V

    iput-wide v0, p0, LR0/c;->t:J

    iput-wide v0, p0, LR0/c;->u:J

    iput-wide v2, p0, LR0/c;->v:J

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 17

    move-object/from16 v0, p0

    iget-boolean v1, v0, LR0/c;->g:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_d

    iget-boolean v1, v0, LR0/c;->w:Z

    iget-object v3, v0, LR0/c;->a:LR0/e;

    const/4 v4, 0x0

    if-nez v1, :cond_1

    invoke-interface {v3}, LR0/e;->E()F

    move-result v1

    const/4 v5, 0x0

    cmpl-float v1, v1, v5

    if-lez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {v3, v2}, LR0/e;->w(Z)V

    const-wide/16 v5, 0x0

    invoke-interface {v3, v4, v5, v6}, LR0/e;->G(Landroid/graphics/Outline;J)V

    goto/16 :goto_5

    :cond_1
    :goto_0
    iget-object v1, v0, LR0/c;->l:LO0/j;

    const-wide v5, 0xffffffffL

    const/16 v7, 0x20

    if-eqz v1, :cond_a

    iget-object v8, v0, LR0/c;->x:Landroid/graphics/RectF;

    if-nez v8, :cond_2

    new-instance v8, Landroid/graphics/RectF;

    invoke-direct {v8}, Landroid/graphics/RectF;-><init>()V

    iput-object v8, v0, LR0/c;->x:Landroid/graphics/RectF;

    :cond_2
    iget-object v9, v1, LO0/j;->a:Landroid/graphics/Path;

    invoke-virtual {v9, v8, v2}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    sget v10, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v11, 0x1c

    const/4 v12, 0x1

    if-gt v10, v11, :cond_5

    invoke-virtual {v9}, Landroid/graphics/Path;->isConvex()Z

    move-result v11

    if-eqz v11, :cond_3

    goto :goto_1

    :cond_3
    iget-object v9, v0, LR0/c;->f:Landroid/graphics/Outline;

    if-eqz v9, :cond_4

    invoke-virtual {v9}, Landroid/graphics/Outline;->setEmpty()V

    :cond_4
    iput-boolean v12, v0, LR0/c;->n:Z

    move-object v11, v4

    goto :goto_3

    :cond_5
    :goto_1
    iget-object v11, v0, LR0/c;->f:Landroid/graphics/Outline;

    if-nez v11, :cond_6

    new-instance v11, Landroid/graphics/Outline;

    invoke-direct {v11}, Landroid/graphics/Outline;-><init>()V

    iput-object v11, v0, LR0/c;->f:Landroid/graphics/Outline;

    :cond_6
    const/16 v13, 0x1e

    if-lt v10, v13, :cond_7

    invoke-static {v11, v9}, LL2/h;->n(Landroid/graphics/Outline;Landroid/graphics/Path;)V

    goto :goto_2

    :cond_7
    invoke-virtual {v11, v9}, Landroid/graphics/Outline;->setConvexPath(Landroid/graphics/Path;)V

    :goto_2
    invoke-virtual {v11}, Landroid/graphics/Outline;->canClip()Z

    move-result v9

    xor-int/2addr v9, v12

    iput-boolean v9, v0, LR0/c;->n:Z

    :goto_3
    iput-object v1, v0, LR0/c;->l:LO0/j;

    if-eqz v11, :cond_8

    invoke-interface {v3}, LR0/e;->c()F

    move-result v1

    invoke-virtual {v11, v1}, Landroid/graphics/Outline;->setAlpha(F)V

    move-object v4, v11

    :cond_8
    invoke-virtual {v8}, Landroid/graphics/RectF;->width()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v8}, Landroid/graphics/RectF;->height()F

    move-result v8

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    int-to-long v9, v1

    shl-long/2addr v9, v7

    int-to-long v7, v8

    and-long/2addr v5, v7

    or-long/2addr v5, v9

    invoke-interface {v3, v4, v5, v6}, LR0/e;->G(Landroid/graphics/Outline;J)V

    iget-boolean v1, v0, LR0/c;->n:Z

    if-eqz v1, :cond_9

    iget-boolean v1, v0, LR0/c;->w:Z

    if-eqz v1, :cond_9

    invoke-interface {v3, v2}, LR0/e;->w(Z)V

    invoke-interface {v3}, LR0/e;->M()V

    goto/16 :goto_5

    :cond_9
    iget-boolean v1, v0, LR0/c;->w:Z

    invoke-interface {v3, v1}, LR0/e;->w(Z)V

    goto/16 :goto_5

    :cond_a
    iget-boolean v1, v0, LR0/c;->w:Z

    invoke-interface {v3, v1}, LR0/e;->w(Z)V

    iget-object v1, v0, LR0/c;->f:Landroid/graphics/Outline;

    if-nez v1, :cond_b

    new-instance v1, Landroid/graphics/Outline;

    invoke-direct {v1}, Landroid/graphics/Outline;-><init>()V

    iput-object v1, v0, LR0/c;->f:Landroid/graphics/Outline;

    :cond_b
    iget-wide v8, v0, LR0/c;->u:J

    invoke-static {v8, v9}, LO3/C;->a(J)J

    move-result-wide v8

    iget-wide v10, v0, LR0/c;->h:J

    iget-wide v12, v0, LR0/c;->i:J

    const-wide v14, 0x7fc000007fc00000L    # 2.247117487993712E307

    cmp-long v4, v12, v14

    if-nez v4, :cond_c

    goto :goto_4

    :cond_c
    move-wide v8, v12

    :goto_4
    shr-long v12, v10, v7

    long-to-int v4, v12

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v12

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    and-long/2addr v10, v5

    long-to-int v10, v10

    invoke-static {v10}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v11

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    shr-long v13, v8, v7

    long-to-int v14, v13

    invoke-static {v14}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v13

    add-float/2addr v13, v4

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v10}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v10

    and-long/2addr v8, v5

    long-to-int v15, v8

    invoke-static {v15}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    add-float/2addr v8, v10

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v13

    iget v10, v0, LR0/c;->j:F

    move-object v8, v1

    move v9, v12

    move/from16 v16, v10

    move v10, v11

    move v11, v4

    move v12, v13

    move/from16 v13, v16

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V

    invoke-interface {v3}, LR0/e;->c()F

    move-result v4

    invoke-virtual {v1, v4}, Landroid/graphics/Outline;->setAlpha(F)V

    invoke-static {v14}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v15}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    int-to-long v9, v4

    shl-long/2addr v9, v7

    int-to-long v7, v8

    and-long v4, v7, v5

    or-long/2addr v4, v9

    invoke-interface {v3, v1, v4, v5}, LR0/e;->G(Landroid/graphics/Outline;J)V

    :cond_d
    :goto_5
    iput-boolean v2, v0, LR0/c;->g:Z

    return-void
.end method

.method public final b()V
    .locals 15

    iget-boolean v0, p0, LR0/c;->s:Z

    if-eqz v0, :cond_6

    iget v0, p0, LR0/c;->q:I

    if-nez v0, :cond_6

    iget-object v0, p0, LR0/c;->r:LR0/a;

    iget-object v1, v0, LR0/a;->b:Ljava/lang/Object;

    check-cast v1, LR0/c;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, LR0/c;->e()V

    const/4 v1, 0x0

    iput-object v1, v0, LR0/a;->b:Ljava/lang/Object;

    :cond_0
    iget-object v0, v0, LR0/a;->d:Ljava/lang/Object;

    check-cast v0, LO/M;

    if-eqz v0, :cond_5

    iget-object v1, v0, LO/M;->b:[Ljava/lang/Object;

    iget-object v2, v0, LO/M;->a:[J

    array-length v3, v2

    add-int/lit8 v3, v3, -0x2

    if-ltz v3, :cond_4

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    aget-wide v6, v2, v5

    not-long v8, v6

    const/4 v10, 0x7

    shl-long/2addr v8, v10

    and-long/2addr v8, v6

    const-wide v10, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v8, v10

    cmp-long v8, v8, v10

    if-eqz v8, :cond_3

    sub-int v8, v5, v3

    not-int v8, v8

    ushr-int/lit8 v8, v8, 0x1f

    const/16 v9, 0x8

    rsub-int/lit8 v8, v8, 0x8

    move v10, v4

    :goto_1
    if-ge v10, v8, :cond_2

    const-wide/16 v11, 0xff

    and-long/2addr v11, v6

    const-wide/16 v13, 0x80

    cmp-long v11, v11, v13

    if-gez v11, :cond_1

    shl-int/lit8 v11, v5, 0x3

    add-int/2addr v11, v10

    aget-object v11, v1, v11

    check-cast v11, LR0/c;

    invoke-virtual {v11}, LR0/c;->e()V

    :cond_1
    shr-long/2addr v6, v9

    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :cond_2
    if-ne v8, v9, :cond_4

    :cond_3
    if-eq v5, v3, :cond_4

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_4
    invoke-virtual {v0}, LO/M;->b()V

    :cond_5
    iget-object v0, p0, LR0/c;->a:LR0/e;

    invoke-interface {v0}, LR0/e;->M()V

    :cond_6
    return-void
.end method

.method public final c(LQ0/d;)V
    .locals 17

    move-object/from16 v0, p0

    const/4 v1, 0x1

    iget-object v2, v0, LR0/c;->r:LR0/a;

    iget-object v3, v2, LR0/a;->b:Ljava/lang/Object;

    check-cast v3, LR0/c;

    iput-object v3, v2, LR0/a;->c:Ljava/lang/Object;

    iget-object v3, v2, LR0/a;->d:Ljava/lang/Object;

    check-cast v3, LO/M;

    if-eqz v3, :cond_1

    invoke-virtual {v3}, LO/M;->h()Z

    move-result v4

    if-eqz v4, :cond_1

    iget-object v4, v2, LR0/a;->e:Ljava/lang/Object;

    check-cast v4, LO/M;

    if-nez v4, :cond_0

    sget-object v4, LO/U;->a:LO/M;

    new-instance v4, LO/M;

    invoke-direct {v4}, LO/M;-><init>()V

    iput-object v4, v2, LR0/a;->e:Ljava/lang/Object;

    :cond_0
    invoke-virtual {v4, v3}, LO/M;->j(LO/M;)V

    invoke-virtual {v3}, LO/M;->b()V

    :cond_1
    iput-boolean v1, v2, LR0/a;->a:Z

    iget-object v3, v0, LR0/c;->d:LK4/c;

    move-object/from16 v4, p1

    invoke-interface {v3, v4}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x0

    iput-boolean v3, v2, LR0/a;->a:Z

    iget-object v4, v2, LR0/a;->c:Ljava/lang/Object;

    check-cast v4, LR0/c;

    if-eqz v4, :cond_2

    invoke-virtual {v4}, LR0/c;->e()V

    :cond_2
    iget-object v2, v2, LR0/a;->e:Ljava/lang/Object;

    check-cast v2, LO/M;

    if-eqz v2, :cond_7

    invoke-virtual {v2}, LO/M;->h()Z

    move-result v4

    if-eqz v4, :cond_7

    iget-object v4, v2, LO/M;->b:[Ljava/lang/Object;

    iget-object v5, v2, LO/M;->a:[J

    array-length v6, v5

    add-int/lit8 v6, v6, -0x2

    if-ltz v6, :cond_6

    move v7, v3

    :goto_0
    aget-wide v8, v5, v7

    not-long v10, v8

    const/4 v12, 0x7

    shl-long/2addr v10, v12

    and-long/2addr v10, v8

    const-wide v12, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v10, v12

    cmp-long v10, v10, v12

    if-eqz v10, :cond_5

    sub-int v10, v7, v6

    not-int v10, v10

    ushr-int/lit8 v10, v10, 0x1f

    const/16 v11, 0x8

    rsub-int/lit8 v10, v10, 0x8

    move v12, v3

    :goto_1
    if-ge v12, v10, :cond_4

    const-wide/16 v13, 0xff

    and-long/2addr v13, v8

    const-wide/16 v15, 0x80

    cmp-long v13, v13, v15

    if-gez v13, :cond_3

    shl-int/lit8 v13, v7, 0x3

    add-int/2addr v13, v12

    aget-object v13, v4, v13

    check-cast v13, LR0/c;

    invoke-virtual {v13}, LR0/c;->e()V

    :cond_3
    shr-long/2addr v8, v11

    add-int/2addr v12, v1

    goto :goto_1

    :cond_4
    if-ne v10, v11, :cond_6

    :cond_5
    if-eq v7, v6, :cond_6

    add-int/2addr v7, v1

    goto :goto_0

    :cond_6
    invoke-virtual {v2}, LO/M;->b()V

    :cond_7
    return-void
.end method

.method public final d()LO0/q;
    .locals 14

    iget-object v0, p0, LR0/c;->k:LO0/q;

    iget-object v1, p0, LR0/c;->l:LO0/j;

    if-eqz v0, :cond_0

    goto/16 :goto_2

    :cond_0
    if-eqz v1, :cond_1

    new-instance v0, LO0/H;

    invoke-direct {v0, v1}, LO0/H;-><init>(LO0/j;)V

    iput-object v0, p0, LR0/c;->k:LO0/q;

    goto :goto_2

    :cond_1
    iget-wide v0, p0, LR0/c;->u:J

    invoke-static {v0, v1}, LO3/C;->a(J)J

    move-result-wide v0

    iget-wide v2, p0, LR0/c;->h:J

    iget-wide v4, p0, LR0/c;->i:J

    const-wide v6, 0x7fc000007fc00000L    # 2.247117487993712E307

    cmp-long v6, v4, v6

    if-nez v6, :cond_2

    goto :goto_0

    :cond_2
    move-wide v0, v4

    :goto_0
    const/16 v4, 0x20

    shr-long v5, v2, v4

    long-to-int v5, v5

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    const-wide v7, 0xffffffffL

    and-long/2addr v2, v7

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    shr-long v9, v0, v4

    long-to-int v3, v9

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    add-float/2addr v3, v6

    and-long/2addr v0, v7

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    add-float v9, v0, v2

    iget v0, p0, LR0/c;->j:F

    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-lez v1, :cond_3

    new-instance v1, LO0/J;

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    int-to-long v10, v5

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v12, v0

    shl-long v4, v10, v4

    and-long/2addr v7, v12

    or-long v10, v4, v7

    move v7, v2

    move v8, v3

    invoke-static/range {v6 .. v11}, LO3/Z2;->a(FFFFJ)LN0/d;

    move-result-object v0

    invoke-direct {v1, v0}, LO0/J;-><init>(LN0/d;)V

    move-object v0, v1

    goto :goto_1

    :cond_3
    new-instance v0, LO0/I;

    new-instance v1, LN0/c;

    invoke-direct {v1, v6, v2, v3, v9}, LN0/c;-><init>(FFFF)V

    invoke-direct {v0, v1}, LO0/I;-><init>(LN0/c;)V

    :goto_1
    iput-object v0, p0, LR0/c;->k:LO0/q;

    :goto_2
    return-object v0
.end method

.method public final e()V
    .locals 1

    iget v0, p0, LR0/c;->q:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, LR0/c;->q:I

    invoke-virtual {p0}, LR0/c;->b()V

    return-void
.end method

.method public final f(LD1/c;LD1/m;JLK4/c;)V
    .locals 6

    iget-wide v0, p0, LR0/c;->u:J

    invoke-static {v0, v1, p3, p4}, LD1/l;->a(JJ)Z

    move-result v0

    iget-object v1, p0, LR0/c;->a:LR0/e;

    if-nez v0, :cond_0

    iput-wide p3, p0, LR0/c;->u:J

    iget-wide v2, p0, LR0/c;->t:J

    const/16 v0, 0x20

    shr-long v4, v2, v0

    long-to-int v0, v4

    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    long-to-int v2, v2

    invoke-interface {v1, v0, v2, p3, p4}, LR0/e;->A(IIJ)V

    iget-wide p3, p0, LR0/c;->i:J

    const-wide v2, 0x7fc000007fc00000L    # 2.247117487993712E307

    cmp-long p3, p3, v2

    if-nez p3, :cond_0

    const/4 p3, 0x1

    iput-boolean p3, p0, LR0/c;->g:Z

    invoke-virtual {p0}, LR0/c;->a()V

    :cond_0
    iput-object p1, p0, LR0/c;->b:LD1/c;

    iput-object p2, p0, LR0/c;->c:LD1/m;

    iput-object p5, p0, LR0/c;->d:LK4/c;

    iget-object p3, p0, LR0/c;->e:LG1/e;

    invoke-interface {v1, p1, p2, p0, p3}, LR0/e;->C(LD1/c;LD1/m;LR0/c;LG1/e;)V

    return-void
.end method

.method public final g(F)V
    .locals 2

    iget-object v0, p0, LR0/c;->a:LR0/e;

    invoke-interface {v0}, LR0/e;->c()F

    move-result v1

    cmpg-float v1, v1, p1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {v0, p1}, LR0/e;->f(F)V

    :goto_0
    return-void
.end method

.method public final h(JJF)V
    .locals 2

    iget-wide v0, p0, LR0/c;->h:J

    invoke-static {v0, v1, p1, p2}, LN0/b;->c(JJ)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-wide v0, p0, LR0/c;->i:J

    invoke-static {v0, v1, p3, p4}, LN0/e;->a(JJ)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, LR0/c;->j:F

    cmpg-float v0, v0, p5

    if-nez v0, :cond_0

    iget-object v0, p0, LR0/c;->l:LO0/j;

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, LR0/c;->k:LO0/q;

    iput-object v0, p0, LR0/c;->l:LO0/j;

    const/4 v0, 0x1

    iput-boolean v0, p0, LR0/c;->g:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, LR0/c;->n:Z

    iput-wide p1, p0, LR0/c;->h:J

    iput-wide p3, p0, LR0/c;->i:J

    iput p5, p0, LR0/c;->j:F

    invoke-virtual {p0}, LR0/c;->a()V

    :cond_1
    return-void
.end method
