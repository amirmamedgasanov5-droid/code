.class public abstract LV2/r0;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:J

.field public static final b:J

.field public static final c:J

.field public static final synthetic d:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    sget v0, LO2/a;->m:I

    sget-wide v0, LO2/a;->j:J

    sput-wide v0, LV2/r0;->a:J

    const-wide v0, 0xff0e0e0fL

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    sput-wide v0, LV2/r0;->b:J

    const-wide v0, 0xff1c1c1eL

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    sput-wide v0, LV2/r0;->c:J

    return-void
.end method

.method public static final a(Ljava/lang/String;JFLH0/q;JLv1/y;LC1/k;LC1/l;ZLv0/r;II)V
    .locals 38

    move/from16 v4, p3

    move-object/from16 v0, p11

    move/from16 v2, p12

    move/from16 v3, p13

    const v1, 0x2fe4ad95

    invoke-virtual {v0, v1}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v1, v2, 0x6

    if-nez v1, :cond_1

    move-object/from16 v1, p0

    invoke-virtual {v0, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const/4 v5, 0x4

    goto :goto_0

    :cond_0
    const/4 v5, 0x2

    :goto_0
    or-int/2addr v5, v2

    goto :goto_1

    :cond_1
    move-object/from16 v1, p0

    move v5, v2

    :goto_1
    and-int/lit8 v6, v2, 0x30

    move-wide/from16 v14, p1

    if-nez v6, :cond_3

    invoke-virtual {v0, v14, v15}, Lv0/r;->e(J)Z

    move-result v6

    if-eqz v6, :cond_2

    const/16 v6, 0x20

    goto :goto_2

    :cond_2
    const/16 v6, 0x10

    :goto_2
    or-int/2addr v5, v6

    :cond_3
    and-int/lit16 v6, v2, 0x180

    if-nez v6, :cond_5

    invoke-virtual {v0, v4}, Lv0/r;->c(F)Z

    move-result v6

    if-eqz v6, :cond_4

    const/16 v6, 0x100

    goto :goto_3

    :cond_4
    const/16 v6, 0x80

    :goto_3
    or-int/2addr v5, v6

    :cond_5
    and-int/lit8 v6, v3, 0x8

    if-eqz v6, :cond_7

    or-int/lit16 v5, v5, 0xc00

    :cond_6
    move-object/from16 v7, p4

    goto :goto_5

    :cond_7
    and-int/lit16 v7, v2, 0xc00

    if-nez v7, :cond_6

    move-object/from16 v7, p4

    invoke-virtual {v0, v7}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_8

    const/16 v8, 0x800

    goto :goto_4

    :cond_8
    const/16 v8, 0x400

    :goto_4
    or-int/2addr v5, v8

    :goto_5
    and-int/lit8 v8, v3, 0x10

    if-eqz v8, :cond_a

    or-int/lit16 v5, v5, 0x6000

    :cond_9
    move-wide/from16 v9, p5

    goto :goto_7

    :cond_a
    and-int/lit16 v9, v2, 0x6000

    if-nez v9, :cond_9

    move-wide/from16 v9, p5

    invoke-virtual {v0, v9, v10}, Lv0/r;->e(J)Z

    move-result v11

    if-eqz v11, :cond_b

    const/16 v11, 0x4000

    goto :goto_6

    :cond_b
    const/16 v11, 0x2000

    :goto_6
    or-int/2addr v5, v11

    :goto_7
    const/high16 v11, 0x1b0000

    or-int/2addr v11, v5

    and-int/lit16 v12, v3, 0x80

    if-eqz v12, :cond_d

    const/high16 v11, 0xdb0000

    or-int/2addr v11, v5

    :cond_c
    move-object/from16 v5, p9

    goto :goto_9

    :cond_d
    const/high16 v5, 0xc00000

    and-int/2addr v5, v2

    if-nez v5, :cond_c

    move-object/from16 v5, p9

    invoke-virtual {v0, v5}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_e

    const/high16 v16, 0x800000

    goto :goto_8

    :cond_e
    const/high16 v16, 0x400000

    :goto_8
    or-int v11, v11, v16

    :goto_9
    const/high16 v16, 0x6000000

    or-int v11, v11, v16

    const v16, 0x2492493

    and-int v13, v11, v16

    const/16 v23, 0x1

    const v1, 0x2492492

    const/16 v24, 0x0

    if-eq v13, v1, :cond_f

    move/from16 v1, v23

    goto :goto_a

    :cond_f
    move/from16 v1, v24

    :goto_a
    and-int/lit8 v13, v11, 0x1

    invoke-virtual {v0, v13, v1}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_16

    if-eqz v6, :cond_10

    sget-object v1, LH0/n;->a:LH0/n;

    goto :goto_b

    :cond_10
    move-object v1, v7

    :goto_b
    if-eqz v8, :cond_11

    sget-wide v6, LO0/u;->c:J

    move-wide/from16 v30, v6

    goto :goto_c

    :cond_11
    move-wide/from16 v30, v9

    :goto_c
    sget-object v32, Lv1/y;->M:Lv1/y;

    const/16 v33, 0x0

    if-eqz v12, :cond_12

    move-object/from16 v34, v33

    goto :goto_d

    :cond_12
    move-object/from16 v34, v5

    :goto_d
    sget-object v13, LO2/c;->a:Lv1/q;

    new-instance v25, Lr1/N;

    const/16 v20, 0x0

    const/16 v21, 0x0

    const-wide/16 v5, 0x0

    const/high16 v18, -0x80000000

    const-wide/16 v26, 0x0

    const v22, 0xff6fd8

    move-object/from16 v7, v25

    move-wide/from16 v8, v30

    move v12, v11

    move-wide/from16 v10, p1

    move/from16 v35, v12

    move-object/from16 v12, v32

    const/16 v2, 0x100

    move-wide v14, v5

    move-object/from16 v16, v34

    move/from16 v17, v18

    move-wide/from16 v18, v26

    invoke-direct/range {v7 .. v22}, Lr1/N;-><init>(JJLv1/y;Lv1/n;JLC1/l;IJLr1/w;LC1/i;I)V

    move/from16 v5, v35

    and-int/lit16 v6, v5, 0x380

    if-ne v6, v2, :cond_13

    goto :goto_e

    :cond_13
    move/from16 v23, v24

    :goto_e
    invoke-virtual/range {p11 .. p11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v23, :cond_14

    sget-object v6, Lv0/n;->a:Lv0/U;

    if-ne v2, v6, :cond_15

    :cond_14
    new-instance v2, LV2/j0;

    const/4 v6, 0x0

    invoke-direct {v2, v6, v4}, LV2/j0;-><init>(IF)V

    invoke-virtual {v0, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_15
    check-cast v2, LK4/f;

    invoke-static {v1, v2}, Landroidx/compose/ui/layout/a;->a(LH0/q;LK4/f;)LH0/q;

    move-result-object v6

    and-int/lit8 v27, v5, 0xe

    shr-int/lit8 v2, v5, 0x12

    and-int/lit16 v2, v2, 0x380

    or-int/lit16 v2, v2, 0xc00

    move/from16 v28, v2

    const/16 v23, 0x0

    const/16 v24, 0x0

    const-wide/16 v7, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const-wide/16 v18, 0x0

    const/16 v20, 0x0

    const/4 v2, 0x0

    move/from16 v21, v2

    const/16 v22, 0x1

    const v29, 0xcffc

    move-object/from16 v5, p0

    move-object/from16 v26, p11

    invoke-static/range {v5 .. v29}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object v5, v1

    move v11, v2

    move-wide/from16 v6, v30

    move-object/from16 v8, v32

    move-object/from16 v9, v33

    move-object/from16 v10, v34

    goto :goto_f

    :cond_16
    invoke-virtual/range {p11 .. p11}, Lv0/r;->U()V

    move-object/from16 v8, p7

    move/from16 v11, p10

    move-wide/from16 v36, v9

    move-object/from16 v9, p8

    move-object v10, v5

    move-object v5, v7

    move-wide/from16 v6, v36

    :goto_f
    invoke-virtual/range {p11 .. p11}, Lv0/r;->t()Lv0/p0;

    move-result-object v14

    if-eqz v14, :cond_17

    new-instance v15, LV2/k0;

    move-object v0, v15

    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    move/from16 v4, p3

    move/from16 v12, p12

    move/from16 v13, p13

    invoke-direct/range {v0 .. v13}, LV2/k0;-><init>(Ljava/lang/String;JFLH0/q;JLv1/y;LC1/k;LC1/l;ZII)V

    iput-object v15, v14, Lv0/p0;->d:LK4/e;

    :cond_17
    return-void
.end method

.method public static final b(LV2/A;LK4/a;Lv0/r;I)V
    .locals 65

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v15, p2

    move/from16 v14, p3

    const v2, -0x32a63eb1

    invoke-virtual {v15, v2}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v2, v14, 0x6

    const/4 v13, 0x2

    if-nez v2, :cond_1

    invoke-virtual {v15, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x4

    goto :goto_0

    :cond_0
    move v2, v13

    :goto_0
    or-int/2addr v2, v14

    goto :goto_1

    :cond_1
    move v2, v14

    :goto_1
    and-int/lit8 v3, v14, 0x30

    const/16 v4, 0x20

    if-nez v3, :cond_3

    invoke-virtual {v15, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    move v3, v4

    goto :goto_2

    :cond_2
    const/16 v3, 0x10

    :goto_2
    or-int/2addr v2, v3

    :cond_3
    and-int/lit8 v3, v2, 0x13

    const/16 v5, 0x12

    const/4 v12, 0x0

    if-eq v3, v5, :cond_4

    const/4 v3, 0x1

    goto :goto_3

    :cond_4
    move v3, v12

    :goto_3
    and-int/lit8 v6, v2, 0x1

    invoke-virtual {v15, v6, v3}, Lv0/r;->R(IZ)Z

    move-result v3

    if-eqz v3, :cond_1d

    sget-object v10, LH0/n;->a:LH0/n;

    sget-object v3, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    sget-wide v6, LO0/u;->b:J

    const v8, 0x3f19999a    # 0.6f

    invoke-static {v6, v7, v8}, LO0/u;->b(JF)J

    move-result-wide v6

    sget-object v8, LO0/q;->a:LO0/L;

    invoke-static {v3, v6, v7, v8}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v16

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    sget-object v6, Lv0/n;->a:Lv0/U;

    if-ne v3, v6, :cond_5

    new-instance v3, LW/i;

    invoke-direct {v3}, LW/i;-><init>()V

    invoke-virtual {v15, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5
    move-object/from16 v17, v3

    check-cast v17, LW/i;

    and-int/lit8 v2, v2, 0x70

    if-ne v2, v4, :cond_6

    const/4 v2, 0x1

    goto :goto_4

    :cond_6
    move v2, v12

    :goto_4
    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v2, :cond_7

    if-ne v3, v6, :cond_8

    :cond_7
    new-instance v3, LM2/f;

    const/16 v2, 0xd

    invoke-direct {v3, v1, v2}, LM2/f;-><init>(LK4/a;I)V

    invoke-virtual {v15, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_8
    move-object/from16 v21, v3

    check-cast v21, LK4/a;

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v18, 0x0

    const/16 v22, 0x1c

    invoke-static/range {v16 .. v22}, Landroidx/compose/foundation/a;->c(LH0/q;LW/i;LT/b0;ZLo1/g;LK4/a;I)LH0/q;

    move-result-object v2

    sget-object v3, LH0/c;->M:LH0/h;

    invoke-static {v3, v12}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v3

    iget-wide v6, v15, Lv0/r;->T:J

    invoke-static {v6, v7}, Ljava/lang/Long;->hashCode(J)I

    move-result v4

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v6

    invoke-static {v2, v15}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    sget-object v7, Lg1/k;->f:Lg1/j;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v9, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    iget-boolean v7, v15, Lv0/r;->S:Z

    if-eqz v7, :cond_9

    invoke-virtual {v15, v9}, Lv0/r;->k(LK4/a;)V

    goto :goto_5

    :cond_9
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    :goto_5
    sget-object v7, Lg1/j;->f:Lg1/h;

    invoke-static {v7, v3, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->e:Lg1/h;

    invoke-static {v3, v6, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v6, Lg1/j;->g:Lg1/h;

    iget-boolean v11, v15, Lv0/r;->S:Z

    if-nez v11, :cond_a

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v11, v12}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_b

    :cond_a
    invoke-static {v4, v15, v4, v6}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_b
    sget-object v11, Lg1/j;->d:Lg1/h;

    invoke-static {v11, v2, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/16 v2, 0x28

    int-to-float v2, v2

    const/4 v12, 0x0

    invoke-static {v2, v12, v13, v10}, Landroidx/compose/foundation/layout/b;->j(FFILH0/q;)LH0/q;

    move-result-object v2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v2, v4}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v2

    const/16 v4, 0x18

    int-to-float v4, v4

    invoke-static {v4}, Le0/g;->b(F)Le0/f;

    move-result-object v4

    invoke-static {v2, v4}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v2

    sget-wide v12, LV2/r0;->c:J

    invoke-static {v2, v12, v13, v8}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v2

    int-to-float v4, v5

    const/16 v5, 0x14

    int-to-float v5, v5

    invoke-static {v2, v5, v4}, Landroidx/compose/foundation/layout/b;->i(LH0/q;FF)LH0/q;

    move-result-object v2

    sget-object v13, LY/i;->c:LY/d;

    sget-object v12, LH0/c;->U:LH0/f;

    const/4 v8, 0x0

    invoke-static {v13, v12, v15, v8}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v4

    move-object/from16 v17, v9

    iget-wide v8, v15, Lv0/r;->T:J

    invoke-static {v8, v9}, Ljava/lang/Long;->hashCode(J)I

    move-result v5

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v8

    invoke-static {v2, v15}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    iget-boolean v9, v15, Lv0/r;->S:Z

    if-eqz v9, :cond_c

    move-object/from16 v9, v17

    invoke-virtual {v15, v9}, Lv0/r;->k(LK4/a;)V

    goto :goto_6

    :cond_c
    move-object/from16 v9, v17

    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    :goto_6
    invoke-static {v7, v4, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v3, v8, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v4, v15, Lv0/r;->S:Z

    if-nez v4, :cond_d

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v4, v8}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_e

    :cond_d
    invoke-static {v5, v15, v5, v6}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_e
    invoke-static {v11, v2, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v30, LO2/c;->a:Lv1/q;

    const/16 v2, 0xf

    invoke-static {v2}, LO3/D;->b(I)J

    move-result-wide v27

    sget-wide v25, LO0/u;->c:J

    new-instance v24, Lr1/N;

    move-object/from16 v22, v24

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v29, 0x0

    const-wide/16 v31, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const-wide/16 v35, 0x0

    const v39, 0xffffdc

    invoke-direct/range {v24 .. v39}, Lr1/N;-><init>(JJLv1/y;Lv1/n;JLC1/l;IJLr1/w;LC1/i;I)V

    const/16 v21, 0x0

    const/16 v24, 0x6

    const-string v2, "ranks"

    const/4 v4, 0x0

    move-object v8, v3

    move-object v3, v4

    const-wide/16 v4, 0x0

    const-wide/16 v17, 0x0

    move-object/from16 v41, v6

    move-object/from16 v40, v7

    move-wide/from16 v6, v17

    const/16 v17, 0x0

    move-object/from16 v42, v8

    const/16 v18, 0x0

    move-object/from16 v8, v17

    move-object/from16 v43, v9

    move-object/from16 v9, v17

    move-object/from16 v44, v10

    move-object/from16 v10, v17

    const-wide/16 v25, 0x0

    move-object/from16 v45, v11

    move-object/from16 v46, v12

    move-wide/from16 v11, v25

    const/16 v16, 0x0

    move-object/from16 v47, v13

    move-object/from16 v13, v16

    move-object/from16 v14, v16

    const-wide/16 v16, 0x0

    move-wide/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v25, 0x0

    const v26, 0xfffe

    move-object/from16 v23, p2

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v2, 0x6

    int-to-float v15, v2

    move-object/from16 v14, v44

    invoke-static {v14, v15}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v3

    move-object/from16 v13, p2

    invoke-static {v3, v13, v2}, LY/l;->a(LH0/q;Lv0/r;I)V

    const/16 v3, 0x208

    int-to-float v3, v3

    const/4 v11, 0x1

    const/4 v12, 0x0

    invoke-static {v12, v3, v11, v14}, Landroidx/compose/foundation/layout/c;->g(FFILH0/q;)LH0/q;

    move-result-object v3

    invoke-static/range {p2 .. p2}, LO3/M3;->a(Lv0/r;)LT/H0;

    move-result-object v4

    invoke-static {v3, v4}, LO3/M3;->b(LH0/q;LT/H0;)LH0/q;

    move-result-object v3

    move-object/from16 v9, v46

    move-object/from16 v4, v47

    const/4 v10, 0x0

    invoke-static {v4, v9, v13, v10}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v4

    iget-wide v5, v13, Lv0/r;->T:J

    invoke-static {v5, v6}, Ljava/lang/Long;->hashCode(J)I

    move-result v5

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v6

    invoke-static {v3, v13}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v3

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    iget-boolean v7, v13, Lv0/r;->S:Z

    if-eqz v7, :cond_f

    move-object/from16 v7, v43

    invoke-virtual {v13, v7}, Lv0/r;->k(LK4/a;)V

    :goto_7
    move-object/from16 v7, v40

    goto :goto_8

    :cond_f
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    goto :goto_7

    :goto_8
    invoke-static {v7, v4, v13}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v4, v42

    invoke-static {v4, v6, v13}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v4, v13, Lv0/r;->S:Z

    if-nez v4, :cond_10

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v4, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_11

    :cond_10
    move-object/from16 v4, v41

    goto :goto_a

    :cond_11
    :goto_9
    move-object/from16 v4, v45

    goto :goto_b

    :goto_a
    invoke-static {v5, v13, v5, v4}, LA/f;->t(ILv0/r;ILg1/h;)V

    goto :goto_9

    :goto_b
    invoke-static {v4, v3, v13}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const v3, 0x27b785a2

    invoke-virtual {v13, v3}, Lv0/r;->Z(I)V

    sget-object v3, LV2/q;->b:Ljava/util/List;

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v27

    :goto_c
    invoke-interface/range {v27 .. v27}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1c

    invoke-interface/range {v27 .. v27}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v8, v3

    check-cast v8, LV2/i0;

    iget-object v3, v8, LV2/i0;->a:Ljava/lang/String;

    iget-object v4, v0, LV2/A;->b:LV2/i0;

    iget-object v4, v4, LV2/i0;->a:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v28

    iget-object v6, v8, LV2/i0;->a:Ljava/lang/String;

    const-string v3, "Null"

    invoke-virtual {v6, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v14, v7}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v4

    invoke-static {v12, v15, v11, v4}, Landroidx/compose/foundation/layout/b;->j(FFILH0/q;)LH0/q;

    move-result-object v4

    sget-object v5, LY/i;->c:LY/d;

    invoke-static {v5, v9, v13, v10}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v5

    iget-wide v10, v13, Lv0/r;->T:J

    invoke-static {v10, v11}, Ljava/lang/Long;->hashCode(J)I

    move-result v10

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v11

    invoke-static {v4, v13}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v4

    sget-object v16, Lg1/k;->f:Lg1/j;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v12, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    iget-boolean v2, v13, Lv0/r;->S:Z

    if-eqz v2, :cond_12

    invoke-virtual {v13, v12}, Lv0/r;->k(LK4/a;)V

    goto :goto_d

    :cond_12
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    :goto_d
    sget-object v2, Lg1/j;->f:Lg1/h;

    invoke-static {v2, v5, v13}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v5, Lg1/j;->e:Lg1/h;

    invoke-static {v5, v11, v13}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v11, Lg1/j;->g:Lg1/h;

    iget-boolean v7, v13, Lv0/r;->S:Z

    if-nez v7, :cond_13

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    move-object/from16 v16, v6

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v7, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_14

    goto :goto_e

    :cond_13
    move-object/from16 v16, v6

    :goto_e
    invoke-static {v10, v13, v10, v11}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_14
    sget-object v6, Lg1/j;->d:Lg1/h;

    invoke-static {v6, v4, v13}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v14, v7}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v4

    sget-object v10, LY/i;->e:LY/e;

    sget-object v7, LH0/c;->R:LH0/g;

    move/from16 v17, v15

    const/4 v15, 0x6

    invoke-static {v10, v7, v13, v15}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v7

    move-object/from16 v46, v9

    iget-wide v9, v13, Lv0/r;->T:J

    invoke-static {v9, v10}, Ljava/lang/Long;->hashCode(J)I

    move-result v9

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v10

    invoke-static {v4, v13}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v4

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    iget-boolean v15, v13, Lv0/r;->S:Z

    if-eqz v15, :cond_15

    invoke-virtual {v13, v12}, Lv0/r;->k(LK4/a;)V

    goto :goto_f

    :cond_15
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    :goto_f
    invoke-static {v2, v7, v13}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v5, v10, v13}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v2, v13, Lv0/r;->S:Z

    if-nez v2, :cond_16

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v2, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_17

    :cond_16
    invoke-static {v9, v13, v9, v11}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_17
    invoke-static {v6, v4, v13}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v29, LO2/c;->a:Lv1/q;

    const/16 v2, 0xd

    invoke-static {v2}, LO3/D;->b(I)J

    move-result-wide v50

    if-eqz v28, :cond_18

    sget-object v2, Lv1/y;->O:Lv1/y;

    :goto_10
    move-object/from16 v52, v2

    goto :goto_11

    :cond_18
    const/4 v2, 0x0

    goto :goto_10

    :goto_11
    sget-wide v30, LV2/r0;->a:J

    if-eqz v3, :cond_19

    move-wide/from16 v48, v30

    goto :goto_12

    :cond_19
    iget-wide v2, v8, LV2/i0;->d:J

    invoke-static {v2, v3}, LO0/q;->d(J)J

    move-result-wide v2

    move-wide/from16 v48, v2

    :goto_12
    new-instance v47, Lr1/N;

    move-object/from16 v22, v47

    const/16 v60, 0x0

    const/16 v61, 0x0

    const-wide/16 v54, 0x0

    const/16 v56, 0x0

    const/16 v57, 0x0

    const-wide/16 v58, 0x0

    const v62, 0xffffd8

    move-object/from16 v53, v29

    invoke-direct/range {v47 .. v62}, Lr1/N;-><init>(JJLv1/y;Lv1/n;JLC1/l;IJLr1/w;LC1/i;I)V

    const/16 v21, 0x0

    const/16 v24, 0x0

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    move-object/from16 v2, v16

    const/high16 v32, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    move-object v15, v8

    move-object v8, v9

    move-object/from16 v33, v46

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v18, 0x0

    const/16 v34, 0x0

    move-wide/from16 v11, v18

    const/16 v16, 0x0

    move-object/from16 v13, v16

    move-object/from16 v35, v14

    move-object/from16 v14, v16

    move-object/from16 v63, v15

    move/from16 v36, v17

    const/16 v23, 0x6

    move-wide/from16 v15, v18

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v25, 0x0

    const v26, 0xfffe

    move/from16 v37, v23

    move-object/from16 v23, p2

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v2, v63

    iget v3, v2, LV2/i0;->c:I

    iget v4, v2, LV2/i0;->b:I

    if-le v3, v4, :cond_1a

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "\u2013"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_13
    move-object/from16 v23, v3

    goto :goto_14

    :cond_1a
    const-string v3, "+"

    invoke-static {v4, v3}, LA/f;->j(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_13

    :goto_14
    const/16 v3, 0xc

    invoke-static {v3}, LO3/D;->b(I)J

    move-result-wide v50

    if-eqz v28, :cond_1b

    sget-wide v3, LO0/u;->c:J

    move-wide/from16 v48, v3

    goto :goto_15

    :cond_1b
    move-wide/from16 v48, v30

    :goto_15
    new-instance v47, Lr1/N;

    move-object/from16 v22, v47

    const/16 v60, 0x0

    const/16 v61, 0x0

    const/16 v52, 0x0

    const-wide/16 v54, 0x0

    const/16 v56, 0x0

    const/16 v57, 0x0

    const-wide/16 v58, 0x0

    const v62, 0xffffdc

    move-object/from16 v53, v29

    invoke-direct/range {v47 .. v62}, Lr1/N;-><init>(JJLv1/y;Lv1/n;JLC1/l;IJLr1/w;LC1/i;I)V

    const/16 v21, 0x0

    const/16 v24, 0x0

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const-wide/16 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v25, 0x0

    const v26, 0xfffe

    move-object/from16 v64, v2

    move-object/from16 v2, v23

    move-object/from16 v23, p2

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v13, p2

    const/4 v11, 0x1

    invoke-virtual {v13, v11}, Lv0/r;->p(Z)V

    const/16 v2, 0xb

    invoke-static {v2}, LO3/D;->b(I)J

    move-result-wide v50

    const/16 v2, 0xe

    invoke-static {v2}, LO3/D;->b(I)J

    move-result-wide v58

    new-instance v22, Lr1/N;

    const/16 v60, 0x0

    const/16 v61, 0x0

    const/16 v52, 0x0

    const-wide/16 v54, 0x0

    const/16 v56, 0x0

    const/16 v57, 0x0

    const v62, 0xfdffdc

    move-object/from16 v47, v22

    move-wide/from16 v48, v30

    move-object/from16 v53, v29

    invoke-direct/range {v47 .. v62}, Lr1/N;-><init>(JJLv1/y;Lv1/n;JLC1/l;IJLr1/w;LC1/i;I)V

    const/4 v12, 0x2

    int-to-float v2, v12

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/4 v15, 0x0

    const/16 v19, 0xd

    move-object/from16 v14, v35

    move/from16 v16, v2

    invoke-static/range {v14 .. v19}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v3

    move-object/from16 v2, v64

    iget-object v2, v2, LV2/i0;->e:Ljava/lang/String;

    const/16 v21, 0x0

    const/16 v24, 0x30

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v14, 0x0

    move/from16 v28, v12

    move-wide v11, v14

    const/4 v14, 0x0

    move-object v15, v13

    move-object v13, v14

    const-wide/16 v16, 0x0

    move-wide/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v25, 0x0

    const v26, 0xfffc

    move-object/from16 v23, p2

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v2, p2

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lv0/r;->p(Z)V

    move-object v13, v2

    move v11, v3

    move-object/from16 v9, v33

    move/from16 v12, v34

    move-object/from16 v14, v35

    move/from16 v15, v36

    move/from16 v2, v37

    const/4 v10, 0x0

    goto/16 :goto_c

    :cond_1c
    move v4, v10

    move v3, v11

    move-object v2, v13

    invoke-virtual {v2, v4}, Lv0/r;->p(Z)V

    invoke-virtual {v2, v3}, Lv0/r;->p(Z)V

    invoke-virtual {v2, v3}, Lv0/r;->p(Z)V

    invoke-virtual {v2, v3}, Lv0/r;->p(Z)V

    goto :goto_16

    :cond_1d
    move-object v2, v15

    invoke-virtual/range {p2 .. p2}, Lv0/r;->U()V

    :goto_16
    invoke-virtual/range {p2 .. p2}, Lv0/r;->t()Lv0/p0;

    move-result-object v2

    if-eqz v2, :cond_1e

    new-instance v3, LV2/r;

    const/4 v4, 0x1

    move/from16 v5, p3

    invoke-direct {v3, v0, v1, v5, v4}, LV2/r;-><init>(LV2/A;LK4/a;II)V

    iput-object v3, v2, Lv0/p0;->d:LK4/e;

    :cond_1e
    return-void
.end method

.method public static final c(LV2/A;LK4/a;LK4/a;Lv0/r;I)V
    .locals 25

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p2

    move-object/from16 v12, p3

    move/from16 v13, p4

    const/4 v14, 0x1

    const-string v0, "state"

    invoke-static {v9, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onSeeAll"

    invoke-static {v10, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onDismiss"

    invoke-static {v11, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x68f2b80d

    invoke-virtual {v12, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v13, 0x6

    if-nez v0, :cond_1

    invoke-virtual {v12, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, v13

    goto :goto_1

    :cond_1
    move v0, v13

    :goto_1
    and-int/lit8 v1, v13, 0x30

    if-nez v1, :cond_3

    invoke-virtual {v12, v10}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x20

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit16 v1, v13, 0x180

    if-nez v1, :cond_5

    invoke-virtual {v12, v11}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/16 v1, 0x100

    goto :goto_3

    :cond_4
    const/16 v1, 0x80

    :goto_3
    or-int/2addr v0, v1

    :cond_5
    and-int/lit16 v1, v0, 0x93

    const/16 v3, 0x92

    const/4 v4, 0x0

    if-eq v1, v3, :cond_6

    move v1, v14

    goto :goto_4

    :cond_6
    move v1, v4

    :goto_4
    and-int/lit8 v3, v0, 0x1

    invoke-virtual {v12, v3, v1}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    sget-object v3, Lv0/n;->a:Lv0/U;

    if-ne v1, v3, :cond_7

    invoke-static/range {p3 .. p3}, Lv0/b;->k(Lv0/r;)LU4/w;

    move-result-object v1

    invoke-virtual {v12, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_7
    move-object v5, v1

    check-cast v5, LU4/w;

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v3, :cond_8

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v1

    invoke-virtual {v12, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_8
    move-object v8, v1

    check-cast v8, Lv0/Y;

    sget-object v1, LY/q0;->u:Ljava/util/WeakHashMap;

    invoke-static/range {p3 .. p3}, LY/b;->e(Lv0/r;)LY/q0;

    move-result-object v1

    iget-object v1, v1, LY/q0;->e:LY/a;

    invoke-static {v1, v12}, LY/c;->e(LY/a;Lv0/r;)LY/S;

    move-result-object v1

    invoke-virtual {v1}, LY/S;->c()F

    move-result v1

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    const/high16 v7, 0x3f800000    # 1.0f

    if-ne v6, v3, :cond_9

    invoke-static {v7}, LR/d;->a(F)LR/c;

    move-result-object v6

    invoke-virtual {v12, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_9
    check-cast v6, LR/c;

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v15

    if-ne v15, v3, :cond_a

    new-instance v15, Lv0/c0;

    invoke-direct {v15, v7}, Lv0/c0;-><init>(F)V

    invoke-virtual {v12, v15}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_a
    move-object v7, v15

    check-cast v7, Lv0/c0;

    sget-object v15, Lx4/n;->a:Lx4/n;

    invoke-virtual {v12, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v16

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v14

    if-nez v16, :cond_b

    if-ne v14, v3, :cond_c

    :cond_b
    new-instance v14, LV2/m0;

    const/4 v2, 0x0

    invoke-direct {v14, v6, v2}, LV2/m0;-><init>(LR/c;LB4/d;)V

    invoke-virtual {v12, v14}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_c
    check-cast v14, LK4/e;

    invoke-static {v14, v15, v12}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v14, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    sget-object v2, LH0/c;->I:LH0/h;

    invoke-static {v2, v4}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v2

    move-object/from16 v17, v5

    iget-wide v4, v12, Lv0/r;->T:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v4

    invoke-virtual/range {p3 .. p3}, Lv0/r;->l()Lv0/l0;

    move-result-object v5

    invoke-static {v14, v12}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v15

    sget-object v18, Lg1/k;->f:Lg1/j;

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v9, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p3 .. p3}, Lv0/r;->d0()V

    iget-boolean v10, v12, Lv0/r;->S:Z

    if-eqz v10, :cond_d

    invoke-virtual {v12, v9}, Lv0/r;->k(LK4/a;)V

    goto :goto_5

    :cond_d
    invoke-virtual/range {p3 .. p3}, Lv0/r;->n0()V

    :goto_5
    sget-object v9, Lg1/j;->f:Lg1/h;

    invoke-static {v9, v2, v12}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v2, Lg1/j;->e:Lg1/h;

    invoke-static {v2, v5, v12}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v2, Lg1/j;->g:Lg1/h;

    iget-boolean v5, v12, Lv0/r;->S:Z

    if-nez v5, :cond_e

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v5, v9}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_f

    :cond_e
    invoke-static {v4, v12, v4, v2}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_f
    sget-object v2, Lg1/j;->d:Lg1/h;

    invoke-static {v2, v15, v12}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-virtual {v12, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v2, :cond_10

    if-ne v4, v3, :cond_11

    :cond_10
    new-instance v4, LL2/s;

    const/16 v2, 0x9

    invoke-direct {v4, v6, v2}, LL2/s;-><init>(LR/c;I)V

    invoke-virtual {v12, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_11
    check-cast v4, LK4/c;

    invoke-static {v14, v4}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v2

    sget-wide v4, LO0/u;->b:J

    const v9, 0x3f0ccccd    # 0.55f

    invoke-static {v4, v5, v9}, LO0/u;->b(JF)J

    move-result-wide v4

    sget-object v9, LO0/q;->a:LO0/L;

    invoke-static {v2, v4, v5, v9}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v18

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v3, :cond_12

    new-instance v2, LW/i;

    invoke-direct {v2}, LW/i;-><init>()V

    invoke-virtual {v12, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_12
    move-object/from16 v19, v2

    check-cast v19, LW/i;

    move-object/from16 v4, v17

    invoke-virtual {v12, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {v12, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    or-int/2addr v2, v5

    and-int/lit16 v0, v0, 0x380

    const/16 v5, 0x100

    if-ne v0, v5, :cond_13

    const/4 v0, 0x1

    goto :goto_6

    :cond_13
    const/4 v0, 0x0

    :goto_6
    or-int/2addr v0, v2

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v0, :cond_14

    if-ne v2, v3, :cond_15

    :cond_14
    new-instance v2, LV2/a;

    const/4 v0, 0x3

    invoke-direct {v2, v4, v6, v11, v0}, LV2/a;-><init>(LU4/w;LR/c;LK4/a;I)V

    invoke-virtual {v12, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_15
    move-object/from16 v23, v2

    check-cast v23, LK4/a;

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v20, 0x0

    const/16 v24, 0x1c

    invoke-static/range {v18 .. v24}, Landroidx/compose/foundation/a;->c(LH0/q;LW/i;LT/b0;ZLo1/g;LK4/a;I)LH0/q;

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {v0, v12, v2}, LY/l;->a(LH0/q;Lv0/r;I)V

    sget-object v9, LH0/c;->P:LH0/h;

    new-instance v10, LV2/l0;

    move-object v0, v10

    move-object v2, v6

    move-object v3, v4

    move-object/from16 v4, p2

    move-object v5, v7

    move-object/from16 v6, p1

    move-object/from16 v7, p0

    invoke-direct/range {v0 .. v8}, LV2/l0;-><init>(FLR/c;LU4/w;LK4/a;Lv0/c0;LK4/a;LV2/A;Lv0/Y;)V

    const v0, 0x753edee9

    invoke-static {v0, v10, v12}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v3

    const/4 v6, 0x4

    const/4 v2, 0x0

    const/16 v5, 0xc36

    move-object v0, v14

    move-object v1, v9

    move-object/from16 v4, p3

    invoke-static/range {v0 .. v6}, LY/c;->a(LH0/q;LH0/d;ZLD0/g;Lv0/r;II)V

    const/4 v0, 0x1

    invoke-virtual {v12, v0}, Lv0/r;->p(Z)V

    goto :goto_7

    :cond_16
    invoke-virtual/range {p3 .. p3}, Lv0/r;->U()V

    :goto_7
    invoke-virtual/range {p3 .. p3}, Lv0/r;->t()Lv0/p0;

    move-result-object v6

    if-eqz v6, :cond_17

    new-instance v7, LD0/d;

    const/4 v5, 0x6

    move-object v0, v7

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p4

    invoke-direct/range {v0 .. v5}, LD0/d;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;II)V

    iput-object v7, v6, Lv0/p0;->d:LK4/e;

    :cond_17
    return-void
.end method
