.class public LT/B;
.super Lg1/n;
.source "SourceFile"

# interfaces
.implements Lg1/x0;
.implements LY0/d;
.implements Lg1/B0;
.implements Lg1/G0;
.implements Lg1/l;
.implements Lg1/n0;


# static fields
.field public static final r0:LT/r0;


# instance fields
.field public Y:LW/i;

.field public Z:LT/g0;

.field public a0:Z

.field public b0:Ljava/lang/String;

.field public c0:Lo1/g;

.field public d0:Z

.field public e0:LK4/a;

.field public final f0:LT/N;

.field public g0:LT/g0;

.field public h0:Lg1/m;

.field public i0:LW/k;

.field public j0:LW/f;

.field public final k0:LO/B;

.field public l0:J

.field public m0:LW/i;

.field public n0:Z

.field public o0:LU4/o0;

.field public final p0:LT/r0;

.field public q0:La1/r;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, LT/r0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, LT/B;->r0:LT/r0;

    return-void
.end method

.method public constructor <init>(LW/i;LT/g0;ZZLjava/lang/String;Lo1/g;LK4/a;)V
    .locals 8

    invoke-direct {p0}, Lg1/n;-><init>()V

    iput-object p1, p0, LT/B;->Y:LW/i;

    iput-object p2, p0, LT/B;->Z:LT/g0;

    iput-boolean p3, p0, LT/B;->a0:Z

    iput-object p5, p0, LT/B;->b0:Ljava/lang/String;

    iput-object p6, p0, LT/B;->c0:Lo1/g;

    iput-boolean p4, p0, LT/B;->d0:Z

    iput-object p7, p0, LT/B;->e0:LK4/a;

    new-instance p2, LT/N;

    new-instance p3, LT/d;

    const-string v5, "onFocusChange(Z)V"

    const/4 v6, 0x0

    const/4 v1, 0x1

    const-class v3, LT/B;

    const-string v4, "onFocusChange"

    const/4 v7, 0x0

    move-object v0, p3

    move-object v2, p0

    invoke-direct/range {v0 .. v7}, LT/d;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;II)V

    const/4 p4, 0x0

    invoke-direct {p2, p1, p4, p3}, LT/N;-><init>(LW/i;ILK4/c;)V

    iput-object p2, p0, LT/B;->f0:LT/N;

    sget p1, LO/q;->a:I

    new-instance p1, LO/B;

    const/4 p2, 0x6

    invoke-direct {p1, p2}, LO/B;-><init>(I)V

    iput-object p1, p0, LT/B;->k0:LO/B;

    const-wide/16 p1, 0x0

    iput-wide p1, p0, LT/B;->l0:J

    iget-object p1, p0, LT/B;->Y:LW/i;

    iput-object p1, p0, LT/B;->m0:LW/i;

    if-nez p1, :cond_0

    const/4 p4, 0x1

    :cond_0
    iput-boolean p4, p0, LT/B;->n0:Z

    sget-object p1, LT/B;->r0:LT/r0;

    iput-object p1, p0, LT/B;->p0:LT/r0;

    return-void
.end method


# virtual methods
.method public final A0()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public final G(Landroid/view/KeyEvent;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public final M(Landroid/view/KeyEvent;)Z
    .locals 22

    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, LT/B;->q1()V

    invoke-static/range {p1 .. p1}, LY0/c;->a(Landroid/view/KeyEvent;)J

    move-result-wide v1

    iget-boolean v3, v0, LT/B;->d0:Z

    const/4 v4, 0x3

    iget-object v5, v0, LT/B;->k0:LO/B;

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v3, :cond_1

    invoke-static/range {p1 .. p1}, LY0/c;->b(Landroid/view/KeyEvent;)I

    move-result v3

    const/4 v9, 0x2

    invoke-static {v3, v9}, LO3/i4;->a(II)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-static/range {p1 .. p1}, Landroidx/compose/foundation/a;->g(Landroid/view/KeyEvent;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v5, v1, v2}, LO/B;->b(J)Z

    move-result v3

    if-nez v3, :cond_0

    new-instance v3, LW/k;

    iget-wide v8, v0, LT/B;->l0:J

    invoke-direct {v3, v8, v9}, LW/k;-><init>(J)V

    invoke-virtual {v5, v1, v2, v3}, LO/B;->f(JLjava/lang/Object;)V

    iget-object v1, v0, LT/B;->Y:LW/i;

    if-eqz v1, :cond_8

    invoke-virtual/range {p0 .. p0}, LH0/p;->Y0()LU4/w;

    move-result-object v1

    new-instance v2, LT/k;

    invoke-direct {v2, v0, v3, v6}, LT/k;-><init>(LT/B;LW/k;LB4/d;)V

    invoke-static {v1, v6, v6, v2, v4}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    goto/16 :goto_4

    :cond_0
    const/4 v7, 0x0

    goto/16 :goto_4

    :cond_1
    iget-boolean v3, v0, LT/B;->d0:Z

    if-eqz v3, :cond_0

    invoke-static/range {p1 .. p1}, LY0/c;->b(Landroid/view/KeyEvent;)I

    move-result v3

    invoke-static {v3, v7}, LO3/i4;->a(II)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-static/range {p1 .. p1}, Landroidx/compose/foundation/a;->g(Landroid/view/KeyEvent;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v3

    const v9, -0x3361d2af    # -8.293031E7f

    mul-int/2addr v3, v9

    shl-int/lit8 v9, v3, 0x10

    xor-int/2addr v3, v9

    and-int/lit8 v9, v3, 0x7f

    iget v10, v5, LO/B;->d:I

    ushr-int/lit8 v3, v3, 0x7

    and-int/2addr v3, v10

    const/4 v11, 0x0

    :goto_0
    iget-object v12, v5, LO/B;->a:[J

    shr-int/lit8 v13, v3, 0x3

    and-int/lit8 v14, v3, 0x7

    shl-int/2addr v14, v4

    aget-wide v15, v12, v13

    ushr-long/2addr v15, v14

    add-int/2addr v13, v7

    aget-wide v17, v12, v13

    rsub-int/lit8 v12, v14, 0x40

    shl-long v12, v17, v12

    int-to-long v6, v14

    neg-long v6, v6

    const/16 v14, 0x3f

    shr-long/2addr v6, v14

    and-long/2addr v6, v12

    or-long/2addr v6, v15

    int-to-long v12, v9

    const-wide v14, 0x101010101010101L

    mul-long/2addr v12, v14

    xor-long/2addr v12, v6

    sub-long v14, v12, v14

    not-long v12, v12

    and-long/2addr v12, v14

    const-wide v14, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v12, v14

    :goto_1
    const-wide/16 v19, 0x0

    cmp-long v16, v12, v19

    if-eqz v16, :cond_3

    invoke-static {v12, v13}, Ljava/lang/Long;->numberOfTrailingZeros(J)I

    move-result v16

    shr-int/lit8 v16, v16, 0x3

    add-int v16, v3, v16

    and-int v16, v16, v10

    iget-object v8, v5, LO/B;->b:[J

    aget-wide v19, v8, v16

    cmp-long v8, v19, v1

    if-nez v8, :cond_2

    goto :goto_2

    :cond_2
    const-wide/16 v19, 0x1

    sub-long v19, v12, v19

    and-long v12, v12, v19

    goto :goto_1

    :cond_3
    not-long v12, v6

    const/4 v8, 0x6

    shl-long/2addr v12, v8

    and-long/2addr v6, v12

    and-long/2addr v6, v14

    cmp-long v6, v6, v19

    if-eqz v6, :cond_7

    const/16 v16, -0x1

    :goto_2
    if-ltz v16, :cond_4

    iget v1, v5, LO/B;->e:I

    const/4 v6, 0x1

    sub-int/2addr v1, v6

    iput v1, v5, LO/B;->e:I

    iget-object v1, v5, LO/B;->a:[J

    iget v2, v5, LO/B;->d:I

    shr-int/lit8 v3, v16, 0x3

    and-int/lit8 v7, v16, 0x7

    shl-int/2addr v7, v4

    aget-wide v8, v1, v3

    const-wide/16 v10, 0xff

    shl-long/2addr v10, v7

    not-long v10, v10

    and-long/2addr v8, v10

    const-wide/16 v10, 0xfe

    shl-long/2addr v10, v7

    or-long v7, v8, v10

    aput-wide v7, v1, v3

    add-int/lit8 v3, v16, -0x7

    and-int/2addr v3, v2

    and-int/lit8 v2, v2, 0x7

    add-int/2addr v3, v2

    shr-int/lit8 v2, v3, 0x3

    aput-wide v7, v1, v2

    iget-object v1, v5, LO/B;->c:[Ljava/lang/Object;

    aget-object v2, v1, v16

    const/4 v7, 0x0

    aput-object v7, v1, v16

    goto :goto_3

    :cond_4
    const/4 v6, 0x1

    const/4 v7, 0x0

    move-object v2, v7

    :goto_3
    check-cast v2, LW/k;

    if-eqz v2, :cond_6

    iget-object v1, v0, LT/B;->Y:LW/i;

    if-eqz v1, :cond_5

    invoke-virtual/range {p0 .. p0}, LH0/p;->Y0()LU4/w;

    move-result-object v1

    new-instance v3, LT/l;

    invoke-direct {v3, v0, v2, v7}, LT/l;-><init>(LT/B;LW/k;LB4/d;)V

    invoke-static {v1, v7, v7, v3, v4}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    :cond_5
    iget-object v1, v0, LT/B;->e0:LK4/a;

    invoke-interface {v1}, LK4/a;->invoke()Ljava/lang/Object;

    :cond_6
    if-eqz v2, :cond_0

    move v7, v6

    goto :goto_4

    :cond_7
    const/4 v6, 0x1

    const/4 v7, 0x0

    add-int/lit8 v11, v11, 0x8

    add-int/2addr v3, v11

    and-int/2addr v3, v10

    move-object/from16 v21, v7

    move v7, v6

    move-object/from16 v6, v21

    goto/16 :goto_0

    :cond_8
    :goto_4
    return v7
.end method

.method public final O(Lo1/j;)V
    .locals 3

    iget-object v0, p0, LT/B;->c0:Lo1/g;

    if-eqz v0, :cond_0

    iget v0, v0, Lo1/g;->a:I

    invoke-static {p1, v0}, Lo1/v;->c(Lo1/j;I)V

    :cond_0
    iget-object v0, p0, LT/B;->b0:Ljava/lang/String;

    new-instance v1, LT/a;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, LT/a;-><init>(LT/B;I)V

    invoke-static {p1, v0, v1}, Lo1/v;->b(Lo1/j;Ljava/lang/String;LK4/a;)V

    iget-boolean v0, p0, LT/B;->d0:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, LT/B;->f0:LT/N;

    invoke-virtual {v0, p1}, LT/N;->O(Lo1/j;)V

    goto :goto_0

    :cond_1
    sget-object v0, Lo1/t;->i:Lo1/w;

    sget-object v1, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, v0, v1}, Lo1/j;->g(Lo1/w;Ljava/lang/Object;)V

    :goto_0
    invoke-virtual {p0, p1}, LT/B;->n1(Lo1/j;)V

    return-void
.end method

.method public final P0(La1/j;La1/k;J)V
    .locals 17

    move-object/from16 v6, p0

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-wide/from16 v2, p3

    const/4 v4, 0x1

    const/16 v5, 0x21

    shr-long v7, v2, v5

    const/16 v9, 0x20

    shl-long/2addr v7, v9

    shl-long v10, v2, v9

    shr-long/2addr v10, v5

    const-wide v12, 0xffffffffL

    and-long/2addr v10, v12

    or-long/2addr v7, v10

    shr-long v10, v7, v9

    long-to-int v5, v10

    int-to-float v5, v5

    and-long/2addr v7, v12

    long-to-int v7, v7

    int-to-float v7, v7

    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    int-to-long v10, v5

    invoke-static {v7}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    int-to-long v7, v5

    shl-long/2addr v10, v9

    and-long/2addr v7, v12

    or-long/2addr v7, v10

    iput-wide v7, v6, LT/B;->l0:J

    invoke-virtual/range {p0 .. p0}, LT/B;->q1()V

    iget-boolean v5, v6, LT/B;->d0:Z

    sget-object v7, La1/k;->J:La1/k;

    const/4 v8, 0x3

    const/4 v10, 0x0

    if-eqz v5, :cond_1

    if-ne v1, v7, :cond_1

    iget v5, v0, La1/j;->e:I

    const/4 v11, 0x4

    invoke-static {v5, v11}, La1/q;->d(II)Z

    move-result v11

    if-eqz v11, :cond_0

    invoke-virtual/range {p0 .. p0}, LH0/p;->Y0()LU4/w;

    move-result-object v5

    new-instance v11, LT/m;

    invoke-direct {v11, v6, v10}, LT/m;-><init>(LT/B;LB4/d;)V

    invoke-static {v5, v10, v10, v11, v8}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    goto :goto_0

    :cond_0
    const/4 v11, 0x5

    invoke-static {v5, v11}, La1/q;->d(II)Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual/range {p0 .. p0}, LH0/p;->Y0()LU4/w;

    move-result-object v5

    new-instance v11, LT/n;

    invoke-direct {v11, v6, v10}, LT/n;-><init>(LT/B;LB4/d;)V

    invoke-static {v5, v10, v10, v11, v8}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    :cond_1
    :goto_0
    const/4 v5, 0x0

    if-ne v1, v7, :cond_f

    iget-object v1, v6, LT/B;->q0:La1/r;

    if-nez v1, :cond_5

    invoke-static {v0, v4}, LV/x1;->e(La1/j;Z)Z

    move-result v1

    if-eqz v1, :cond_11

    iget-object v0, v0, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La1/r;

    invoke-virtual {v0}, La1/r;->a()V

    iput-object v0, v6, LT/B;->q0:La1/r;

    iget-boolean v1, v6, LT/B;->d0:Z

    if-eqz v1, :cond_11

    iget-object v1, v6, LT/B;->Y:LW/i;

    if-eqz v1, :cond_11

    new-instance v2, LW/k;

    iget-wide v3, v0, La1/r;->c:J

    invoke-direct {v2, v3, v4}, LW/k;-><init>(J)V

    new-instance v0, Lkotlin/jvm/internal/q;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sget-object v3, LV/A0;->X:Lj4/a;

    new-instance v4, LE0/e;

    const/4 v5, 0x7

    invoke-direct {v4, v5, v0}, LE0/e;-><init>(ILjava/lang/Object;)V

    invoke-static {v6, v3, v4}, Lg1/f;->B(Lg1/m;Ljava/lang/Object;LK4/c;)V

    iget-boolean v0, v0, Lkotlin/jvm/internal/q;->I:Z

    if-nez v0, :cond_4

    sget v0, LT/C;->b:I

    invoke-static/range {p0 .. p0}, Lg1/f;->A(Lg1/m;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    :goto_1
    if-eqz v0, :cond_3

    instance-of v3, v0, Landroid/view/ViewGroup;

    if-eqz v3, :cond_3

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->shouldDelayChildPressedState()Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    goto :goto_1

    :cond_3
    iput-object v2, v6, LT/B;->i0:LW/k;

    invoke-virtual/range {p0 .. p0}, LH0/p;->Y0()LU4/w;

    move-result-object v0

    new-instance v3, LT/i;

    invoke-direct {v3, v10, v1, v2}, LT/i;-><init>(LB4/d;LW/i;LW/k;)V

    invoke-static {v0, v10, v10, v3, v8}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    goto/16 :goto_a

    :cond_4
    :goto_2
    invoke-virtual/range {p0 .. p0}, LH0/p;->Y0()LU4/w;

    move-result-object v0

    new-instance v3, LT/h;

    invoke-direct {v3, v1, v2, v6, v10}, LT/h;-><init>(LW/i;LW/k;LT/B;LB4/d;)V

    invoke-static {v0, v10, v10, v3, v8}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    move-result-object v0

    iput-object v0, v6, LT/B;->o0:LU4/o0;

    goto/16 :goto_a

    :cond_5
    iget-object v7, v0, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v7}, Ljava/util/Collection;->size()I

    move-result v11

    move v14, v5

    :goto_3
    iget-object v15, v0, La1/j;->a:Ljava/lang/Object;

    if-ge v14, v11, :cond_a

    invoke-interface {v7, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, La1/r;

    invoke-static/range {v16 .. v16}, La1/q;->b(La1/r;)Z

    move-result v16

    if-nez v16, :cond_9

    sget-object v0, Lh1/n0;->s:Lv0/U0;

    invoke-static {v6, v0}, Lg1/f;->i(Lg1/l;Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lh1/O0;

    invoke-interface {v0}, Lh1/O0;->g()J

    move-result-wide v0

    invoke-static/range {p0 .. p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v7

    iget-object v7, v7, Lg1/I;->f0:LD1/c;

    invoke-interface {v7, v0, v1}, LD1/c;->f0(J)J

    move-result-wide v0

    shr-long v7, v0, v9

    long-to-int v7, v7

    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    shr-long v5, v2, v9

    long-to-int v5, v5

    int-to-float v5, v5

    sub-float/2addr v7, v5

    const/4 v5, 0x0

    invoke-static {v5, v7}, Ljava/lang/Math;->max(FF)F

    move-result v6

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    and-long/2addr v0, v12

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    and-long v10, v2, v12

    long-to-int v1, v10

    int-to-float v1, v1

    sub-float/2addr v0, v1

    invoke-static {v5, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    div-float/2addr v0, v7

    invoke-static {v6}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v5, v1

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v0, v0

    shl-long/2addr v5, v9

    and-long/2addr v0, v12

    or-long/2addr v0, v5

    invoke-interface {v15}, Ljava/util/Collection;->size()I

    move-result v5

    const/4 v6, 0x0

    :goto_4
    if-ge v6, v5, :cond_8

    invoke-interface {v15, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, La1/r;

    invoke-virtual {v7}, La1/r;->b()Z

    move-result v8

    if-nez v8, :cond_6

    invoke-static {v7, v2, v3, v0, v1}, La1/q;->g(La1/r;JJ)Z

    move-result v7

    if-eqz v7, :cond_7

    :cond_6
    const/4 v0, 0x0

    move-object/from16 v6, p0

    goto :goto_5

    :cond_7
    add-int/2addr v6, v4

    goto :goto_4

    :goto_5
    iput-object v0, v6, LT/B;->q0:La1/r;

    invoke-virtual/range {p0 .. p0}, LT/B;->p1()V

    goto/16 :goto_a

    :cond_8
    move-object/from16 v6, p0

    goto/16 :goto_a

    :cond_9
    add-int/2addr v14, v4

    const/4 v5, 0x0

    const/4 v10, 0x0

    goto/16 :goto_3

    :cond_a
    invoke-interface {v15, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La1/r;

    invoke-virtual {v0}, La1/r;->a()V

    iget-boolean v0, v6, LT/B;->d0:Z

    if-eqz v0, :cond_e

    iget-object v5, v6, LT/B;->Y:LW/i;

    if-eqz v5, :cond_d

    iget-object v0, v6, LT/B;->o0:LU4/o0;

    if-eqz v0, :cond_b

    invoke-virtual {v0}, LU4/h0;->d()Z

    move-result v0

    if-ne v0, v4, :cond_b

    invoke-virtual/range {p0 .. p0}, LH0/p;->Y0()LU4/w;

    move-result-object v7

    new-instance v9, LT/f;

    const/4 v10, 0x0

    iget-wide v2, v1, La1/r;->c:J

    move-object v0, v9

    move-object/from16 v1, p0

    move-object v4, v5

    move-object v5, v10

    invoke-direct/range {v0 .. v5}, LT/f;-><init>(LT/B;JLW/i;LB4/d;)V

    const/4 v0, 0x0

    invoke-static {v7, v0, v0, v9, v8}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    goto :goto_6

    :cond_b
    const/4 v0, 0x0

    iget-object v1, v6, LT/B;->i0:LW/k;

    if-eqz v1, :cond_c

    invoke-virtual/range {p0 .. p0}, LH0/p;->Y0()LU4/w;

    move-result-object v2

    new-instance v3, LT/g;

    invoke-direct {v3, v0, v5, v1}, LT/g;-><init>(LB4/d;LW/i;LW/k;)V

    invoke-static {v2, v0, v0, v3, v8}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    :cond_c
    :goto_6
    iput-object v0, v6, LT/B;->i0:LW/k;

    goto :goto_7

    :cond_d
    const/4 v0, 0x0

    :goto_7
    iget-object v1, v6, LT/B;->e0:LK4/a;

    invoke-interface {v1}, LK4/a;->invoke()Ljava/lang/Object;

    goto :goto_8

    :cond_e
    const/4 v0, 0x0

    :goto_8
    iput-object v0, v6, LT/B;->q0:La1/r;

    goto :goto_a

    :cond_f
    sget-object v2, La1/k;->K:La1/k;

    if-ne v1, v2, :cond_11

    iget-object v1, v6, LT/B;->q0:La1/r;

    if-eqz v1, :cond_11

    iget-object v0, v0, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v1

    :goto_9
    if-ge v5, v1, :cond_11

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La1/r;

    invoke-virtual {v2}, La1/r;->b()Z

    move-result v3

    if-eqz v3, :cond_10

    iget-object v3, v6, LT/B;->q0:La1/r;

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_10

    const/4 v2, 0x0

    iput-object v2, v6, LT/B;->q0:La1/r;

    invoke-virtual/range {p0 .. p0}, LT/B;->p1()V

    goto :goto_a

    :cond_10
    const/4 v2, 0x0

    add-int/2addr v5, v4

    goto :goto_9

    :cond_11
    :goto_a
    return-void
.end method

.method public final Q()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, LT/B;->p0:LT/r0;

    return-object v0
.end method

.method public final V0()V
    .locals 2

    iget-boolean v0, p0, LT/B;->a0:Z

    if-eqz v0, :cond_0

    new-instance v0, LT/a;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, LT/a;-><init>(LT/B;I)V

    invoke-static {p0, v0}, Lg1/f;->t(LH0/p;LK4/a;)V

    :cond_0
    return-void
.end method

.method public final Z0()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final c1()V
    .locals 1

    invoke-virtual {p0}, LT/B;->V0()V

    iget-boolean v0, p0, LT/B;->n0:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, LT/B;->q1()V

    :cond_0
    iget-boolean v0, p0, LT/B;->d0:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, LT/B;->f0:LT/N;

    invoke-virtual {p0, v0}, Lg1/n;->k1(Lg1/m;)Lg1/m;

    :cond_1
    return-void
.end method

.method public final d1()V
    .locals 2

    invoke-virtual {p0}, LT/B;->o1()V

    iget-object v0, p0, LT/B;->m0:LW/i;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iput-object v1, p0, LT/B;->Y:LW/i;

    :cond_0
    iget-object v0, p0, LT/B;->h0:Lg1/m;

    if-eqz v0, :cond_1

    invoke-virtual {p0, v0}, Lg1/n;->l1(Lg1/m;)V

    :cond_1
    iput-object v1, p0, LT/B;->h0:Lg1/m;

    return-void
.end method

.method public n1(Lo1/j;)V
    .locals 0

    return-void
.end method

.method public final o1()V
    .locals 17

    move-object/from16 v0, p0

    iget-object v1, v0, LT/B;->Y:LW/i;

    iget-object v2, v0, LT/B;->k0:LO/B;

    if-eqz v1, :cond_5

    iget-object v3, v0, LT/B;->i0:LW/k;

    if-eqz v3, :cond_0

    new-instance v4, LW/j;

    invoke-direct {v4, v3}, LW/j;-><init>(LW/k;)V

    invoke-virtual {v1, v4}, LW/i;->b(LW/h;)V

    :cond_0
    iget-object v3, v0, LT/B;->j0:LW/f;

    if-eqz v3, :cond_1

    new-instance v4, LW/g;

    invoke-direct {v4, v3}, LW/g;-><init>(LW/f;)V

    invoke-virtual {v1, v4}, LW/i;->b(LW/h;)V

    :cond_1
    iget-object v3, v2, LO/B;->c:[Ljava/lang/Object;

    iget-object v4, v2, LO/B;->a:[J

    array-length v5, v4

    add-int/lit8 v5, v5, -0x2

    if-ltz v5, :cond_5

    const/4 v6, 0x0

    move v7, v6

    :goto_0
    aget-wide v8, v4, v7

    not-long v10, v8

    const/4 v12, 0x7

    shl-long/2addr v10, v12

    and-long/2addr v10, v8

    const-wide v12, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v10, v12

    cmp-long v10, v10, v12

    if-eqz v10, :cond_4

    sub-int v10, v7, v5

    not-int v10, v10

    ushr-int/lit8 v10, v10, 0x1f

    const/16 v11, 0x8

    rsub-int/lit8 v10, v10, 0x8

    move v12, v6

    :goto_1
    if-ge v12, v10, :cond_3

    const-wide/16 v13, 0xff

    and-long/2addr v13, v8

    const-wide/16 v15, 0x80

    cmp-long v13, v13, v15

    if-gez v13, :cond_2

    shl-int/lit8 v13, v7, 0x3

    add-int/2addr v13, v12

    aget-object v13, v3, v13

    check-cast v13, LW/k;

    new-instance v14, LW/j;

    invoke-direct {v14, v13}, LW/j;-><init>(LW/k;)V

    invoke-virtual {v1, v14}, LW/i;->b(LW/h;)V

    :cond_2
    shr-long/2addr v8, v11

    add-int/lit8 v12, v12, 0x1

    goto :goto_1

    :cond_3
    if-ne v10, v11, :cond_5

    :cond_4
    if-eq v7, v5, :cond_5

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_5
    const/4 v1, 0x0

    iput-object v1, v0, LT/B;->i0:LW/k;

    iput-object v1, v0, LT/B;->j0:LW/f;

    invoke-virtual {v2}, LO/B;->a()V

    return-void
.end method

.method public final p1()V
    .locals 5

    iget-object v0, p0, LT/B;->Y:LW/i;

    if-eqz v0, :cond_2

    iget-object v1, p0, LT/B;->o0:LU4/o0;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1}, LU4/h0;->d()Z

    move-result v1

    const/4 v3, 0x1

    if-ne v1, v3, :cond_0

    iget-object v0, p0, LT/B;->o0:LU4/o0;

    if-eqz v0, :cond_1

    invoke-virtual {v0, v2}, LU4/h0;->c(Ljava/util/concurrent/CancellationException;)V

    goto :goto_0

    :cond_0
    iget-object v1, p0, LT/B;->i0:LW/k;

    if-eqz v1, :cond_1

    invoke-virtual {p0}, LH0/p;->Y0()LU4/w;

    move-result-object v3

    new-instance v4, LT/e;

    invoke-direct {v4, v2, v0, v1}, LT/e;-><init>(LB4/d;LW/i;LW/k;)V

    const/4 v0, 0x3

    invoke-static {v3, v2, v2, v4, v0}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    :cond_1
    :goto_0
    iput-object v2, p0, LT/B;->i0:LW/k;

    :cond_2
    return-void
.end method

.method public final q1()V
    .locals 3

    iget-object v0, p0, LT/B;->h0:Lg1/m;

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p0, LT/B;->a0:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, LT/B;->g0:LT/g0;

    goto :goto_0

    :cond_1
    iget-object v0, p0, LT/B;->Z:LT/g0;

    :goto_0
    if-eqz v0, :cond_3

    iget-object v1, p0, LT/B;->Y:LW/i;

    if-nez v1, :cond_2

    new-instance v1, LW/i;

    invoke-direct {v1}, LW/i;-><init>()V

    iput-object v1, p0, LT/B;->Y:LW/i;

    :cond_2
    iget-object v1, p0, LT/B;->f0:LT/N;

    iget-object v2, p0, LT/B;->Y:LW/i;

    invoke-virtual {v1, v2}, LT/N;->p1(LW/i;)V

    iget-object v1, p0, LT/B;->Y:LW/i;

    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-interface {v0, v1}, LT/g0;->b(LW/i;)Lg1/m;

    move-result-object v0

    invoke-virtual {p0, v0}, Lg1/n;->k1(Lg1/m;)Lg1/m;

    iput-object v0, p0, LT/B;->h0:Lg1/m;

    :cond_3
    return-void
.end method

.method public final r1(LW/i;LT/g0;ZZLjava/lang/String;Lo1/g;LK4/a;)V
    .locals 3

    iget-object v0, p0, LT/B;->m0:LW/i;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    invoke-virtual {p0}, LT/B;->o1()V

    iput-object p1, p0, LT/B;->m0:LW/i;

    iput-object p1, p0, LT/B;->Y:LW/i;

    move p1, v2

    goto :goto_0

    :cond_0
    move p1, v1

    :goto_0
    iget-object v0, p0, LT/B;->Z:LT/g0;

    invoke-static {v0, p2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iput-object p2, p0, LT/B;->Z:LT/g0;

    move p1, v2

    :cond_1
    iget-boolean p2, p0, LT/B;->a0:Z

    if-eq p2, p3, :cond_3

    iput-boolean p3, p0, LT/B;->a0:Z

    if-eqz p3, :cond_2

    invoke-virtual {p0}, LT/B;->V0()V

    :cond_2
    move p1, v2

    :cond_3
    iget-boolean p2, p0, LT/B;->d0:Z

    iget-object p3, p0, LT/B;->f0:LT/N;

    if-eq p2, p4, :cond_5

    if-eqz p4, :cond_4

    invoke-virtual {p0, p3}, Lg1/n;->k1(Lg1/m;)Lg1/m;

    goto :goto_1

    :cond_4
    invoke-virtual {p0, p3}, Lg1/n;->l1(Lg1/m;)V

    invoke-virtual {p0}, LT/B;->o1()V

    :goto_1
    invoke-static {p0}, Lg1/f;->o(Lg1/B0;)V

    iput-boolean p4, p0, LT/B;->d0:Z

    :cond_5
    iget-object p2, p0, LT/B;->b0:Ljava/lang/String;

    invoke-static {p2, p5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_6

    iput-object p5, p0, LT/B;->b0:Ljava/lang/String;

    invoke-static {p0}, Lg1/f;->o(Lg1/B0;)V

    :cond_6
    iget-object p2, p0, LT/B;->c0:Lo1/g;

    invoke-static {p2, p6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_7

    iput-object p6, p0, LT/B;->c0:Lo1/g;

    invoke-static {p0}, Lg1/f;->o(Lg1/B0;)V

    :cond_7
    iput-object p7, p0, LT/B;->e0:LK4/a;

    iget-boolean p2, p0, LT/B;->n0:Z

    iget-object p4, p0, LT/B;->m0:LW/i;

    if-nez p4, :cond_8

    move p5, v2

    goto :goto_2

    :cond_8
    move p5, v1

    :goto_2
    if-eq p2, p5, :cond_a

    if-nez p4, :cond_9

    move v1, v2

    :cond_9
    iput-boolean v1, p0, LT/B;->n0:Z

    if-nez v1, :cond_a

    iget-object p2, p0, LT/B;->h0:Lg1/m;

    if-nez p2, :cond_a

    goto :goto_3

    :cond_a
    move v2, p1

    :goto_3
    if-eqz v2, :cond_d

    iget-object p1, p0, LT/B;->h0:Lg1/m;

    if-nez p1, :cond_b

    iget-boolean p2, p0, LT/B;->n0:Z

    if-nez p2, :cond_d

    :cond_b
    if-eqz p1, :cond_c

    invoke-virtual {p0, p1}, Lg1/n;->l1(Lg1/m;)V

    :cond_c
    const/4 p1, 0x0

    iput-object p1, p0, LT/B;->h0:Lg1/m;

    invoke-virtual {p0}, LT/B;->q1()V

    :cond_d
    iget-object p1, p0, LT/B;->Y:LW/i;

    invoke-virtual {p3, p1}, LT/N;->p1(LW/i;)V

    return-void
.end method

.method public final v0()V
    .locals 3

    iget-object v0, p0, LT/B;->Y:LW/i;

    if-eqz v0, :cond_0

    iget-object v1, p0, LT/B;->j0:LW/f;

    if-eqz v1, :cond_0

    new-instance v2, LW/g;

    invoke-direct {v2, v1}, LW/g;-><init>(LW/f;)V

    invoke-virtual {v0, v2}, LW/i;->b(LW/h;)V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, LT/B;->j0:LW/f;

    iget-object v1, p0, LT/B;->q0:La1/r;

    if-eqz v1, :cond_1

    iput-object v0, p0, LT/B;->q0:La1/r;

    invoke-virtual {p0}, LT/B;->p1()V

    :cond_1
    return-void
.end method
