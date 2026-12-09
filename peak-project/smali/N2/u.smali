.class public abstract LN2/u;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide v0, 0xffffa000L

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    sput-wide v0, LN2/u;->a:J

    return-void
.end method

.method public static final a(LK4/a;LH0/q;Lv0/r;I)V
    .locals 46

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v4, p2

    move/from16 v5, p3

    const-string v2, "onClose"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v2, 0x19809c37

    invoke-virtual {v4, v2}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v2, v5, 0x6

    if-nez v2, :cond_1

    invoke-virtual {v4, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x4

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    :goto_0
    or-int/2addr v2, v5

    goto :goto_1

    :cond_1
    move v2, v5

    :goto_1
    and-int/lit8 v3, v5, 0x30

    const/16 v6, 0x10

    if-nez v3, :cond_3

    invoke-virtual {v4, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/16 v3, 0x20

    goto :goto_2

    :cond_2
    move v3, v6

    :goto_2
    or-int/2addr v2, v3

    :cond_3
    move/from16 v27, v2

    and-int/lit8 v2, v27, 0x13

    const/16 v3, 0x12

    const/4 v13, 0x0

    if-eq v2, v3, :cond_4

    const/4 v2, 0x1

    goto :goto_3

    :cond_4
    move v2, v13

    :goto_3
    and-int/lit8 v3, v27, 0x1

    invoke-virtual {v4, v3, v2}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_24

    sget-object v2, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    invoke-virtual {v4, v2}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Landroid/content/Context;

    invoke-static/range {p1 .. p1}, LY/c;->m(LH0/q;)LH0/q;

    move-result-object v2

    const/16 v3, 0xc

    int-to-float v3, v3

    const/16 v7, 0x8

    int-to-float v7, v7

    invoke-static {v2, v3, v7}, Landroidx/compose/foundation/layout/b;->i(LH0/q;FF)LH0/q;

    move-result-object v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v2, v3}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v2

    const v7, 0x3f1eb852    # 0.62f

    invoke-static {v2, v7}, Landroidx/compose/foundation/layout/c;->b(LH0/q;F)LH0/q;

    move-result-object v2

    const/16 v7, 0x16

    int-to-float v7, v7

    invoke-static {v7}, Le0/g;->b(F)Le0/f;

    move-result-object v7

    invoke-static {v2, v7}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v2

    const-wide v7, 0xf2101012L

    invoke-static {v7, v8}, LO0/q;->d(J)J

    move-result-wide v7

    sget-object v9, LO0/q;->a:LO0/L;

    invoke-static {v2, v7, v8, v9}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v2

    int-to-float v7, v6

    const/16 v8, 0xa

    int-to-float v8, v8

    invoke-static {v2, v7, v8}, Landroidx/compose/foundation/layout/b;->i(LH0/q;FF)LH0/q;

    move-result-object v2

    sget-object v12, LY/i;->c:LY/d;

    sget-object v10, LH0/c;->U:LH0/f;

    invoke-static {v12, v10, v4, v13}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v7

    iget-wide v8, v4, Lv0/r;->T:J

    invoke-static {v8, v9}, Ljava/lang/Long;->hashCode(J)I

    move-result v8

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v9

    invoke-static {v2, v4}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    sget-object v16, Lg1/k;->f:Lg1/j;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v15, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    iget-boolean v13, v4, Lv0/r;->S:Z

    if-eqz v13, :cond_5

    invoke-virtual {v4, v15}, Lv0/r;->k(LK4/a;)V

    goto :goto_4

    :cond_5
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    :goto_4
    sget-object v13, Lg1/j;->f:Lg1/h;

    invoke-static {v13, v7, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v7, Lg1/j;->e:Lg1/h;

    invoke-static {v7, v9, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v9, Lg1/j;->g:Lg1/h;

    iget-boolean v14, v4, Lv0/r;->S:Z

    if-nez v14, :cond_6

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v14

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v14, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_7

    :cond_6
    invoke-static {v8, v4, v8, v9}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_7
    sget-object v14, Lg1/j;->d:Lg1/h;

    invoke-static {v14, v2, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v8, LH0/n;->a:LH0/n;

    invoke-static {v8, v3}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v2

    sget-object v3, LH0/c;->S:LH0/g;

    sget-object v6, LY/i;->e:LY/e;

    const/16 v5, 0x36

    invoke-static {v6, v3, v4, v5}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v3

    iget-wide v5, v4, Lv0/r;->T:J

    invoke-static {v5, v6}, Ljava/lang/Long;->hashCode(J)I

    move-result v5

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v6

    invoke-static {v2, v4}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    move-object/from16 v20, v8

    iget-boolean v8, v4, Lv0/r;->S:Z

    if-eqz v8, :cond_8

    invoke-virtual {v4, v15}, Lv0/r;->k(LK4/a;)V

    goto :goto_5

    :cond_8
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    :goto_5
    invoke-static {v13, v3, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v7, v6, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v3, v4, Lv0/r;->S:Z

    if-nez v3, :cond_9

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v3, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_a

    :cond_9
    invoke-static {v5, v4, v5, v9}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_a
    invoke-static {v14, v2, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-wide v28, LO0/u;->c:J

    const/16 v2, 0x10

    invoke-static {v2}, LO3/D;->b(I)J

    move-result-wide v2

    move-object v5, v7

    move-wide v6, v2

    const/16 v22, 0x0

    const/16 v24, 0xd86

    const-string v2, "glass tuning"

    const/4 v3, 0x0

    const/4 v8, 0x0

    move-object/from16 v30, v20

    const/16 v19, 0x0

    move-object/from16 v31, v9

    move-object/from16 v9, v19

    move-object/from16 v32, v10

    move-object/from16 v10, v19

    const-wide/16 v19, 0x0

    move-object/from16 v33, v11

    move-object/from16 v34, v12

    move-wide/from16 v11, v19

    const/16 v19, 0x0

    move-object/from16 v35, v13

    move-object/from16 v13, v19

    const/16 v17, 0x0

    move-object/from16 v36, v14

    move-object/from16 v14, v17

    const-wide/16 v17, 0x0

    move-object/from16 v37, v15

    move-wide/from16 v15, v17

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v25, 0x0

    const v26, 0x1fff2

    move-object/from16 v38, v5

    move-wide/from16 v4, v28

    move-object/from16 v23, p2

    invoke-static/range {v2 .. v26}, Ls0/e0;->b(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    sget-object v2, LY/i;->a:LY/b;

    sget-object v3, LH0/c;->R:LH0/g;

    move-object/from16 v14, p2

    const/4 v13, 0x0

    invoke-static {v2, v3, v14, v13}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v2

    iget-wide v3, v14, Lv0/r;->T:J

    invoke-static {v3, v4}, Ljava/lang/Long;->hashCode(J)I

    move-result v3

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v4

    move-object/from16 v15, v30

    invoke-static {v15, v14}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v5

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    iget-boolean v6, v14, Lv0/r;->S:Z

    if-eqz v6, :cond_b

    move-object/from16 v12, v37

    invoke-virtual {v14, v12}, Lv0/r;->k(LK4/a;)V

    :goto_6
    move-object/from16 v11, v35

    goto :goto_7

    :cond_b
    move-object/from16 v12, v37

    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    goto :goto_6

    :goto_7
    invoke-static {v11, v2, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v10, v38

    invoke-static {v10, v4, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v2, v14, Lv0/r;->S:Z

    if-nez v2, :cond_c

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v2, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_d

    :cond_c
    move-object/from16 v9, v31

    goto :goto_9

    :cond_d
    move-object/from16 v9, v31

    :goto_8
    move-object/from16 v8, v36

    goto :goto_a

    :goto_9
    invoke-static {v3, v14, v3, v9}, LA/f;->t(ILv0/r;ILg1/h;)V

    goto :goto_8

    :goto_a
    invoke-static {v8, v5, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v7, v33

    invoke-virtual {v14, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    sget-object v6, Lv0/n;->a:Lv0/U;

    if-nez v2, :cond_e

    if-ne v3, v6, :cond_f

    :cond_e
    new-instance v3, LN2/o;

    const/4 v2, 0x0

    invoke-direct {v3, v7, v2}, LN2/o;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v14, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_f
    move-object v2, v3

    check-cast v2, LK4/a;

    sget-object v16, LN2/c;->a:LD0/g;

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/high16 v21, 0x30000000

    move-object v13, v6

    move-object/from16 v6, v19

    move-object/from16 v39, v7

    move-object/from16 v7, v20

    move-object/from16 v40, v8

    move-object/from16 v8, v17

    move-object/from16 v41, v9

    move-object/from16 v9, v18

    move-object/from16 v42, v10

    move-object/from16 v10, v16

    move-object/from16 v43, v11

    move-object/from16 v11, p2

    move-object v1, v12

    move/from16 v12, v21

    invoke-static/range {v2 .. v12}, Ls0/w;->b(LK4/a;LH0/q;ZLO0/P;Ls0/a;Ls0/w;LY/b0;LW/i;LD0/g;Lv0/r;I)V

    move-object/from16 v2, v39

    invoke-virtual {v14, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    and-int/lit8 v4, v27, 0xe

    const/4 v5, 0x4

    if-ne v4, v5, :cond_10

    const/4 v4, 0x1

    goto :goto_b

    :cond_10
    const/4 v4, 0x0

    :goto_b
    or-int/2addr v3, v4

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v3, :cond_11

    if-ne v4, v13, :cond_12

    :cond_11
    new-instance v4, LG0/c;

    const/4 v3, 0x2

    invoke-direct {v4, v2, v3, v0}, LG0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v14, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_12
    move-object v2, v4

    check-cast v2, LK4/a;

    sget-object v10, LN2/c;->b:LD0/g;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/high16 v12, 0x30000000

    move-object/from16 v11, p2

    invoke-static/range {v2 .. v12}, Ls0/w;->b(LK4/a;LH0/q;ZLO0/P;Ls0/a;Ls0/w;LY/b0;LW/i;LD0/g;Lv0/r;I)V

    const/4 v2, 0x1

    invoke-virtual {v14, v2}, Lv0/r;->p(Z)V

    invoke-virtual {v14, v2}, Lv0/r;->p(Z)V

    sget-object v27, LN2/n;->a:Lv0/c0;

    invoke-virtual/range {v27 .. v27}, Lv0/c0;->h()F

    move-result v3

    invoke-static {v3}, LN2/n;->a(F)Ljava/lang/String;

    move-result-object v3

    sget-object v28, LN2/n;->b:Lv0/c0;

    invoke-virtual/range {v28 .. v28}, Lv0/c0;->h()F

    move-result v4

    invoke-static {v4}, LN2/n;->a(F)Ljava/lang/String;

    move-result-object v4

    invoke-static {}, LN2/n;->d()Z

    move-result v5

    const-string v6, "off"

    const-string v7, "on"

    if-eqz v5, :cond_13

    move-object v5, v7

    goto :goto_c

    :cond_13
    move-object v5, v6

    :goto_c
    invoke-static {}, LN2/n;->c()Z

    move-result v8

    if-eqz v8, :cond_14

    move-object v8, v7

    goto :goto_d

    :cond_14
    move-object v8, v6

    :goto_d
    sget-object v29, LN2/n;->e:Lv0/c0;

    invoke-virtual/range {v29 .. v29}, Lv0/c0;->h()F

    move-result v9

    invoke-static {v9}, LN2/n;->b(F)Ljava/lang/String;

    move-result-object v9

    sget-object v30, LN2/n;->f:Lv0/c0;

    invoke-virtual/range {v30 .. v30}, Lv0/c0;->h()F

    move-result v10

    invoke-static {v10}, LN2/n;->b(F)Ljava/lang/String;

    move-result-object v10

    sget-object v31, LN2/n;->g:Lv0/c0;

    invoke-virtual/range {v31 .. v31}, Lv0/c0;->h()F

    move-result v11

    invoke-static {v11}, LN2/n;->a(F)Ljava/lang/String;

    move-result-object v11

    sget-object v33, LN2/n;->h:Lv0/c0;

    invoke-virtual/range {v33 .. v33}, Lv0/c0;->h()F

    move-result v12

    invoke-static {v12}, LN2/n;->a(F)Ljava/lang/String;

    move-result-object v12

    sget-object v35, LN2/n;->i:Lv0/c0;

    invoke-virtual/range {v35 .. v35}, Lv0/c0;->h()F

    move-result v16

    invoke-static/range {v16 .. v16}, LN2/n;->a(F)Ljava/lang/String;

    move-result-object v2

    sget-object v36, LN2/n;->j:Lv0/c0;

    invoke-virtual/range {v36 .. v36}, Lv0/c0;->h()F

    move-result v16

    move-object/from16 v17, v6

    invoke-static/range {v16 .. v16}, LN2/n;->b(F)Ljava/lang/String;

    move-result-object v6

    invoke-static {}, LN2/n;->e()Z

    move-result v16

    if-eqz v16, :cond_15

    :goto_e
    move-object/from16 v17, v13

    goto :goto_f

    :cond_15
    move-object/from16 v7, v17

    goto :goto_e

    :goto_f
    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "lens "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/"

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " depth="

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " chroma="

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " tint "

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " grow "

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " | bar blur "

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " lens "

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " fill "

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " vibrancy="

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xb

    invoke-static {v3}, LO3/D;->b(I)J

    move-result-wide v6

    const/16 v3, 0xf

    invoke-static {v3}, LO3/D;->b(I)J

    move-result-wide v3

    move-object v14, v15

    move-wide v15, v3

    const/16 v22, 0x0

    const/16 v24, 0xd80

    const/4 v3, 0x0

    sget-wide v4, LN2/u;->a:J

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    move-object/from16 v44, v17

    const/16 v17, 0x0

    move-object/from16 v45, v14

    move-object/from16 v14, v17

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v25, 0x6

    const v26, 0x1fbf2

    move-object/from16 v23, p2

    invoke-static/range {v2 .. v26}, Ls0/e0;->b(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-static/range {p2 .. p2}, LO3/M3;->a(Lv0/r;)LT/H0;

    move-result-object v2

    move-object/from16 v3, v45

    invoke-static {v3, v2}, LO3/M3;->b(LH0/q;LT/H0;)LH0/q;

    move-result-object v4

    const/4 v10, 0x6

    int-to-float v6, v10

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v5, 0x0

    const/16 v9, 0xd

    invoke-static/range {v4 .. v9}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v2

    move-object/from16 v9, p2

    move-object/from16 v5, v32

    move-object/from16 v4, v34

    const/4 v3, 0x0

    invoke-static {v4, v5, v9, v3}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v3

    iget-wide v4, v9, Lv0/r;->T:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v4

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v5

    invoke-static {v2, v9}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    iget-boolean v6, v9, Lv0/r;->S:Z

    if-eqz v6, :cond_16

    invoke-virtual {v9, v1}, Lv0/r;->k(LK4/a;)V

    :goto_10
    move-object/from16 v1, v43

    goto :goto_11

    :cond_16
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    goto :goto_10

    :goto_11
    invoke-static {v1, v3, v9}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v1, v42

    invoke-static {v1, v5, v9}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v1, v9, Lv0/r;->S:Z

    if-nez v1, :cond_17

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_18

    :cond_17
    move-object/from16 v1, v41

    goto :goto_13

    :cond_18
    :goto_12
    move-object/from16 v1, v40

    goto :goto_14

    :goto_13
    invoke-static {v4, v9, v4, v1}, LA/f;->t(ILv0/r;ILg1/h;)V

    goto :goto_12

    :goto_14
    invoke-static {v1, v2, v9}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const-string v1, "pressed lens"

    invoke-static {v1, v9, v10}, LN2/u;->c(Ljava/lang/String;Lv0/r;I)V

    invoke-virtual/range {v27 .. v27}, Lv0/c0;->h()F

    move-result v3

    new-instance v4, LP4/a;

    const/4 v1, 0x0

    const/high16 v11, 0x41f00000    # 30.0f

    invoke-direct {v4, v1, v11}, LP4/a;-><init>(FF)V

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v12, v44

    if-ne v2, v12, :cond_19

    new-instance v2, LN2/p;

    const/4 v5, 0x5

    invoke-direct {v2, v5}, LN2/p;-><init>(I)V

    invoke-virtual {v9, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_19
    move-object v6, v2

    check-cast v6, LK4/c;

    const-string v2, "refraction height"

    const-string v5, "dp"

    const/16 v8, 0x6c06

    move-object/from16 v7, p2

    invoke-static/range {v2 .. v8}, LN2/u;->b(Ljava/lang/String;FLP4/a;Ljava/lang/String;LK4/c;Lv0/r;I)V

    invoke-virtual/range {v28 .. v28}, Lv0/c0;->h()F

    move-result v3

    new-instance v4, LP4/a;

    const/high16 v13, 0x42480000    # 50.0f

    invoke-direct {v4, v1, v13}, LP4/a;-><init>(FF)V

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v12, :cond_1a

    new-instance v2, LN2/p;

    const/4 v5, 0x6

    invoke-direct {v2, v5}, LN2/p;-><init>(I)V

    invoke-virtual {v9, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1a
    move-object v6, v2

    check-cast v6, LK4/c;

    const-string v2, "refraction amount"

    const-string v5, "dp"

    const/16 v8, 0x6c06

    move-object/from16 v7, p2

    invoke-static/range {v2 .. v8}, LN2/u;->b(Ljava/lang/String;FLP4/a;Ljava/lang/String;LK4/c;Lv0/r;I)V

    invoke-static {}, LN2/n;->d()Z

    move-result v2

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v12, :cond_1b

    new-instance v3, LN2/p;

    const/4 v4, 0x7

    invoke-direct {v3, v4}, LN2/p;-><init>(I)V

    invoke-virtual {v9, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1b
    check-cast v3, LK4/c;

    const-string v4, "depth effect"

    const/16 v14, 0x186

    invoke-static {v4, v2, v3, v9, v14}, LN2/u;->d(Ljava/lang/String;ZLK4/c;Lv0/r;I)V

    invoke-static {}, LN2/n;->c()Z

    move-result v2

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v12, :cond_1c

    new-instance v3, LN2/p;

    const/16 v4, 0x8

    invoke-direct {v3, v4}, LN2/p;-><init>(I)V

    invoke-virtual {v9, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1c
    check-cast v3, LK4/c;

    const-string v4, "chromatic aberration"

    invoke-static {v4, v2, v3, v9, v14}, LN2/u;->d(Ljava/lang/String;ZLK4/c;Lv0/r;I)V

    invoke-virtual/range {v29 .. v29}, Lv0/c0;->h()F

    move-result v3

    new-instance v4, LP4/a;

    const v2, 0x3ecccccd    # 0.4f

    invoke-direct {v4, v1, v2}, LP4/a;-><init>(FF)V

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v12, :cond_1d

    new-instance v2, LE0/g;

    const/16 v5, 0x1c

    invoke-direct {v2, v5}, LE0/g;-><init>(I)V

    invoke-virtual {v9, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1d
    move-object v6, v2

    check-cast v6, LK4/c;

    const-string v2, "white veil"

    const-string v5, ""

    const/16 v8, 0x6c06

    move-object/from16 v7, p2

    invoke-static/range {v2 .. v8}, LN2/u;->b(Ljava/lang/String;FLP4/a;Ljava/lang/String;LK4/c;Lv0/r;I)V

    invoke-virtual/range {v30 .. v30}, Lv0/c0;->h()F

    move-result v3

    new-instance v4, LP4/a;

    const v2, 0x3f4ccccd    # 0.8f

    invoke-direct {v4, v1, v2}, LP4/a;-><init>(FF)V

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v12, :cond_1e

    new-instance v2, LE0/g;

    const/16 v5, 0x1d

    invoke-direct {v2, v5}, LE0/g;-><init>(I)V

    invoke-virtual {v9, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1e
    move-object v6, v2

    check-cast v6, LK4/c;

    const-string v2, "grow on press"

    const-string v5, ""

    const/16 v8, 0x6c06

    move-object/from16 v7, p2

    invoke-static/range {v2 .. v8}, LN2/u;->b(Ljava/lang/String;FLP4/a;Ljava/lang/String;LK4/c;Lv0/r;I)V

    const-string v2, "bar and button"

    invoke-static {v2, v9, v10}, LN2/u;->c(Ljava/lang/String;Lv0/r;I)V

    invoke-virtual/range {v31 .. v31}, Lv0/c0;->h()F

    move-result v3

    new-instance v4, LP4/a;

    const/high16 v2, 0x41c00000    # 24.0f

    invoke-direct {v4, v1, v2}, LP4/a;-><init>(FF)V

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v12, :cond_1f

    new-instance v2, LN2/p;

    const/4 v5, 0x0

    invoke-direct {v2, v5}, LN2/p;-><init>(I)V

    invoke-virtual {v9, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1f
    move-object v6, v2

    check-cast v6, LK4/c;

    const-string v2, "blur"

    const-string v5, "dp"

    const/16 v8, 0x6c06

    move-object/from16 v7, p2

    invoke-static/range {v2 .. v8}, LN2/u;->b(Ljava/lang/String;FLP4/a;Ljava/lang/String;LK4/c;Lv0/r;I)V

    invoke-virtual/range {v33 .. v33}, Lv0/c0;->h()F

    move-result v3

    new-instance v4, LP4/a;

    invoke-direct {v4, v1, v11}, LP4/a;-><init>(FF)V

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v12, :cond_20

    new-instance v2, LN2/p;

    const/4 v5, 0x1

    invoke-direct {v2, v5}, LN2/p;-><init>(I)V

    invoke-virtual {v9, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_20
    move-object v6, v2

    check-cast v6, LK4/c;

    const-string v2, "refraction height"

    const-string v5, "dp"

    const/16 v8, 0x6c06

    move-object/from16 v7, p2

    invoke-static/range {v2 .. v8}, LN2/u;->b(Ljava/lang/String;FLP4/a;Ljava/lang/String;LK4/c;Lv0/r;I)V

    invoke-virtual/range {v35 .. v35}, Lv0/c0;->h()F

    move-result v3

    new-instance v4, LP4/a;

    invoke-direct {v4, v1, v13}, LP4/a;-><init>(FF)V

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v12, :cond_21

    new-instance v2, LN2/p;

    const/4 v5, 0x2

    invoke-direct {v2, v5}, LN2/p;-><init>(I)V

    invoke-virtual {v9, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_21
    move-object v6, v2

    check-cast v6, LK4/c;

    const-string v2, "refraction amount"

    const-string v5, "dp"

    const/16 v8, 0x6c06

    move-object/from16 v7, p2

    invoke-static/range {v2 .. v8}, LN2/u;->b(Ljava/lang/String;FLP4/a;Ljava/lang/String;LK4/c;Lv0/r;I)V

    invoke-virtual/range {v36 .. v36}, Lv0/c0;->h()F

    move-result v3

    new-instance v4, LP4/a;

    const v2, 0x3f19999a    # 0.6f

    invoke-direct {v4, v1, v2}, LP4/a;-><init>(FF)V

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v12, :cond_22

    new-instance v1, LN2/p;

    const/4 v2, 0x3

    invoke-direct {v1, v2}, LN2/p;-><init>(I)V

    invoke-virtual {v9, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_22
    move-object v6, v1

    check-cast v6, LK4/c;

    const-string v2, "fill"

    const-string v5, ""

    const/16 v8, 0x6c06

    move-object/from16 v7, p2

    invoke-static/range {v2 .. v8}, LN2/u;->b(Ljava/lang/String;FLP4/a;Ljava/lang/String;LK4/c;Lv0/r;I)V

    invoke-static {}, LN2/n;->e()Z

    move-result v1

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v12, :cond_23

    new-instance v2, LN2/p;

    const/4 v3, 0x4

    invoke-direct {v2, v3}, LN2/p;-><init>(I)V

    invoke-virtual {v9, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_23
    check-cast v2, LK4/c;

    const-string v3, "vibrancy"

    invoke-static {v3, v1, v2, v9, v14}, LN2/u;->d(Ljava/lang/String;ZLK4/c;Lv0/r;I)V

    const/4 v1, 0x1

    invoke-virtual {v9, v1}, Lv0/r;->p(Z)V

    invoke-virtual {v9, v1}, Lv0/r;->p(Z)V

    goto :goto_15

    :cond_24
    move-object v9, v4

    invoke-virtual/range {p2 .. p2}, Lv0/r;->U()V

    :goto_15
    invoke-virtual/range {p2 .. p2}, Lv0/r;->t()Lv0/p0;

    move-result-object v1

    if-eqz v1, :cond_25

    new-instance v2, LN2/t;

    const/4 v3, 0x0

    move-object/from16 v4, p1

    move/from16 v5, p3

    invoke-direct {v2, v0, v4, v5, v3}, LN2/t;-><init>(LK4/a;LH0/q;II)V

    iput-object v2, v1, Lv0/p0;->d:LK4/e;

    :cond_25
    return-void
.end method

.method public static final b(Ljava/lang/String;FLP4/a;Ljava/lang/String;LK4/c;Lv0/r;I)V
    .locals 59

    move-object/from16 v11, p2

    move-object/from16 v12, p3

    move-object/from16 v10, p5

    move/from16 v9, p6

    const/4 v8, 0x1

    const v0, -0x509b5918

    invoke-virtual {v10, v0}, Lv0/r;->b0(I)Lv0/r;

    const/4 v0, 0x6

    and-int/lit8 v1, v9, 0x6

    move-object/from16 v7, p0

    if-nez v1, :cond_1

    invoke-virtual {v10, v7}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    :goto_0
    or-int/2addr v1, v9

    goto :goto_1

    :cond_1
    move v1, v9

    :goto_1
    and-int/lit8 v2, v9, 0x30

    move/from16 v6, p1

    if-nez v2, :cond_3

    invoke-virtual {v10, v6}, Lv0/r;->c(F)Z

    move-result v2

    if-eqz v2, :cond_2

    const/16 v2, 0x20

    goto :goto_2

    :cond_2
    const/16 v2, 0x10

    :goto_2
    or-int/2addr v1, v2

    :cond_3
    and-int/lit16 v2, v9, 0x180

    if-nez v2, :cond_5

    invoke-virtual {v10, v11}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v2, 0x100

    goto :goto_3

    :cond_4
    const/16 v2, 0x80

    :goto_3
    or-int/2addr v1, v2

    :cond_5
    and-int/lit16 v2, v9, 0xc00

    if-nez v2, :cond_7

    invoke-virtual {v10, v12}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    const/16 v2, 0x800

    goto :goto_4

    :cond_6
    const/16 v2, 0x400

    :goto_4
    or-int/2addr v1, v2

    :cond_7
    and-int/lit16 v2, v9, 0x6000

    move-object/from16 v5, p4

    if-nez v2, :cond_9

    invoke-virtual {v10, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    const/16 v2, 0x4000

    goto :goto_5

    :cond_8
    const/16 v2, 0x2000

    :goto_5
    or-int/2addr v1, v2

    :cond_9
    and-int/lit16 v2, v1, 0x2493

    const/16 v3, 0x2492

    const/4 v4, 0x0

    if-eq v2, v3, :cond_a

    move v2, v8

    goto :goto_6

    :cond_a
    move v2, v4

    :goto_6
    and-int/lit8 v3, v1, 0x1

    invoke-virtual {v10, v3, v2}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_1f

    sget-object v2, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    invoke-virtual {v10, v2}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/Context;

    sget-object v3, LH0/n;->a:LH0/n;

    sget-object v13, LY/i;->c:LY/d;

    sget-object v14, LH0/c;->U:LH0/f;

    invoke-static {v13, v14, v10, v4}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v4

    iget-wide v13, v10, Lv0/r;->T:J

    invoke-static {v13, v14}, Ljava/lang/Long;->hashCode(J)I

    move-result v13

    invoke-virtual/range {p5 .. p5}, Lv0/r;->l()Lv0/l0;

    move-result-object v14

    invoke-static {v3, v10}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v15

    sget-object v16, Lg1/k;->f:Lg1/j;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v8, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p5 .. p5}, Lv0/r;->d0()V

    iget-boolean v0, v10, Lv0/r;->S:Z

    if-eqz v0, :cond_b

    invoke-virtual {v10, v8}, Lv0/r;->k(LK4/a;)V

    goto :goto_7

    :cond_b
    invoke-virtual/range {p5 .. p5}, Lv0/r;->n0()V

    :goto_7
    sget-object v0, Lg1/j;->f:Lg1/h;

    invoke-static {v0, v4, v10}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v4, Lg1/j;->e:Lg1/h;

    invoke-static {v4, v14, v10}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v14, Lg1/j;->g:Lg1/h;

    iget-boolean v5, v10, Lv0/r;->S:Z

    if-nez v5, :cond_c

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v5, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_d

    :cond_c
    invoke-static {v13, v10, v13, v14}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_d
    sget-object v5, Lg1/j;->d:Lg1/h;

    invoke-static {v5, v15, v10}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v3, v6}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v3

    sget-object v13, LY/i;->e:LY/e;

    sget-object v15, LH0/c;->R:LH0/g;

    const/4 v6, 0x6

    invoke-static {v13, v15, v10, v6}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v13

    iget-wide v6, v10, Lv0/r;->T:J

    invoke-static {v6, v7}, Ljava/lang/Long;->hashCode(J)I

    move-result v6

    invoke-virtual/range {p5 .. p5}, Lv0/r;->l()Lv0/l0;

    move-result-object v7

    invoke-static {v3, v10}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v3

    invoke-virtual/range {p5 .. p5}, Lv0/r;->d0()V

    iget-boolean v15, v10, Lv0/r;->S:Z

    if-eqz v15, :cond_e

    invoke-virtual {v10, v8}, Lv0/r;->k(LK4/a;)V

    goto :goto_8

    :cond_e
    invoke-virtual/range {p5 .. p5}, Lv0/r;->n0()V

    :goto_8
    invoke-static {v0, v13, v10}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v4, v7, v10}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v0, v10, Lv0/r;->S:Z

    if-nez v0, :cond_f

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v0, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    :cond_f
    invoke-static {v6, v10, v6, v14}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_10
    invoke-static {v5, v3, v10}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-wide v15, LO0/u;->c:J

    const/16 v0, 0xd

    invoke-static {v0}, LO3/D;->b(I)J

    move-result-wide v17

    and-int/lit8 v3, v1, 0xe

    or-int/lit16 v3, v3, 0xd80

    move/from16 v35, v3

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/4 v14, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const-wide/16 v22, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const-wide/16 v26, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v36, 0x0

    const v37, 0x1fff2

    move-object/from16 v13, p0

    move-object/from16 v34, p5

    invoke-static/range {v13 .. v37}, Ls0/e0;->b(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v4, v11, LP4/a;->J:F

    const/high16 v5, 0x3f800000    # 1.0f

    cmpg-float v4, v4, v5

    if-gtz v4, :cond_11

    const-string v4, "%.2f"

    goto :goto_9

    :cond_11
    const-string v4, "%.1f"

    :goto_9
    invoke-static/range {p1 .. p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    const/4 v6, 0x1

    invoke-static {v5, v6}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v5

    invoke-static {v3, v4, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_12

    const-string v4, " "

    invoke-virtual {v4, v12}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_a

    :cond_12
    const-string v4, ""

    :goto_a
    invoke-static {v3, v4}, Lk/A;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v0}, LO3/D;->b(I)J

    move-result-wide v17

    const/16 v33, 0x0

    const/16 v35, 0xd80

    const/4 v14, 0x0

    sget-wide v3, LN2/u;->a:J

    move-wide v15, v3

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const-wide/16 v22, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const-wide/16 v26, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v36, 0x0

    const v37, 0x1fff2

    move-object/from16 v34, p5

    invoke-static/range {v13 .. v37}, Ls0/e0;->b(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v0, 0x1

    invoke-virtual {v10, v0}, Lv0/r;->p(Z)V

    sget-object v0, Ls0/K;->a:Ls0/K;

    const-wide v5, 0xff2a2a2dL

    invoke-static {v5, v6}, LO0/q;->d(J)J

    move-result-wide v5

    sget-wide v7, LO0/u;->g:J

    sget-object v0, Ls0/k;->a:Lv0/U0;

    invoke-virtual {v10, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ls0/i;

    invoke-static {v0}, Ls0/K;->d(Ls0/i;)Ls0/C;

    move-result-object v0

    const-wide/16 v13, 0x10

    cmp-long v15, v3, v13

    if-eqz v15, :cond_13

    move-wide/from16 v39, v3

    goto :goto_b

    :cond_13
    iget-wide v13, v0, Ls0/C;->a:J

    move-wide/from16 v39, v13

    :goto_b
    if-eqz v15, :cond_14

    :goto_c
    move-wide/from16 v41, v3

    const-wide/16 v3, 0x10

    goto :goto_d

    :cond_14
    iget-wide v3, v0, Ls0/C;->b:J

    goto :goto_c

    :goto_d
    cmp-long v13, v7, v3

    if-eqz v13, :cond_15

    move-wide/from16 v43, v7

    goto :goto_e

    :cond_15
    iget-wide v14, v0, Ls0/C;->c:J

    move-wide/from16 v43, v14

    :goto_e
    cmp-long v3, v5, v3

    if-eqz v3, :cond_16

    :goto_f
    move-wide/from16 v45, v5

    goto :goto_10

    :cond_16
    iget-wide v5, v0, Ls0/C;->d:J

    goto :goto_f

    :goto_10
    if-eqz v13, :cond_17

    move-wide/from16 v47, v7

    goto :goto_11

    :cond_17
    iget-wide v3, v0, Ls0/C;->e:J

    move-wide/from16 v47, v3

    :goto_11
    if-eqz v13, :cond_18

    move-wide/from16 v49, v7

    goto :goto_12

    :cond_18
    iget-wide v3, v0, Ls0/C;->f:J

    move-wide/from16 v49, v3

    :goto_12
    if-eqz v13, :cond_19

    move-wide/from16 v51, v7

    goto :goto_13

    :cond_19
    iget-wide v3, v0, Ls0/C;->g:J

    move-wide/from16 v51, v3

    :goto_13
    if-eqz v13, :cond_1a

    move-wide/from16 v53, v7

    goto :goto_14

    :cond_1a
    iget-wide v3, v0, Ls0/C;->h:J

    move-wide/from16 v53, v3

    :goto_14
    if-eqz v13, :cond_1b

    move-wide/from16 v55, v7

    goto :goto_15

    :cond_1b
    iget-wide v3, v0, Ls0/C;->i:J

    move-wide/from16 v55, v3

    :goto_15
    if-eqz v13, :cond_1c

    :goto_16
    move-wide/from16 v57, v7

    goto :goto_17

    :cond_1c
    iget-wide v7, v0, Ls0/C;->j:J

    goto :goto_16

    :goto_17
    new-instance v7, Ls0/C;

    move-object/from16 v38, v7

    invoke-direct/range {v38 .. v58}, Ls0/C;-><init>(JJJJJJJJJJ)V

    invoke-virtual {v10, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v0, :cond_1e

    sget-object v0, Lv0/n;->a:Lv0/U;

    if-ne v3, v0, :cond_1d

    goto :goto_18

    :cond_1d
    const/4 v8, 0x1

    goto :goto_19

    :cond_1e
    :goto_18
    new-instance v3, LN2/o;

    const/4 v8, 0x1

    invoke-direct {v3, v2, v8}, LN2/o;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v10, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_19
    move-object v6, v3

    check-cast v6, LK4/a;

    shr-int/lit8 v0, v1, 0x3

    and-int/lit8 v0, v0, 0xe

    shr-int/lit8 v2, v1, 0x9

    and-int/lit8 v2, v2, 0x70

    or-int/2addr v0, v2

    const v2, 0xe000

    const/4 v3, 0x6

    shl-int/2addr v1, v3

    and-int/2addr v1, v2

    or-int v13, v0, v1

    const/4 v5, 0x0

    const/4 v14, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move/from16 v0, p1

    move-object/from16 v1, p4

    move-object/from16 v4, p2

    move v15, v8

    move-object v8, v14

    move-object/from16 v9, p5

    move-object v14, v10

    move v10, v13

    invoke-static/range {v0 .. v10}, Ls0/W;->b(FLK4/c;LH0/q;ZLP4/a;ILK4/a;Ls0/C;LW/i;Lv0/r;I)V

    invoke-virtual {v14, v15}, Lv0/r;->p(Z)V

    goto :goto_1a

    :cond_1f
    move-object v14, v10

    invoke-virtual/range {p5 .. p5}, Lv0/r;->U()V

    :goto_1a
    invoke-virtual/range {p5 .. p5}, Lv0/r;->t()Lv0/p0;

    move-result-object v7

    if-eqz v7, :cond_20

    new-instance v8, LN2/r;

    move-object v0, v8

    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move/from16 v6, p6

    invoke-direct/range {v0 .. v6}, LN2/r;-><init>(Ljava/lang/String;FLP4/a;Ljava/lang/String;LK4/c;I)V

    iput-object v8, v7, Lv0/p0;->d:LK4/e;

    :cond_20
    return-void
.end method

.method public static final c(Ljava/lang/String;Lv0/r;I)V
    .locals 29

    move-object/from16 v4, p0

    move-object/from16 v5, p1

    move/from16 v2, p2

    const v0, -0x48e41096

    invoke-virtual {v5, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v2, 0x6

    const/4 v1, 0x2

    if-nez v0, :cond_1

    invoke-virtual {v5, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    or-int/2addr v0, v2

    goto :goto_1

    :cond_1
    move v0, v2

    :goto_1
    and-int/lit8 v3, v0, 0x3

    if-eq v3, v1, :cond_2

    const/4 v3, 0x1

    goto :goto_2

    :cond_2
    const/4 v3, 0x0

    :goto_2
    and-int/lit8 v6, v0, 0x1

    invoke-virtual {v5, v6, v3}, Lv0/r;->R(IZ)Z

    move-result v3

    if-eqz v3, :cond_3

    const-wide v6, 0xff8e8e93L

    invoke-static {v6, v7}, LO0/q;->d(J)J

    move-result-wide v25

    const/16 v3, 0xc

    invoke-static {v3}, LO3/D;->b(I)J

    move-result-wide v27

    sget-object v6, LH0/n;->a:LH0/n;

    const/16 v3, 0xa

    int-to-float v8, v3

    int-to-float v10, v1

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x5

    invoke-static/range {v6 .. v11}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v1

    and-int/lit8 v0, v0, 0xe

    or-int/lit16 v0, v0, 0xdb0

    move/from16 v22, v0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v23, 0x0

    const v24, 0x1fff0

    move-object/from16 v0, p0

    move-wide/from16 v2, v25

    move-wide/from16 v4, v27

    move-object/from16 v21, p1

    invoke-static/range {v0 .. v24}, Ls0/e0;->b(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    goto :goto_3

    :cond_3
    invoke-virtual/range {p1 .. p1}, Lv0/r;->U()V

    :goto_3
    invoke-virtual/range {p1 .. p1}, Lv0/r;->t()Lv0/p0;

    move-result-object v0

    if-eqz v0, :cond_4

    new-instance v1, LN2/q;

    const/4 v2, 0x0

    move-object/from16 v3, p0

    move/from16 v4, p2

    invoke-direct {v1, v4, v2, v3}, LN2/q;-><init>(IILjava/lang/String;)V

    iput-object v1, v0, Lv0/p0;->d:LK4/e;

    :cond_4
    return-void
.end method

.method public static final d(Ljava/lang/String;ZLK4/c;Lv0/r;I)V
    .locals 64

    move-object/from16 v3, p2

    move-object/from16 v0, p3

    move/from16 v2, p4

    const/4 v1, 0x1

    const v4, 0x22f3e9ec

    invoke-virtual {v0, v4}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v4, v2, 0x6

    const/4 v6, 0x2

    move-object/from16 v7, p0

    if-nez v4, :cond_1

    invoke-virtual {v0, v7}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, 0x4

    goto :goto_0

    :cond_0
    move v4, v6

    :goto_0
    or-int/2addr v4, v2

    goto :goto_1

    :cond_1
    move v4, v2

    :goto_1
    and-int/lit8 v5, v2, 0x30

    move/from16 v15, p1

    if-nez v5, :cond_3

    invoke-virtual {v0, v15}, Lv0/r;->g(Z)Z

    move-result v5

    if-eqz v5, :cond_2

    const/16 v5, 0x20

    goto :goto_2

    :cond_2
    const/16 v5, 0x10

    :goto_2
    or-int/2addr v4, v5

    :cond_3
    and-int/lit16 v5, v2, 0x180

    const/16 v13, 0x100

    if-nez v5, :cond_5

    invoke-virtual {v0, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    move v5, v13

    goto :goto_3

    :cond_4
    const/16 v5, 0x80

    :goto_3
    or-int/2addr v4, v5

    :cond_5
    and-int/lit16 v5, v4, 0x93

    const/16 v8, 0x92

    const/16 v29, 0x0

    if-eq v5, v8, :cond_6

    move v5, v1

    goto :goto_4

    :cond_6
    move/from16 v5, v29

    :goto_4
    and-int/lit8 v8, v4, 0x1

    invoke-virtual {v0, v8, v5}, Lv0/r;->R(IZ)Z

    move-result v5

    if-eqz v5, :cond_d

    sget-object v5, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    invoke-virtual {v0, v5}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v5

    move-object v14, v5

    check-cast v14, Landroid/content/Context;

    sget-object v5, LH0/n;->a:LH0/n;

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-static {v5, v12}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v5

    int-to-float v8, v6

    const/4 v9, 0x0

    invoke-static {v9, v8, v1, v5}, Landroidx/compose/foundation/layout/b;->j(FFILH0/q;)LH0/q;

    move-result-object v5

    sget-object v8, LY/i;->e:LY/e;

    sget-object v9, LH0/c;->S:LH0/g;

    const/16 v10, 0x36

    invoke-static {v8, v9, v0, v10}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v8

    iget-wide v9, v0, Lv0/r;->T:J

    invoke-static {v9, v10}, Ljava/lang/Long;->hashCode(J)I

    move-result v9

    invoke-virtual/range {p3 .. p3}, Lv0/r;->l()Lv0/l0;

    move-result-object v10

    invoke-static {v5, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v5

    sget-object v11, Lg1/k;->f:Lg1/j;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v11, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p3 .. p3}, Lv0/r;->d0()V

    iget-boolean v6, v0, Lv0/r;->S:Z

    if-eqz v6, :cond_7

    invoke-virtual {v0, v11}, Lv0/r;->k(LK4/a;)V

    goto :goto_5

    :cond_7
    invoke-virtual/range {p3 .. p3}, Lv0/r;->n0()V

    :goto_5
    sget-object v6, Lg1/j;->f:Lg1/h;

    invoke-static {v6, v8, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v6, Lg1/j;->e:Lg1/h;

    invoke-static {v6, v10, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v6, Lg1/j;->g:Lg1/h;

    iget-boolean v8, v0, Lv0/r;->S:Z

    if-nez v8, :cond_8

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v8, v10}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_9

    :cond_8
    invoke-static {v9, v0, v9, v6}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_9
    sget-object v6, Lg1/j;->d:Lg1/h;

    invoke-static {v6, v5, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-wide v31, LO0/u;->c:J

    const/16 v5, 0xd

    invoke-static {v5}, LO3/D;->b(I)J

    move-result-wide v8

    and-int/lit8 v5, v4, 0xe

    or-int/lit16 v5, v5, 0xd80

    move/from16 v26, v5

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/4 v5, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v6, 0x0

    move v1, v12

    move-object v12, v6

    const-wide/16 v16, 0x0

    move v6, v13

    move-object v1, v14

    move-wide/from16 v13, v16

    const/16 v16, 0x0

    move-object/from16 v15, v16

    const-wide/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v27, 0x0

    const v28, 0x1fff2

    move/from16 v63, v4

    move-object/from16 v4, p0

    move-wide/from16 v6, v31

    move-object/from16 v25, p3

    invoke-static/range {v4 .. v28}, Ls0/e0;->b(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move/from16 v4, v63

    and-int/lit16 v5, v4, 0x380

    const/16 v6, 0x100

    if-ne v5, v6, :cond_a

    const/16 v29, 0x1

    :cond_a
    invoke-virtual {v0, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    or-int v5, v29, v5

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v5, :cond_b

    sget-object v5, Lv0/n;->a:Lv0/U;

    if-ne v6, v5, :cond_c

    :cond_b
    new-instance v6, LL2/n;

    const/4 v5, 0x2

    invoke-direct {v6, v3, v5, v1}, LL2/n;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v0, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_c
    move-object v5, v6

    check-cast v5, LK4/c;

    sget-wide v51, LO0/u;->f:J

    sget v1, Lu0/i;->a:F

    const/16 v1, 0xb

    invoke-static {v1, v0}, Ls0/k;->b(ILv0/r;)J

    move-result-wide v37

    const/16 v1, 0x18

    invoke-static {v1, v0}, Ls0/k;->b(ILv0/r;)J

    move-result-wide v39

    const/16 v6, 0x27

    invoke-static {v6, v0}, Ls0/k;->b(ILv0/r;)J

    move-result-wide v41

    invoke-static {v1, v0}, Ls0/k;->b(ILv0/r;)J

    move-result-wide v43

    invoke-static {v6, v0}, Ls0/k;->b(ILv0/r;)J

    move-result-wide v45

    const/16 v1, 0x23

    invoke-static {v1, v0}, Ls0/k;->b(ILv0/r;)J

    move-result-wide v7

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v7, v8, v1}, LO0/u;->b(JF)J

    move-result-wide v7

    sget-object v1, Ls0/k;->a:Lv0/U0;

    invoke-virtual {v0, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ls0/i;

    iget-wide v9, v9, Ls0/i;->p:J

    invoke-static {v7, v8, v9, v10}, LO0/q;->m(JJ)J

    move-result-wide v47

    const/16 v7, 0x12

    invoke-static {v7, v0}, Ls0/k;->b(ILv0/r;)J

    move-result-wide v8

    const v10, 0x3df5c28f    # 0.12f

    invoke-static {v8, v9, v10}, LO0/u;->b(JF)J

    move-result-wide v8

    invoke-virtual {v0, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ls0/i;

    iget-wide v11, v11, Ls0/i;->p:J

    invoke-static {v8, v9, v11, v12}, LO0/q;->m(JJ)J

    move-result-wide v49

    invoke-static {v7, v0}, Ls0/k;->b(ILv0/r;)J

    move-result-wide v8

    const v11, 0x3ec28f5c    # 0.38f

    invoke-static {v8, v9, v11}, LO0/u;->b(JF)J

    move-result-wide v8

    invoke-virtual {v0, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ls0/i;

    iget-wide v12, v12, Ls0/i;->p:J

    invoke-static {v8, v9, v12, v13}, LO0/q;->m(JJ)J

    move-result-wide v53

    invoke-static {v7, v0}, Ls0/k;->b(ILv0/r;)J

    move-result-wide v8

    invoke-static {v8, v9, v11}, LO0/u;->b(JF)J

    move-result-wide v8

    invoke-virtual {v0, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ls0/i;

    iget-wide v12, v12, Ls0/i;->p:J

    invoke-static {v8, v9, v12, v13}, LO0/q;->m(JJ)J

    move-result-wide v55

    invoke-static {v6, v0}, Ls0/k;->b(ILv0/r;)J

    move-result-wide v8

    invoke-static {v8, v9, v10}, LO0/u;->b(JF)J

    move-result-wide v8

    invoke-virtual {v0, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ls0/i;

    iget-wide v12, v12, Ls0/i;->p:J

    invoke-static {v8, v9, v12, v13}, LO0/q;->m(JJ)J

    move-result-wide v57

    invoke-static {v7, v0}, Ls0/k;->b(ILv0/r;)J

    move-result-wide v7

    invoke-static {v7, v8, v10}, LO0/u;->b(JF)J

    move-result-wide v7

    invoke-virtual {v0, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ls0/i;

    iget-wide v9, v9, Ls0/i;->p:J

    invoke-static {v7, v8, v9, v10}, LO0/q;->m(JJ)J

    move-result-wide v59

    invoke-static {v6, v0}, Ls0/k;->b(ILv0/r;)J

    move-result-wide v6

    invoke-static {v6, v7, v11}, LO0/u;->b(JF)J

    move-result-wide v6

    invoke-virtual {v0, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ls0/i;

    iget-wide v8, v1, Ls0/i;->p:J

    invoke-static {v6, v7, v8, v9}, LO0/q;->m(JJ)J

    move-result-wide v61

    new-instance v9, Ls0/b0;

    move-object/from16 v30, v9

    sget-wide v33, LN2/u;->a:J

    move-wide/from16 v35, v51

    invoke-direct/range {v30 .. v62}, Ls0/b0;-><init>(JJJJJJJJJJJJJJJJ)V

    shr-int/lit8 v1, v4, 0x3

    and-int/lit8 v12, v1, 0xe

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move/from16 v4, p1

    move-object/from16 v11, p3

    invoke-static/range {v4 .. v12}, Landroidx/compose/material3/a;->a(ZLK4/c;LH0/q;LK4/e;ZLs0/b0;LW/i;Lv0/r;I)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lv0/r;->p(Z)V

    goto :goto_6

    :cond_d
    invoke-virtual/range {p3 .. p3}, Lv0/r;->U()V

    :goto_6
    invoke-virtual/range {p3 .. p3}, Lv0/r;->t()Lv0/p0;

    move-result-object v6

    if-eqz v6, :cond_e

    new-instance v7, LN2/s;

    const/4 v5, 0x0

    move-object v0, v7

    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p4

    invoke-direct/range {v0 .. v5}, LN2/s;-><init>(Ljava/lang/String;ZLx4/c;II)V

    iput-object v7, v6, Lv0/p0;->d:LK4/e;

    :cond_e
    return-void
.end method
