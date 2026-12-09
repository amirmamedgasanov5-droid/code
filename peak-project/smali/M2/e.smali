.class public abstract LM2/e;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LD0/g;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, LM2/d;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LM2/d;-><init>(I)V

    new-instance v1, LD0/g;

    const v2, -0x450acd4a

    const/4 v3, 0x0

    invoke-direct {v1, v2, v0, v3}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    sput-object v1, LM2/e;->a:LD0/g;

    return-void
.end method

.method public static final a(Ljava/lang/String;FLK4/a;LH0/q;LL2/g;JJLK4/a;Lv0/r;I)V
    .locals 21

    move/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-wide/from16 v6, p5

    move-wide/from16 v8, p7

    move-object/from16 v10, p9

    move-object/from16 v0, p10

    move/from16 v1, p11

    const-string v11, "onClick"

    invoke-static {v3, v11}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v11, 0x48e351e3

    invoke-virtual {v0, v11}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v11, v1, 0x6

    move-object/from16 v15, p0

    if-nez v11, :cond_1

    invoke-virtual {v0, v15}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_0

    const/4 v11, 0x4

    goto :goto_0

    :cond_0
    const/4 v11, 0x2

    :goto_0
    or-int/2addr v11, v1

    goto :goto_1

    :cond_1
    move v11, v1

    :goto_1
    and-int/lit8 v12, v1, 0x30

    if-nez v12, :cond_3

    invoke-virtual {v0, v2}, Lv0/r;->c(F)Z

    move-result v12

    if-eqz v12, :cond_2

    const/16 v12, 0x20

    goto :goto_2

    :cond_2
    const/16 v12, 0x10

    :goto_2
    or-int/2addr v11, v12

    :cond_3
    and-int/lit16 v12, v1, 0x180

    if-nez v12, :cond_5

    invoke-virtual {v0, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_4

    const/16 v12, 0x100

    goto :goto_3

    :cond_4
    const/16 v12, 0x80

    :goto_3
    or-int/2addr v11, v12

    :cond_5
    and-int/lit16 v12, v1, 0xc00

    if-nez v12, :cond_7

    invoke-virtual {v0, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_6

    const/16 v12, 0x800

    goto :goto_4

    :cond_6
    const/16 v12, 0x400

    :goto_4
    or-int/2addr v11, v12

    :cond_7
    and-int/lit16 v12, v1, 0x6000

    if-nez v12, :cond_a

    if-nez v5, :cond_8

    const/4 v12, -0x1

    goto :goto_5

    :cond_8
    invoke-virtual/range {p4 .. p4}, Ljava/lang/Enum;->ordinal()I

    move-result v12

    :goto_5
    invoke-virtual {v0, v12}, Lv0/r;->d(I)Z

    move-result v12

    if-eqz v12, :cond_9

    const/16 v12, 0x4000

    goto :goto_6

    :cond_9
    const/16 v12, 0x2000

    :goto_6
    or-int/2addr v11, v12

    :cond_a
    const/high16 v12, 0x30000

    and-int/2addr v12, v1

    if-nez v12, :cond_c

    invoke-virtual {v0, v6, v7}, Lv0/r;->e(J)Z

    move-result v12

    if-eqz v12, :cond_b

    const/high16 v12, 0x20000

    goto :goto_7

    :cond_b
    const/high16 v12, 0x10000

    :goto_7
    or-int/2addr v11, v12

    :cond_c
    const/high16 v12, 0x180000

    and-int/2addr v12, v1

    if-nez v12, :cond_e

    invoke-virtual {v0, v8, v9}, Lv0/r;->e(J)Z

    move-result v12

    if-eqz v12, :cond_d

    const/high16 v12, 0x100000

    goto :goto_8

    :cond_d
    const/high16 v12, 0x80000

    :goto_8
    or-int/2addr v11, v12

    :cond_e
    const/high16 v12, 0xc00000

    and-int/2addr v12, v1

    if-nez v12, :cond_10

    invoke-virtual {v0, v10}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_f

    const/high16 v12, 0x800000

    goto :goto_9

    :cond_f
    const/high16 v12, 0x400000

    :goto_9
    or-int/2addr v11, v12

    :cond_10
    const v12, 0x492493

    and-int/2addr v12, v11

    const v14, 0x492492

    if-eq v12, v14, :cond_11

    const/4 v12, 0x1

    goto :goto_a

    :cond_11
    const/4 v12, 0x0

    :goto_a
    and-int/lit8 v14, v11, 0x1

    invoke-virtual {v0, v14, v12}, Lv0/r;->R(IZ)Z

    move-result v12

    if-eqz v12, :cond_19

    sget-object v12, Lv0/n;->a:Lv0/U;

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-static {v4, v14}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v14

    invoke-static {v14, v2}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v14

    const/high16 v18, 0x1c00000

    and-int v13, v11, v18

    const/high16 v1, 0x800000

    if-ne v13, v1, :cond_12

    const/4 v1, 0x1

    goto :goto_b

    :cond_12
    const/4 v1, 0x0

    :goto_b
    invoke-virtual/range {p10 .. p10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v13

    if-nez v1, :cond_13

    if-ne v13, v12, :cond_14

    :cond_13
    new-instance v13, LM2/a;

    const/4 v1, 0x0

    invoke-direct {v13, v10, v1}, LM2/a;-><init>(LK4/a;I)V

    invoke-virtual {v0, v13}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_14
    check-cast v13, LK4/c;

    invoke-static {v14, v13}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v1

    const/4 v13, 0x0

    const/4 v14, 0x1

    invoke-static {v1, v13, v5, v3, v14}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v1

    invoke-static {}, Le0/g;->a()Le0/f;

    move-result-object v14

    invoke-static {v1, v14}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v1

    sget-object v14, LO0/q;->a:LO0/L;

    invoke-static {v1, v6, v7, v14}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v1

    sget-object v14, LH0/c;->M:LH0/h;

    invoke-static {v14, v13}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v13

    iget-wide v2, v0, Lv0/r;->T:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    invoke-virtual/range {p10 .. p10}, Lv0/r;->l()Lv0/l0;

    move-result-object v3

    invoke-static {v1, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    sget-object v16, Lg1/k;->f:Lg1/j;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p10 .. p10}, Lv0/r;->d0()V

    iget-boolean v5, v0, Lv0/r;->S:Z

    if-eqz v5, :cond_15

    invoke-virtual {v0, v4}, Lv0/r;->k(LK4/a;)V

    goto :goto_c

    :cond_15
    invoke-virtual/range {p10 .. p10}, Lv0/r;->n0()V

    :goto_c
    sget-object v4, Lg1/j;->f:Lg1/h;

    invoke-static {v4, v13, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v4, Lg1/j;->e:Lg1/h;

    invoke-static {v4, v3, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->g:Lg1/h;

    iget-boolean v4, v0, Lv0/r;->S:Z

    if-nez v4, :cond_16

    invoke-virtual/range {p10 .. p10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v4, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_17

    :cond_16
    invoke-static {v2, v0, v2, v3}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_17
    sget-object v2, Lg1/j;->d:Lg1/h;

    invoke-static {v2, v1, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-virtual/range {p10 .. p10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v12, :cond_18

    new-instance v1, LE0/g;

    const/16 v2, 0x8

    invoke-direct {v1, v2}, LE0/g;-><init>(I)V

    invoke-virtual {v0, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_18
    move-object v13, v1

    check-cast v13, LK4/c;

    new-instance v1, LM2/b;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v8, v9}, LM2/b;-><init>(IJ)V

    const v2, 0x2680e333

    invoke-static {v2, v1, v0}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v17

    and-int/lit8 v1, v11, 0xe

    const v2, 0x186d80

    or-int/2addr v1, v2

    const-string v2, "buttonText"

    const/16 v16, 0x0

    const/4 v12, 0x0

    const/16 v20, 0x22

    move-object/from16 v11, p0

    const/4 v3, 0x1

    move-object v15, v2

    move-object/from16 v18, p10

    move/from16 v19, v1

    invoke-static/range {v11 .. v20}, Landroidx/compose/animation/a;->b(Ljava/lang/Object;LH0/q;LK4/c;LH0/d;Ljava/lang/String;LK4/c;LD0/g;Lv0/r;II)V

    invoke-virtual {v0, v3}, Lv0/r;->p(Z)V

    goto :goto_d

    :cond_19
    invoke-virtual/range {p10 .. p10}, Lv0/r;->U()V

    :goto_d
    invoke-virtual/range {p10 .. p10}, Lv0/r;->t()Lv0/p0;

    move-result-object v12

    if-eqz v12, :cond_1a

    new-instance v13, LM2/c;

    move-object v0, v13

    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-wide/from16 v6, p5

    move-wide/from16 v8, p7

    move-object/from16 v10, p9

    move/from16 v11, p11

    invoke-direct/range {v0 .. v11}, LM2/c;-><init>(Ljava/lang/String;FLK4/a;LH0/q;LL2/g;JJLK4/a;I)V

    iput-object v13, v12, Lv0/p0;->d:LK4/e;

    :cond_1a
    return-void
.end method

.method public static final b(FF)F
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    add-float/2addr p1, v0

    mul-float/2addr p1, p0

    return p1
.end method

.method public static final c(FF)F
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    add-float/2addr p1, v0

    div-float/2addr p0, p1

    return p0
.end method

.method public static final d(LK4/a;LK4/a;Lv0/r;)LM2/L;
    .locals 5

    const-string v0, "position"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "velocity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lv0/n;->a:Lv0/U;

    if-ne v0, v1, :cond_0

    new-instance v0, LM2/L;

    invoke-direct {v0}, LM2/L;-><init>()V

    invoke-virtual {p2, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_0
    check-cast v0, LM2/L;

    sget-object v2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p2, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {p2, p1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    or-int/2addr v3, v4

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v3, :cond_1

    if-ne v4, v1, :cond_2

    :cond_1
    new-instance v4, LM2/J;

    const/4 v1, 0x0

    invoke-direct {v4, p1, v0, p0, v1}, LM2/J;-><init>(LK4/a;LM2/L;LK4/a;LB4/d;)V

    invoke-virtual {p2, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2
    check-cast v4, LK4/e;

    invoke-static {v4, v2, p2}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    return-object v0
.end method
