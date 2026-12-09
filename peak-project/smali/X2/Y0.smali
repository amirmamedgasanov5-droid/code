.class public final LX2/Y0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/g;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/util/List;

.field public final synthetic K:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;Ljava/lang/Object;I)V
    .locals 0

    iput p3, p0, LX2/Y0;->I:I

    iput-object p1, p0, LX2/Y0;->J:Ljava/util/List;

    iput-object p2, p0, LX2/Y0;->K:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final c(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 31

    move-object/from16 v0, p0

    iget v1, v0, LX2/Y0;->I:I

    packed-switch v1, :pswitch_data_0

    move-object/from16 v1, p1

    check-cast v1, La0/c;

    move-object/from16 v2, p2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    move-object/from16 v5, p3

    check-cast v5, Lv0/r;

    move-object/from16 v3, p4

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    and-int/lit8 v4, v3, 0x6

    if-nez v4, :cond_1

    invoke-virtual {v5, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    :goto_0
    or-int/2addr v1, v3

    goto :goto_1

    :cond_1
    move v1, v3

    :goto_1
    and-int/lit8 v3, v3, 0x30

    if-nez v3, :cond_3

    invoke-virtual {v5, v2}, Lv0/r;->d(I)Z

    move-result v3

    if-eqz v3, :cond_2

    const/16 v3, 0x20

    goto :goto_2

    :cond_2
    const/16 v3, 0x10

    :goto_2
    or-int/2addr v1, v3

    :cond_3
    and-int/lit16 v3, v1, 0x93

    const/16 v4, 0x92

    const/4 v6, 0x0

    const/4 v15, 0x1

    if-eq v3, v4, :cond_4

    move v3, v15

    goto :goto_3

    :cond_4
    move v3, v6

    :goto_3
    and-int/2addr v1, v15

    invoke-virtual {v5, v1, v3}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_e

    iget-object v1, v0, LX2/Y0;->J:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LY2/b;

    const v2, -0x28db081b

    invoke-virtual {v5, v2}, Lv0/r;->Z(I)V

    sget-object v2, LH0/n;->a:LH0/n;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v2, v3}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v4

    sget-object v7, LL2/g;->J:LL2/g;

    iget-object v8, v0, LX2/Y0;->K:Ljava/lang/Object;

    check-cast v8, LK4/c;

    invoke-virtual {v5, v8}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v9

    invoke-virtual {v5, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v10

    or-int/2addr v9, v10

    invoke-virtual {v5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    if-nez v9, :cond_5

    sget-object v9, Lv0/n;->a:Lv0/U;

    if-ne v10, v9, :cond_6

    :cond_5
    new-instance v10, LX2/X0;

    const/4 v9, 0x2

    invoke-direct {v10, v8, v9, v1}, LX2/X0;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v5, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_6
    check-cast v10, LK4/a;

    invoke-static {v4, v6, v7, v10, v15}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v4

    const/16 v7, 0x14

    int-to-float v7, v7

    const/16 v8, 0x8

    int-to-float v8, v8

    invoke-static {v4, v7, v8}, Landroidx/compose/foundation/layout/b;->i(LH0/q;FF)LH0/q;

    move-result-object v4

    sget-object v7, LH0/c;->S:LH0/g;

    const/16 v8, 0xe

    int-to-float v8, v8

    invoke-static {v8}, LY/i;->g(F)LY/g;

    move-result-object v8

    const/16 v9, 0x36

    invoke-static {v8, v7, v5, v9}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v7

    iget-wide v8, v5, Lv0/r;->T:J

    invoke-static {v8, v9}, Ljava/lang/Long;->hashCode(J)I

    move-result v8

    invoke-virtual {v5}, Lv0/r;->l()Lv0/l0;

    move-result-object v9

    invoke-static {v4, v5}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v4

    sget-object v10, Lg1/k;->f:Lg1/j;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v10, Lg1/j;->b:Lg1/i;

    invoke-virtual {v5}, Lv0/r;->d0()V

    iget-boolean v11, v5, Lv0/r;->S:Z

    if-eqz v11, :cond_7

    invoke-virtual {v5, v10}, Lv0/r;->k(LK4/a;)V

    goto :goto_4

    :cond_7
    invoke-virtual {v5}, Lv0/r;->n0()V

    :goto_4
    sget-object v11, Lg1/j;->f:Lg1/h;

    invoke-static {v11, v7, v5}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v7, Lg1/j;->e:Lg1/h;

    invoke-static {v7, v9, v5}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v9, Lg1/j;->g:Lg1/h;

    iget-boolean v12, v5, Lv0/r;->S:Z

    if-nez v12, :cond_8

    invoke-virtual {v5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v12

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v12, v13}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_9

    :cond_8
    invoke-static {v8, v5, v8, v9}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_9
    sget-object v8, Lg1/j;->d:Lg1/h;

    invoke-static {v8, v4, v5}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-object v4, v1, LY2/b;->a:Ljava/lang/String;

    const/16 v12, 0x38

    int-to-float v12, v12

    invoke-static {v2, v12}, Landroidx/compose/foundation/layout/c;->l(LH0/q;F)LH0/q;

    move-result-object v12

    const/16 v13, 0x180

    iget-object v14, v1, LY2/b;->b:Ljava/lang/String;

    invoke-static {v4, v14, v12, v5, v13}, LX2/w;->b(Ljava/lang/String;Ljava/lang/String;LH0/q;Lv0/r;I)V

    float-to-double v12, v3

    const-wide/16 v16, 0x0

    cmpl-double v4, v12, v16

    if-lez v4, :cond_a

    goto :goto_5

    :cond_a
    const-string v4, "invalid weight; must be greater than zero"

    invoke-static {v4}, LZ/a;->a(Ljava/lang/String;)V

    :goto_5
    new-instance v4, Landroidx/compose/foundation/layout/LayoutWeightElement;

    const v12, 0x7f7fffff    # Float.MAX_VALUE

    invoke-static {v3, v12}, LO3/y3;->b(FF)F

    move-result v3

    invoke-direct {v4, v3, v15}, Landroidx/compose/foundation/layout/LayoutWeightElement;-><init>(FZ)V

    sget-object v3, LY/i;->c:LY/d;

    sget-object v12, LH0/c;->U:LH0/f;

    invoke-static {v3, v12, v5, v6}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v3

    iget-wide v12, v5, Lv0/r;->T:J

    invoke-static {v12, v13}, Ljava/lang/Long;->hashCode(J)I

    move-result v12

    invoke-virtual {v5}, Lv0/r;->l()Lv0/l0;

    move-result-object v13

    invoke-static {v4, v5}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v4

    invoke-virtual {v5}, Lv0/r;->d0()V

    iget-boolean v6, v5, Lv0/r;->S:Z

    if-eqz v6, :cond_b

    invoke-virtual {v5, v10}, Lv0/r;->k(LK4/a;)V

    goto :goto_6

    :cond_b
    invoke-virtual {v5}, Lv0/r;->n0()V

    :goto_6
    invoke-static {v11, v3, v5}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v7, v13, v5}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v3, v5, Lv0/r;->S:Z

    if-nez v3, :cond_c

    invoke-virtual {v5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v3, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_d

    :cond_c
    invoke-static {v12, v5, v12, v9}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_d
    invoke-static {v8, v4, v5}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v23, LO2/b;->b:Lr1/N;

    sget-wide v28, LO0/u;->c:J

    const/16 v26, 0xc30

    const v27, 0xd7fa

    iget-object v3, v1, LY2/b;->a:Ljava/lang/String;

    const/4 v4, 0x0

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    const/4 v6, 0x0

    move-object/from16 v30, v14

    move-object v14, v6

    move-object v15, v6

    const-wide/16 v16, 0x0

    const/16 v18, 0x2

    const/16 v19, 0x0

    const/16 v20, 0x1

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v25, 0x180

    move-object/from16 p2, v5

    move-wide/from16 v5, v28

    move-object/from16 v24, p2

    invoke-static/range {v3 .. v27}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v3, 0x7

    int-to-float v3, v3

    invoke-static {v2, v3}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v2

    move-object/from16 v5, p2

    invoke-static {v2, v5}, LY/c;->d(LH0/q;Lv0/r;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v3, v30

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u00b7 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v1, LY2/b;->c:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object v23, LO2/b;->i:Lr1/N;

    sget-wide v1, LX2/u1;->a:J

    const/16 v26, 0xc00

    const v27, 0xdffa

    const/4 v4, 0x0

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const-wide/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x1

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v25, 0x180

    move-object/from16 p2, v5

    move-wide v5, v1

    move-object/from16 v24, p2

    invoke-static/range {v3 .. v27}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v1, p2

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lv0/r;->p(Z)V

    invoke-virtual {v1, v2}, Lv0/r;->p(Z)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lv0/r;->p(Z)V

    goto :goto_7

    :cond_e
    move-object v1, v5

    invoke-virtual {v1}, Lv0/r;->U()V

    :goto_7
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_0
    move-object/from16 v1, p1

    check-cast v1, La0/c;

    move-object/from16 v2, p2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    move-object/from16 v3, p3

    check-cast v3, Lv0/r;

    move-object/from16 v4, p4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    and-int/lit8 v5, v4, 0x6

    if-nez v5, :cond_10

    invoke-virtual {v3, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    const/4 v1, 0x4

    goto :goto_8

    :cond_f
    const/4 v1, 0x2

    :goto_8
    or-int/2addr v1, v4

    goto :goto_9

    :cond_10
    move v1, v4

    :goto_9
    and-int/lit8 v4, v4, 0x30

    if-nez v4, :cond_12

    invoke-virtual {v3, v2}, Lv0/r;->d(I)Z

    move-result v4

    if-eqz v4, :cond_11

    const/16 v4, 0x20

    goto :goto_a

    :cond_11
    const/16 v4, 0x10

    :goto_a
    or-int/2addr v1, v4

    :cond_12
    and-int/lit16 v4, v1, 0x93

    const/16 v5, 0x92

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eq v4, v5, :cond_13

    move v4, v6

    goto :goto_b

    :cond_13
    move v4, v7

    :goto_b
    and-int/2addr v1, v6

    invoke-virtual {v3, v1, v4}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_16

    iget-object v1, v0, LX2/Y0;->J:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const v2, 0x25a03e3e

    invoke-virtual {v3, v2}, Lv0/r;->Z(I)V

    iget-object v2, v0, LX2/Y0;->K:Ljava/lang/Object;

    check-cast v2, Lv0/Y;

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    invoke-virtual {v3, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v5, :cond_14

    sget-object v5, Lv0/n;->a:Lv0/U;

    if-ne v6, v5, :cond_15

    :cond_14
    new-instance v6, LX2/X0;

    const/4 v5, 0x1

    invoke-direct {v6, v1, v5, v2}, LX2/X0;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v3, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_15
    check-cast v6, LK4/a;

    invoke-static {v1, v4, v6, v3, v7}, LX2/u1;->b(Ljava/lang/String;ZLK4/a;Lv0/r;I)V

    invoke-virtual {v3, v7}, Lv0/r;->p(Z)V

    goto :goto_c

    :cond_16
    invoke-virtual {v3}, Lv0/r;->U()V

    :goto_c
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_1
    move-object/from16 v1, p1

    check-cast v1, La0/c;

    move-object/from16 v2, p2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    move-object/from16 v5, p3

    check-cast v5, Lv0/r;

    move-object/from16 v3, p4

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    and-int/lit8 v4, v3, 0x6

    if-nez v4, :cond_18

    invoke-virtual {v5, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_17

    const/4 v4, 0x4

    goto :goto_d

    :cond_17
    const/4 v4, 0x2

    :goto_d
    or-int/2addr v4, v3

    goto :goto_e

    :cond_18
    move v4, v3

    :goto_e
    const/16 v6, 0x30

    and-int/2addr v3, v6

    if-nez v3, :cond_1a

    invoke-virtual {v5, v2}, Lv0/r;->d(I)Z

    move-result v3

    if-eqz v3, :cond_19

    const/16 v3, 0x20

    goto :goto_f

    :cond_19
    const/16 v3, 0x10

    :goto_f
    or-int/2addr v4, v3

    :cond_1a
    and-int/lit16 v3, v4, 0x93

    const/16 v7, 0x92

    const/4 v15, 0x0

    const/4 v14, 0x1

    if-eq v3, v7, :cond_1b

    move v3, v14

    goto :goto_10

    :cond_1b
    move v3, v15

    :goto_10
    and-int/2addr v4, v14

    invoke-virtual {v5, v4, v3}, Lv0/r;->R(IZ)Z

    move-result v3

    if-eqz v3, :cond_22

    iget-object v3, v0, LX2/Y0;->J:Ljava/util/List;

    check-cast v3, Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LY2/g;

    const v3, -0x7af6a754

    invoke-virtual {v5, v3}, Lv0/r;->Z(I)V

    sget-object v3, LH0/n;->a:LH0/n;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v3, v4}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v3

    invoke-static {v1, v3}, La0/c;->a(La0/c;LH0/q;)LH0/q;

    move-result-object v7

    const/16 v1, 0x12

    int-to-float v11, v1

    const/4 v8, 0x0

    const/4 v12, 0x7

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v7 .. v12}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v1

    sget-object v3, LL2/g;->J:LL2/g;

    iget-object v7, v0, LX2/Y0;->K:Ljava/lang/Object;

    check-cast v7, LY2/i;

    invoke-virtual {v5, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v8

    invoke-virtual {v5, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v9

    or-int/2addr v8, v9

    invoke-virtual {v5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-nez v8, :cond_1c

    sget-object v8, Lv0/n;->a:Lv0/U;

    if-ne v9, v8, :cond_1d

    :cond_1c
    new-instance v9, LX2/X0;

    const/4 v8, 0x0

    invoke-direct {v9, v7, v8, v2}, LX2/X0;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v5, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1d
    check-cast v9, LK4/a;

    invoke-static {v1, v15, v3, v9, v14}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v1

    sget-object v3, LH0/c;->S:LH0/g;

    sget-object v7, LY/i;->a:LY/b;

    invoke-static {v7, v3, v5, v6}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v3

    iget-wide v6, v5, Lv0/r;->T:J

    invoke-static {v6, v7}, Ljava/lang/Long;->hashCode(J)I

    move-result v6

    invoke-virtual {v5}, Lv0/r;->l()Lv0/l0;

    move-result-object v7

    invoke-static {v1, v5}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    sget-object v8, Lg1/k;->f:Lg1/j;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v8, Lg1/j;->b:Lg1/i;

    invoke-virtual {v5}, Lv0/r;->d0()V

    iget-boolean v9, v5, Lv0/r;->S:Z

    if-eqz v9, :cond_1e

    invoke-virtual {v5, v8}, Lv0/r;->k(LK4/a;)V

    goto :goto_11

    :cond_1e
    invoke-virtual {v5}, Lv0/r;->n0()V

    :goto_11
    sget-object v8, Lg1/j;->f:Lg1/h;

    invoke-static {v8, v3, v5}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->e:Lg1/h;

    invoke-static {v3, v7, v5}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->g:Lg1/h;

    iget-boolean v7, v5, Lv0/r;->S:Z

    if-nez v7, :cond_1f

    invoke-virtual {v5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v7, v8}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_20

    :cond_1f
    invoke-static {v6, v5, v6, v3}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_20
    sget-object v3, Lg1/j;->d:Lg1/h;

    invoke-static {v3, v1, v5}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-object v3, v2, LY2/g;->b:Ljava/lang/String;

    sget-object v1, LO2/b;->b:Lr1/N;

    sget-wide v28, LX2/r1;->a:J

    float-to-double v6, v4

    const-wide/16 v8, 0x0

    cmpl-double v6, v6, v8

    if-lez v6, :cond_21

    goto :goto_12

    :cond_21
    const-string v6, "invalid weight; must be greater than zero"

    invoke-static {v6}, LZ/a;->a(Ljava/lang/String;)V

    :goto_12
    new-instance v6, Landroidx/compose/foundation/layout/LayoutWeightElement;

    const v7, 0x7f7fffff    # Float.MAX_VALUE

    invoke-static {v4, v7}, LO3/y3;->b(FF)F

    move-result v4

    invoke-direct {v6, v4, v14}, Landroidx/compose/foundation/layout/LayoutWeightElement;-><init>(FZ)V

    const v26, 0x180c30

    const v27, 0xd7f8

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    const/4 v4, 0x0

    move-object v14, v4

    move-object v15, v4

    const-wide/16 v16, 0x0

    const/16 v18, 0x2

    const/16 v19, 0x0

    const/16 v20, 0x1

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v25, 0x180

    move-object v4, v6

    move-object/from16 p1, v5

    move-wide/from16 v5, v28

    move-object/from16 v23, v1

    move-object/from16 v24, p1

    invoke-static/range {v3 .. v27}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    iget-object v2, v2, LY2/g;->c:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const-string v3, " set"

    invoke-static {v2, v3}, LA/f;->j(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v15, LC1/k;

    const/4 v2, 0x6

    invoke-direct {v15, v2}, LC1/k;-><init>(I)V

    const v26, 0x180c00

    const v27, 0xddfa

    const/4 v4, 0x0

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const-wide/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x1

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v25, 0x180

    move-wide/from16 v5, v28

    move-object/from16 v23, v1

    move-object/from16 v24, p1

    invoke-static/range {v3 .. v27}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v1, p1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lv0/r;->p(Z)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lv0/r;->p(Z)V

    goto :goto_13

    :cond_22
    move-object v1, v5

    invoke-virtual {v1}, Lv0/r;->U()V

    :goto_13
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
