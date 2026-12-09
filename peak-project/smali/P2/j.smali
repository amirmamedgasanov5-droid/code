.class public final synthetic LP2/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:Ljava/lang/Object;

.field public final synthetic L:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    iput p4, p0, LP2/j;->I:I

    iput-object p1, p0, LP2/j;->J:Ljava/lang/Object;

    iput-object p2, p0, LP2/j;->K:Ljava/lang/Object;

    iput-object p3, p0, LP2/j;->L:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 38

    move-object/from16 v0, p0

    const/16 v1, 0x8

    const/16 v2, 0x10

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x2

    const/4 v5, 0x4

    const/16 v6, 0x12

    const/4 v7, 0x6

    const/4 v8, 0x0

    const/4 v9, 0x1

    iget v10, v0, LP2/j;->I:I

    packed-switch v10, :pswitch_data_0

    move-object/from16 v4, p1

    check-cast v4, La0/c;

    move-object/from16 v5, p2

    check-cast v5, Lv0/r;

    move-object/from16 v7, p3

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    const-string v10, "$this$item"

    invoke-static {v4, v10}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v4, v7, 0x11

    if-eq v4, v2, :cond_0

    move v2, v9

    goto :goto_0

    :cond_0
    move v2, v8

    :goto_0
    and-int/lit8 v4, v7, 0x1

    invoke-virtual {v5, v4, v2}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_3

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "+ add \""

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v0, LP2/j;->J:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    const-string v7, "\""

    invoke-static {v2, v4, v7}, LA/f;->o(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    sget-object v30, LO2/b;->f:Lr1/N;

    sget-wide v12, LO2/a;->g:J

    sget-object v2, LH0/n;->a:LH0/n;

    invoke-static {v2, v3}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v2

    sget-object v3, LL2/g;->J:LL2/g;

    iget-object v7, v0, LP2/j;->K:Ljava/lang/Object;

    check-cast v7, LL2/j;

    invoke-virtual {v5, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v11

    iget-object v14, v0, LP2/j;->L:Ljava/lang/Object;

    check-cast v14, LK4/c;

    invoke-virtual {v5, v14}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v15

    or-int/2addr v11, v15

    invoke-virtual {v5, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v15

    or-int/2addr v11, v15

    invoke-virtual {v5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v15

    if-nez v11, :cond_1

    sget-object v11, Lv0/n;->a:Lv0/U;

    if-ne v15, v11, :cond_2

    :cond_1
    new-instance v15, LL2/o;

    invoke-direct {v15, v7, v14, v4, v1}, LL2/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v5, v15}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2
    check-cast v15, LK4/a;

    invoke-static {v2, v8, v3, v15, v9}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v1

    const/16 v2, 0x14

    int-to-float v2, v2

    int-to-float v3, v6

    invoke-static {v1, v2, v3}, Landroidx/compose/foundation/layout/b;->i(LH0/q;FF)LH0/q;

    move-result-object v11

    const/16 v29, 0x0

    const/16 v32, 0x0

    const-wide/16 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const-wide/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const-wide/16 v23, 0x0

    const/16 v25, 0x2

    const/16 v26, 0x0

    const/16 v27, 0x1

    const/16 v28, 0x0

    const/16 v33, 0xc30

    const v34, 0xd7f8

    move-object/from16 v31, v5

    invoke-static/range {v10 .. v34}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    goto :goto_1

    :cond_3
    invoke-virtual {v5}, Lv0/r;->U()V

    :goto_1
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_0
    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    move-object/from16 v2, p2

    check-cast v2, Lv0/r;

    move-object/from16 v3, p3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    and-int/2addr v7, v3

    if-nez v7, :cond_5

    invoke-virtual {v2, v1}, Lv0/r;->d(I)Z

    move-result v7

    if-eqz v7, :cond_4

    move v4, v5

    :cond_4
    or-int/2addr v3, v4

    :cond_5
    and-int/lit8 v4, v3, 0x13

    if-eq v4, v6, :cond_6

    move v4, v9

    goto :goto_2

    :cond_6
    move v4, v8

    :goto_2
    and-int/lit8 v6, v3, 0x1

    invoke-virtual {v2, v6, v4}, Lv0/r;->R(IZ)Z

    move-result v4

    if-eqz v4, :cond_b

    iget-object v4, v0, LP2/j;->J:Ljava/lang/Object;

    check-cast v4, LX2/s;

    invoke-virtual {v2, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v6

    and-int/lit8 v3, v3, 0xe

    if-ne v3, v5, :cond_7

    move v3, v9

    goto :goto_3

    :cond_7
    move v3, v8

    :goto_3
    or-int/2addr v3, v6

    invoke-virtual {v2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v3, :cond_8

    sget-object v3, Lv0/n;->a:Lv0/U;

    if-ne v5, v3, :cond_9

    :cond_8
    sget-object v3, LX2/t;->a:Ljava/util/Map;

    iget-object v3, v4, LX2/s;->a:Ljava/util/List;

    invoke-static {v3}, LP3/v5;->c(Ljava/util/List;)I

    move-result v4

    invoke-static {v1, v8, v4}, LO3/y3;->e(III)I

    move-result v1

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v3, v0, LP2/j;->L:Ljava/lang/Object;

    check-cast v3, Landroid/content/Context;

    invoke-static {v9, v3, v1}, LX2/t;->b(ILandroid/content/Context;Ljava/lang/String;)LO0/g;

    move-result-object v5

    invoke-virtual {v2, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_9
    check-cast v5, LO0/g;

    if-eqz v5, :cond_a

    const v1, 0x4ef6ae6a

    invoke-virtual {v2, v1}, Lv0/r;->Z(I)V

    sget-object v1, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    const/16 v3, 0x6180

    iget-object v4, v0, LP2/j;->K:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    invoke-static {v5, v4, v1, v2, v3}, LO3/L3;->b(LO0/g;Ljava/lang/String;LH0/q;Lv0/r;I)V

    :goto_4
    invoke-virtual {v2, v8}, Lv0/r;->p(Z)V

    goto :goto_5

    :cond_a
    const v1, 0x4ea9f2d4

    invoke-virtual {v2, v1}, Lv0/r;->Z(I)V

    goto :goto_4

    :cond_b
    invoke-virtual {v2}, Lv0/r;->U()V

    :goto_5
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_1
    move-object/from16 v1, p1

    check-cast v1, LQ/x;

    move-object/from16 v2, p2

    check-cast v2, Lv0/r;

    move-object/from16 v6, p3

    check-cast v6, Ljava/lang/Integer;

    const-string v6, "$this$AnimatedVisibility"

    invoke-static {v1, v6}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v1, LH0/c;->T:LH0/g;

    sget-object v6, LH0/n;->a:LH0/n;

    sget-object v10, LY/i;->a:LY/b;

    const/16 v11, 0x30

    invoke-static {v10, v1, v2, v11}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v1

    iget-wide v10, v2, Lv0/r;->T:J

    invoke-static {v10, v11}, Ljava/lang/Long;->hashCode(J)I

    move-result v10

    invoke-virtual {v2}, Lv0/r;->l()Lv0/l0;

    move-result-object v11

    invoke-static {v6, v2}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v6

    sget-object v12, Lg1/k;->f:Lg1/j;

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v12, Lg1/j;->b:Lg1/i;

    invoke-virtual {v2}, Lv0/r;->d0()V

    iget-boolean v13, v2, Lv0/r;->S:Z

    if-eqz v13, :cond_c

    invoke-virtual {v2, v12}, Lv0/r;->k(LK4/a;)V

    goto :goto_6

    :cond_c
    invoke-virtual {v2}, Lv0/r;->n0()V

    :goto_6
    sget-object v12, Lg1/j;->f:Lg1/h;

    invoke-static {v12, v1, v2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, Lg1/j;->e:Lg1/h;

    invoke-static {v1, v11, v2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, Lg1/j;->g:Lg1/h;

    iget-boolean v11, v2, Lv0/r;->S:Z

    if-nez v11, :cond_d

    invoke-virtual {v2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v11, v12}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_e

    :cond_d
    invoke-static {v10, v2, v10, v1}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_e
    sget-object v1, Lg1/j;->d:Lg1/h;

    invoke-static {v1, v6, v2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-object v1, v0, LP2/j;->J:Ljava/lang/Object;

    check-cast v1, Lv0/Y;

    invoke-interface {v1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    move-object v10, v1

    check-cast v10, LW2/f;

    iget-object v1, v0, LP2/j;->K:Ljava/lang/Object;

    check-cast v1, Lv0/d0;

    invoke-virtual {v1}, Lv0/d0;->h()I

    move-result v11

    const/16 v1, 0x5c

    int-to-float v12, v1

    const/4 v13, 0x0

    const/16 v15, 0x180

    move-object v14, v2

    invoke-static/range {v10 .. v15}, LW2/j;->a(LW2/f;IFLH0/q;Lv0/r;I)V

    iget-object v1, v0, LP2/j;->L:Ljava/lang/Object;

    check-cast v1, Lv0/Y;

    invoke-interface {v1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-eqz v6, :cond_f

    move v10, v9

    goto :goto_7

    :cond_f
    move v10, v8

    :goto_7
    const/16 v6, 0x8c

    const/4 v11, 0x0

    invoke-static {v6, v8, v11, v7}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v6

    invoke-static {v6, v4}, LQ/K;->c(LR/D0;I)LQ/P;

    move-result-object v6

    const/high16 v12, 0x43d20000    # 420.0f

    const v13, 0x3f19999a    # 0.6f

    invoke-static {v13, v12, v11, v5}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v5

    const/4 v12, 0x0

    invoke-static {v12, v3}, LO0/q;->h(FF)J

    move-result-wide v12

    const v3, 0x3f333333    # 0.7f

    invoke-static {v3, v12, v13, v5}, LQ/K;->e(FJLR/z;)LQ/P;

    move-result-object v3

    invoke-virtual {v6, v3}, LQ/P;->a(LQ/P;)LQ/P;

    move-result-object v12

    const/16 v3, 0xa0

    invoke-static {v3, v8, v11, v7}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v3

    invoke-static {v3, v4}, LQ/K;->d(LR/D0;I)LQ/Q;

    move-result-object v13

    new-instance v3, LW2/m;

    invoke-direct {v3, v1, v8}, LW2/m;-><init>(Lv0/Y;I)V

    const v1, -0x2c7722a

    invoke-static {v1, v3, v2}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v15

    const/4 v14, 0x0

    const v17, 0x186006

    move-object/from16 v16, v2

    invoke-static/range {v10 .. v17}, Landroidx/compose/animation/b;->b(ZLH0/q;LQ/P;LQ/Q;Ljava/lang/String;LD0/g;Lv0/r;I)V

    invoke-virtual {v2, v9}, Lv0/r;->p(Z)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_2
    move-object/from16 v10, p1

    check-cast v10, LY/o;

    move-object/from16 v13, p2

    check-cast v13, Lv0/r;

    move-object/from16 v11, p3

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    const-string v12, "$this$Tile"

    invoke-static {v10, v12}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/2addr v7, v11

    if-nez v7, :cond_11

    invoke-virtual {v13, v10}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_10

    move v4, v5

    :cond_10
    or-int/2addr v11, v4

    :cond_11
    and-int/lit8 v4, v11, 0x13

    if-eq v4, v6, :cond_12

    move v4, v9

    goto :goto_8

    :cond_12
    move v4, v8

    :goto_8
    and-int/lit8 v5, v11, 0x1

    invoke-virtual {v13, v5, v4}, Lv0/r;->R(IZ)Z

    move-result v4

    if-eqz v4, :cond_1b

    sget-object v4, LH0/n;->a:LH0/n;

    int-to-float v2, v2

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0xc

    move-object v14, v4

    move v15, v2

    move/from16 v16, v2

    invoke-static/range {v14 .. v19}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v5

    sget-object v6, LY/i;->c:LY/d;

    sget-object v7, LH0/c;->U:LH0/f;

    invoke-static {v6, v7, v13, v8}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v6

    iget-wide v11, v13, Lv0/r;->T:J

    invoke-static {v11, v12}, Ljava/lang/Long;->hashCode(J)I

    move-result v7

    invoke-virtual {v13}, Lv0/r;->l()Lv0/l0;

    move-result-object v11

    invoke-static {v5, v13}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v5

    sget-object v12, Lg1/k;->f:Lg1/j;

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v12, Lg1/j;->b:Lg1/i;

    invoke-virtual {v13}, Lv0/r;->d0()V

    iget-boolean v14, v13, Lv0/r;->S:Z

    if-eqz v14, :cond_13

    invoke-virtual {v13, v12}, Lv0/r;->k(LK4/a;)V

    goto :goto_9

    :cond_13
    invoke-virtual {v13}, Lv0/r;->n0()V

    :goto_9
    sget-object v12, Lg1/j;->f:Lg1/h;

    invoke-static {v12, v6, v13}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v6, Lg1/j;->e:Lg1/h;

    invoke-static {v6, v11, v13}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v6, Lg1/j;->g:Lg1/h;

    iget-boolean v11, v13, Lv0/r;->S:Z

    if-nez v11, :cond_14

    invoke-virtual {v13}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v11, v12}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_15

    :cond_14
    invoke-static {v7, v13, v7, v6}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_15
    sget-object v6, Lg1/j;->d:Lg1/h;

    invoke-static {v6, v5, v13}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v5, LO2/b;->f:Lr1/N;

    sget-wide v6, LO2/a;->i:J

    const/16 v30, 0x0

    const/16 v33, 0x186

    const-string v11, "strength"

    const/4 v12, 0x0

    const-wide/16 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const-wide/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const-wide/16 v24, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x1

    const/16 v29, 0x0

    const v34, 0x180d80

    const v35, 0xcffa

    move-object/from16 p1, v13

    move-wide v13, v6

    move-object/from16 v31, v5

    move-object/from16 v32, p1

    invoke-static/range {v11 .. v35}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    iget-object v6, v0, LP2/j;->J:Ljava/lang/Object;

    check-cast v6, LT2/u;

    iget-object v7, v6, LT2/u;->k:Ljava/lang/Float;

    if-eqz v7, :cond_16

    invoke-virtual {v7}, Ljava/lang/Number;->floatValue()F

    move-result v7

    sget-object v11, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    invoke-static {v7, v9}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v7

    const-string v12, "%.1f pts"

    invoke-static {v11, v12, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    :goto_a
    move-object v11, v7

    goto :goto_b

    :cond_16
    const-string v7, "\u2014"

    goto :goto_a

    :goto_b
    sget-wide v36, LO2/a;->j:J

    const/16 v30, 0x0

    const/16 v33, 0x180

    const/4 v12, 0x0

    const-wide/16 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const-wide/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const-wide/16 v24, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x1

    const/16 v29, 0x0

    const v34, 0x180d80

    const v35, 0xcffa

    move-wide/from16 v13, v36

    move-object/from16 v31, v5

    move-object/from16 v32, p1

    invoke-static/range {v11 .. v35}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v7, p1

    invoke-virtual {v7, v9}, Lv0/r;->p(Z)V

    iget-object v9, v0, LP2/j;->L:Ljava/lang/Object;

    check-cast v9, Lv0/Y;

    invoke-interface {v9}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Boolean;

    invoke-virtual {v11}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v11

    sget-object v13, LH0/c;->K:LH0/h;

    iget-object v6, v6, LT2/u;->l:Ljava/util/ArrayList;

    if-nez v11, :cond_17

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v11

    const/4 v12, 0x3

    if-lt v11, v12, :cond_17

    const v11, -0x4080ff5d

    invoke-virtual {v7, v11}, Lv0/r;->Z(I)V

    sget-object v31, LO2/b;->i:Lr1/N;

    invoke-interface {v10, v4, v13}, LY/o;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v14

    const/16 v11, 0x28

    int-to-float v11, v11

    const/4 v15, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x9

    move/from16 v16, v11

    move/from16 v17, v2

    invoke-static/range {v14 .. v19}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v12

    const/16 v30, 0x0

    const/16 v33, 0x186

    const-string v11, "hold to see values"

    const-wide/16 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const-wide/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const-wide/16 v24, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x1

    const/16 v29, 0x0

    const v34, 0x180d80

    const v35, 0xcff8

    move-object v1, v13

    move-wide/from16 v13, v36

    move-object/from16 v32, v7

    invoke-static/range {v11 .. v35}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    :goto_c
    invoke-virtual {v7, v8}, Lv0/r;->p(Z)V

    goto :goto_d

    :cond_17
    move-object v1, v13

    const v11, -0x4176a014

    invoke-virtual {v7, v11}, Lv0/r;->Z(I)V

    goto :goto_c

    :goto_d
    invoke-interface {v10, v4, v1}, LY/o;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v14

    const/4 v15, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x9

    move/from16 v16, v2

    move/from16 v17, v2

    invoke-static/range {v14 .. v19}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v12

    const/16 v30, 0x0

    const/16 v33, 0x186

    const-string v11, "last 8 weeks"

    const-wide/16 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const-wide/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const-wide/16 v24, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x1

    const/16 v29, 0x0

    const v34, 0x180d80

    const v35, 0xcff8

    move-wide/from16 v13, v36

    move-object/from16 v31, v5

    move-object/from16 v32, v7

    invoke-static/range {v11 .. v35}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    sget-wide v12, LO2/a;->d:J

    invoke-virtual {v7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lv0/n;->a:Lv0/U;

    if-ne v1, v2, :cond_18

    new-instance v1, LR/F0;

    const/16 v5, 0x15

    invoke-direct {v1, v5}, LR/F0;-><init>(I)V

    invoke-virtual {v7, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_18
    move-object v14, v1

    check-cast v14, LK4/c;

    sget-object v1, LH0/c;->O:LH0/h;

    invoke-interface {v10, v4, v1}, LY/o;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v15

    const/16 v1, 0xc

    int-to-float v1, v1

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v16, 0x0

    const/16 v20, 0x7

    move/from16 v19, v1

    invoke-static/range {v15 .. v20}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v1

    invoke-static {v1, v3}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v1

    const/16 v3, 0x46

    int-to-float v3, v3

    invoke-static {v1, v3}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v15

    iget-object v1, v0, LP2/j;->K:Ljava/lang/Object;

    check-cast v1, Landroid/content/SharedPreferences;

    invoke-virtual {v7, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {v7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v3, :cond_19

    if-ne v4, v2, :cond_1a

    :cond_19
    new-instance v4, LG0/c;

    const/16 v2, 0x8

    invoke-direct {v4, v1, v2, v9}, LG0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v7, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1a
    move-object/from16 v16, v4

    check-cast v16, LK4/a;

    const/16 v18, 0x1b0

    const/16 v19, 0x0

    move-object v11, v6

    move-object/from16 v17, v7

    invoke-static/range {v11 .. v19}, LT2/J;->g(Ljava/util/ArrayList;JLK4/c;LH0/q;LK4/a;Lv0/r;II)V

    goto :goto_e

    :cond_1b
    move-object v7, v13

    invoke-virtual {v7}, Lv0/r;->U()V

    :goto_e
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_3
    move-object/from16 v1, p1

    check-cast v1, LY/q;

    move-object/from16 v2, p2

    check-cast v2, Lv0/r;

    move-object/from16 v3, p3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const-string v10, "$this$BoxWithConstraints"

    invoke-static {v1, v10}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v10, v3, 0x6

    if-nez v10, :cond_1d

    invoke-virtual {v2, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1c

    move v4, v5

    :cond_1c
    or-int/2addr v3, v4

    :cond_1d
    and-int/lit8 v4, v3, 0x13

    if-eq v4, v6, :cond_1e

    move v4, v9

    goto :goto_f

    :cond_1e
    move v4, v8

    :goto_f
    and-int/2addr v3, v9

    invoke-virtual {v2, v3, v4}, Lv0/r;->R(IZ)Z

    move-result v3

    if-eqz v3, :cond_24

    sget-object v3, LH0/n;->a:LH0/n;

    sget-object v4, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    iget-object v6, v0, LP2/j;->J:Ljava/lang/Object;

    move-object v13, v6

    check-cast v13, LN2/a;

    invoke-static {v4, v13}, LN2/c;->c(LH0/q;LN2/a;)LH0/q;

    move-result-object v4

    sget-object v6, LH0/c;->I:LH0/h;

    invoke-static {v6, v8}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v6

    iget-wide v10, v2, Lv0/r;->T:J

    invoke-static {v10, v11}, Ljava/lang/Long;->hashCode(J)I

    move-result v8

    invoke-virtual {v2}, Lv0/r;->l()Lv0/l0;

    move-result-object v10

    invoke-static {v4, v2}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v4

    sget-object v11, Lg1/k;->f:Lg1/j;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v11, Lg1/j;->b:Lg1/i;

    invoke-virtual {v2}, Lv0/r;->d0()V

    iget-boolean v12, v2, Lv0/r;->S:Z

    if-eqz v12, :cond_1f

    invoke-virtual {v2, v11}, Lv0/r;->k(LK4/a;)V

    goto :goto_10

    :cond_1f
    invoke-virtual {v2}, Lv0/r;->n0()V

    :goto_10
    sget-object v11, Lg1/j;->f:Lg1/h;

    invoke-static {v11, v6, v2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v6, Lg1/j;->e:Lg1/h;

    invoke-static {v6, v10, v2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v6, Lg1/j;->g:Lg1/h;

    iget-boolean v10, v2, Lv0/r;->S:Z

    if-nez v10, :cond_20

    invoke-virtual {v2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v10, v11}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_21

    :cond_20
    invoke-static {v8, v2, v8, v6}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_21
    sget-object v6, Lg1/j;->d:Lg1/h;

    invoke-static {v6, v4, v2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-object v6, v0, LP2/j;->L:Ljava/lang/Object;

    move-object v14, v6

    check-cast v14, LD0/g;

    invoke-virtual {v14, v2, v4}, LD0/g;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v2, v9}, Lv0/r;->p(Z)V

    sget-object v4, LY/q0;->u:Ljava/util/WeakHashMap;

    invoke-static {v2}, LY/b;->e(Lv0/r;)LY/q0;

    move-result-object v4

    iget-object v4, v4, LY/q0;->e:LY/a;

    invoke-static {v4, v2}, LY/c;->e(LY/a;Lv0/r;)LY/S;

    move-result-object v4

    invoke-virtual {v4}, LY/S;->c()F

    move-result v4

    const-string v6, "progress"

    const-string v7, "technique"

    filled-new-array {v6, v7}, [Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v10

    iget-object v6, v0, LP2/j;->K:Ljava/lang/Object;

    check-cast v6, Lv0/d0;

    invoke-virtual {v6}, Lv0/d0;->h()I

    move-result v11

    invoke-virtual {v2, v6}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v7

    invoke-virtual {v2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-nez v7, :cond_22

    sget-object v7, Lv0/n;->a:Lv0/U;

    if-ne v8, v7, :cond_23

    :cond_22
    new-instance v8, LP2/l;

    invoke-direct {v8, v6, v9}, LP2/l;-><init>(Lv0/d0;I)V

    invoke-virtual {v2, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_23
    move-object v12, v8

    check-cast v12, LK4/c;

    sget-object v6, LH0/c;->P:LH0/h;

    invoke-interface {v1, v3, v6}, LY/o;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v15

    const/16 v1, 0x18

    int-to-float v1, v1

    new-instance v3, LD1/f;

    invoke-direct {v3, v1}, LD1/f;-><init>(F)V

    int-to-float v1, v5

    add-float/2addr v4, v1

    new-instance v1, LD1/f;

    invoke-direct {v1, v4}, LD1/f;-><init>(F)V

    invoke-static {v3, v1}, LO3/l;->c(LD1/f;LD1/f;)Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, LD1/f;

    const/16 v18, 0x0

    iget v1, v1, LD1/f;->I:F

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v20, 0x7

    move/from16 v19, v1

    invoke-static/range {v15 .. v20}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v15

    const/16 v17, 0x6006

    move-object/from16 v16, v2

    invoke-static/range {v10 .. v17}, LM2/I;->a(Ljava/util/List;ILK4/c;LN2/a;LD0/g;LH0/q;Lv0/r;I)V

    goto :goto_11

    :cond_24
    invoke-virtual {v2}, Lv0/r;->U()V

    :goto_11
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
