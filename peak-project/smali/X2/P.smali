.class public abstract LX2/P;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lv0/B;

.field public static final b:F

.field public static final c:J

.field public static final d:F


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, LU2/b;

    const/16 v1, 0x13

    invoke-direct {v0, v1}, LU2/b;-><init>(I)V

    sget-object v1, Lv0/U;->N:Lv0/U;

    new-instance v2, Lv0/B;

    invoke-direct {v2, v1, v0}, Lv0/B;-><init>(Lv0/K0;LK4/a;)V

    sput-object v2, LX2/P;->a:Lv0/B;

    const/16 v0, 0x34

    int-to-float v0, v0

    sput v0, LX2/P;->b:F

    const-wide v1, 0xff0e0e0fL

    invoke-static {v1, v2}, LO0/q;->d(J)J

    move-result-wide v1

    sput-wide v1, LX2/P;->c:J

    const/4 v1, 0x4

    int-to-float v1, v1

    mul-float/2addr v0, v1

    const/16 v1, 0xc

    int-to-float v1, v1

    add-float/2addr v0, v1

    const/16 v1, 0xa

    int-to-float v1, v1

    add-float/2addr v0, v1

    sput v0, LX2/P;->d:F

    return-void
.end method

.method public static final a(Ljava/lang/String;Lv0/r;I)V
    .locals 29

    move-object/from16 v2, p0

    move-object/from16 v0, p1

    move/from16 v15, p2

    const-string v1, "text"

    invoke-static {v2, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v1, -0x4ee4f392

    invoke-virtual {v0, v1}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v1, v15, 0x6

    const/4 v13, 0x2

    if-nez v1, :cond_1

    invoke-virtual {v0, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_0

    :cond_0
    move v1, v13

    :goto_0
    or-int/2addr v1, v15

    goto :goto_1

    :cond_1
    move v1, v15

    :goto_1
    and-int/lit8 v3, v1, 0x3

    const/4 v14, 0x1

    const/4 v12, 0x0

    if-eq v3, v13, :cond_2

    move v3, v14

    goto :goto_2

    :cond_2
    move v3, v12

    :goto_2
    and-int/lit8 v4, v1, 0x1

    invoke-virtual {v0, v4, v3}, Lv0/r;->R(IZ)Z

    move-result v3

    if-eqz v3, :cond_8

    const-string v3, "caret"

    invoke-static {v3, v0}, LR/d;->l(Ljava/lang/String;Lv0/r;)LR/I;

    move-result-object v3

    sget-object v4, LR/y;->b:LD/c;

    const/16 v5, 0x208

    invoke-static {v5, v12, v4, v13}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v4

    sget-object v5, LR/T;->J:LR/T;

    invoke-static {v4, v5}, LR/d;->k(LR/D0;LR/T;)LR/E;

    move-result-object v6

    const/4 v5, 0x0

    const-string v7, "caretAlpha"

    const/high16 v4, 0x3f800000    # 1.0f

    const/16 v9, 0x71b8

    move-object/from16 v8, p1

    invoke-static/range {v3 .. v9}, LR/d;->e(LR/I;FFLR/E;Ljava/lang/String;Lv0/r;I)LR/F;

    move-result-object v3

    sget-object v4, LH0/c;->S:LH0/g;

    sget-object v11, LH0/n;->a:LH0/n;

    sget-object v5, LY/i;->a:LY/b;

    const/16 v6, 0x30

    invoke-static {v5, v4, v0, v6}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v4

    iget-wide v5, v0, Lv0/r;->T:J

    invoke-static {v5, v6}, Ljava/lang/Long;->hashCode(J)I

    move-result v5

    invoke-virtual/range {p1 .. p1}, Lv0/r;->l()Lv0/l0;

    move-result-object v6

    invoke-static {v11, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v7

    sget-object v8, Lg1/k;->f:Lg1/j;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v8, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->d0()V

    iget-boolean v9, v0, Lv0/r;->S:Z

    if-eqz v9, :cond_3

    invoke-virtual {v0, v8}, Lv0/r;->k(LK4/a;)V

    goto :goto_3

    :cond_3
    invoke-virtual/range {p1 .. p1}, Lv0/r;->n0()V

    :goto_3
    sget-object v8, Lg1/j;->f:Lg1/h;

    invoke-static {v8, v4, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v4, Lg1/j;->e:Lg1/h;

    invoke-static {v4, v6, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v4, Lg1/j;->g:Lg1/h;

    iget-boolean v6, v0, Lv0/r;->S:Z

    if-nez v6, :cond_4

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v6, v8}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5

    :cond_4
    invoke-static {v5, v0, v5, v4}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_5
    sget-object v4, Lg1/j;->d:Lg1/h;

    invoke-static {v4, v7, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v20, LO2/b;->b:Lr1/N;

    sget-wide v9, LO2/a;->g:J

    and-int/lit8 v1, v1, 0xe

    or-int/lit16 v1, v1, 0x180

    move/from16 v22, v1

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/4 v1, 0x0

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-wide/16 v16, 0x0

    move-wide/from16 v25, v9

    move-wide/from16 v9, v16

    const/16 v16, 0x0

    move-object/from16 v27, v11

    move-object/from16 v11, v16

    move-object/from16 v12, v16

    const-wide/16 v16, 0x0

    move-wide/from16 v13, v16

    const/16 v16, 0x0

    move/from16 v15, v16

    const/16 v17, 0x1

    const v23, 0x180d80

    const v24, 0xcffa

    move-object/from16 v0, p0

    move-object/from16 v28, v3

    move-wide/from16 v2, v25

    move-object/from16 v21, p1

    invoke-static/range {v0 .. v24}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v0, 0x1

    int-to-float v6, v0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v7, 0x0

    const/16 v10, 0xe

    move-object/from16 v5, v27

    invoke-static/range {v5 .. v10}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v1

    const/4 v2, 0x2

    int-to-float v2, v2

    invoke-static {v1, v2}, Landroidx/compose/foundation/layout/c;->o(LH0/q;F)LH0/q;

    move-result-object v1

    const/16 v2, 0x16

    int-to-float v2, v2

    invoke-static {v1, v2}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v1

    move-object/from16 v2, p1

    move-object/from16 v3, v28

    invoke-virtual {v2, v3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v4, :cond_6

    sget-object v4, Lv0/n;->a:Lv0/U;

    if-ne v5, v4, :cond_7

    :cond_6
    new-instance v5, LV2/V0;

    const/4 v4, 0x2

    invoke-direct {v5, v3, v4}, LV2/V0;-><init>(LR/F;I)V

    invoke-virtual {v2, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_7
    check-cast v5, LK4/c;

    invoke-static {v1, v5}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v1

    sget-object v3, LO0/q;->a:LO0/L;

    move-wide/from16 v4, v25

    invoke-static {v1, v4, v5, v3}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v1

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, LY/l;->a(LH0/q;Lv0/r;I)V

    invoke-virtual {v2, v0}, Lv0/r;->p(Z)V

    goto :goto_4

    :cond_8
    move-object v2, v0

    invoke-virtual/range {p1 .. p1}, Lv0/r;->U()V

    :goto_4
    invoke-virtual/range {p1 .. p1}, Lv0/r;->t()Lv0/p0;

    move-result-object v0

    if-eqz v0, :cond_9

    new-instance v1, LN2/q;

    const/4 v2, 0x1

    move-object/from16 v3, p0

    move/from16 v4, p2

    invoke-direct {v1, v4, v2, v3}, LN2/q;-><init>(IILjava/lang/String;)V

    iput-object v1, v0, Lv0/p0;->d:LK4/e;

    :cond_9
    return-void
.end method

.method public static final b(LX2/Q;LH0/q;Lv0/r;I)V
    .locals 46

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v15, p2

    move/from16 v14, p3

    const-string v2, "state"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v2, -0x575c9d41

    invoke-virtual {v15, v2}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v2, v14, 0x6

    if-nez v2, :cond_1

    invoke-virtual {v15, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x4

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    :goto_0
    or-int/2addr v2, v14

    goto :goto_1

    :cond_1
    move v2, v14

    :goto_1
    and-int/lit8 v3, v14, 0x30

    if-nez v3, :cond_3

    invoke-virtual {v15, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/16 v3, 0x20

    goto :goto_2

    :cond_2
    const/16 v3, 0x10

    :goto_2
    or-int/2addr v2, v3

    :cond_3
    move/from16 v16, v2

    and-int/lit8 v2, v16, 0x13

    const/16 v10, 0x12

    const/4 v9, 0x0

    if-eq v2, v10, :cond_4

    const/4 v2, 0x1

    goto :goto_3

    :cond_4
    move v2, v9

    :goto_3
    and-int/lit8 v3, v16, 0x1

    invoke-virtual {v15, v3, v2}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_2f

    invoke-static/range {p2 .. p2}, LO3/P2;->a(Lv0/r;)LL2/j;

    move-result-object v8

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    sget-object v7, Lv0/n;->a:Lv0/U;

    if-ne v2, v7, :cond_5

    invoke-static/range {p2 .. p2}, Lv0/b;->k(Lv0/r;)LU4/w;

    move-result-object v2

    invoke-virtual {v15, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5
    move-object/from16 v17, v2

    check-cast v17, LU4/w;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v1, v6}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v2

    const/16 v3, 0x1c

    int-to-float v3, v3

    const/4 v4, 0x0

    const/16 v5, 0xc

    invoke-static {v3, v3, v4, v4, v5}, Le0/g;->c(FFFFI)Le0/f;

    move-result-object v3

    invoke-static {v2, v3}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v2

    sget-object v4, LO0/q;->a:LO0/L;

    sget-wide v12, LX2/P;->c:J

    invoke-static {v2, v12, v13, v4}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v2

    const/16 v3, 0xa

    int-to-float v3, v3

    int-to-float v5, v5

    invoke-static {v2, v3, v5, v3, v3}, Landroidx/compose/foundation/layout/b;->k(LH0/q;FFFF)LH0/q;

    move-result-object v2

    sget-object v3, LY/i;->c:LY/d;

    sget-object v12, LH0/c;->U:LH0/f;

    invoke-static {v3, v12, v15, v9}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v5

    iget-wide v10, v15, Lv0/r;->T:J

    invoke-static {v10, v11}, Ljava/lang/Long;->hashCode(J)I

    move-result v10

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v11

    invoke-static {v2, v15}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    sget-object v21, Lg1/k;->f:Lg1/j;

    invoke-virtual/range {v21 .. v21}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v13, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    iget-boolean v6, v15, Lv0/r;->S:Z

    if-eqz v6, :cond_6

    invoke-virtual {v15, v13}, Lv0/r;->k(LK4/a;)V

    goto :goto_4

    :cond_6
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    :goto_4
    sget-object v6, Lg1/j;->f:Lg1/h;

    invoke-static {v6, v5, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v5, Lg1/j;->e:Lg1/h;

    invoke-static {v5, v11, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v11, Lg1/j;->g:Lg1/h;

    iget-boolean v9, v15, Lv0/r;->S:Z

    if-nez v9, :cond_7

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    move-object/from16 v24, v4

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v9, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_8

    goto :goto_5

    :cond_7
    move-object/from16 v24, v4

    :goto_5
    invoke-static {v10, v15, v10, v11}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_8
    sget-object v4, Lg1/j;->d:Lg1/h;

    invoke-static {v4, v2, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/4 v2, 0x6

    int-to-float v9, v2

    invoke-static {v9}, LY/i;->g(F)LY/g;

    move-result-object v9

    sget-object v10, LH0/n;->a:LH0/n;

    sget-object v14, LH0/c;->R:LH0/g;

    invoke-static {v9, v14, v15, v2}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v2

    move-object/from16 v25, v8

    iget-wide v8, v15, Lv0/r;->T:J

    invoke-static {v8, v9}, Ljava/lang/Long;->hashCode(J)I

    move-result v8

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v9

    invoke-static {v10, v15}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    iget-boolean v0, v15, Lv0/r;->S:Z

    if-eqz v0, :cond_9

    invoke-virtual {v15, v13}, Lv0/r;->k(LK4/a;)V

    goto :goto_6

    :cond_9
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    :goto_6
    invoke-static {v6, v2, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v5, v9, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v0, v15, Lv0/r;->S:Z

    if-nez v0, :cond_a

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    :cond_a
    invoke-static {v8, v15, v8, v11}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_b
    invoke-static {v4, v1, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/high16 v0, 0x40400000    # 3.0f

    invoke-static {v0}, LY/j0;->a(F)LH0/q;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v3, v12, v15, v1}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v2

    iget-wide v8, v15, Lv0/r;->T:J

    invoke-static {v8, v9}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v3

    invoke-static {v0, v15}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v0

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    iget-boolean v8, v15, Lv0/r;->S:Z

    if-eqz v8, :cond_c

    invoke-virtual {v15, v13}, Lv0/r;->k(LK4/a;)V

    goto :goto_7

    :cond_c
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    :goto_7
    invoke-static {v6, v2, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v5, v3, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v2, v15, Lv0/r;->S:Z

    if-nez v2, :cond_d

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_e

    :cond_d
    invoke-static {v1, v15, v1, v11}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_e
    invoke-static {v4, v0, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const-string v0, "789"

    const-string v1, "123"

    const-string v2, "456"

    filled-new-array {v1, v2, v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    const v1, 0x135dbb1a

    invoke-virtual {v15, v1}, Lv0/r;->Z(I)V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_18

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v10, v2}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v3

    sget-object v2, LY/i;->a:LY/b;

    const/4 v9, 0x0

    invoke-static {v2, v14, v15, v9}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v2

    iget-wide v4, v15, Lv0/r;->T:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v4

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v5

    invoke-static {v3, v15}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v3

    sget-object v6, Lg1/k;->f:Lg1/j;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    iget-boolean v8, v15, Lv0/r;->S:Z

    if-eqz v8, :cond_f

    invoke-virtual {v15, v6}, Lv0/r;->k(LK4/a;)V

    goto :goto_9

    :cond_f
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    :goto_9
    sget-object v6, Lg1/j;->f:Lg1/h;

    invoke-static {v6, v2, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v2, Lg1/j;->e:Lg1/h;

    invoke-static {v2, v5, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v2, Lg1/j;->g:Lg1/h;

    iget-boolean v5, v15, Lv0/r;->S:Z

    if-nez v5, :cond_10

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v5, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_11

    :cond_10
    invoke-static {v4, v15, v4, v2}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_11
    sget-object v2, Lg1/j;->d:Lg1/h;

    invoke-static {v2, v3, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const v2, 0xd672af

    invoke-virtual {v15, v2}, Lv0/r;->Z(I)V

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v13

    move v11, v9

    :goto_a
    if-ge v11, v13, :cond_17

    invoke-virtual {v1, v11}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v22, v10

    const/high16 v6, 0x3f800000    # 1.0f

    float-to-double v9, v6

    const-wide/16 v26, 0x0

    cmpl-double v3, v9, v26

    if-lez v3, :cond_12

    goto :goto_b

    :cond_12
    const-string v3, "invalid weight; must be greater than zero"

    invoke-static {v3}, LZ/a;->a(Ljava/lang/String;)V

    :goto_b
    new-instance v5, Landroidx/compose/foundation/layout/LayoutWeightElement;

    const v3, 0x7f7fffff    # Float.MAX_VALUE

    invoke-static {v6, v3}, LO3/y3;->b(FF)F

    move-result v3

    const/4 v10, 0x1

    invoke-direct {v5, v3, v10}, Landroidx/compose/foundation/layout/LayoutWeightElement;-><init>(FZ)V

    and-int/lit8 v3, v16, 0xe

    const/4 v8, 0x4

    if-ne v3, v8, :cond_13

    move/from16 v21, v10

    goto :goto_c

    :cond_13
    const/16 v21, 0x0

    :goto_c
    invoke-virtual/range {p2 .. p2}, Lv0/r;->G()Ljava/lang/Object;

    move-result-object v3

    instance-of v8, v3, Ljava/lang/Character;

    if-eqz v8, :cond_14

    check-cast v3, Ljava/lang/Character;

    invoke-virtual {v3}, Ljava/lang/Character;->charValue()C

    move-result v3

    if-ne v2, v3, :cond_14

    const/4 v3, 0x0

    goto :goto_d

    :cond_14
    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v3

    invoke-virtual {v15, v3}, Lv0/r;->l0(Ljava/lang/Object;)V

    move v3, v10

    :goto_d
    or-int v3, v21, v3

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-nez v3, :cond_16

    if-ne v8, v7, :cond_15

    goto :goto_e

    :cond_15
    move-object/from16 v9, p0

    goto :goto_f

    :cond_16
    :goto_e
    new-instance v8, LX2/I;

    move-object/from16 v9, p0

    invoke-direct {v8, v9, v2}, LX2/I;-><init>(LX2/Q;C)V

    invoke-virtual {v15, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_f
    check-cast v8, LK4/a;

    const/16 v21, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0xc

    move-object/from16 v2, v25

    move-object/from16 v3, v17

    move-object/from16 v31, v24

    move/from16 v6, v21

    move-object/from16 v32, v7

    move/from16 v7, v26

    move-object/from16 v21, v25

    move/from16 v24, v13

    move-object v13, v9

    move-object/from16 v9, p2

    move/from16 v20, v10

    move-object/from16 v33, v22

    move/from16 v10, v27

    move-object/from16 v22, v0

    move/from16 v0, v20

    move/from16 v20, v11

    move/from16 v11, v28

    invoke-static/range {v2 .. v11}, LX2/P;->c(LL2/j;LU4/w;Ljava/lang/String;LH0/q;ZZLK4/a;Lv0/r;II)V

    add-int/lit8 v11, v20, 0x1

    move-object/from16 v0, v22

    move/from16 v13, v24

    move-object/from16 v24, v31

    move-object/from16 v7, v32

    move-object/from16 v10, v33

    const/4 v9, 0x0

    goto/16 :goto_a

    :cond_17
    move-object/from16 v13, p0

    move-object/from16 v22, v0

    move-object/from16 v32, v7

    move v11, v9

    move-object/from16 v33, v10

    move-object/from16 v31, v24

    move-object/from16 v21, v25

    const/4 v0, 0x1

    invoke-virtual {v15, v11}, Lv0/r;->p(Z)V

    invoke-virtual {v15, v0}, Lv0/r;->p(Z)V

    move-object/from16 v25, v21

    move-object/from16 v0, v22

    move-object/from16 v24, v31

    move-object/from16 v7, v32

    move-object/from16 v10, v33

    goto/16 :goto_8

    :cond_18
    move-object/from16 v32, v7

    move-object/from16 v33, v10

    move-object/from16 v31, v24

    move-object/from16 v21, v25

    const/4 v0, 0x1

    const/4 v11, 0x0

    move-object/from16 v13, p0

    invoke-virtual {v15, v11}, Lv0/r;->p(Z)V

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v10, v1}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v2

    sget-object v3, LY/i;->a:LY/b;

    invoke-static {v3, v14, v15, v11}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v3

    iget-wide v4, v15, Lv0/r;->T:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v4

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v5

    invoke-static {v2, v15}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    sget-object v6, Lg1/k;->f:Lg1/j;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v14, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    iget-boolean v6, v15, Lv0/r;->S:Z

    if-eqz v6, :cond_19

    invoke-virtual {v15, v14}, Lv0/r;->k(LK4/a;)V

    goto :goto_10

    :cond_19
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    :goto_10
    sget-object v9, Lg1/j;->f:Lg1/h;

    invoke-static {v9, v3, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v8, Lg1/j;->e:Lg1/h;

    invoke-static {v8, v5, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v7, Lg1/j;->g:Lg1/h;

    iget-boolean v3, v15, Lv0/r;->S:Z

    if-nez v3, :cond_1a

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v3, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1b

    :cond_1a
    invoke-static {v4, v15, v4, v7}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_1b
    sget-object v6, Lg1/j;->d:Lg1/h;

    invoke-static {v6, v2, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-object v2, v13, LX2/Q;->c:Lv0/g0;

    invoke-virtual {v2}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_1c

    const-string v3, "."

    :goto_11
    move-object v4, v3

    goto :goto_12

    :cond_1c
    const-string v3, ""

    goto :goto_11

    :goto_12
    invoke-static {v1}, LY/j0;->a(F)LH0/q;

    move-result-object v5

    invoke-virtual {v2}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v20

    and-int/lit8 v3, v16, 0xe

    const/4 v2, 0x4

    if-ne v3, v2, :cond_1d

    move v2, v0

    goto :goto_13

    :cond_1d
    move v2, v11

    :goto_13
    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    if-nez v2, :cond_1e

    move-object/from16 v2, v32

    if-ne v11, v2, :cond_1f

    goto :goto_14

    :cond_1e
    move-object/from16 v2, v32

    :goto_14
    new-instance v11, LX2/J;

    const/4 v0, 0x0

    invoke-direct {v11, v13, v0}, LX2/J;-><init>(LX2/Q;I)V

    invoke-virtual {v15, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1f
    move-object v0, v11

    check-cast v0, LK4/a;

    const/16 v11, 0x8

    const/16 v16, 0x0

    const/16 v22, 0x0

    move-object/from16 v34, v2

    move-object/from16 v2, v21

    move/from16 v35, v3

    move-object/from16 v3, v17

    move-object/from16 v36, v6

    move/from16 v6, v20

    move-object/from16 v37, v7

    move/from16 v7, v16

    move-object/from16 v38, v8

    move-object v8, v0

    move-object v0, v9

    move-object/from16 v9, p2

    move-object/from16 v39, v10

    move/from16 v10, v22

    invoke-static/range {v2 .. v11}, LX2/P;->c(LL2/j;LU4/w;Ljava/lang/String;LH0/q;ZZLK4/a;Lv0/r;II)V

    invoke-static {v1}, LY/j0;->a(F)LH0/q;

    move-result-object v5

    move/from16 v11, v35

    const/4 v2, 0x4

    if-ne v11, v2, :cond_20

    const/4 v2, 0x1

    goto :goto_15

    :cond_20
    const/4 v2, 0x0

    :goto_15
    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v10, v34

    if-nez v2, :cond_21

    if-ne v3, v10, :cond_22

    :cond_21
    new-instance v3, LX2/J;

    const/4 v2, 0x1

    invoke-direct {v3, v13, v2}, LX2/J;-><init>(LX2/Q;I)V

    invoke-virtual {v15, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_22
    move-object v8, v3

    check-cast v8, LK4/a;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-string v4, "0"

    const/16 v16, 0x6

    const/16 v20, 0xc

    move-object/from16 v2, v21

    move-object/from16 v3, v17

    move-object/from16 v9, p2

    move-object/from16 v40, v10

    move/from16 v10, v16

    move/from16 v41, v11

    move/from16 v11, v20

    invoke-static/range {v2 .. v11}, LX2/P;->c(LL2/j;LU4/w;Ljava/lang/String;LH0/q;ZZLK4/a;Lv0/r;II)V

    invoke-static {v1}, LY/j0;->a(F)LH0/q;

    move-result-object v2

    const/4 v11, 0x0

    invoke-static {v2, v15, v11}, LX2/P;->d(LH0/q;Lv0/r;I)V

    const/4 v2, 0x1

    invoke-virtual {v15, v2}, Lv0/r;->p(Z)V

    invoke-virtual {v15, v2}, Lv0/r;->p(Z)V

    invoke-static {v1}, LY/j0;->a(F)LH0/q;

    move-result-object v2

    sget-object v3, LY/i;->c:LY/d;

    invoke-static {v3, v12, v15, v11}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v3

    iget-wide v4, v15, Lv0/r;->T:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v4

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v5

    invoke-static {v2, v15}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    iget-boolean v6, v15, Lv0/r;->S:Z

    if-eqz v6, :cond_23

    invoke-virtual {v15, v14}, Lv0/r;->k(LK4/a;)V

    goto :goto_16

    :cond_23
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    :goto_16
    invoke-static {v0, v3, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v12, v38

    invoke-static {v12, v5, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v3, v15, Lv0/r;->S:Z

    if-nez v3, :cond_24

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v3, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_25

    :cond_24
    move-object/from16 v10, v37

    goto :goto_17

    :cond_25
    move-object/from16 v9, v36

    move-object/from16 v10, v37

    goto :goto_18

    :goto_17
    invoke-static {v4, v15, v4, v10}, LA/f;->t(ILv0/r;ILg1/h;)V

    move-object/from16 v9, v36

    :goto_18
    invoke-static {v9, v2, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v8, v39

    invoke-static {v8, v1}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v5

    move/from16 v7, v41

    const/4 v2, 0x4

    if-ne v7, v2, :cond_26

    const/4 v2, 0x1

    goto :goto_19

    :cond_26
    move v2, v11

    :goto_19
    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v6, v40

    if-nez v2, :cond_27

    if-ne v3, v6, :cond_28

    :cond_27
    new-instance v3, LX2/J;

    const/4 v2, 0x2

    invoke-direct {v3, v13, v2}, LX2/J;-><init>(LX2/Q;I)V

    invoke-virtual {v15, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_28
    move-object/from16 v16, v3

    check-cast v16, LK4/a;

    const/16 v20, 0x0

    const/16 v22, 0x1

    const-string v4, "\u232b"

    const/16 v23, 0xc36

    const/16 v24, 0x4

    move-object/from16 v2, v21

    move-object/from16 v3, v17

    move-object/from16 v42, v6

    move/from16 v6, v20

    move/from16 v43, v7

    move/from16 v7, v22

    move-object/from16 v17, v8

    move-object/from16 v8, v16

    move-object/from16 v44, v9

    move-object/from16 v9, p2

    move-object/from16 v45, v10

    move/from16 v10, v23

    move/from16 v11, v24

    invoke-static/range {v2 .. v11}, LX2/P;->c(LL2/j;LU4/w;Ljava/lang/String;LH0/q;ZZLK4/a;Lv0/r;II)V

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v26, 0x0

    sget v2, LX2/P;->b:F

    const/16 v30, 0xd

    move-object/from16 v25, v17

    move/from16 v27, v2

    invoke-static/range {v25 .. v30}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v3

    invoke-static {v3, v1}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v1

    const/4 v3, 0x2

    int-to-float v3, v3

    mul-float/2addr v2, v3

    invoke-static {v1, v2}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v1

    const/16 v2, 0x12

    int-to-float v2, v2

    invoke-static {v2}, Le0/g;->b(F)Le0/f;

    move-result-object v2

    invoke-static {v1, v2}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v1

    sget-wide v2, LO2/a;->g:J

    move-object/from16 v4, v31

    invoke-static {v1, v2, v3, v4}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v1

    sget-object v2, Lx4/n;->a:Lx4/n;

    move-object/from16 v3, v21

    invoke-virtual {v15, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    move/from16 v6, v43

    const/4 v5, 0x4

    if-ne v6, v5, :cond_29

    const/4 v11, 0x1

    goto :goto_1a

    :cond_29
    const/4 v11, 0x0

    :goto_1a
    or-int/2addr v4, v11

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v4, :cond_2a

    move-object/from16 v4, v42

    if-ne v5, v4, :cond_2b

    :cond_2a
    new-instance v5, LP2/b0;

    const/4 v4, 0x3

    invoke-direct {v5, v3, v4, v13}, LP2/b0;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v15, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2b
    check-cast v5, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    invoke-static {v1, v2, v5}, La1/B;->a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;

    move-result-object v1

    sget-object v2, LH0/c;->M:LH0/h;

    const/4 v3, 0x0

    invoke-static {v2, v3}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v2

    iget-wide v3, v15, Lv0/r;->T:J

    invoke-static {v3, v4}, Ljava/lang/Long;->hashCode(J)I

    move-result v3

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v4

    invoke-static {v1, v15}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    iget-boolean v5, v15, Lv0/r;->S:Z

    if-eqz v5, :cond_2c

    invoke-virtual {v15, v14}, Lv0/r;->k(LK4/a;)V

    goto :goto_1b

    :cond_2c
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    :goto_1b
    invoke-static {v0, v2, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v12, v4, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v0, v15, Lv0/r;->S:Z

    if-nez v0, :cond_2d

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2e

    :cond_2d
    move-object/from16 v0, v45

    goto :goto_1d

    :cond_2e
    :goto_1c
    move-object/from16 v0, v44

    goto :goto_1e

    :goto_1d
    invoke-static {v3, v15, v3, v0}, LA/f;->t(ILv0/r;ILg1/h;)V

    goto :goto_1c

    :goto_1e
    invoke-static {v0, v1, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v22, LO2/b;->f:Lr1/N;

    sget-wide v4, LO0/u;->b:J

    const/16 v21, 0x0

    const/16 v24, 0x186

    const-string v2, "done"

    const/4 v3, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const/4 v0, 0x0

    move-object v1, v13

    move-object v13, v0

    const/4 v14, 0x0

    move/from16 v0, p3

    const-wide/16 v16, 0x0

    move-wide/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/high16 v25, 0x180000

    const v26, 0xfffa

    move-object/from16 v23, p2

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v2, p2

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lv0/r;->p(Z)V

    invoke-virtual {v2, v3}, Lv0/r;->p(Z)V

    invoke-virtual {v2, v3}, Lv0/r;->p(Z)V

    invoke-virtual {v2, v3}, Lv0/r;->p(Z)V

    goto :goto_1f

    :cond_2f
    move-object v1, v0

    move v0, v14

    move-object v2, v15

    invoke-virtual/range {p2 .. p2}, Lv0/r;->U()V

    :goto_1f
    invoke-virtual/range {p2 .. p2}, Lv0/r;->t()Lv0/p0;

    move-result-object v2

    if-eqz v2, :cond_30

    new-instance v3, LD0/e;

    const/16 v4, 0xb

    move-object/from16 v5, p1

    invoke-direct {v3, v1, v5, v0, v4}, LD0/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;II)V

    iput-object v3, v2, Lv0/p0;->d:LK4/e;

    :cond_30
    return-void
.end method

.method public static final c(LL2/j;LU4/w;Ljava/lang/String;LH0/q;ZZLK4/a;Lv0/r;II)V
    .locals 33

    move-object/from16 v12, p7

    move/from16 v0, p8

    const/16 v1, 0xc00

    const/4 v2, 0x4

    and-int/lit8 v3, p9, 0x4

    if-eqz v3, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    move/from16 v3, p4

    :goto_0
    and-int/lit8 v4, p9, 0x8

    const/4 v11, 0x0

    if-eqz v4, :cond_1

    move v7, v11

    goto :goto_1

    :cond_1
    move/from16 v7, p5

    :goto_1
    invoke-static/range {p6 .. p7}, Lv0/b;->x(Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object v10

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    sget-object v5, Lv0/n;->a:Lv0/U;

    if-ne v4, v5, :cond_2

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v4}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v4

    invoke-virtual {v12, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2
    move-object v9, v4

    check-cast v9, Lv0/Y;

    invoke-interface {v9}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_3

    const/high16 v4, 0x3f800000    # 1.0f

    goto :goto_2

    :cond_3
    const/4 v4, 0x0

    :goto_2
    invoke-interface {v9}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    if-eqz v6, :cond_4

    const/16 v6, 0x28

    goto :goto_3

    :cond_4
    const/16 v6, 0xdc

    :goto_3
    const/4 v8, 0x6

    const/4 v14, 0x0

    invoke-static {v6, v11, v14, v8}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v6

    const-string v8, "keyShade"

    invoke-static {v4, v6, v8, v12, v1}, LR/g;->b(FLR/z;Ljava/lang/String;Lv0/r;I)Lv0/T0;

    move-result-object v4

    sget v6, LX2/P;->b:F

    move-object/from16 v8, p3

    invoke-static {v8, v6}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v6

    const/16 v8, 0x10

    int-to-float v8, v8

    invoke-static {v8}, Le0/g;->b(F)Le0/f;

    move-result-object v8

    invoke-static {v6, v8}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v6

    sget-wide v13, LO0/u;->c:J

    invoke-interface {v4}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    move-result v4

    const v8, 0x3df5c28f    # 0.12f

    mul-float/2addr v4, v8

    invoke-static {v13, v14, v4}, LO0/u;->b(JF)J

    move-result-wide v1

    sget-object v4, LO0/q;->a:LO0/L;

    invoke-static {v6, v1, v2, v4}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-virtual {v12, v3}, Lv0/r;->g(Z)Z

    move-result v4

    move-object/from16 v8, p0

    invoke-virtual {v12, v8}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v17

    or-int v4, v4, v17

    invoke-virtual {v12, v10}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v17

    or-int v4, v4, v17

    and-int/lit16 v15, v0, 0x1c00

    const/16 v11, 0xc00

    xor-int/2addr v15, v11

    const/16 v11, 0x800

    if-le v15, v11, :cond_5

    invoke-virtual {v12, v7}, Lv0/r;->g(Z)Z

    move-result v15

    if-nez v15, :cond_6

    :cond_5
    const/16 v15, 0xc00

    and-int/2addr v15, v0

    if-ne v15, v11, :cond_7

    :cond_6
    const/4 v11, 0x1

    goto :goto_4

    :cond_7
    const/4 v11, 0x0

    :goto_4
    or-int/2addr v4, v11

    move-object/from16 v11, p1

    invoke-virtual {v12, v11}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v15

    or-int/2addr v4, v15

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v15

    if-nez v4, :cond_9

    if-ne v15, v5, :cond_8

    goto :goto_5

    :cond_8
    move-object v11, v6

    goto :goto_6

    :cond_9
    :goto_5
    new-instance v15, LX2/O;

    move-object v4, v15

    move v5, v3

    move-object v11, v6

    move-object/from16 v6, p0

    move-object/from16 v8, p1

    invoke-direct/range {v4 .. v10}, LX2/O;-><init>(ZLL2/j;ZLU4/w;Lv0/Y;Lv0/Y;)V

    invoke-virtual {v12, v15}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_6
    check-cast v15, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    sget-object v4, La1/B;->a:La1/j;

    new-instance v4, Landroidx/compose/ui/input/pointer/SuspendPointerInputElement;

    const/4 v5, 0x4

    invoke-direct {v4, v2, v11, v15, v5}, Landroidx/compose/ui/input/pointer/SuspendPointerInputElement;-><init>(Ljava/lang/Object;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;I)V

    invoke-interface {v1, v4}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v1

    sget-object v2, LH0/c;->M:LH0/h;

    const/4 v4, 0x0

    invoke-static {v2, v4}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v2

    iget-wide v4, v12, Lv0/r;->T:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v4

    invoke-virtual/range {p7 .. p7}, Lv0/r;->l()Lv0/l0;

    move-result-object v5

    invoke-static {v1, v12}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    sget-object v6, Lg1/k;->f:Lg1/j;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p7 .. p7}, Lv0/r;->d0()V

    iget-boolean v7, v12, Lv0/r;->S:Z

    if-eqz v7, :cond_a

    invoke-virtual {v12, v6}, Lv0/r;->k(LK4/a;)V

    goto :goto_7

    :cond_a
    invoke-virtual/range {p7 .. p7}, Lv0/r;->n0()V

    :goto_7
    sget-object v6, Lg1/j;->f:Lg1/h;

    invoke-static {v6, v2, v12}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v2, Lg1/j;->e:Lg1/h;

    invoke-static {v2, v5, v12}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v2, Lg1/j;->g:Lg1/h;

    iget-boolean v5, v12, Lv0/r;->S:Z

    if-nez v5, :cond_b

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v5, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_c

    :cond_b
    invoke-static {v4, v12, v4, v2}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_c
    sget-object v2, Lg1/j;->d:Lg1/h;

    invoke-static {v2, v1, v12}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v18, LO2/b;->b:Lr1/N;

    const/16 v1, 0x1a

    invoke-static {v1}, LO3/D;->b(I)J

    move-result-wide v21

    const/16 v30, 0x0

    const/16 v31, 0x0

    const-wide/16 v19, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const-wide/16 v25, 0x0

    const/16 v27, 0x0

    const-wide/16 v28, 0x0

    const v32, 0xfffffd

    invoke-static/range {v18 .. v32}, Lr1/N;->a(Lr1/N;JJLv1/y;Lv1/n;JLQ0/g;JLr1/w;LC1/i;I)Lr1/N;

    move-result-object v20

    if-eqz v3, :cond_d

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_8

    :cond_d
    const/high16 v1, 0x3e800000    # 0.25f

    :goto_8
    invoke-static {v13, v14, v1}, LO0/u;->b(JF)J

    move-result-wide v2

    new-instance v15, LC1/k;

    const/4 v1, 0x3

    invoke-direct {v15, v1}, LC1/k;-><init>(I)V

    and-int/lit8 v22, v0, 0xe

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/4 v1, 0x0

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const-wide/16 v13, 0x0

    const/4 v0, 0x0

    move-object/from16 v21, v15

    move v15, v0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v23, 0x0

    const v24, 0xfdfa

    move-object/from16 v0, p2

    move-object/from16 v12, v21

    move-object/from16 v21, p7

    invoke-static/range {v0 .. v24}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v0, p7

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lv0/r;->p(Z)V

    return-void
.end method

.method public static final d(LH0/q;Lv0/r;I)V
    .locals 5

    const v0, -0x54ed5cdb

    invoke-virtual {p1, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p2, 0x6

    const/4 v1, 0x2

    if-nez v0, :cond_1

    invoke-virtual {p1, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    or-int/2addr v0, p2

    goto :goto_1

    :cond_1
    move v0, p2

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

    invoke-virtual {p1, v0, v1}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_3

    sget v0, LX2/P;->b:F

    invoke-static {p0, v0}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v0

    invoke-static {v0, p1, v3}, LY/l;->a(LH0/q;Lv0/r;I)V

    goto :goto_3

    :cond_3
    invoke-virtual {p1}, Lv0/r;->U()V

    :goto_3
    invoke-virtual {p1}, Lv0/r;->t()Lv0/p0;

    move-result-object p1

    if-eqz p1, :cond_4

    new-instance v0, LT2/C;

    const/4 v1, 0x1

    invoke-direct {v0, p0, p2, v1}, LT2/C;-><init>(LH0/q;II)V

    iput-object v0, p1, Lv0/p0;->d:LK4/e;

    :cond_4
    return-void
.end method
