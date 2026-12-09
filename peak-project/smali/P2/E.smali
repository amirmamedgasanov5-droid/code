.class public abstract LP2/E;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:J

.field public static final b:J

.field public static final synthetic c:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    sget v0, LO2/a;->m:I

    sget-wide v0, LO2/a;->c:J

    sput-wide v0, LP2/E;->a:J

    const-wide v0, 0xffc7c7ccL

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    sput-wide v0, LP2/E;->b:J

    return-void
.end method

.method public static final a(LP2/F;IILK4/c;Lv0/r;I)V
    .locals 7

    const v0, -0xd04ce15

    invoke-virtual {p4, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p5, 0x6

    if-nez v0, :cond_2

    and-int/lit8 v0, p5, 0x8

    if-nez v0, :cond_0

    invoke-virtual {p4, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_0

    :cond_0
    invoke-virtual {p4, p0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    :goto_0
    if-eqz v0, :cond_1

    const/4 v0, 0x4

    goto :goto_1

    :cond_1
    const/4 v0, 0x2

    :goto_1
    or-int/2addr v0, p5

    goto :goto_2

    :cond_2
    move v0, p5

    :goto_2
    and-int/lit8 v1, p5, 0x30

    if-nez v1, :cond_4

    invoke-virtual {p4, p1}, Lv0/r;->d(I)Z

    move-result v1

    if-eqz v1, :cond_3

    const/16 v1, 0x20

    goto :goto_3

    :cond_3
    const/16 v1, 0x10

    :goto_3
    or-int/2addr v0, v1

    :cond_4
    and-int/lit16 v1, p5, 0x180

    if-nez v1, :cond_6

    invoke-virtual {p4, p2}, Lv0/r;->d(I)Z

    move-result v1

    if-eqz v1, :cond_5

    const/16 v1, 0x100

    goto :goto_4

    :cond_5
    const/16 v1, 0x80

    :goto_4
    or-int/2addr v0, v1

    :cond_6
    and-int/lit16 v1, p5, 0xc00

    if-nez v1, :cond_8

    invoke-virtual {p4, p3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    const/16 v1, 0x800

    goto :goto_5

    :cond_7
    const/16 v1, 0x400

    :goto_5
    or-int/2addr v0, v1

    :cond_8
    and-int/lit16 v1, v0, 0x493

    const/16 v2, 0x492

    const/4 v3, 0x1

    if-eq v1, v2, :cond_9

    move v1, v3

    goto :goto_6

    :cond_9
    const/4 v1, 0x0

    :goto_6
    and-int/2addr v0, v3

    invoke-virtual {p4, v0, v1}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_a

    new-instance v0, LP2/m;

    invoke-direct {v0, p2, p0, p1, p3}, LP2/m;-><init>(ILP2/F;ILK4/c;)V

    const v1, -0x7e313769

    invoke-static {v1, v0, p4}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v0

    const/4 v1, 0x0

    const/16 v2, 0x30

    invoke-static {v1, v0, p4, v2, v3}, LL2/e;->a(LH0/q;LD0/g;Lv0/r;II)V

    goto :goto_7

    :cond_a
    invoke-virtual {p4}, Lv0/r;->U()V

    :goto_7
    invoke-virtual {p4}, Lv0/r;->t()Lv0/p0;

    move-result-object p4

    if-eqz p4, :cond_b

    new-instance v6, LP2/n;

    move-object v0, v6

    move-object v1, p0

    move v2, p1

    move v3, p2

    move-object v4, p3

    move v5, p5

    invoke-direct/range {v0 .. v5}, LP2/n;-><init>(LP2/F;IILK4/c;I)V

    iput-object v6, p4, Lv0/p0;->d:LK4/e;

    :cond_b
    return-void
.end method

.method public static final b(LP2/F;Lv0/r;I)V
    .locals 10

    const v0, 0x4ad86460    # 7090736.0f

    invoke-virtual {p1, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p2, 0x6

    const/4 v1, 0x2

    if-nez v0, :cond_2

    and-int/lit8 v0, p2, 0x8

    if-nez v0, :cond_0

    invoke-virtual {p1, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_0

    :cond_0
    invoke-virtual {p1, p0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    :goto_0
    if-eqz v0, :cond_1

    const/4 v0, 0x4

    goto :goto_1

    :cond_1
    move v0, v1

    :goto_1
    or-int/2addr v0, p2

    goto :goto_2

    :cond_2
    move v0, p2

    :goto_2
    and-int/lit8 v2, v0, 0x3

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq v2, v1, :cond_3

    move v1, v4

    goto :goto_3

    :cond_3
    move v1, v3

    :goto_3
    and-int/2addr v0, v4

    invoke-virtual {p1, v0, v1}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_6

    new-array v0, v3, [Ljava/lang/Object;

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lv0/n;->a:Lv0/U;

    if-ne v1, v2, :cond_4

    new-instance v1, LB2/a;

    const/16 v4, 0xc

    invoke-direct {v1, v4}, LB2/a;-><init>(I)V

    invoke-virtual {p1, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_4
    check-cast v1, LK4/a;

    invoke-static {v0, v1, p1}, LE0/p;->b([Ljava/lang/Object;LK4/a;Lv0/r;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lv0/d0;

    new-array v1, v3, [Ljava/lang/Object;

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v2, :cond_5

    new-instance v3, LB2/a;

    const/16 v2, 0xd

    invoke-direct {v3, v2}, LB2/a;-><init>(I)V

    invoke-virtual {p1, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5
    check-cast v3, LK4/a;

    invoke-static {v1, v3, p1}, LE0/p;->b([Ljava/lang/Object;LK4/a;Lv0/r;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lv0/d0;

    invoke-static {p1}, LN2/c;->e(Lv0/r;)LN2/a;

    move-result-object v2

    new-instance v3, LP2/v;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v1, v0, v4}, LP2/v;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v1, -0x2d58d1bc

    invoke-static {v1, v3, p1}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v1

    sget-object v3, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    new-instance v4, LP2/j;

    const/4 v5, 0x0

    invoke-direct {v4, v2, v0, v1, v5}, LP2/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v0, 0xf4226ca

    invoke-static {v0, v4, p1}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v6

    const/4 v4, 0x0

    const/16 v8, 0xc06

    const/4 v9, 0x6

    move-object v7, p1

    invoke-static/range {v3 .. v9}, LY/c;->a(LH0/q;LH0/d;ZLD0/g;Lv0/r;II)V

    goto :goto_4

    :cond_6
    invoke-virtual {p1}, Lv0/r;->U()V

    :goto_4
    invoke-virtual {p1}, Lv0/r;->t()Lv0/p0;

    move-result-object p1

    if-eqz p1, :cond_7

    new-instance v0, LP2/k;

    const/4 v1, 0x0

    invoke-direct {v0, p2, v1, p0}, LP2/k;-><init>(IILjava/lang/Object;)V

    iput-object v0, p1, Lv0/p0;->d:LK4/e;

    :cond_7
    return-void
.end method

.method public static final c(LL2/f;LP2/F;Lv0/r;I)V
    .locals 37

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v15, p3

    const v3, -0x73e3ff66

    invoke-virtual {v2, v3}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v3, v15, 0x6

    const/4 v4, 0x4

    if-nez v3, :cond_1

    invoke-virtual {v2, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    move v3, v4

    goto :goto_0

    :cond_0
    const/4 v3, 0x2

    :goto_0
    or-int/2addr v3, v15

    goto :goto_1

    :cond_1
    move v3, v15

    :goto_1
    and-int/lit8 v5, v15, 0x30

    const/16 v6, 0x10

    const/16 v7, 0x20

    if-nez v5, :cond_4

    and-int/lit8 v5, v15, 0x40

    if-nez v5, :cond_2

    invoke-virtual {v2, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    goto :goto_2

    :cond_2
    invoke-virtual {v2, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    :goto_2
    if-eqz v5, :cond_3

    move v5, v7

    goto :goto_3

    :cond_3
    move v5, v6

    :goto_3
    or-int/2addr v3, v5

    :cond_4
    and-int/lit8 v5, v3, 0x13

    const/4 v14, 0x1

    const/16 v8, 0x12

    const/4 v13, 0x0

    if-eq v5, v8, :cond_5

    move v5, v14

    goto :goto_4

    :cond_5
    move v5, v13

    :goto_4
    and-int/2addr v3, v14

    invoke-virtual {v2, v3, v5}, Lv0/r;->R(IZ)Z

    move-result v3

    if-eqz v3, :cond_e

    iget-object v3, v0, LL2/f;->a:LY/q;

    invoke-interface {v3}, LY/q;->b()F

    move-result v3

    int-to-float v5, v7

    sub-float v11, v3, v5

    sget-object v3, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    invoke-virtual {v2, v3}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/Context;

    sget-object v12, LH0/n;->a:LH0/n;

    int-to-float v10, v6

    const/16 v5, 0x6b

    int-to-float v5, v5

    iget v9, v0, LL2/f;->b:F

    add-float/2addr v5, v9

    invoke-static {v12, v10, v5}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v5

    const/16 v6, 0xc

    int-to-float v8, v6

    invoke-static {v5, v13, v8, v14}, LO3/R2;->b(LH0/q;IFI)LH0/q;

    move-result-object v5

    const/16 v6, 0xd0

    int-to-float v6, v6

    invoke-static {v5, v11, v6}, Landroidx/compose/foundation/layout/c;->m(LH0/q;FF)LH0/q;

    move-result-object v5

    iget-object v6, v1, LP2/F;->b:Ljava/lang/String;

    invoke-static {v6, v5, v2, v13}, LX2/w;->a(Ljava/lang/String;LH0/q;Lv0/r;I)V

    invoke-virtual {v2, v6}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    const/16 v27, 0x0

    if-nez v5, :cond_6

    sget-object v5, Lv0/n;->a:Lv0/U;

    if-ne v7, v5, :cond_9

    :cond_6
    invoke-static {v3, v6}, LX2/t;->a(Landroid/content/Context;Ljava/lang/String;)LX2/s;

    move-result-object v3

    if-eqz v3, :cond_7

    iget-object v3, v3, LX2/s;->b:Ljava/util/List;

    goto :goto_5

    :cond_7
    move-object/from16 v3, v27

    :goto_5
    if-nez v3, :cond_8

    sget-object v3, Ly4/s;->I:Ly4/s;

    :cond_8
    invoke-static {v3, v4}, Ly4/l;->J(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v7

    invoke-virtual {v2, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_9
    check-cast v7, Ljava/util/List;

    sget-wide v3, LO2/a;->g:J

    new-instance v5, LO0/u;

    invoke-direct {v5, v3, v4}, LO0/u;-><init>(J)V

    sget-wide v3, LP2/i;->b:J

    new-instance v6, LO0/u;

    invoke-direct {v6, v3, v4}, LO0/u;-><init>(J)V

    sget-wide v3, LP2/i;->a:J

    new-instance v14, LO0/u;

    invoke-direct {v14, v3, v4}, LO0/u;-><init>(J)V

    sget-wide v3, LO2/a;->j:J

    new-instance v13, LO0/u;

    invoke-direct {v13, v3, v4}, LO0/u;-><init>(J)V

    filled-new-array {v5, v6, v14, v13}, [LO0/u;

    move-result-object v3

    invoke-static {v3}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v14

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v28

    const/4 v3, 0x0

    :goto_6
    invoke-interface/range {v28 .. v28}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_f

    invoke-interface/range {v28 .. v28}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v29, v3, 0x1

    if-ltz v3, :cond_d

    move-object/from16 v22, v4

    check-cast v22, Ljava/lang/String;

    mul-int/lit8 v4, v3, 0x4e

    add-int/lit16 v4, v4, 0x14b

    int-to-float v4, v4

    add-float/2addr v4, v9

    invoke-static {v12, v10, v4}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v4

    mul-int/lit8 v5, v3, 0x32

    add-int/lit8 v5, v5, 0x50

    invoke-static {v4, v5, v8}, LO3/R2;->a(LH0/q;IF)LH0/q;

    move-result-object v4

    const/16 v5, 0x3e

    int-to-float v5, v5

    invoke-static {v4, v11, v5}, Landroidx/compose/foundation/layout/c;->m(LH0/q;FF)LH0/q;

    move-result-object v4

    invoke-static {v10}, Le0/g;->b(F)Le0/f;

    move-result-object v5

    invoke-static {v4, v5}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v4

    sget-object v5, LO0/q;->a:LO0/L;

    sget-wide v6, LP2/E;->a:J

    invoke-static {v4, v6, v7, v5}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v4

    sget-object v6, LH0/c;->I:LH0/h;

    const/4 v7, 0x0

    invoke-static {v6, v7}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v6

    move v13, v8

    iget-wide v7, v2, Lv0/r;->T:J

    invoke-static {v7, v8}, Ljava/lang/Long;->hashCode(J)I

    move-result v7

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v8

    invoke-static {v4, v2}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v4

    sget-object v18, Lg1/k;->f:Lg1/j;

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move/from16 v18, v9

    sget-object v9, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    move/from16 v19, v10

    iget-boolean v10, v2, Lv0/r;->S:Z

    if-eqz v10, :cond_a

    invoke-virtual {v2, v9}, Lv0/r;->k(LK4/a;)V

    goto :goto_7

    :cond_a
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    :goto_7
    sget-object v9, Lg1/j;->f:Lg1/h;

    invoke-static {v9, v6, v2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v6, Lg1/j;->e:Lg1/h;

    invoke-static {v6, v8, v2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v6, Lg1/j;->g:Lg1/h;

    iget-boolean v8, v2, Lv0/r;->S:Z

    if-nez v8, :cond_b

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v8, v9}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_c

    :cond_b
    invoke-static {v7, v2, v7, v6}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_c
    sget-object v6, Lg1/j;->d:Lg1/h;

    invoke-static {v6, v4, v2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/16 v4, 0x9

    int-to-float v4, v4

    const/16 v6, 0x8

    int-to-float v6, v6

    invoke-static {v12, v4, v6}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v4

    const/4 v6, 0x3

    int-to-float v6, v6

    const/16 v7, 0x2e

    int-to-float v7, v7

    invoke-static {v4, v6, v7}, Landroidx/compose/foundation/layout/c;->m(LH0/q;FF)LH0/q;

    move-result-object v4

    sget-object v6, Le0/g;->a:Le0/f;

    invoke-static {v4, v6}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v4

    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v6

    rem-int/2addr v3, v6

    invoke-interface {v14, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LO0/u;

    iget-wide v6, v3, LO0/u;->a:J

    invoke-static {v4, v6, v7, v5}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v3

    const/4 v10, 0x0

    invoke-static {v3, v2, v10}, LY/l;->a(LH0/q;Lv0/r;I)V

    sget-object v23, LO2/b;->n:Lr1/N;

    const/16 v3, 0x1c

    int-to-float v3, v3

    const-wide/high16 v4, 0x4021000000000000L    # 8.5

    double-to-float v4, v4

    invoke-static {v12, v3, v4}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v3

    const/16 v4, 0x70

    int-to-float v4, v4

    sub-float v4, v11, v4

    invoke-static {v3, v4}, Landroidx/compose/foundation/layout/c;->o(LH0/q;F)LH0/q;

    move-result-object v3

    const/16 v21, 0x0

    const/16 v24, 0x180

    sget-wide v4, LP2/E;->b:J

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    move/from16 v30, v13

    const/4 v9, 0x0

    move/from16 v31, v18

    const/4 v13, 0x0

    move/from16 v17, v10

    move/from16 v32, v19

    move-object v10, v13

    const-wide/16 v18, 0x0

    move/from16 v33, v11

    move-object/from16 v34, v12

    move-wide/from16 v11, v18

    move/from16 v35, v17

    const/16 v17, 0x0

    move-object/from16 v36, v14

    move-object/from16 v14, v17

    const-wide/16 v16, 0x0

    move-wide/from16 v15, v16

    const/16 v17, 0x2

    const/16 v18, 0x0

    const/16 v19, 0x3

    const/16 v20, 0x0

    const/16 v25, 0xc30

    const v26, 0xd7f8

    move-object/from16 v2, v22

    move-object/from16 v22, v23

    move-object/from16 v23, p2

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v2, p2

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lv0/r;->p(Z)V

    move/from16 v15, p3

    move/from16 v3, v29

    move/from16 v8, v30

    move/from16 v9, v31

    move/from16 v10, v32

    move/from16 v11, v33

    move-object/from16 v12, v34

    move-object/from16 v14, v36

    goto/16 :goto_6

    :cond_d
    invoke-static {}, LP3/v5;->j()V

    throw v27

    :cond_e
    invoke-virtual/range {p2 .. p2}, Lv0/r;->U()V

    :cond_f
    invoke-virtual/range {p2 .. p2}, Lv0/r;->t()Lv0/p0;

    move-result-object v2

    if-eqz v2, :cond_10

    new-instance v3, LD0/e;

    const/4 v4, 0x1

    move/from16 v5, p3

    invoke-direct {v3, v0, v1, v5, v4}, LD0/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;II)V

    iput-object v3, v2, Lv0/p0;->d:LK4/e;

    :cond_10
    return-void
.end method

.method public static final d(LP2/F;LP2/G;FLH0/q;Lv0/r;I)V
    .locals 42

    move-object/from16 v11, p0

    move/from16 v12, p2

    move-object/from16 v10, p4

    move/from16 v9, p5

    const v0, 0x1389534d

    invoke-virtual {v10, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v9, 0x6

    const/4 v1, 0x4

    if-nez v0, :cond_2

    and-int/lit8 v0, v9, 0x8

    if-nez v0, :cond_0

    invoke-virtual {v10, v11}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_0

    :cond_0
    invoke-virtual {v10, v11}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    :goto_0
    if-eqz v0, :cond_1

    move v0, v1

    goto :goto_1

    :cond_1
    const/4 v0, 0x2

    :goto_1
    or-int/2addr v0, v9

    goto :goto_2

    :cond_2
    move v0, v9

    :goto_2
    and-int/lit8 v3, v9, 0x30

    const/16 v4, 0x20

    if-nez v3, :cond_4

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    invoke-virtual {v10, v3}, Lv0/r;->d(I)Z

    move-result v3

    if-eqz v3, :cond_3

    move v3, v4

    goto :goto_3

    :cond_3
    const/16 v3, 0x10

    :goto_3
    or-int/2addr v0, v3

    :cond_4
    and-int/lit16 v3, v9, 0x180

    if-nez v3, :cond_6

    invoke-virtual {v10, v12}, Lv0/r;->c(F)Z

    move-result v3

    if-eqz v3, :cond_5

    const/16 v3, 0x100

    goto :goto_4

    :cond_5
    const/16 v3, 0x80

    :goto_4
    or-int/2addr v0, v3

    :cond_6
    and-int/lit16 v3, v9, 0xc00

    move-object/from16 v8, p3

    if-nez v3, :cond_8

    invoke-virtual {v10, v8}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    const/16 v3, 0x800

    goto :goto_5

    :cond_7
    const/16 v3, 0x400

    :goto_5
    or-int/2addr v0, v3

    :cond_8
    and-int/lit16 v3, v0, 0x493

    const/16 v5, 0x492

    if-eq v3, v5, :cond_9

    const/4 v3, 0x1

    goto :goto_6

    :cond_9
    const/4 v3, 0x0

    :goto_6
    and-int/lit8 v5, v0, 0x1

    invoke-virtual {v10, v5, v3}, Lv0/r;->R(IZ)Z

    move-result v3

    if-eqz v3, :cond_29

    const/16 v3, 0xa

    int-to-float v5, v3

    sub-float v5, v12, v5

    invoke-static/range {p4 .. p4}, LO3/P2;->a(Lv0/r;)LL2/j;

    move-result-object v15

    sget-object v13, Lh1/n0;->h:Lv0/U0;

    invoke-virtual {v10, v13}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v13

    move-object/from16 v38, v13

    check-cast v38, LD1/c;

    and-int/lit8 v13, v0, 0xe

    if-eq v13, v1, :cond_b

    and-int/lit8 v14, v0, 0x8

    if-eqz v14, :cond_a

    invoke-virtual {v10, v11}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_a

    goto :goto_7

    :cond_a
    const/4 v14, 0x0

    goto :goto_8

    :cond_b
    :goto_7
    const/4 v14, 0x1

    :goto_8
    and-int/lit8 v7, v0, 0x70

    if-ne v7, v4, :cond_c

    const/4 v4, 0x1

    goto :goto_9

    :cond_c
    const/4 v4, 0x0

    :goto_9
    or-int/2addr v4, v14

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    sget-object v14, Lv0/n;->a:Lv0/U;

    if-nez v4, :cond_d

    if-ne v7, v14, :cond_11

    :cond_d
    invoke-virtual/range {p0 .. p1}, LP2/F;->b(LP2/G;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_e

    sget-object v3, Ly4/s;->I:Ly4/s;

    move-object v7, v3

    goto :goto_c

    :cond_e
    invoke-static {v4}, Ly4/l;->C(Ljava/util/ArrayList;)F

    move-result v7

    invoke-static {v4}, Ly4/l;->A(Ljava/util/ArrayList;)F

    move-result v16

    new-instance v2, Ljava/util/ArrayList;

    invoke-static {v4, v3}, Ly4/m;->k(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_10

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    move-result v4

    sub-float v17, v16, v7

    const v18, 0x38d1b717    # 1.0E-4f

    cmpg-float v18, v17, v18

    if-gez v18, :cond_f

    const/high16 v4, 0x3f000000    # 0.5f

    goto :goto_b

    :cond_f
    sub-float/2addr v4, v7

    div-float v4, v4, v17

    :goto_b
    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_a

    :cond_10
    move-object v7, v2

    :goto_c
    invoke-virtual {v10, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_11
    check-cast v7, Ljava/util/List;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    if-ne v2, v14, :cond_12

    invoke-static {v3}, LR/d;->a(F)LR/c;

    move-result-object v2

    invoke-virtual {v10, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_12
    check-cast v2, LR/c;

    invoke-virtual {v10, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    const/4 v6, 0x0

    if-nez v4, :cond_13

    if-ne v3, v14, :cond_14

    :cond_13
    new-instance v3, LP2/w;

    invoke-direct {v3, v2, v6}, LP2/w;-><init>(LR/c;LB4/d;)V

    invoke-virtual {v10, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_14
    check-cast v3, LK4/e;

    invoke-static {v3, v11, v10}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v14, :cond_15

    invoke-static {v7}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v3

    invoke-virtual {v10, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_15
    move-object/from16 v39, v3

    check-cast v39, Lv0/Y;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v14, :cond_16

    invoke-static {v7}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v3

    invoke-virtual {v10, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_16
    move-object/from16 v40, v3

    check-cast v40, Lv0/Y;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v14, :cond_17

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3}, LR/d;->a(F)LR/c;

    move-result-object v3

    invoke-virtual {v10, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_17
    move-object v4, v3

    check-cast v4, LR/c;

    invoke-virtual {v10, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {v10, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v16

    or-int v3, v3, v16

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v3, :cond_18

    if-ne v6, v14, :cond_19

    :cond_18
    new-instance v6, LP2/x;

    const/16 v21, 0x0

    move-object/from16 v16, v6

    move-object/from16 v17, v7

    move-object/from16 v18, v4

    move-object/from16 v19, v40

    move-object/from16 v20, v39

    invoke-direct/range {v16 .. v21}, LP2/x;-><init>(Ljava/util/List;LR/c;Lv0/Y;Lv0/Y;LB4/d;)V

    invoke-virtual {v10, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_19
    check-cast v6, LK4/e;

    invoke-static {v6, v7, v10}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    if-eq v13, v1, :cond_1b

    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_1a

    invoke-virtual {v10, v11}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    goto :goto_d

    :cond_1a
    const/4 v0, 0x0

    goto :goto_e

    :cond_1b
    :goto_d
    const/4 v0, 0x1

    :goto_e
    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v0, :cond_1c

    if-ne v3, v14, :cond_1d

    :cond_1c
    new-instance v3, Lv0/d0;

    const/4 v0, -0x1

    invoke-direct {v3, v0}, Lv0/d0;-><init>(I)V

    invoke-virtual {v10, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1d
    move-object v6, v3

    check-cast v6, Lv0/d0;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    iget-object v0, v11, LP2/F;->c:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    const/4 v13, 0x3

    if-ge v3, v13, :cond_1e

    const/4 v3, 0x1

    goto :goto_f

    :cond_1e
    const/4 v3, 0x0

    :goto_f
    sget-object v1, LH0/c;->I:LH0/h;

    const/4 v13, 0x0

    invoke-static {v1, v13}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v1

    iget-wide v8, v10, Lv0/r;->T:J

    invoke-static {v8, v9}, Ljava/lang/Long;->hashCode(J)I

    move-result v8

    invoke-virtual/range {p4 .. p4}, Lv0/r;->l()Lv0/l0;

    move-result-object v9

    invoke-static/range {p3 .. p4}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v13

    sget-object v17, Lg1/k;->f:Lg1/j;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v12, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->d0()V

    move-object/from16 v25, v14

    iget-boolean v14, v10, Lv0/r;->S:Z

    if-eqz v14, :cond_1f

    invoke-virtual {v10, v12}, Lv0/r;->k(LK4/a;)V

    goto :goto_10

    :cond_1f
    invoke-virtual/range {p4 .. p4}, Lv0/r;->n0()V

    :goto_10
    sget-object v12, Lg1/j;->f:Lg1/h;

    invoke-static {v12, v1, v10}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, Lg1/j;->e:Lg1/h;

    invoke-static {v1, v9, v10}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, Lg1/j;->g:Lg1/h;

    iget-boolean v9, v10, Lv0/r;->S:Z

    if-nez v9, :cond_20

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v9, v12}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_21

    :cond_20
    invoke-static {v8, v10, v8, v1}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_21
    sget-object v1, Lg1/j;->d:Lg1/h;

    invoke-static {v1, v13, v10}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, Landroidx/compose/foundation/layout/a;->a:Landroidx/compose/foundation/layout/a;

    if-eqz v3, :cond_22

    const v8, 0x5d493b5b

    invoke-virtual {v10, v8}, Lv0/r;->Z(I)V

    sget-object v33, LO2/b;->g:Lr1/N;

    sget-wide v8, LP2/i;->b:J

    sget-object v12, LH0/n;->a:LH0/n;

    sget-object v13, LH0/c;->M:LH0/h;

    invoke-virtual {v1, v12, v13}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v1

    const/16 v12, 0x18

    int-to-float v12, v12

    const/4 v13, 0x2

    const/4 v14, 0x0

    invoke-static {v12, v14, v13, v1}, Landroidx/compose/foundation/layout/b;->j(FFILH0/q;)LH0/q;

    move-result-object v14

    new-instance v1, LC1/k;

    const/4 v12, 0x3

    invoke-direct {v1, v12}, LC1/k;-><init>(I)V

    const/16 v32, 0x0

    const/16 v35, 0x6

    const-string v13, "you need 3 train to unlock statistic"

    const-wide/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const-wide/16 v22, 0x0

    const/16 v24, 0x0

    const-wide/16 v26, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v36, 0x0

    const v37, 0xfdf8

    move-object/from16 v12, v25

    move-object/from16 v41, v0

    move-object v0, v15

    move-wide v15, v8

    move-object/from16 v25, v1

    move-object/from16 v34, p4

    invoke-static/range {v13 .. v37}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v1, 0x0

    :goto_11
    invoke-virtual {v10, v1}, Lv0/r;->p(Z)V

    goto :goto_12

    :cond_22
    move-object/from16 v41, v0

    move-object v0, v15

    move-object/from16 v12, v25

    const/4 v1, 0x0

    const v8, 0x5ca83cdb

    invoke-virtual {v10, v8}, Lv0/r;->Z(I)V

    goto :goto_11

    :goto_12
    sget-object v1, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    invoke-virtual {v10, v3}, Lv0/r;->g(Z)Z

    move-result v8

    invoke-virtual {v10, v5}, Lv0/r;->c(F)Z

    move-result v9

    or-int/2addr v8, v9

    invoke-virtual {v10, v7}, Lv0/r;->d(I)Z

    move-result v9

    or-int/2addr v8, v9

    invoke-virtual {v10, v6}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v9

    or-int/2addr v8, v9

    invoke-virtual {v10, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v9

    or-int/2addr v8, v9

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-nez v8, :cond_23

    if-ne v9, v12, :cond_24

    :cond_23
    new-instance v9, LP2/z;

    move-object v13, v9

    move v14, v3

    move v15, v5

    move-object/from16 v16, v0

    move/from16 v17, v7

    move-object/from16 v18, v6

    invoke-direct/range {v13 .. v18}, LP2/z;-><init>(ZFLL2/j;ILv0/d0;)V

    invoke-virtual {v10, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_24
    check-cast v9, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    invoke-static {v1, v11, v9}, La1/B;->a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;

    move-result-object v0

    invoke-virtual {v10, v3}, Lv0/r;->g(Z)Z

    move-result v1

    invoke-virtual {v10, v5}, Lv0/r;->c(F)Z

    move-result v8

    or-int/2addr v1, v8

    invoke-virtual {v10, v7}, Lv0/r;->d(I)Z

    move-result v8

    or-int/2addr v1, v8

    invoke-virtual {v10, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v8

    or-int/2addr v1, v8

    invoke-virtual {v10, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v8

    or-int/2addr v1, v8

    invoke-virtual {v10, v6}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v8

    or-int/2addr v1, v8

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-nez v1, :cond_25

    if-ne v8, v12, :cond_26

    :cond_25
    new-instance v8, LP2/r;

    move-object v13, v8

    move v14, v3

    move v15, v5

    move/from16 v16, v7

    move-object/from16 v17, v2

    move-object/from16 v18, v4

    move-object/from16 v19, v39

    move-object/from16 v20, v40

    move-object/from16 v21, v6

    invoke-direct/range {v13 .. v21}, LP2/r;-><init>(ZFILR/c;LR/c;Lv0/Y;Lv0/Y;Lv0/d0;)V

    invoke-virtual {v10, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_26
    check-cast v8, LK4/c;

    const/4 v1, 0x0

    invoke-static {v1, v0, v8, v10}, LO3/I3;->a(ILH0/q;LK4/c;Lv0/r;)V

    invoke-virtual {v6}, Lv0/d0;->h()I

    move-result v0

    move-object/from16 v1, v41

    invoke-static {v0, v1}, Ly4/l;->s(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, LP2/I;

    if-eqz v1, :cond_28

    invoke-virtual {v6}, Lv0/d0;->h()I

    move-result v0

    if-ltz v0, :cond_27

    if-ge v0, v7, :cond_27

    const/4 v0, 0x1

    goto :goto_13

    :cond_27
    const/4 v0, 0x0

    :goto_13
    if-eqz v0, :cond_28

    const/4 v12, 0x1

    goto :goto_14

    :cond_28
    const/4 v12, 0x0

    :goto_14
    const/16 v0, 0x8c

    const/4 v2, 0x6

    const/4 v3, 0x0

    const/4 v8, 0x0

    invoke-static {v0, v3, v8, v2}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v0

    const/4 v3, 0x2

    invoke-static {v0, v3}, LQ/K;->c(LR/D0;I)LQ/P;

    move-result-object v0

    const v3, 0x3f4ccccd    # 0.8f

    const/high16 v9, 0x43fa0000    # 500.0f

    const/4 v13, 0x4

    invoke-static {v3, v9, v8, v13}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v3

    sget-wide v13, LO0/T;->b:J

    const v9, 0x3f59999a    # 0.85f

    invoke-static {v9, v13, v14, v3}, LQ/K;->e(FJLR/z;)LQ/P;

    move-result-object v3

    invoke-virtual {v0, v3}, LQ/P;->a(LQ/P;)LQ/P;

    move-result-object v13

    const/16 v0, 0x64

    const/4 v3, 0x0

    invoke-static {v0, v3, v8, v2}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v9

    const/4 v14, 0x2

    invoke-static {v9, v14}, LQ/K;->d(LR/D0;I)LQ/Q;

    move-result-object v9

    invoke-static {v0, v3, v8, v2}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v0

    const v2, 0x3f666666    # 0.9f

    invoke-static {v0, v2}, LQ/K;->f(LR/D0;F)LQ/Q;

    move-result-object v0

    invoke-virtual {v9, v0}, LQ/Q;->a(LQ/Q;)LQ/Q;

    move-result-object v14

    new-instance v15, LP2/s;

    move-object v0, v15

    move-object/from16 v2, p0

    move-object/from16 v3, v38

    move-object v8, v4

    move v4, v7

    const/4 v9, 0x1

    move-object v7, v8

    move-object/from16 v8, v39

    move v11, v9

    move-object/from16 v9, v40

    move-object v11, v10

    move/from16 v10, p2

    invoke-direct/range {v0 .. v10}, LP2/s;-><init>(LP2/I;LP2/F;LD1/c;IFLv0/d0;LR/c;Lv0/Y;Lv0/Y;F)V

    const v0, 0x7e72a72f

    invoke-static {v0, v15, v11}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v5

    const/4 v1, 0x0

    const/4 v4, 0x0

    const v7, 0x30d80

    const/16 v8, 0x12

    move v0, v12

    move-object v2, v13

    move-object v3, v14

    move-object/from16 v6, p4

    invoke-static/range {v0 .. v8}, Landroidx/compose/animation/b;->c(ZLH0/q;LQ/P;LQ/Q;Ljava/lang/String;LD0/g;Lv0/r;II)V

    const/4 v0, 0x1

    invoke-virtual {v11, v0}, Lv0/r;->p(Z)V

    goto :goto_15

    :cond_29
    move-object v11, v10

    invoke-virtual/range {p4 .. p4}, Lv0/r;->U()V

    :goto_15
    invoke-virtual/range {p4 .. p4}, Lv0/r;->t()Lv0/p0;

    move-result-object v6

    if-eqz v6, :cond_2a

    new-instance v7, LP2/t;

    move-object v0, v7

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, p5

    invoke-direct/range {v0 .. v5}, LP2/t;-><init>(LP2/F;LP2/G;FLH0/q;I)V

    iput-object v7, v6, Lv0/p0;->d:LK4/e;

    :cond_2a
    return-void
.end method

.method public static final e(FLR/c;Lv0/Y;Lv0/Y;I)F
    .locals 1

    const v0, 0x3f170a3d    # 0.59f

    invoke-static {p1, p2, p3, p4}, LP2/E;->f(LR/c;Lv0/Y;Lv0/Y;I)F

    move-result p1

    mul-float/2addr p1, v0

    const p2, 0x3f6b851f    # 0.92f

    sub-float/2addr p2, p1

    mul-float/2addr p2, p0

    return p2
.end method

.method public static final f(LR/c;Lv0/Y;Lv0/Y;I)F
    .locals 3

    invoke-interface {p1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    const/4 v1, 0x0

    if-ltz p3, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge p3, v2, :cond_0

    invoke-interface {v0, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    :goto_0
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-interface {p2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/List;

    if-ltz p3, :cond_1

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge p3, v2, :cond_1

    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    goto :goto_1

    :cond_1
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    :goto_1
    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->floatValue()F

    move-result p2

    invoke-interface {p1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    if-ltz p3, :cond_2

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge p3, v2, :cond_2

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    goto :goto_2

    :cond_2
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    :goto_2
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    sub-float/2addr p2, p1

    invoke-virtual {p0}, LR/c;->d()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    mul-float/2addr p0, p2

    add-float/2addr p0, v0

    return p0
.end method

.method public static final g(LL2/f;LP2/F;LP2/G;LK4/c;Lv0/r;I)V
    .locals 25

    move-object/from16 v1, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    move-object/from16 v10, p3

    move-object/from16 v0, p4

    move/from16 v7, p5

    const/4 v3, 0x1

    const v5, -0x629f594b

    invoke-virtual {v0, v5}, Lv0/r;->b0(I)Lv0/r;

    const/4 v5, 0x6

    and-int/lit8 v6, v7, 0x6

    if-nez v6, :cond_1

    invoke-virtual {v0, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    const/4 v6, 0x4

    goto :goto_0

    :cond_0
    const/4 v6, 0x2

    :goto_0
    or-int/2addr v6, v7

    goto :goto_1

    :cond_1
    move v6, v7

    :goto_1
    and-int/lit8 v11, v7, 0x30

    const/16 v12, 0x10

    if-nez v11, :cond_4

    and-int/lit8 v11, v7, 0x40

    if-nez v11, :cond_2

    invoke-virtual {v0, v8}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v11

    goto :goto_2

    :cond_2
    invoke-virtual {v0, v8}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v11

    :goto_2
    if-eqz v11, :cond_3

    const/16 v11, 0x20

    goto :goto_3

    :cond_3
    move v11, v12

    :goto_3
    or-int/2addr v6, v11

    :cond_4
    and-int/lit16 v11, v7, 0x180

    if-nez v11, :cond_6

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Enum;->ordinal()I

    move-result v11

    invoke-virtual {v0, v11}, Lv0/r;->d(I)Z

    move-result v11

    if-eqz v11, :cond_5

    const/16 v11, 0x100

    goto :goto_4

    :cond_5
    const/16 v11, 0x80

    :goto_4
    or-int/2addr v6, v11

    :cond_6
    and-int/lit16 v11, v7, 0xc00

    const/16 v13, 0x800

    if-nez v11, :cond_8

    invoke-virtual {v0, v10}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_7

    move v11, v13

    goto :goto_5

    :cond_7
    const/16 v11, 0x400

    :goto_5
    or-int/2addr v6, v11

    :cond_8
    and-int/lit16 v11, v6, 0x493

    const/16 v14, 0x492

    if-eq v11, v14, :cond_9

    move v11, v3

    goto :goto_6

    :cond_9
    const/4 v11, 0x0

    :goto_6
    and-int/lit8 v14, v6, 0x1

    invoke-virtual {v0, v14, v11}, Lv0/r;->R(IZ)Z

    move-result v11

    if-eqz v11, :cond_28

    sget-object v14, LH0/n;->a:LH0/n;

    int-to-float v12, v12

    const/16 v11, 0x69

    int-to-float v11, v11

    iget v4, v1, LL2/f;->b:F

    add-float/2addr v11, v4

    invoke-static {v14, v12, v11}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v4

    const/16 v11, 0x8

    int-to-float v15, v11

    invoke-static {v15}, LY/i;->g(F)LY/g;

    move-result-object v15

    sget-object v11, LH0/c;->R:LH0/g;

    invoke-static {v15, v11, v0, v5}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v5

    iget-wide v2, v0, Lv0/r;->T:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    invoke-virtual/range {p4 .. p4}, Lv0/r;->l()Lv0/l0;

    move-result-object v3

    invoke-static {v4, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v4

    sget-object v11, Lg1/k;->f:Lg1/j;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v11, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->d0()V

    iget-boolean v15, v0, Lv0/r;->S:Z

    if-eqz v15, :cond_a

    invoke-virtual {v0, v11}, Lv0/r;->k(LK4/a;)V

    goto :goto_7

    :cond_a
    invoke-virtual/range {p4 .. p4}, Lv0/r;->n0()V

    :goto_7
    sget-object v11, Lg1/j;->f:Lg1/h;

    invoke-static {v11, v5, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v5, Lg1/j;->e:Lg1/h;

    invoke-static {v5, v3, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->g:Lg1/h;

    iget-boolean v5, v0, Lv0/r;->S:Z

    if-nez v5, :cond_b

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v5, v11}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_c

    :cond_b
    invoke-static {v2, v0, v2, v3}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_c
    sget-object v2, Lg1/j;->d:Lg1/h;

    invoke-static {v2, v4, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v2, LP2/G;->I:LP2/G;

    if-ne v9, v2, :cond_d

    const/4 v2, 0x1

    goto :goto_8

    :cond_d
    const/4 v2, 0x0

    :goto_8
    and-int/lit16 v3, v6, 0x1c00

    if-ne v3, v13, :cond_e

    const/4 v4, 0x1

    goto :goto_9

    :cond_e
    const/4 v4, 0x0

    :goto_9
    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    sget-object v15, Lv0/n;->a:Lv0/U;

    if-nez v4, :cond_f

    if-ne v5, v15, :cond_10

    :cond_f
    new-instance v5, LP2/h;

    const/4 v4, 0x3

    invoke-direct {v5, v4, v10}, LP2/h;-><init>(ILK4/c;)V

    invoke-virtual {v0, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_10
    move-object v4, v5

    check-cast v4, LK4/a;

    const-string v11, "p4p"

    const/4 v5, 0x0

    const/16 v22, 0x6

    const/16 v23, 0x4

    const/16 v20, 0x8

    move v8, v12

    move v12, v2

    move v2, v13

    move-object v13, v5

    move-object/from16 v24, v14

    const/16 v5, 0x20

    move-object v14, v4

    move-object v4, v15

    move-object/from16 v15, p4

    move/from16 v16, v22

    move/from16 v17, v23

    invoke-static/range {v11 .. v17}, LP2/i;->b(Ljava/lang/String;ZLD1/f;LK4/a;Lv0/r;II)V

    sget-object v11, LJ2/e;->a:LJ2/e;

    invoke-static {}, LJ2/e;->c()Ljava/lang/String;

    move-result-object v11

    sget-object v12, LP2/G;->J:LP2/G;

    if-ne v9, v12, :cond_11

    const/4 v12, 0x1

    goto :goto_a

    :cond_11
    const/4 v12, 0x0

    :goto_a
    if-ne v3, v2, :cond_12

    const/4 v2, 0x1

    goto :goto_b

    :cond_12
    const/4 v2, 0x0

    :goto_b
    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v2, :cond_13

    if-ne v3, v4, :cond_14

    :cond_13
    new-instance v3, LP2/h;

    const/4 v2, 0x4

    invoke-direct {v3, v2, v10}, LP2/h;-><init>(ILK4/c;)V

    invoke-virtual {v0, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_14
    move-object v14, v3

    check-cast v14, LK4/a;

    const/16 v17, 0x4

    const/4 v13, 0x0

    const/16 v16, 0x0

    move-object/from16 v15, p4

    invoke-static/range {v11 .. v17}, LP2/i;->b(Ljava/lang/String;ZLD1/f;LK4/a;Lv0/r;II)V

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lv0/r;->p(Z)V

    iget-object v2, v1, LL2/f;->a:LY/q;

    invoke-interface {v2}, LY/q;->b()F

    move-result v2

    int-to-float v3, v5

    sub-float v5, v2, v3

    sub-float v2, v5, v8

    const/4 v11, 0x2

    int-to-float v3, v11

    div-float v21, v2, v3

    const/16 v2, 0xa9

    int-to-float v2, v2

    iget v15, v1, LL2/f;->b:F

    add-float/2addr v2, v15

    move-object/from16 v3, v24

    invoke-static {v3, v8, v2}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v2

    const/16 v3, 0x10c

    int-to-float v3, v3

    invoke-static {v2, v5, v3}, Landroidx/compose/foundation/layout/c;->m(LH0/q;FF)LH0/q;

    move-result-object v12

    const/4 v2, 0x3

    shr-int/lit8 v2, v6, 0x3

    and-int/lit8 v3, v2, 0xe

    or-int v3, v20, v3

    and-int/lit8 v2, v2, 0x70

    or-int v13, v3, v2

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object v6, v4

    const/4 v14, 0x0

    move v4, v5

    move-object v5, v12

    move-object v12, v6

    move-object/from16 v6, p4

    move v7, v13

    invoke-static/range {v2 .. v7}, LP2/E;->d(LP2/F;LP2/G;FLH0/q;Lv0/r;I)V

    const-string v2, "metric"

    invoke-static {v9, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x0

    move-object/from16 v3, p1

    move v4, v8

    iget-object v5, v3, LP2/F;->d:Ljava/util/Map;

    if-eqz v5, :cond_15

    invoke-interface {v5, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, LP2/J;

    if-eqz v5, :cond_15

    goto/16 :goto_10

    :cond_15
    invoke-virtual/range {p1 .. p2}, LP2/F;->b(LP2/G;)Ljava/util/ArrayList;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_16

    new-instance v5, LP2/J;

    invoke-direct {v5, v2, v2, v2, v2}, LP2/J;-><init>(FFFF)V

    goto/16 :goto_10

    :cond_16
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    const-wide v16, 0x9a7ec800L

    sub-long v6, v6, v16

    iget-object v8, v3, LP2/F;->c:Ljava/util/List;

    invoke-static {v8}, LP3/v5;->b(Ljava/util/Collection;)LP4/e;

    move-result-object v13

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v13}, LP4/c;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_c
    move-object v14, v13

    check-cast v14, LP4/d;

    iget-boolean v14, v14, LP4/d;->K:Z

    if-eqz v14, :cond_18

    move-object v14, v13

    check-cast v14, Ly4/w;

    invoke-virtual {v14}, Ly4/w;->next()Ljava/lang/Object;

    move-result-object v14

    move-object/from16 v16, v14

    check-cast v16, Ljava/lang/Number;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Number;->intValue()I

    move-result v11

    invoke-interface {v8, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, LP2/I;

    iget-wide v10, v11, LP2/I;->a:J

    cmp-long v10, v10, v6

    if-ltz v10, :cond_17

    invoke-virtual {v2, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_17
    move-object/from16 v10, p3

    const/4 v11, 0x2

    goto :goto_c

    :cond_18
    new-instance v6, Ljava/util/ArrayList;

    const/16 v7, 0xa

    invoke-static {v2, v7}, Ly4/m;->k(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_19

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->floatValue()F

    move-result v7

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_19
    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1a

    move-object v6, v5

    :cond_1a
    new-instance v2, LP2/J;

    invoke-static {v5}, Ly4/l;->A(Ljava/util/ArrayList;)F

    move-result v7

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v10, 0x2

    if-ge v8, v10, :cond_1b

    invoke-static {v5}, Ly4/l;->x(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->floatValue()F

    move-result v8

    goto :goto_e

    :cond_1b
    invoke-static {v5}, Ly4/l;->x(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->floatValue()F

    move-result v8

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v11

    sub-int/2addr v11, v10

    invoke-virtual {v5, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->floatValue()F

    move-result v11

    sub-float/2addr v8, v11

    :goto_e
    invoke-static {v6}, Ly4/l;->n(Ljava/util/List;)D

    move-result-wide v13

    double-to-float v6, v13

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v11

    if-ge v11, v10, :cond_1c

    invoke-static {v5}, Ly4/l;->x(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->floatValue()F

    move-result v5

    goto :goto_f

    :cond_1c
    invoke-static {v5}, Ly4/l;->x(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->floatValue()F

    move-result v10

    invoke-static {v5}, Ly4/l;->q(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->floatValue()F

    move-result v5

    sub-float v5, v10, v5

    :goto_f
    invoke-direct {v2, v7, v8, v6, v5}, LP2/J;-><init>(FFFF)V

    move-object v5, v2

    :goto_10
    sget-object v2, LP2/G;->I:LP2/G;

    if-ne v9, v2, :cond_1e

    const v6, 0x3274bc62

    invoke-virtual {v0, v6}, Lv0/r;->Z(I)V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v12, :cond_1d

    sget-object v6, LP2/A;->I:LP2/A;

    invoke-virtual {v0, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1d
    check-cast v6, LQ4/e;

    const/4 v7, 0x0

    :goto_11
    invoke-virtual {v0, v7}, Lv0/r;->p(Z)V

    check-cast v6, LK4/c;

    goto :goto_12

    :cond_1e
    const v6, 0x3274fe23

    invoke-virtual {v0, v6}, Lv0/r;->Z(I)V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v12, :cond_1f

    sget-object v6, LP2/B;->I:LP2/B;

    invoke-virtual {v0, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1f
    check-cast v6, LQ4/e;

    const/4 v7, 0x0

    goto :goto_11

    :goto_12
    if-ne v9, v2, :cond_21

    const v7, 0x32761941

    invoke-virtual {v0, v7}, Lv0/r;->Z(I)V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v12, :cond_20

    sget-object v7, LP2/C;->I:LP2/C;

    invoke-virtual {v0, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_20
    check-cast v7, LQ4/e;

    const/4 v8, 0x0

    :goto_13
    invoke-virtual {v0, v8}, Lv0/r;->p(Z)V

    check-cast v7, LK4/c;

    goto :goto_14

    :cond_21
    const v7, 0x32765ec3

    invoke-virtual {v0, v7}, Lv0/r;->Z(I)V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v12, :cond_22

    sget-object v7, LP2/D;->I:LP2/D;

    invoke-virtual {v0, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_22
    check-cast v7, LQ4/e;

    const/4 v8, 0x0

    goto :goto_13

    :goto_14
    if-ne v9, v2, :cond_23

    const-string v2, "P4P Growth"

    goto :goto_15

    :cond_23
    const-string v2, "kg Growth"

    :goto_15
    add-float v12, v4, v21

    add-float v8, v12, v4

    iget v10, v5, LP2/J;->a:F

    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    invoke-interface {v6, v10}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    move-object v12, v10

    check-cast v12, Ljava/lang/String;

    sget-wide v22, LO0/u;->c:J

    const/16 v10, 0x1c5

    int-to-float v10, v10

    add-float/2addr v10, v15

    const v20, 0x180d86

    const-string v11, "Peak"

    const/16 v18, 0x0

    move-wide/from16 v13, v22

    move/from16 v24, v15

    move v15, v4

    move/from16 v16, v10

    move/from16 v17, v21

    move-object/from16 v19, p4

    invoke-static/range {v11 .. v20}, LP2/E;->h(Ljava/lang/String;Ljava/lang/String;JFFFILv0/r;I)V

    iget v11, v5, LP2/J;->b:F

    invoke-static {v11, v6}, LP2/E;->i(FLK4/c;)Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x0

    cmpl-float v14, v11, v13

    if-lez v14, :cond_24

    sget-wide v14, LP2/i;->a:J

    move-wide v13, v14

    goto :goto_16

    :cond_24
    cmpg-float v11, v11, v13

    if-gez v11, :cond_25

    sget-wide v13, LP2/i;->b:J

    goto :goto_16

    :cond_25
    move-wide/from16 v13, v22

    :goto_16
    const v20, 0x180006

    const-string v11, "latest"

    const/16 v18, 0x1

    move v15, v8

    move/from16 v16, v10

    move/from16 v17, v21

    move-object/from16 v19, p4

    invoke-static/range {v11 .. v20}, LP2/E;->h(Ljava/lang/String;Ljava/lang/String;JFFFILv0/r;I)V

    iget v10, v5, LP2/J;->c:F

    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    invoke-interface {v7, v10}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    move-object v12, v7

    check-cast v12, Ljava/lang/String;

    const/16 v7, 0x285

    int-to-float v7, v7

    add-float v7, v7, v24

    const v20, 0x180d86

    const-string v11, "30D Average"

    const/16 v18, 0x2

    move-wide/from16 v13, v22

    move v15, v4

    move/from16 v16, v7

    move/from16 v17, v21

    move-object/from16 v19, p4

    invoke-static/range {v11 .. v20}, LP2/E;->h(Ljava/lang/String;Ljava/lang/String;JFFFILv0/r;I)V

    iget v4, v5, LP2/J;->d:F

    invoke-static {v4, v6}, LP2/E;->i(FLK4/c;)Ljava/lang/String;

    move-result-object v12

    const/4 v5, 0x0

    cmpl-float v6, v4, v5

    if-lez v6, :cond_26

    sget-wide v4, LP2/i;->a:J

    :goto_17
    move-wide v13, v4

    goto :goto_18

    :cond_26
    cmpg-float v4, v4, v5

    if-gez v4, :cond_27

    sget-wide v4, LP2/i;->b:J

    goto :goto_17

    :cond_27
    move-wide/from16 v13, v22

    :goto_18
    const/16 v18, 0x3

    const/high16 v20, 0x180000

    move-object v11, v2

    move v15, v8

    move/from16 v16, v7

    move/from16 v17, v21

    move-object/from16 v19, p4

    invoke-static/range {v11 .. v20}, LP2/E;->h(Ljava/lang/String;Ljava/lang/String;JFFFILv0/r;I)V

    goto :goto_19

    :cond_28
    move-object v3, v8

    invoke-virtual/range {p4 .. p4}, Lv0/r;->U()V

    :goto_19
    invoke-virtual/range {p4 .. p4}, Lv0/r;->t()Lv0/p0;

    move-result-object v7

    if-eqz v7, :cond_29

    new-instance v8, LD0/c;

    const/4 v6, 0x1

    move-object v0, v8

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, p5

    invoke-direct/range {v0 .. v6}, LD0/c;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;II)V

    iput-object v8, v7, Lv0/p0;->d:LK4/e;

    :cond_29
    return-void
.end method

.method public static final h(Ljava/lang/String;Ljava/lang/String;JFFFILv0/r;I)V
    .locals 39

    move-wide/from16 v3, p2

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v0, p8

    move/from16 v2, p9

    const v1, -0x4944884

    invoke-virtual {v0, v1}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v1, v2, 0x6

    if-nez v1, :cond_1

    move-object/from16 v1, p0

    invoke-virtual {v0, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_0

    const/4 v9, 0x4

    goto :goto_0

    :cond_0
    const/4 v9, 0x2

    :goto_0
    or-int/2addr v9, v2

    goto :goto_1

    :cond_1
    move-object/from16 v1, p0

    move v9, v2

    :goto_1
    and-int/lit8 v10, v2, 0x30

    move-object/from16 v12, p1

    if-nez v10, :cond_3

    invoke-virtual {v0, v12}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_2

    const/16 v10, 0x20

    goto :goto_2

    :cond_2
    const/16 v10, 0x10

    :goto_2
    or-int/2addr v9, v10

    :cond_3
    and-int/lit16 v10, v2, 0x180

    if-nez v10, :cond_5

    invoke-virtual {v0, v3, v4}, Lv0/r;->e(J)Z

    move-result v10

    if-eqz v10, :cond_4

    const/16 v10, 0x100

    goto :goto_3

    :cond_4
    const/16 v10, 0x80

    :goto_3
    or-int/2addr v9, v10

    :cond_5
    and-int/lit16 v10, v2, 0xc00

    if-nez v10, :cond_7

    invoke-virtual {v0, v5}, Lv0/r;->c(F)Z

    move-result v10

    if-eqz v10, :cond_6

    const/16 v10, 0x800

    goto :goto_4

    :cond_6
    const/16 v10, 0x400

    :goto_4
    or-int/2addr v9, v10

    :cond_7
    and-int/lit16 v10, v2, 0x6000

    if-nez v10, :cond_9

    invoke-virtual {v0, v6}, Lv0/r;->c(F)Z

    move-result v10

    if-eqz v10, :cond_8

    const/16 v10, 0x4000

    goto :goto_5

    :cond_8
    const/16 v10, 0x2000

    :goto_5
    or-int/2addr v9, v10

    :cond_9
    const/high16 v10, 0x30000

    and-int/2addr v10, v2

    if-nez v10, :cond_b

    invoke-virtual {v0, v7}, Lv0/r;->c(F)Z

    move-result v10

    if-eqz v10, :cond_a

    const/high16 v10, 0x20000

    goto :goto_6

    :cond_a
    const/high16 v10, 0x10000

    :goto_6
    or-int/2addr v9, v10

    :cond_b
    const/high16 v10, 0x180000

    and-int/2addr v10, v2

    if-nez v10, :cond_d

    invoke-virtual {v0, v8}, Lv0/r;->d(I)Z

    move-result v10

    if-eqz v10, :cond_c

    const/high16 v10, 0x100000

    goto :goto_7

    :cond_c
    const/high16 v10, 0x80000

    :goto_7
    or-int/2addr v9, v10

    :cond_d
    move/from16 v34, v9

    const v9, 0x92493

    and-int v9, v34, v9

    const v10, 0x92492

    const/4 v13, 0x0

    if-eq v9, v10, :cond_e

    const/4 v9, 0x1

    goto :goto_8

    :cond_e
    move v9, v13

    :goto_8
    and-int/lit8 v10, v34, 0x1

    invoke-virtual {v0, v10, v9}, Lv0/r;->R(IZ)Z

    move-result v9

    if-eqz v9, :cond_13

    sget-object v9, LH0/n;->a:LH0/n;

    invoke-static {v9, v5, v6}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v10

    mul-int/lit8 v14, v8, 0x2d

    add-int/lit8 v14, v14, 0x3c

    const/16 v15, 0xc

    int-to-float v15, v15

    invoke-static {v10, v14, v15}, LO3/R2;->a(LH0/q;IF)LH0/q;

    move-result-object v10

    const/16 v14, 0xb0

    int-to-float v14, v14

    invoke-static {v10, v7, v14}, Landroidx/compose/foundation/layout/c;->m(LH0/q;FF)LH0/q;

    move-result-object v10

    const/16 v14, 0x18

    int-to-float v14, v14

    invoke-static {v14}, Le0/g;->b(F)Le0/f;

    move-result-object v14

    invoke-static {v10, v14}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v10

    sget-object v14, LO0/q;->a:LO0/L;

    sget-wide v11, LP2/E;->a:J

    invoke-static {v10, v11, v12, v14}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v10

    sget-object v11, LH0/c;->I:LH0/h;

    invoke-static {v11, v13}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v12

    iget-wide v13, v0, Lv0/r;->T:J

    invoke-static {v13, v14}, Ljava/lang/Long;->hashCode(J)I

    move-result v13

    invoke-virtual/range {p8 .. p8}, Lv0/r;->l()Lv0/l0;

    move-result-object v14

    invoke-static {v10, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v10

    sget-object v17, Lg1/k;->f:Lg1/j;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v15, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p8 .. p8}, Lv0/r;->d0()V

    iget-boolean v1, v0, Lv0/r;->S:Z

    if-eqz v1, :cond_f

    invoke-virtual {v0, v15}, Lv0/r;->k(LK4/a;)V

    goto :goto_9

    :cond_f
    invoke-virtual/range {p8 .. p8}, Lv0/r;->n0()V

    :goto_9
    sget-object v1, Lg1/j;->f:Lg1/h;

    invoke-static {v1, v12, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, Lg1/j;->e:Lg1/h;

    invoke-static {v1, v14, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, Lg1/j;->g:Lg1/h;

    iget-boolean v12, v0, Lv0/r;->S:Z

    if-nez v12, :cond_10

    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v12

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v12, v14}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_11

    :cond_10
    invoke-static {v13, v0, v13, v1}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_11
    sget-object v1, Lg1/j;->d:Lg1/h;

    invoke-static {v1, v10, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, Landroidx/compose/foundation/layout/a;->a:Landroidx/compose/foundation/layout/a;

    sget-object v29, LO2/b;->l:Lr1/N;

    sget-wide v35, LO0/u;->c:J

    invoke-virtual {v1, v9, v11}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v10

    const/16 v11, 0x10

    int-to-float v11, v11

    invoke-static {v10, v11}, Landroidx/compose/foundation/layout/b;->h(LH0/q;F)LH0/q;

    move-result-object v10

    and-int/lit8 v12, v34, 0xe

    or-int/lit16 v12, v12, 0x180

    move/from16 v31, v12

    const/16 v27, 0x0

    const/16 v28, 0x0

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    const/4 v12, 0x1

    const/16 v16, 0x0

    const/16 v17, 0x0

    const-wide/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const-wide/16 v22, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v32, 0x0

    const v33, 0xfff8

    move-object/from16 v37, v9

    move-object/from16 v9, p0

    move/from16 v38, v11

    move-wide/from16 v11, v35

    move-object/from16 v30, p8

    invoke-static/range {v9 .. v33}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    sget-object v9, LH0/c;->O:LH0/h;

    move-object/from16 v10, v37

    invoke-virtual {v1, v10, v9}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v1

    move/from16 v9, v38

    invoke-static {v1, v9}, Landroidx/compose/foundation/layout/b;->h(LH0/q;F)LH0/q;

    move-result-object v10

    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    sget-object v9, Lv0/n;->a:Lv0/U;

    if-ne v1, v9, :cond_12

    new-instance v1, LN2/p;

    const/16 v9, 0xa

    invoke-direct {v1, v9}, LN2/p;-><init>(I)V

    invoke-virtual {v0, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_12
    move-object v11, v1

    check-cast v11, LK4/c;

    new-instance v1, LM2/b;

    const/4 v9, 0x1

    invoke-direct {v1, v9, v3, v4}, LM2/b;-><init>(IJ)V

    const v9, -0x650bb334

    invoke-static {v9, v1, v0}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v15

    shr-int/lit8 v1, v34, 0x3

    and-int/lit8 v1, v1, 0xe

    const v9, 0x186180

    or-int v17, v1, v9

    const-string v13, "statValue"

    const/4 v14, 0x0

    const/4 v12, 0x0

    const/16 v18, 0x28

    move-object/from16 v9, p1

    move-object/from16 v16, p8

    invoke-static/range {v9 .. v18}, Landroidx/compose/animation/a;->b(Ljava/lang/Object;LH0/q;LK4/c;LH0/d;Ljava/lang/String;LK4/c;LD0/g;Lv0/r;II)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lv0/r;->p(Z)V

    goto :goto_a

    :cond_13
    invoke-virtual/range {p8 .. p8}, Lv0/r;->U()V

    :goto_a
    invoke-virtual/range {p8 .. p8}, Lv0/r;->t()Lv0/p0;

    move-result-object v10

    if-eqz v10, :cond_14

    new-instance v11, LP2/q;

    move-object v0, v11

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-wide/from16 v3, p2

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p9

    invoke-direct/range {v0 .. v9}, LP2/q;-><init>(Ljava/lang/String;Ljava/lang/String;JFFFII)V

    iput-object v11, v10, Lv0/p0;->d:LK4/e;

    :cond_14
    return-void
.end method

.method public static final i(FLK4/c;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    cmpl-float v1, p0, v0

    if-lez v1, :cond_0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    invoke-interface {p1, p0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "+"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    cmpg-float v1, p0, v0

    if-gez v1, :cond_1

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    invoke-interface {p1, p0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "\u2212"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_1
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    invoke-interface {p1, p0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    :goto_0
    return-object p0
.end method
