.class public final synthetic LV2/X;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:LV2/h0;

.field public final synthetic J:LT/H0;

.field public final synthetic K:LK4/a;

.field public final synthetic L:LK4/a;

.field public final synthetic M:LK4/a;

.field public final synthetic N:LK4/a;

.field public final synthetic O:LK4/a;

.field public final synthetic P:LK4/a;

.field public final synthetic Q:LK4/a;

.field public final synthetic R:LK4/a;

.field public final synthetic S:LK4/a;


# direct methods
.method public synthetic constructor <init>(LV2/h0;LT/H0;LK4/a;LK4/a;LK4/a;LK4/a;LK4/a;LK4/a;LK4/a;LK4/a;LK4/a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LV2/X;->I:LV2/h0;

    iput-object p2, p0, LV2/X;->J:LT/H0;

    iput-object p3, p0, LV2/X;->K:LK4/a;

    iput-object p4, p0, LV2/X;->L:LK4/a;

    iput-object p5, p0, LV2/X;->M:LK4/a;

    iput-object p6, p0, LV2/X;->N:LK4/a;

    iput-object p7, p0, LV2/X;->O:LK4/a;

    iput-object p8, p0, LV2/X;->P:LK4/a;

    iput-object p9, p0, LV2/X;->Q:LK4/a;

    iput-object p10, p0, LV2/X;->R:LK4/a;

    iput-object p11, p0, LV2/X;->S:LK4/a;

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 50

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    check-cast v1, LL2/f;

    move-object/from16 v14, p2

    check-cast v14, Lv0/r;

    move-object/from16 v2, p3

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const-string v3, "$this$FigmaFrame"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v3, v2, 0x6

    const/4 v4, 0x2

    if-nez v3, :cond_1

    invoke-virtual {v14, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x4

    goto :goto_0

    :cond_0
    move v3, v4

    :goto_0
    or-int/2addr v2, v3

    :cond_1
    and-int/lit8 v3, v2, 0x13

    const/4 v5, 0x1

    const/16 v6, 0x12

    if-eq v3, v6, :cond_2

    move v3, v5

    goto :goto_1

    :cond_2
    const/4 v3, 0x0

    :goto_1
    and-int/2addr v2, v5

    invoke-virtual {v14, v2, v3}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_14

    sget-object v2, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    invoke-virtual {v14, v2}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Landroid/content/Context;

    invoke-virtual {v14}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    sget-object v7, Lv0/n;->a:Lv0/U;

    if-ne v2, v7, :cond_3

    new-instance v2, LJ2/g;

    invoke-direct {v2, v3}, LJ2/g;-><init>(Landroid/content/Context;)V

    invoke-virtual {v14, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3
    move-object/from16 v27, v2

    check-cast v27, LJ2/g;

    invoke-virtual {v14}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v7, :cond_4

    invoke-static {v14}, Lv0/b;->k(Lv0/r;)LU4/w;

    move-result-object v2

    invoke-virtual {v14, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_4
    move-object/from16 v28, v2

    check-cast v28, LU4/w;

    iget-object v2, v0, LV2/X;->I:LV2/h0;

    iget-object v8, v2, LV2/h0;->e:Lv0/g0;

    invoke-virtual {v8}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v8

    move-object/from16 v29, v8

    check-cast v29, Ljava/lang/String;

    iget-object v8, v2, LV2/h0;->f:Lv0/g0;

    invoke-virtual {v8}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v8

    move-object v13, v8

    check-cast v13, Ljava/lang/String;

    const/16 v8, 0x76

    int-to-float v8, v8

    iget v1, v1, LL2/f;->b:F

    add-float/2addr v8, v1

    sget-object v1, LH0/n;->a:LH0/n;

    sget-object v9, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    iget-object v10, v0, LV2/X;->J:LT/H0;

    invoke-static {v9, v10}, LO3/M3;->b(LH0/q;LT/H0;)LH0/q;

    move-result-object v10

    const/16 v11, 0x10

    int-to-float v11, v11

    const/4 v12, 0x0

    invoke-static {v11, v12, v4, v10}, Landroidx/compose/foundation/layout/b;->j(FFILH0/q;)LH0/q;

    move-result-object v10

    sget-object v11, LH0/c;->V:LH0/f;

    sget-object v12, LY/i;->c:LY/d;

    const/16 v6, 0x30

    invoke-static {v12, v11, v14, v6}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v6

    iget-wide v11, v14, Lv0/r;->T:J

    invoke-static {v11, v12}, Ljava/lang/Long;->hashCode(J)I

    move-result v11

    invoke-virtual {v14}, Lv0/r;->l()Lv0/l0;

    move-result-object v12

    invoke-static {v10, v14}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v10

    sget-object v16, Lg1/k;->f:Lg1/j;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object/from16 p2, v13

    sget-object v13, Lg1/j;->b:Lg1/i;

    invoke-virtual {v14}, Lv0/r;->d0()V

    iget-boolean v5, v14, Lv0/r;->S:Z

    if-eqz v5, :cond_5

    invoke-virtual {v14, v13}, Lv0/r;->k(LK4/a;)V

    goto :goto_2

    :cond_5
    invoke-virtual {v14}, Lv0/r;->n0()V

    :goto_2
    sget-object v5, Lg1/j;->f:Lg1/h;

    invoke-static {v5, v6, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v6, Lg1/j;->e:Lg1/h;

    invoke-static {v6, v12, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v12, Lg1/j;->g:Lg1/h;

    iget-boolean v4, v14, Lv0/r;->S:Z

    if-nez v4, :cond_6

    invoke-virtual {v14}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-static {v4, v15}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7

    :cond_6
    invoke-static {v11, v14, v11, v12}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_7
    sget-object v4, Lg1/j;->d:Lg1/h;

    invoke-static {v4, v10, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v1, v8}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v8

    const/4 v10, 0x0

    invoke-static {v8, v14, v10}, LY/l;->a(LH0/q;Lv0/r;I)V

    const/16 v8, 0x64

    int-to-float v8, v8

    invoke-static {v1, v8}, Landroidx/compose/foundation/layout/c;->l(LH0/q;F)LH0/q;

    move-result-object v8

    const/16 v10, 0x18

    int-to-float v10, v10

    invoke-static {v10}, Le0/g;->b(F)Le0/f;

    move-result-object v11

    invoke-static {v8, v11}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v8

    move-object/from16 v30, v1

    move-object/from16 v22, v2

    sget-wide v1, LO2/a;->b:J

    sget-object v11, LO0/q;->a:LO0/L;

    invoke-static {v8, v1, v2, v11}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v1

    const/4 v2, 0x2

    int-to-float v2, v2

    move-object v15, v9

    sget-wide v8, LO2/a;->g:J

    invoke-static {v10}, Le0/g;->b(F)Le0/f;

    move-result-object v10

    invoke-static {v1, v2, v8, v9, v10}, LO3/H3;->a(LH0/q;FJLO0/P;)LH0/q;

    move-result-object v1

    sget-object v2, LL2/g;->J:LL2/g;

    iget-object v8, v0, LV2/X;->K:LK4/a;

    invoke-virtual {v14, v8}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v9

    invoke-virtual {v14}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    if-nez v9, :cond_8

    if-ne v10, v7, :cond_9

    :cond_8
    new-instance v10, LM2/f;

    const/16 v7, 0xb

    invoke-direct {v10, v8, v7}, LM2/f;-><init>(LK4/a;I)V

    invoke-virtual {v14, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_9
    check-cast v10, LK4/a;

    const/4 v7, 0x1

    const/4 v8, 0x0

    invoke-static {v1, v8, v2, v10, v7}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v1

    sget-object v2, LH0/c;->I:LH0/h;

    invoke-static {v2, v8}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v7

    iget-wide v8, v14, Lv0/r;->T:J

    invoke-static {v8, v9}, Ljava/lang/Long;->hashCode(J)I

    move-result v8

    invoke-virtual {v14}, Lv0/r;->l()Lv0/l0;

    move-result-object v9

    invoke-static {v1, v14}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    invoke-virtual {v14}, Lv0/r;->d0()V

    iget-boolean v10, v14, Lv0/r;->S:Z

    if-eqz v10, :cond_a

    invoke-virtual {v14, v13}, Lv0/r;->k(LK4/a;)V

    goto :goto_3

    :cond_a
    invoke-virtual {v14}, Lv0/r;->n0()V

    :goto_3
    invoke-static {v5, v7, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v6, v9, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v7, v14, Lv0/r;->S:Z

    if-nez v7, :cond_b

    invoke-virtual {v14}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v7, v9}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_c

    :cond_b
    invoke-static {v8, v14, v8, v12}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_c
    invoke-static {v4, v1, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, Landroidx/compose/foundation/layout/a;->a:Landroidx/compose/foundation/layout/a;

    move-object/from16 v10, v22

    iget-object v7, v10, LV2/h0;->g:Lv0/g0;

    invoke-virtual {v7}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, LO0/g;

    if-eqz v7, :cond_d

    const v8, -0x3a4d4490

    invoke-virtual {v14, v8}, Lv0/r;->Z(I)V

    const/16 v8, 0x61b0

    const/4 v9, 0x0

    move-object v11, v15

    invoke-static {v7, v9, v11, v14, v8}, LO3/L3;->b(LO0/g;Ljava/lang/String;LH0/q;Lv0/r;I)V

    const/4 v7, 0x0

    invoke-virtual {v14, v7}, Lv0/r;->p(Z)V

    move-object/from16 v15, v30

    :goto_4
    const/4 v11, 0x1

    goto :goto_5

    :cond_d
    const v7, -0x3a49fa99

    invoke-virtual {v14, v7}, Lv0/r;->Z(I)V

    sget-object v7, LH0/c;->M:LH0/h;

    move-object/from16 v15, v30

    invoke-virtual {v1, v15, v7}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v7

    const/16 v8, 0x28

    int-to-float v8, v8

    invoke-static {v7, v8}, Landroidx/compose/foundation/layout/c;->l(LH0/q;F)LH0/q;

    move-result-object v7

    sget-object v8, Le0/g;->a:Le0/f;

    invoke-static {v7, v8}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v7

    const-wide v8, 0xff8d8d8eL

    invoke-static {v8, v9}, LO0/q;->d(J)J

    move-result-wide v8

    invoke-static {v7, v8, v9, v11}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v7

    const/4 v8, 0x0

    invoke-static {v7, v14, v8}, LY/l;->a(LH0/q;Lv0/r;I)V

    invoke-virtual {v14, v8}, Lv0/r;->p(Z)V

    goto :goto_4

    :goto_5
    invoke-virtual {v14, v11}, Lv0/r;->p(Z)V

    const-wide v7, 0x402f666666666666L    # 15.7

    double-to-float v7, v7

    invoke-static {v15, v7}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v7

    const/4 v9, 0x6

    invoke-static {v7, v14, v9}, LY/l;->a(LH0/q;Lv0/r;I)V

    const/16 v7, 0x12

    int-to-float v8, v7

    invoke-static {v15, v8}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v7

    const/16 v9, 0x118

    int-to-float v9, v9

    invoke-static {v7, v9}, Landroidx/compose/foundation/layout/c;->o(LH0/q;F)LH0/q;

    move-result-object v7

    move-object/from16 v22, v3

    const/4 v11, 0x0

    invoke-static {v2, v11}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v3

    move-object/from16 v16, v12

    iget-wide v11, v14, Lv0/r;->T:J

    invoke-static {v11, v12}, Ljava/lang/Long;->hashCode(J)I

    move-result v11

    invoke-virtual {v14}, Lv0/r;->l()Lv0/l0;

    move-result-object v12

    invoke-static {v7, v14}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v7

    invoke-virtual {v14}, Lv0/r;->d0()V

    move-object/from16 v23, v2

    iget-boolean v2, v14, Lv0/r;->S:Z

    if-eqz v2, :cond_e

    invoke-virtual {v14, v13}, Lv0/r;->k(LK4/a;)V

    goto :goto_6

    :cond_e
    invoke-virtual {v14}, Lv0/r;->n0()V

    :goto_6
    invoke-static {v5, v3, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v6, v12, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v2, v14, Lv0/r;->S:Z

    if-nez v2, :cond_f

    invoke-virtual {v14}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_10

    :cond_f
    move-object/from16 v2, v16

    goto :goto_7

    :cond_10
    move-object/from16 v2, v16

    goto :goto_8

    :goto_7
    invoke-static {v11, v14, v11, v2}, LA/f;->t(ILv0/r;ILg1/h;)V

    :goto_8
    invoke-static {v4, v7, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v30, LO2/b;->j:Lr1/N;

    sget-wide v31, LO2/a;->i:J

    sget-object v3, LH0/c;->J:LH0/h;

    invoke-virtual {v1, v15, v3}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v7

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v7, v11}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v33

    new-instance v12, LC1/k;

    const/4 v7, 0x3

    invoke-direct {v12, v7}, LC1/k;-><init>(I)V

    const/16 v21, 0x0

    const/16 v24, 0x180

    const-wide/16 v18, 0x0

    move-object/from16 v34, v6

    move-wide/from16 v6, v18

    const/16 v16, 0x0

    move/from16 v35, v8

    move-object/from16 v8, v16

    move/from16 v36, v9

    move-object/from16 v9, v16

    move-object/from16 v37, v10

    move-object/from16 v10, v16

    move-object/from16 v39, v2

    move-object/from16 v40, v12

    const/4 v2, 0x0

    const/16 v38, 0x1

    move-wide/from16 v11, v18

    move-object/from16 v41, p2

    move-object/from16 v42, v13

    move-object/from16 v13, v16

    const-wide/16 v16, 0x0

    move-object/from16 v43, v15

    move-wide/from16 v15, v16

    const/16 v17, 0x2

    const/16 v18, 0x0

    const/16 v19, 0x1

    const/16 v20, 0x0

    const v25, 0x180c30

    const v26, 0xd5f8

    move-object/from16 v44, v23

    move-object/from16 v2, v29

    move-object/from16 v46, v3

    move-object/from16 v45, v22

    move-object/from16 v3, v33

    move-object/from16 v48, v4

    move-object/from16 v47, v5

    move-wide/from16 v4, v31

    move-object/from16 p1, v14

    move-object/from16 v14, v40

    move-object/from16 v22, v30

    move-object/from16 v23, p1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v14, p1

    const/4 v3, 0x1

    invoke-virtual {v14, v3}, Lv0/r;->p(Z)V

    const-wide v4, 0x402a666666666666L    # 13.2

    double-to-float v2, v4

    move-object/from16 v15, v43

    invoke-static {v15, v2}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v2

    const/4 v13, 0x6

    invoke-static {v2, v14, v13}, LY/l;->a(LH0/q;Lv0/r;I)V

    move/from16 v2, v35

    invoke-static {v15, v2}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v2

    move/from16 v4, v36

    invoke-static {v2, v4}, Landroidx/compose/foundation/layout/c;->o(LH0/q;F)LH0/q;

    move-result-object v2

    move-object/from16 v5, v44

    const/4 v4, 0x0

    invoke-static {v5, v4}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v4

    iget-wide v5, v14, Lv0/r;->T:J

    invoke-static {v5, v6}, Ljava/lang/Long;->hashCode(J)I

    move-result v5

    invoke-virtual {v14}, Lv0/r;->l()Lv0/l0;

    move-result-object v6

    invoke-static {v2, v14}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    invoke-virtual {v14}, Lv0/r;->d0()V

    iget-boolean v7, v14, Lv0/r;->S:Z

    if-eqz v7, :cond_11

    move-object/from16 v7, v42

    invoke-virtual {v14, v7}, Lv0/r;->k(LK4/a;)V

    :goto_9
    move-object/from16 v7, v47

    goto :goto_a

    :cond_11
    invoke-virtual {v14}, Lv0/r;->n0()V

    goto :goto_9

    :goto_a
    invoke-static {v7, v4, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v4, v34

    invoke-static {v4, v6, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v4, v14, Lv0/r;->S:Z

    if-nez v4, :cond_12

    invoke-virtual {v14}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v4, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_13

    :cond_12
    move-object/from16 v4, v39

    goto :goto_c

    :cond_13
    :goto_b
    move-object/from16 v4, v48

    goto :goto_d

    :goto_c
    invoke-static {v5, v14, v5, v4}, LA/f;->t(ILv0/r;ILg1/h;)V

    goto :goto_b

    :goto_d
    invoke-static {v4, v2, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "@"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v11, v41

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v4, v46

    invoke-virtual {v1, v15, v4}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v1

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v1, v4}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v1

    new-instance v12, LC1/k;

    const/4 v4, 0x3

    invoke-direct {v12, v4}, LC1/k;-><init>(I)V

    sget-wide v4, LV2/g0;->a:J

    const/16 v21, 0x0

    const/16 v24, 0x180

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v16, 0x0

    move-object/from16 v31, v11

    move-object/from16 v22, v12

    move-wide/from16 v11, v16

    const/16 v16, 0x0

    move-object/from16 v13, v16

    const-wide/16 v16, 0x0

    move-object/from16 v49, v15

    move-wide/from16 v15, v16

    const/16 v17, 0x2

    const/16 v18, 0x0

    const/16 v19, 0x1

    const/16 v20, 0x0

    const v25, 0x180c30

    const v26, 0xd5f8

    move-object v3, v1

    move-object v1, v14

    move-object/from16 v14, v22

    move-object/from16 v22, v30

    move-object/from16 v23, v1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lv0/r;->p(Z)V

    const-wide v3, 0x404359999999999aL    # 38.7

    double-to-float v3, v3

    move-object/from16 v4, v49

    invoke-static {v4, v3}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v3

    const/4 v5, 0x6

    invoke-static {v3, v1, v5}, LY/l;->a(LH0/q;Lv0/r;I)V

    new-instance v3, LV2/Z;

    iget-object v6, v0, LV2/X;->L:LK4/a;

    iget-object v7, v0, LV2/X;->M:LK4/a;

    iget-object v8, v0, LV2/X;->N:LK4/a;

    iget-object v9, v0, LV2/X;->O:LK4/a;

    move-object/from16 v16, v3

    move-object/from16 v17, v45

    move-object/from16 v18, v6

    move-object/from16 v19, v7

    move-object/from16 v20, v37

    move-object/from16 v21, v29

    move-object/from16 v22, v37

    move-object/from16 v23, v31

    move-object/from16 v24, v8

    move-object/from16 v25, v27

    move-object/from16 v26, v9

    move-object/from16 v27, v28

    invoke-direct/range {v16 .. v27}, LV2/Z;-><init>(Landroid/content/Context;LK4/a;LK4/a;LV2/h0;Ljava/lang/String;LV2/h0;Ljava/lang/String;LK4/a;LJ2/g;LK4/a;LU4/w;)V

    const v6, -0x4ca51ce2

    invoke-static {v6, v3, v1}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v3

    invoke-static {v3, v1, v5}, LV2/g0;->a(LD0/g;Lv0/r;I)V

    const-wide v6, 0x403399999999999aL    # 19.6

    double-to-float v3, v6

    invoke-static {v4, v3}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v3

    invoke-static {v3, v1, v5}, LY/l;->a(LH0/q;Lv0/r;I)V

    new-instance v3, LV2/a0;

    iget-object v6, v0, LV2/X;->R:LK4/a;

    iget-object v7, v0, LV2/X;->S:LK4/a;

    iget-object v8, v0, LV2/X;->P:LK4/a;

    iget-object v10, v0, LV2/X;->Q:LK4/a;

    move-object/from16 v16, v3

    move-object/from16 v17, v37

    move-object/from16 v18, v8

    move-object/from16 v19, v9

    move-object/from16 v20, v10

    move-object/from16 v21, v6

    move-object/from16 v22, v7

    invoke-direct/range {v16 .. v22}, LV2/a0;-><init>(LV2/h0;LK4/a;LK4/a;LK4/a;LK4/a;LK4/a;)V

    const v6, -0x40d3d639

    invoke-static {v6, v3, v1}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v3

    invoke-static {v3, v1, v5}, LV2/g0;->a(LD0/g;Lv0/r;I)V

    const/16 v3, 0x82

    int-to-float v3, v3

    invoke-static {v4, v3}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v3

    invoke-static {v3, v1, v5}, LY/l;->a(LH0/q;Lv0/r;I)V

    invoke-virtual {v1, v2}, Lv0/r;->p(Z)V

    goto :goto_e

    :cond_14
    move-object v1, v14

    invoke-virtual {v1}, Lv0/r;->U()V

    :goto_e
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method
