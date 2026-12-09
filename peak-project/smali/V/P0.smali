.class public final LV/P0;
.super LV/T;
.source "SourceFile"

# interfaces
.implements LY0/d;
.implements Lg1/B0;
.implements Lg1/l;


# instance fields
.field public h0:LT/r;

.field public i0:LV/n;

.field public final j0:LZ0/d;

.field public final k0:LV/A0;

.field public final l0:LV/n;

.field public final m0:LV/X0;

.field public final n0:LV/H0;

.field public final o0:LV/i;

.field public p0:LE0/a;

.field public q0:LV/O0;

.field public r0:LV/u0;


# direct methods
.method public constructor <init>(LT/r;LV/c;LV/n;LV/v0;LV/Q0;LW/i;ZZ)V
    .locals 14

    move-object v9, p0

    move-object/from16 v10, p4

    move/from16 v11, p7

    sget-object v0, Landroidx/compose/foundation/gestures/a;->a:LR/F0;

    move-object/from16 v1, p6

    invoke-direct {p0, v0, v11, v1, v10}, LV/T;-><init>(LK4/c;ZLW/i;LV/v0;)V

    move-object v0, p1

    iput-object v0, v9, LV/P0;->h0:LT/r;

    move-object/from16 v0, p3

    iput-object v0, v9, LV/P0;->i0:LV/n;

    new-instance v12, LZ0/d;

    invoke-direct {v12}, LZ0/d;-><init>()V

    iput-object v12, v9, LV/P0;->j0:LZ0/d;

    new-instance v0, LV/A0;

    invoke-direct {v0}, LH0/p;-><init>()V

    iput-boolean v11, v0, LV/A0;->W:Z

    invoke-virtual {p0, v0}, Lg1/n;->k1(Lg1/m;)Lg1/m;

    iput-object v0, v9, LV/P0;->k0:LV/A0;

    new-instance v0, LV/n;

    sget-object v1, Landroidx/compose/foundation/gestures/a;->d:LV/D0;

    new-instance v2, Lq3/i;

    invoke-direct {v2, v1}, Lq3/i;-><init>(LD1/c;)V

    new-instance v1, LR/w;

    invoke-direct {v1, v2}, LR/w;-><init>(LR/B;)V

    invoke-direct {v0, v1}, LV/n;-><init>(LR/w;)V

    iput-object v0, v9, LV/P0;->l0:LV/n;

    iget-object v2, v9, LV/P0;->h0:LT/r;

    iget-object v1, v9, LV/P0;->i0:LV/n;

    if-nez v1, :cond_0

    move-object v3, v0

    goto :goto_0

    :cond_0
    move-object v3, v1

    :goto_0
    new-instance v13, LV/X0;

    new-instance v8, LA2/e;

    const/16 v0, 0xc

    invoke-direct {v8, v0, p0}, LA2/e;-><init>(ILjava/lang/Object;)V

    move-object v0, v13

    move-object/from16 v1, p5

    move-object/from16 v4, p4

    move/from16 v5, p8

    move-object v6, v12

    move-object v7, p0

    invoke-direct/range {v0 .. v8}, LV/X0;-><init>(LV/Q0;LT/r;LV/n;LV/v0;ZLZ0/d;LV/P0;LA2/e;)V

    iput-object v13, v9, LV/P0;->m0:LV/X0;

    new-instance v0, LV/H0;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v13, v11}, LV/H0;-><init>(ILjava/lang/Object;Z)V

    iput-object v0, v9, LV/P0;->n0:LV/H0;

    new-instance v1, LV/i;

    move-object/from16 v2, p2

    move/from16 v3, p8

    invoke-direct {v1, v10, v13, v3, v2}, LV/i;-><init>(LV/v0;LV/X0;ZLV/c;)V

    invoke-virtual {p0, v1}, Lg1/n;->k1(Lg1/m;)Lg1/m;

    iput-object v1, v9, LV/P0;->o0:LV/i;

    new-instance v2, LZ0/g;

    invoke-direct {v2, v0, v12}, LZ0/g;-><init>(LZ0/a;LZ0/d;)V

    invoke-virtual {p0, v2}, Lg1/n;->k1(Lg1/m;)Lg1/m;

    new-instance v0, LM0/v;

    const/4 v2, 0x4

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v2}, LM0/v;-><init>(ILK4/e;I)V

    invoke-virtual {p0, v0}, Lg1/n;->k1(Lg1/m;)Lg1/m;

    new-instance v0, Lc0/g;

    invoke-direct {v0}, LH0/p;-><init>()V

    iput-object v1, v0, Lc0/g;->W:LV/i;

    invoke-virtual {p0, v0}, Lg1/n;->k1(Lg1/m;)Lg1/m;

    new-instance v0, LT/O;

    new-instance v1, LE0/e;

    const/16 v2, 0xb

    invoke-direct {v1, v2, p0}, LE0/e;-><init>(ILjava/lang/Object;)V

    invoke-direct {v0}, LH0/p;-><init>()V

    iput-object v1, v0, LT/O;->W:LE0/e;

    invoke-virtual {p0, v0}, Lg1/n;->k1(Lg1/m;)Lg1/m;

    return-void
.end method


# virtual methods
.method public final G(Landroid/view/KeyEvent;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public final M(Landroid/view/KeyEvent;)Z
    .locals 11

    iget-boolean v0, p0, LV/T;->a0:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    invoke-static {p1}, LY0/c;->a(Landroid/view/KeyEvent;)J

    move-result-wide v2

    sget-wide v4, LY0/a;->n:J

    invoke-static {v2, v3, v4, v5}, LY0/a;->a(JJ)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    invoke-static {v0}, LO3/j4;->a(I)J

    move-result-wide v2

    sget-wide v4, LY0/a;->m:J

    invoke-static {v2, v3, v4, v5}, LY0/a;->a(JJ)Z

    move-result v0

    if-eqz v0, :cond_5

    :cond_0
    invoke-static {p1}, LY0/c;->b(Landroid/view/KeyEvent;)I

    move-result v0

    const/4 v2, 0x2

    invoke-static {v0, v2}, LO3/i4;->a(II)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {p1}, Landroid/view/KeyEvent;->isCtrlPressed()Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, LV/P0;->m0:LV/X0;

    iget-object v0, v0, LV/X0;->d:LV/v0;

    sget-object v2, LV/v0;->I:LV/v0;

    const/4 v3, 0x1

    if-ne v0, v2, :cond_1

    move v1, v3

    :cond_1
    const/4 v0, 0x0

    iget-object v2, p0, LV/P0;->o0:LV/i;

    const/16 v4, 0x20

    const-wide v5, 0xffffffffL

    if-eqz v1, :cond_3

    iget-wide v1, v2, LV/i;->e0:J

    and-long/2addr v1, v5

    long-to-int v1, v1

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    invoke-static {p1}, LO3/j4;->a(I)J

    move-result-wide v7

    sget-wide v9, LY0/a;->m:J

    invoke-static {v7, v8, v9, v10}, LY0/a;->a(JJ)Z

    move-result p1

    if-eqz p1, :cond_2

    int-to-float p1, v1

    goto :goto_0

    :cond_2
    int-to-float p1, v1

    neg-float p1, p1

    :goto_0
    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v0, v0

    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    int-to-long v7, p1

    shl-long/2addr v0, v4

    :goto_1
    and-long v4, v7, v5

    or-long/2addr v0, v4

    goto :goto_3

    :cond_3
    iget-wide v1, v2, LV/i;->e0:J

    shr-long/2addr v1, v4

    long-to-int v1, v1

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    invoke-static {p1}, LO3/j4;->a(I)J

    move-result-wide v7

    sget-wide v9, LY0/a;->m:J

    invoke-static {v7, v8, v9, v10}, LY0/a;->a(JJ)Z

    move-result p1

    if-eqz p1, :cond_4

    int-to-float p1, v1

    goto :goto_2

    :cond_4
    int-to-float p1, v1

    neg-float p1, p1

    :goto_2
    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    int-to-long v1, p1

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    int-to-long v7, p1

    shl-long v0, v1, v4

    goto :goto_1

    :goto_3
    invoke-virtual {p0}, LH0/p;->Y0()LU4/w;

    move-result-object p1

    new-instance v2, LV/L0;

    const/4 v4, 0x0

    invoke-direct {v2, p0, v0, v1, v4}, LV/L0;-><init>(LV/P0;JLB4/d;)V

    const/4 v0, 0x3

    invoke-static {p1, v4, v4, v2, v0}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    move v1, v3

    :cond_5
    return v1
.end method

.method public final O(Lo1/j;)V
    .locals 4

    iget-boolean v0, p0, LV/T;->a0:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, LV/P0;->p0:LE0/a;

    if-eqz v0, :cond_0

    iget-object v0, p0, LV/P0;->q0:LV/O0;

    if-nez v0, :cond_1

    :cond_0
    new-instance v0, LE0/a;

    const/4 v2, 0x3

    invoke-direct {v0, v2, p0}, LE0/a;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, LV/P0;->p0:LE0/a;

    new-instance v0, LV/O0;

    invoke-direct {v0, p0, v1}, LV/O0;-><init>(LV/P0;LB4/d;)V

    iput-object v0, p0, LV/P0;->q0:LV/O0;

    :cond_1
    iget-object v0, p0, LV/P0;->p0:LE0/a;

    if-eqz v0, :cond_2

    sget-object v2, Lo1/v;->a:[LQ4/h;

    sget-object v2, Lo1/i;->d:Lo1/w;

    new-instance v3, Lo1/a;

    invoke-direct {v3, v1, v0}, Lo1/a;-><init>(Ljava/lang/String;Lx4/c;)V

    invoke-virtual {p1, v2, v3}, Lo1/j;->g(Lo1/w;Ljava/lang/Object;)V

    :cond_2
    iget-object v0, p0, LV/P0;->q0:LV/O0;

    if-eqz v0, :cond_3

    sget-object v1, Lo1/v;->a:[LQ4/h;

    sget-object v1, Lo1/i;->e:Lo1/w;

    invoke-virtual {p1, v1, v0}, Lo1/j;->g(Lo1/w;Ljava/lang/Object;)V

    :cond_3
    return-void
.end method

.method public final P0(La1/j;La1/k;J)V
    .locals 18

    move-object/from16 v8, p0

    move-object/from16 v9, p1

    move-object/from16 v10, p2

    iget-object v0, v9, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v1

    const/4 v11, 0x0

    move v2, v11

    :goto_0
    if-ge v2, v1, :cond_1

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La1/r;

    iget-object v4, v8, LV/T;->Z:LK4/c;

    invoke-interface {v4, v3}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-super/range {p0 .. p4}, LV/T;->P0(La1/j;La1/k;J)V

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    iget-boolean v0, v8, LV/T;->a0:Z

    if-eqz v0, :cond_c

    sget-object v0, La1/k;->I:La1/k;

    const/4 v12, 0x6

    if-ne v10, v0, :cond_3

    iget v0, v9, La1/j;->e:I

    invoke-static {v0, v12}, La1/q;->d(II)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, v8, LV/P0;->r0:LV/u0;

    if-nez v0, :cond_2

    new-instance v13, LV/u0;

    new-instance v14, Lq3/i;

    invoke-static/range {p0 .. p0}, Lg1/f;->A(Lg1/m;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    const/16 v1, 0xc

    invoke-direct {v14, v1, v0}, Lq3/i;-><init>(ILjava/lang/Object;)V

    new-instance v15, LD0/f;

    const-class v3, LV/P0;

    const-string v4, "onWheelScrollStopped"

    const/4 v1, 0x2

    const-string v5, "onWheelScrollStopped-TH1AsA0(J)V"

    const/4 v6, 0x4

    const/4 v7, 0x1

    move-object v0, v15

    move-object/from16 v2, p0

    invoke-direct/range {v0 .. v7}, LD0/f;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;II)V

    invoke-static/range {p0 .. p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v0

    iget-object v0, v0, Lg1/I;->f0:LD1/c;

    iget-object v1, v8, LV/P0;->m0:LV/X0;

    invoke-direct {v13, v1, v14, v15, v0}, LV/u0;-><init>(LV/X0;Lq3/i;LD0/f;LD1/c;)V

    iput-object v13, v8, LV/P0;->r0:LV/u0;

    :cond_2
    iget-object v0, v8, LV/P0;->r0:LV/u0;

    if-eqz v0, :cond_3

    invoke-virtual/range {p0 .. p0}, LH0/p;->Y0()LU4/w;

    move-result-object v1

    iget-object v2, v0, LV/u0;->g:Ljava/lang/Object;

    check-cast v2, LU4/o0;

    if-nez v2, :cond_3

    new-instance v2, LV/q0;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v3}, LV/q0;-><init>(LV/u0;LB4/d;)V

    const/4 v4, 0x3

    invoke-static {v1, v3, v3, v2, v4}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    move-result-object v1

    iput-object v1, v0, LV/u0;->g:Ljava/lang/Object;

    :cond_3
    iget-object v0, v8, LV/P0;->r0:LV/u0;

    if-eqz v0, :cond_c

    sget-object v1, La1/k;->J:La1/k;

    if-ne v10, v1, :cond_c

    iget v1, v9, La1/j;->e:I

    invoke-static {v1, v12}, La1/q;->d(II)Z

    move-result v1

    if-eqz v1, :cond_c

    iget-object v1, v9, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v2

    move v3, v11

    :goto_2
    if-ge v3, v2, :cond_5

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La1/r;

    invoke-virtual {v4}, La1/r;->b()Z

    move-result v4

    if-eqz v4, :cond_4

    goto/16 :goto_9

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_5
    iget-object v2, v0, LV/u0;->e:Ljava/lang/Object;

    check-cast v2, LD1/c;

    iget-object v3, v0, LV/u0;->c:Ljava/lang/Object;

    check-cast v3, Lq3/i;

    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    iget-object v3, v3, Lq3/i;->J:Ljava/lang/Object;

    check-cast v3, Landroid/view/ViewConfiguration;

    const/16 v5, 0x40

    const/16 v6, 0x1a

    if-le v4, v6, :cond_6

    invoke-virtual {v3}, Landroid/view/ViewConfiguration;->getScaledVerticalScrollFactor()F

    move-result v7

    goto :goto_3

    :cond_6
    int-to-float v7, v5

    invoke-interface {v2, v7}, LD1/c;->o0(F)F

    move-result v7

    :goto_3
    neg-float v7, v7

    if-le v4, v6, :cond_7

    invoke-virtual {v3}, Landroid/view/ViewConfiguration;->getScaledHorizontalScrollFactor()F

    move-result v2

    goto :goto_4

    :cond_7
    int-to-float v3, v5

    invoke-interface {v2, v3}, LD1/c;->o0(F)F

    move-result v2

    :goto_4
    neg-float v2, v2

    new-instance v3, LN0/b;

    const-wide/16 v4, 0x0

    invoke-direct {v3, v4, v5}, LN0/b;-><init>(J)V

    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v4

    move v5, v11

    :goto_5
    iget-wide v9, v3, LN0/b;->a:J

    if-ge v5, v4, :cond_8

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La1/r;

    iget-wide v12, v3, La1/r;->j:J

    invoke-static {v9, v10, v12, v13}, LN0/b;->h(JJ)J

    move-result-wide v9

    new-instance v3, LN0/b;

    invoke-direct {v3, v9, v10}, LN0/b;-><init>(J)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    :cond_8
    const/16 v3, 0x20

    shr-long v4, v9, v3

    long-to-int v4, v4

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    mul-float/2addr v4, v2

    const-wide v5, 0xffffffffL

    and-long/2addr v9, v5

    long-to-int v2, v9

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    mul-float/2addr v2, v7

    invoke-static {v4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v4

    int-to-long v9, v4

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v12, v2

    shl-long v2, v9, v3

    and-long v4, v12, v5

    or-long v13, v2, v4

    iget-object v2, v0, LV/u0;->b:Ljava/lang/Object;

    check-cast v2, LV/X0;

    invoke-virtual {v2, v13, v14}, LV/X0;->e(J)J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, LV/X0;->g(J)F

    move-result v3

    const/4 v4, 0x0

    cmpg-float v5, v3, v4

    if-nez v5, :cond_9

    move v2, v11

    goto :goto_6

    :cond_9
    cmpl-float v3, v3, v4

    if-lez v3, :cond_a

    iget-object v2, v2, LV/X0;->a:LV/Q0;

    invoke-interface {v2}, LV/Q0;->a()Z

    move-result v2

    goto :goto_6

    :cond_a
    iget-object v2, v2, LV/X0;->a:LV/Q0;

    invoke-interface {v2}, LV/Q0;->c()Z

    move-result v2

    :goto_6
    if-eqz v2, :cond_b

    new-instance v2, LV/i0;

    invoke-static {v1}, Ly4/l;->q(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La1/r;

    iget-wide v3, v3, La1/r;->b:J

    const/16 v17, 0x0

    move-object v12, v2

    move-wide v15, v3

    invoke-direct/range {v12 .. v17}, LV/i0;-><init>(JJZ)V

    iget-object v0, v0, LV/u0;->f:Ljava/lang/Object;

    check-cast v0, LW4/c;

    invoke-interface {v0, v2}, LW4/q;->e(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, LW4/i;

    xor-int/lit8 v0, v0, 0x1

    goto :goto_7

    :cond_b
    iget-boolean v0, v0, LV/u0;->a:Z

    :goto_7
    if-eqz v0, :cond_c

    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v0

    :goto_8
    if-ge v11, v0, :cond_c

    invoke-interface {v1, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La1/r;

    invoke-virtual {v2}, La1/r;->a()V

    add-int/lit8 v11, v11, 0x1

    goto :goto_8

    :cond_c
    :goto_9
    return-void
.end method

.method public final Z0()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final c()V
    .locals 3

    invoke-virtual {p0}, LV/T;->v0()V

    iget-boolean v0, p0, LH0/p;->V:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v0

    iget-object v0, v0, Lg1/I;->f0:LD1/c;

    iget-object v1, p0, LV/P0;->l0:LV/n;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Lq3/i;

    invoke-direct {v2, v0}, Lq3/i;-><init>(LD1/c;)V

    new-instance v0, LR/w;

    invoke-direct {v0, v2}, LR/w;-><init>(LR/B;)V

    iput-object v0, v1, LV/n;->a:LR/w;

    :goto_0
    iget-object v0, p0, LV/P0;->r0:LV/u0;

    if-eqz v0, :cond_1

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v1

    iget-object v1, v1, Lg1/I;->f0:LD1/c;

    iput-object v1, v0, LV/u0;->e:Ljava/lang/Object;

    :cond_1
    return-void
.end method

.method public final c1()V
    .locals 3

    iget-boolean v0, p0, LH0/p;->V:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v0

    iget-object v0, v0, Lg1/I;->f0:LD1/c;

    iget-object v1, p0, LV/P0;->l0:LV/n;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Lq3/i;

    invoke-direct {v2, v0}, Lq3/i;-><init>(LD1/c;)V

    new-instance v0, LR/w;

    invoke-direct {v0, v2}, LR/w;-><init>(LR/B;)V

    iput-object v0, v1, LV/n;->a:LR/w;

    :goto_0
    iget-object v0, p0, LV/P0;->r0:LV/u0;

    if-eqz v0, :cond_1

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v1

    iget-object v1, v1, Lg1/I;->f0:LD1/c;

    iput-object v1, v0, LV/u0;->e:Ljava/lang/Object;

    :cond_1
    return-void
.end method

.method public final r1(LV/Q;LV/S;)Ljava/lang/Object;
    .locals 4

    sget-object v0, LT/l0;->J:LT/l0;

    new-instance v1, LV/I0;

    iget-object v2, p0, LV/P0;->m0:LV/X0;

    const/4 v3, 0x0

    invoke-direct {v1, p1, v2, v3}, LV/I0;-><init>(LV/Q;LV/X0;LB4/d;)V

    invoke-virtual {v2, v0, v1, p2}, LV/X0;->f(LT/l0;LK4/e;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final s1(J)V
    .locals 0

    return-void
.end method

.method public final t1(J)V
    .locals 3

    iget-object v0, p0, LV/P0;->j0:LZ0/d;

    invoke-virtual {v0}, LZ0/d;->c()LU4/w;

    move-result-object v0

    new-instance v1, LV/J0;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, p2, v2}, LV/J0;-><init>(LV/P0;JLB4/d;)V

    const/4 p1, 0x3

    invoke-static {v0, v2, v2, v1, p1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    return-void
.end method

.method public final u1()Z
    .locals 5

    iget-object v0, p0, LV/P0;->m0:LV/X0;

    iget-object v1, v0, LV/X0;->a:LV/Q0;

    invoke-interface {v1}, LV/Q0;->e()Z

    move-result v1

    if-nez v1, :cond_8

    iget-object v0, v0, LV/X0;->b:LT/r;

    if-eqz v0, :cond_7

    iget-object v0, v0, LT/r;->c:LT/J;

    iget-object v1, v0, LT/J;->d:Landroid/widget/EdgeEffect;

    const/16 v2, 0x1f

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v4, v2, :cond_0

    invoke-static {v1}, LK1/g;->b(Landroid/widget/EdgeEffect;)F

    move-result v1

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    cmpg-float v1, v1, v3

    if-nez v1, :cond_8

    :cond_1
    iget-object v1, v0, LT/J;->e:Landroid/widget/EdgeEffect;

    if-eqz v1, :cond_3

    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v4, v2, :cond_2

    invoke-static {v1}, LK1/g;->b(Landroid/widget/EdgeEffect;)F

    move-result v1

    goto :goto_1

    :cond_2
    move v1, v3

    :goto_1
    cmpg-float v1, v1, v3

    if-nez v1, :cond_8

    :cond_3
    iget-object v1, v0, LT/J;->f:Landroid/widget/EdgeEffect;

    if-eqz v1, :cond_5

    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v4, v2, :cond_4

    invoke-static {v1}, LK1/g;->b(Landroid/widget/EdgeEffect;)F

    move-result v1

    goto :goto_2

    :cond_4
    move v1, v3

    :goto_2
    cmpg-float v1, v1, v3

    if-nez v1, :cond_8

    :cond_5
    iget-object v0, v0, LT/J;->g:Landroid/widget/EdgeEffect;

    if-eqz v0, :cond_7

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v1, v2, :cond_6

    invoke-static {v0}, LK1/g;->b(Landroid/widget/EdgeEffect;)F

    move-result v0

    goto :goto_3

    :cond_6
    move v0, v3

    :goto_3
    cmpg-float v0, v0, v3

    if-nez v0, :cond_8

    :cond_7
    const/4 v0, 0x0

    goto :goto_4

    :cond_8
    const/4 v0, 0x1

    :goto_4
    return v0
.end method

.method public final w1(LT/r;LV/c;LV/n;LV/v0;LV/Q0;LW/i;ZZ)V
    .locals 13

    move-object v6, p0

    move-object v0, p1

    move-object/from16 v1, p3

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    move/from16 v4, p7

    move/from16 v5, p8

    iget-boolean v7, v6, LV/T;->a0:Z

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-eq v7, v4, :cond_0

    iget-object v7, v6, LV/P0;->n0:LV/H0;

    iput-boolean v4, v7, LV/H0;->J:Z

    iget-object v7, v6, LV/P0;->k0:LV/A0;

    iput-boolean v4, v7, LV/A0;->W:Z

    move v7, v8

    goto :goto_0

    :cond_0
    move v7, v9

    :goto_0
    if-nez v1, :cond_1

    iget-object v10, v6, LV/P0;->l0:LV/n;

    goto :goto_1

    :cond_1
    move-object v10, v1

    :goto_1
    iget-object v11, v6, LV/P0;->m0:LV/X0;

    iget-object v12, v11, LV/X0;->a:LV/Q0;

    invoke-static {v12, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_2

    iput-object v3, v11, LV/X0;->a:LV/Q0;

    move v9, v8

    :cond_2
    iput-object v0, v11, LV/X0;->b:LT/r;

    iget-object v3, v11, LV/X0;->d:LV/v0;

    if-eq v3, v2, :cond_3

    iput-object v2, v11, LV/X0;->d:LV/v0;

    move v9, v8

    :cond_3
    iget-boolean v3, v11, LV/X0;->e:Z

    if-eq v3, v5, :cond_4

    iput-boolean v5, v11, LV/X0;->e:Z

    goto :goto_2

    :cond_4
    move v8, v9

    :goto_2
    iput-object v10, v11, LV/X0;->c:LV/n;

    iget-object v3, v6, LV/P0;->j0:LZ0/d;

    iput-object v3, v11, LV/X0;->f:LZ0/d;

    iget-object v3, v6, LV/P0;->o0:LV/i;

    iput-object v2, v3, LV/i;->W:LV/v0;

    iput-boolean v5, v3, LV/i;->Y:Z

    move-object v2, p2

    iput-object v2, v3, LV/i;->Z:LV/c;

    iput-object v0, v6, LV/P0;->h0:LT/r;

    iput-object v1, v6, LV/P0;->i0:LV/n;

    sget-object v1, Landroidx/compose/foundation/gestures/a;->a:LR/F0;

    iget-object v0, v11, LV/X0;->d:LV/v0;

    sget-object v2, LV/v0;->I:LV/v0;

    if-ne v0, v2, :cond_5

    move-object v5, v2

    goto :goto_3

    :cond_5
    sget-object v0, LV/v0;->J:LV/v0;

    move-object v5, v0

    :goto_3
    move-object v0, p0

    move/from16 v2, p7

    move-object/from16 v3, p6

    move-object v4, v5

    move v5, v8

    invoke-virtual/range {v0 .. v5}, LV/T;->v1(LK4/c;ZLW/i;LV/v0;Z)V

    if-eqz v7, :cond_6

    const/4 v0, 0x0

    iput-object v0, v6, LV/P0;->p0:LE0/a;

    iput-object v0, v6, LV/P0;->q0:LV/O0;

    invoke-static {p0}, Lg1/f;->o(Lg1/B0;)V

    :cond_6
    return-void
.end method
