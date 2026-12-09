.class public abstract LR2/q;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LS4/i;

.field public static final b:LS4/i;

.field public static final c:LS4/i;

.field public static final d:LS4/i;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LS4/i;

    const-string v1, "[\\p{L} \'\\-]"

    invoke-direct {v0, v1}, LS4/i;-><init>(Ljava/lang/String;)V

    sput-object v0, LR2/q;->a:LS4/i;

    new-instance v0, LS4/i;

    const-string v1, "[A-Za-z0-9_.]"

    invoke-direct {v0, v1}, LS4/i;-><init>(Ljava/lang/String;)V

    sput-object v0, LR2/q;->b:LS4/i;

    new-instance v0, LS4/i;

    const-string v1, "^\\p{L}+(?:[ \'\\-]\\p{L}+)*$"

    invoke-direct {v0, v1}, LS4/i;-><init>(Ljava/lang/String;)V

    sput-object v0, LR2/q;->c:LS4/i;

    new-instance v0, LS4/i;

    const-string v1, "^[A-Za-z0-9_.]{3,20}$"

    invoke-direct {v0, v1}, LS4/i;-><init>(Ljava/lang/String;)V

    sput-object v0, LR2/q;->d:LS4/i;

    return-void
.end method

.method public static final a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;LK4/c;ZLK4/a;ILK4/a;Lv0/r;I)V
    .locals 57

    move-object/from16 v2, p1

    move-object/from16 v1, p2

    move-object/from16 v0, p5

    move/from16 v10, p6

    move-object/from16 v9, p7

    move-object/from16 v8, p8

    move/from16 v5, p9

    const/4 v4, 0x1

    const v6, -0x1fb1a5d

    invoke-virtual {v8, v6}, Lv0/r;->b0(I)Lv0/r;

    const/4 v7, 0x6

    and-int/lit8 v6, v5, 0x6

    const/4 v14, 0x2

    if-nez v6, :cond_1

    move-object/from16 v6, p0

    invoke-virtual {v8, v6}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_0

    const/4 v11, 0x4

    goto :goto_0

    :cond_0
    move v11, v14

    :goto_0
    or-int/2addr v11, v5

    goto :goto_1

    :cond_1
    move-object/from16 v6, p0

    move v11, v5

    :goto_1
    and-int/lit8 v12, v5, 0x30

    if-nez v12, :cond_3

    invoke-virtual {v8, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_2

    const/16 v12, 0x20

    goto :goto_2

    :cond_2
    const/16 v12, 0x10

    :goto_2
    or-int/2addr v11, v12

    :cond_3
    and-int/lit16 v12, v5, 0x180

    if-nez v12, :cond_5

    invoke-virtual {v8, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_4

    const/16 v12, 0x100

    goto :goto_3

    :cond_4
    const/16 v12, 0x80

    :goto_3
    or-int/2addr v11, v12

    :cond_5
    and-int/lit16 v12, v5, 0xc00

    if-nez v12, :cond_7

    move-object/from16 v12, p3

    invoke-virtual {v8, v12}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_6

    const/16 v16, 0x800

    goto :goto_4

    :cond_6
    const/16 v16, 0x400

    :goto_4
    or-int v11, v11, v16

    goto :goto_5

    :cond_7
    move-object/from16 v12, p3

    :goto_5
    and-int/lit16 v13, v5, 0x6000

    if-nez v13, :cond_9

    move/from16 v13, p4

    invoke-virtual {v8, v13}, Lv0/r;->g(Z)Z

    move-result v16

    if-eqz v16, :cond_8

    const/16 v16, 0x4000

    goto :goto_6

    :cond_8
    const/16 v16, 0x2000

    :goto_6
    or-int v11, v11, v16

    goto :goto_7

    :cond_9
    move/from16 v13, p4

    :goto_7
    const/high16 v16, 0x30000

    and-int v16, v5, v16

    const/high16 v15, 0x20000

    if-nez v16, :cond_b

    invoke-virtual {v8, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_a

    move/from16 v16, v15

    goto :goto_8

    :cond_a
    const/high16 v16, 0x10000

    :goto_8
    or-int v11, v11, v16

    :cond_b
    const/high16 v16, 0x180000

    and-int v16, v5, v16

    if-nez v16, :cond_d

    invoke-virtual {v8, v10}, Lv0/r;->d(I)Z

    move-result v16

    if-eqz v16, :cond_c

    const/high16 v16, 0x100000

    goto :goto_9

    :cond_c
    const/high16 v16, 0x80000

    :goto_9
    or-int v11, v11, v16

    :cond_d
    const/high16 v16, 0xc00000

    and-int v16, v5, v16

    if-nez v16, :cond_f

    invoke-virtual {v8, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_e

    const/high16 v16, 0x800000

    goto :goto_a

    :cond_e
    const/high16 v16, 0x400000

    :goto_a
    or-int v11, v11, v16

    :cond_f
    move/from16 v36, v11

    const v11, 0x492493

    and-int v11, v36, v11

    const v7, 0x492492

    const/4 v6, 0x0

    if-eq v11, v7, :cond_10

    move v7, v4

    goto :goto_b

    :cond_10
    move v7, v6

    :goto_b
    and-int/lit8 v11, v36, 0x1

    invoke-virtual {v8, v11, v7}, Lv0/r;->R(IZ)Z

    move-result v7

    if-eqz v7, :cond_1d

    sget-object v7, LH0/n;->a:LH0/n;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v7, v11}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v4

    const/16 v11, 0x4a

    int-to-float v11, v11

    invoke-static {v4, v11}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v4

    const/high16 v11, 0x70000

    and-int v11, v36, v11

    if-ne v11, v15, :cond_11

    const/4 v11, 0x1

    goto :goto_c

    :cond_11
    move v11, v6

    :goto_c
    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v15

    sget-object v12, Lv0/n;->a:Lv0/U;

    if-nez v11, :cond_12

    if-ne v15, v12, :cond_13

    :cond_12
    new-instance v15, LM2/a;

    invoke-direct {v15, v0, v14}, LM2/a;-><init>(LK4/a;I)V

    invoke-virtual {v8, v15}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_13
    check-cast v15, LK4/c;

    invoke-static {v4, v15}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v4

    sget-object v11, LH0/c;->I:LH0/h;

    invoke-static {v11, v6}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v15

    move-object/from16 v37, v7

    iget-wide v6, v8, Lv0/r;->T:J

    invoke-static {v6, v7}, Ljava/lang/Long;->hashCode(J)I

    move-result v6

    invoke-virtual/range {p8 .. p8}, Lv0/r;->l()Lv0/l0;

    move-result-object v7

    invoke-static {v4, v8}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v4

    sget-object v16, Lg1/k;->f:Lg1/j;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object/from16 v16, v12

    sget-object v12, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p8 .. p8}, Lv0/r;->d0()V

    iget-boolean v14, v8, Lv0/r;->S:Z

    if-eqz v14, :cond_14

    invoke-virtual {v8, v12}, Lv0/r;->k(LK4/a;)V

    goto :goto_d

    :cond_14
    invoke-virtual/range {p8 .. p8}, Lv0/r;->n0()V

    :goto_d
    sget-object v14, Lg1/j;->f:Lg1/h;

    invoke-static {v14, v15, v8}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v15, Lg1/j;->e:Lg1/h;

    invoke-static {v15, v7, v8}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v7, Lg1/j;->g:Lg1/h;

    iget-boolean v3, v8, Lv0/r;->S:Z

    if-nez v3, :cond_15

    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v3, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16

    :cond_15
    invoke-static {v6, v8, v6, v7}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_16
    sget-object v0, Lg1/j;->d:Lg1/h;

    invoke-static {v0, v4, v8}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v38, LO2/b;->p:Lr1/N;

    sget-wide v39, LO2/a;->i:J

    const/16 v3, 0xe

    and-int/lit8 v4, v36, 0xe

    or-int/lit16 v3, v4, 0x180

    move/from16 v33, v3

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/4 v3, 0x0

    move-object v6, v12

    move-object/from16 v4, v16

    move-object v12, v3

    const-wide/16 v18, 0x0

    move-object/from16 v53, v15

    const/16 v3, 0x10

    move-wide/from16 v15, v18

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const-wide/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const-wide/16 v24, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/high16 v34, 0x180000

    const v35, 0xfffa

    move-object/from16 v54, v11

    const/high16 v3, 0x3f800000    # 1.0f

    move-object/from16 v11, p0

    move-object/from16 v55, v14

    move-wide/from16 v13, v39

    move-object/from16 v31, v38

    move-object/from16 v32, p8

    invoke-static/range {v11 .. v35}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/16 v11, 0x18

    int-to-float v11, v11

    const/4 v12, 0x0

    move-object/from16 v13, v37

    const/4 v14, 0x1

    invoke-static {v12, v11, v14, v13}, Landroidx/compose/foundation/layout/b;->f(FFILH0/q;)LH0/q;

    move-result-object v11

    invoke-static {v11, v3}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v3

    const/16 v11, 0x32

    int-to-float v11, v11

    invoke-static {v3, v11}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v3

    const/16 v11, 0x10

    int-to-float v11, v11

    invoke-static {v11}, Le0/g;->b(F)Le0/f;

    move-result-object v11

    invoke-static {v3, v11}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v3

    sget-wide v11, LO2/a;->c:J

    sget-object v15, LO0/q;->a:LO0/L;

    invoke-static {v3, v11, v12, v15}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v3

    move-object/from16 v12, v54

    const/4 v11, 0x0

    invoke-static {v12, v11}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v12

    iget-wide v14, v8, Lv0/r;->T:J

    invoke-static {v14, v15}, Ljava/lang/Long;->hashCode(J)I

    move-result v11

    invoke-virtual/range {p8 .. p8}, Lv0/r;->l()Lv0/l0;

    move-result-object v14

    invoke-static {v3, v8}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v3

    invoke-virtual/range {p8 .. p8}, Lv0/r;->d0()V

    iget-boolean v15, v8, Lv0/r;->S:Z

    if-eqz v15, :cond_17

    invoke-virtual {v8, v6}, Lv0/r;->k(LK4/a;)V

    :goto_e
    move-object/from16 v6, v55

    goto :goto_f

    :cond_17
    invoke-virtual/range {p8 .. p8}, Lv0/r;->n0()V

    goto :goto_e

    :goto_f
    invoke-static {v6, v12, v8}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v6, v53

    invoke-static {v6, v14, v8}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v6, v8, Lv0/r;->S:Z

    if-nez v6, :cond_18

    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v6, v12}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_19

    :cond_18
    invoke-static {v11, v8, v11, v7}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_19
    invoke-static {v0, v3, v8}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v0, Landroidx/compose/foundation/layout/a;->a:Landroidx/compose/foundation/layout/a;

    const/16 v50, 0x0

    const/16 v51, 0x0

    const-wide/16 v41, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x0

    const-wide/16 v45, 0x0

    const/16 v47, 0x0

    const-wide/16 v48, 0x0

    const v52, 0xfffffe

    invoke-static/range {v38 .. v52}, Lr1/N;->a(Lr1/N;JJLv1/y;Lv1/n;JLQ0/g;JLr1/w;LC1/i;I)Lr1/N;

    move-result-object v17

    new-instance v3, LO0/S;

    sget-wide v6, LO2/a;->g:J

    invoke-direct {v3, v6, v7}, LO0/S;-><init>(J)V

    new-instance v14, Lf0/S;

    sget-object v6, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const/16 v7, 0x74

    const/4 v11, 0x0

    invoke-direct {v14, v11, v6, v10, v7}, Lf0/S;-><init>(ILjava/lang/Boolean;II)V

    const/high16 v6, 0x1c00000

    and-int v6, v36, v6

    const/high16 v7, 0x800000

    if-ne v6, v7, :cond_1a

    const/4 v6, 0x1

    goto :goto_10

    :cond_1a
    move v6, v11

    :goto_10
    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-nez v6, :cond_1b

    if-ne v7, v4, :cond_1c

    :cond_1b
    new-instance v7, LM2/a;

    const/4 v4, 0x3

    invoke-direct {v7, v9, v4}, LM2/a;-><init>(LK4/a;I)V

    invoke-virtual {v8, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1c
    move-object/from16 v24, v7

    check-cast v24, LK4/c;

    new-instance v25, Lf0/Q;

    move-object/from16 v18, v25

    move-object/from16 v19, v24

    move-object/from16 v20, v24

    move-object/from16 v21, v24

    move-object/from16 v22, v24

    move-object/from16 v23, v24

    invoke-direct/range {v18 .. v24}, Lf0/Q;-><init>(LK4/c;LK4/c;LK4/c;LK4/c;LK4/c;LK4/c;)V

    sget-object v19, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    new-instance v4, LA1/a;

    const/4 v12, 0x2

    invoke-direct {v4, v1, v12, v2}, LA1/a;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    const v6, -0x4b7f7a54    # -2.3939117E-7f

    invoke-static {v6, v4, v8}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v18

    const/4 v4, 0x6

    shr-int/lit8 v6, v36, 0x6

    const/16 v23, 0xe

    and-int/lit8 v7, v6, 0xe

    const v15, 0x6000180

    or-int/2addr v7, v15

    and-int/lit8 v6, v6, 0x70

    or-int v20, v7, v6

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v21, 0x1

    move/from16 v11, v21

    const/16 v21, 0x0

    move/from16 v12, v21

    move-object/from16 v56, v13

    move/from16 v13, v21

    const/16 v21, 0x0

    move-object/from16 v24, v14

    const/16 v26, 0x1

    move-object/from16 v14, v21

    const v21, 0x36000

    const/16 v22, 0x3e18

    move-object/from16 v23, v3

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, v19

    move-object/from16 v8, v17

    move-object/from16 v9, v24

    move-object/from16 v10, v25

    move-object/from16 v17, v23

    move-object/from16 v19, p8

    invoke-static/range {v3 .. v22}, Lf0/i;->a(Ljava/lang/String;LK4/c;LH0/q;ZZLr1/N;Lf0/S;Lf0/Q;ZIILD/c;LK4/c;LW/i;LO0/q;LK4/f;Lv0/r;III)V

    sget-object v3, LH0/c;->N:LH0/h;

    move-object/from16 v4, v56

    invoke-virtual {v0, v4, v3}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v5

    const/16 v0, 0xe

    int-to-float v8, v0

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/16 v10, 0xb

    invoke-static/range {v5 .. v10}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v4

    const v3, 0x3ee66666    # 0.45f

    const v5, 0x44bb8000    # 1500.0f

    const/4 v6, 0x0

    const/4 v7, 0x4

    invoke-static {v3, v5, v6, v7}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v3

    sget-object v5, LQ/K;->a:LR/E0;

    sget-wide v7, LO0/T;->b:J

    const v5, 0x3e4ccccd    # 0.2f

    invoke-static {v5, v7, v8, v3}, LQ/K;->e(FJLR/z;)LQ/P;

    move-result-object v3

    const/16 v5, 0x78

    const/4 v7, 0x6

    const/4 v8, 0x0

    invoke-static {v5, v8, v6, v7}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v5

    const/4 v9, 0x2

    invoke-static {v5, v9}, LQ/K;->c(LR/D0;I)LQ/P;

    move-result-object v5

    invoke-virtual {v3, v5}, LQ/P;->a(LQ/P;)LQ/P;

    move-result-object v5

    const/16 v3, 0x8c

    invoke-static {v3, v8, v6, v7}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v10

    const v11, 0x3f19999a    # 0.6f

    invoke-static {v10, v11}, LQ/K;->f(LR/D0;F)LQ/Q;

    move-result-object v10

    invoke-static {v3, v8, v6, v7}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v3

    invoke-static {v3, v9}, LQ/K;->d(LR/D0;I)LQ/Q;

    move-result-object v3

    invoke-virtual {v10, v3}, LQ/Q;->a(LQ/Q;)LQ/Q;

    move-result-object v6

    sget-object v8, LR2/a;->a:LD0/g;

    shr-int/lit8 v3, v36, 0xc

    and-int/2addr v0, v3

    const v3, 0x30d80

    or-int v10, v0, v3

    const/16 v11, 0x10

    const/4 v7, 0x0

    move/from16 v3, p4

    move-object/from16 v9, p8

    invoke-static/range {v3 .. v11}, Landroidx/compose/animation/b;->c(ZLH0/q;LQ/P;LQ/Q;Ljava/lang/String;LD0/g;Lv0/r;II)V

    move-object/from16 v0, p8

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Lv0/r;->p(Z)V

    invoke-virtual {v0, v3}, Lv0/r;->p(Z)V

    goto :goto_11

    :cond_1d
    move-object v0, v8

    invoke-virtual/range {p8 .. p8}, Lv0/r;->U()V

    :goto_11
    invoke-virtual/range {p8 .. p8}, Lv0/r;->t()Lv0/p0;

    move-result-object v10

    if-eqz v10, :cond_1e

    new-instance v11, LR2/g;

    move-object v0, v11

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, p4

    move-object/from16 v6, p5

    move/from16 v7, p6

    move-object/from16 v8, p7

    move/from16 v9, p9

    invoke-direct/range {v0 .. v9}, LR2/g;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;LK4/c;ZLK4/a;ILK4/a;I)V

    iput-object v11, v10, Lv0/p0;->d:LK4/e;

    :cond_1e
    return-void
.end method

.method public static final b(Ljava/lang/String;Ljava/lang/String;LK4/c;LK4/c;LK4/a;Lv0/r;I)V
    .locals 16

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    move-object/from16 v10, p4

    move-object/from16 v11, p5

    move/from16 v12, p6

    const-string v0, "name"

    invoke-static {v6, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "username"

    invoke-static {v7, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onNameChange"

    invoke-static {v8, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onUsernameChange"

    invoke-static {v9, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onNext"

    invoke-static {v10, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x591409ae

    invoke-virtual {v11, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v12, 0x6

    if-nez v0, :cond_1

    invoke-virtual {v11, v6}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, v12

    goto :goto_1

    :cond_1
    move v0, v12

    :goto_1
    and-int/lit8 v1, v12, 0x30

    if-nez v1, :cond_3

    invoke-virtual {v11, v7}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x20

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit16 v1, v12, 0x180

    if-nez v1, :cond_5

    invoke-virtual {v11, v8}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/16 v1, 0x100

    goto :goto_3

    :cond_4
    const/16 v1, 0x80

    :goto_3
    or-int/2addr v0, v1

    :cond_5
    and-int/lit16 v1, v12, 0xc00

    if-nez v1, :cond_7

    invoke-virtual {v11, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    const/16 v1, 0x800

    goto :goto_4

    :cond_6
    const/16 v1, 0x400

    :goto_4
    or-int/2addr v0, v1

    :cond_7
    and-int/lit16 v1, v12, 0x6000

    if-nez v1, :cond_9

    invoke-virtual {v11, v10}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const/16 v1, 0x4000

    goto :goto_5

    :cond_8
    const/16 v1, 0x2000

    :goto_5
    or-int/2addr v0, v1

    :cond_9
    and-int/lit16 v1, v0, 0x2493

    const/16 v2, 0x2492

    const/4 v13, 0x0

    const/4 v3, 0x1

    if-eq v1, v2, :cond_a

    move v1, v3

    goto :goto_6

    :cond_a
    move v1, v13

    :goto_6
    and-int/2addr v0, v3

    invoke-virtual {v11, v0, v1}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_b

    sget-object v0, LH0/n;->a:LH0/n;

    new-instance v1, LY/r0;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, LY/r0;-><init>(I)V

    invoke-static {v0, v1}, LH0/a;->b(LH0/q;LK4/f;)LH0/q;

    move-result-object v14

    new-instance v15, LR2/h;

    move-object v0, v15

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p4

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    invoke-direct/range {v0 .. v5}, LR2/h;-><init>(Ljava/lang/String;Ljava/lang/String;LK4/a;LK4/c;LK4/c;)V

    const v0, 0x328fbe82

    invoke-static {v0, v15, v11}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v0

    const/16 v1, 0x30

    invoke-static {v14, v0, v11, v1, v13}, LL2/e;->a(LH0/q;LD0/g;Lv0/r;II)V

    goto :goto_7

    :cond_b
    invoke-virtual/range {p5 .. p5}, Lv0/r;->U()V

    :goto_7
    invoke-virtual/range {p5 .. p5}, Lv0/r;->t()Lv0/p0;

    move-result-object v11

    if-eqz v11, :cond_c

    new-instance v13, LR/y0;

    const/4 v14, 0x1

    move-object v0, v13

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move/from16 v6, p6

    move v7, v14

    invoke-direct/range {v0 .. v7}, LR/y0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;II)V

    iput-object v13, v11, Lv0/p0;->d:LK4/e;

    :cond_c
    return-void
.end method

.method public static final c(ILv0/r;)V
    .locals 3

    const v0, 0x17cfdba8

    invoke-virtual {p1, v0}, Lv0/r;->b0(I)Lv0/r;

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    and-int/lit8 v1, p0, 0x1

    invoke-virtual {p1, v1, v0}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, LH0/n;->a:LH0/n;

    const/16 v1, 0xe

    int-to-float v1, v1

    invoke-static {v0, v1}, Landroidx/compose/foundation/layout/c;->l(LH0/q;F)LH0/q;

    move-result-object v0

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lv0/n;->a:Lv0/U;

    if-ne v1, v2, :cond_1

    new-instance v1, LR/F0;

    const/4 v2, 0x5

    invoke-direct {v1, v2}, LR/F0;-><init>(I)V

    invoke-virtual {p1, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1
    check-cast v1, LK4/c;

    const/16 v2, 0x36

    invoke-static {v2, v0, v1, p1}, LO3/I3;->a(ILH0/q;LK4/c;Lv0/r;)V

    goto :goto_1

    :cond_2
    invoke-virtual {p1}, Lv0/r;->U()V

    :goto_1
    invoke-virtual {p1}, Lv0/r;->t()Lv0/p0;

    move-result-object p1

    if-eqz p1, :cond_3

    new-instance v0, LI2/d;

    const/4 v1, 0x5

    invoke-direct {v0, p0, v1}, LI2/d;-><init>(II)V

    iput-object v0, p1, Lv0/p0;->d:LK4/e;

    :cond_3
    return-void
.end method

.method public static final d(LR/c;FLD4/c;)Ljava/lang/Object;
    .locals 8

    instance-of v0, p2, LR2/p;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, LR2/p;

    iget v1, v0, LR2/p;->O:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, LR2/p;->O:I

    :goto_0
    move-object v6, v0

    goto :goto_1

    :cond_0
    new-instance v0, LR2/p;

    invoke-direct {v0, p2}, LD4/c;-><init>(LB4/d;)V

    goto :goto_0

    :goto_1
    iget-object p2, v6, LR2/p;->N:Ljava/lang/Object;

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, v6, LR2/p;->O:I

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v1, :cond_4

    if-eq v1, v4, :cond_2

    if-ne v1, v3, :cond_1

    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_3

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget p1, v6, LR2/p;->M:F

    iget-object p0, v6, LR2/p;->L:LR/c;

    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    :cond_3
    move-object v1, p0

    goto :goto_2

    :cond_4
    invoke-static {p2, v2}, Lk/A;->a(Ljava/lang/Object;F)Ljava/lang/Float;

    move-result-object p2

    iput-object p0, v6, LR2/p;->L:LR/c;

    iput p1, v6, LR2/p;->M:F

    iput v4, v6, LR2/p;->O:I

    invoke-virtual {p0, v6, p2}, LR/c;->g(LB4/d;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v0, :cond_3

    goto :goto_4

    :goto_2
    new-instance p0, Ljava/lang/Float;

    invoke-direct {p0, v2}, Ljava/lang/Float;-><init>(F)V

    new-instance p2, Ljava/lang/Float;

    const v2, 0x3e99999a    # 0.3f

    invoke-direct {p2, v2}, Ljava/lang/Float;-><init>(F)V

    new-instance v4, LR/i0;

    const v2, 0x3e6147ae    # 0.22f

    const v5, 0x44898000    # 1100.0f

    invoke-direct {v4, v2, v5, p2}, LR/i0;-><init>(FFLjava/lang/Object;)V

    new-instance p2, Ljava/lang/Float;

    invoke-direct {p2, p1}, Ljava/lang/Float;-><init>(F)V

    const/4 v2, 0x0

    iput-object v2, v6, LR2/p;->L:LR/c;

    iput p1, v6, LR2/p;->M:F

    iput v3, v6, LR2/p;->O:I

    const/16 v7, 0x8

    const/4 v5, 0x0

    move-object v2, p0

    move-object v3, v4

    move-object v4, p2

    invoke-static/range {v1 .. v7}, LR/c;->b(LR/c;Ljava/lang/Object;LR/l;Ljava/lang/Object;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_5

    goto :goto_4

    :cond_5
    :goto_3
    sget-object v0, Lx4/n;->a:Lx4/n;

    :goto_4
    return-object v0
.end method

.method public static final e(Ljava/lang/String;)Z
    .locals 3

    const-string v0, "s"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, LS4/j;->y(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    if-gt v1, v0, :cond_0

    const/16 v2, 0x29

    if-ge v0, v2, :cond_0

    sget-object v0, LR2/q;->c:LS4/i;

    invoke-virtual {v0, p0}, LS4/i;->a(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method
