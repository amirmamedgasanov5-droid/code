.class public final synthetic LT2/z;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LT2/u;


# direct methods
.method public synthetic constructor <init>(LT2/u;I)V
    .locals 0

    iput p2, p0, LT2/z;->I:I

    iput-object p1, p0, LT2/z;->J:LT2/u;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 40

    move-object/from16 v0, p0

    const/high16 v1, 0x3f800000    # 1.0f

    const-string v2, " "

    sget-object v3, LH0/n;->a:LH0/n;

    const/4 v4, 0x0

    sget-object v5, Lx4/n;->a:Lx4/n;

    iget-object v6, v0, LT2/z;->J:LT2/u;

    const/4 v7, 0x0

    const/16 v8, 0x12

    const/4 v9, 0x2

    const/4 v10, 0x4

    const-string v11, "$this$Tile"

    const/16 v12, 0x13

    const/4 v13, 0x6

    const/4 v14, 0x1

    iget v15, v0, LT2/z;->I:I

    packed-switch v15, :pswitch_data_0

    move-object/from16 v1, p1

    check-cast v1, LY/o;

    move-object/from16 v15, p2

    check-cast v15, Lv0/r;

    move-object/from16 v16, p3

    check-cast v16, Ljava/lang/Integer;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Integer;->intValue()I

    move-result v16

    invoke-static {v1, v11}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v11, v16, 0x6

    if-nez v11, :cond_1

    invoke-virtual {v15, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_0

    move v9, v10

    :cond_0
    or-int v16, v16, v9

    :cond_1
    and-int/lit8 v9, v16, 0x13

    if-eq v9, v8, :cond_2

    move v8, v14

    goto :goto_0

    :cond_2
    move v8, v7

    :goto_0
    and-int/lit8 v9, v16, 0x1

    invoke-virtual {v15, v9, v8}, Lv0/r;->R(IZ)Z

    move-result v8

    if-eqz v8, :cond_7

    and-int/lit8 v8, v16, 0xe

    or-int/lit8 v9, v8, 0x30

    const-string v10, "rival"

    invoke-static {v1, v10, v4, v15, v9}, LT2/J;->k(LY/o;Ljava/lang/String;LH0/q;Lv0/r;I)V

    iget-object v9, v6, LT2/u;->e:Ljava/lang/String;

    iget-boolean v10, v6, LT2/u;->f:Z

    if-eqz v10, :cond_3

    if-nez v9, :cond_4

    :cond_3
    move-object v3, v15

    goto :goto_1

    :cond_4
    const v4, -0xa4c4a9a

    invoke-virtual {v15, v4}, Lv0/r;->Z(I)V

    iget-object v4, v6, LT2/u;->d:Ljava/lang/String;

    if-nez v4, :cond_5

    const-string v4, ""

    :cond_5
    invoke-static {v9, v2, v4}, LA/f;->l(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v35, LO2/b;->f:Lr1/N;

    sget-wide v17, LO2/a;->i:J

    sget-object v4, LH0/c;->O:LH0/h;

    invoke-interface {v1, v3, v4}, LY/o;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v16

    const/16 v34, 0x0

    const/16 v37, 0x180

    const-wide/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const-wide/16 v24, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const-wide/16 v28, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x1

    const/16 v33, 0x0

    const v38, 0x180d80

    const v39, 0xcff8

    move-object v3, v15

    move-object v15, v2

    move-object/from16 v36, v3

    invoke-static/range {v15 .. v39}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-virtual {v3, v7}, Lv0/r;->p(Z)V

    goto :goto_3

    :goto_1
    const v2, -0xa4f576a

    invoke-virtual {v3, v2}, Lv0/r;->Z(I)V

    if-nez v10, :cond_6

    const-string v2, "off"

    goto :goto_2

    :cond_6
    const-string v2, "no history yet"

    :goto_2
    invoke-static {v1, v2, v4, v3, v8}, LT2/J;->l(LY/o;Ljava/lang/String;LH0/q;Lv0/r;I)V

    invoke-virtual {v3, v7}, Lv0/r;->p(Z)V

    goto :goto_3

    :cond_7
    move-object v3, v15

    invoke-virtual {v3}, Lv0/r;->U()V

    :goto_3
    return-object v5

    :pswitch_0
    move-object/from16 v1, p1

    check-cast v1, LY/o;

    move-object/from16 v2, p2

    check-cast v2, Lv0/r;

    move-object/from16 v3, p3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v1, v11}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v11, v3, 0x6

    if-nez v11, :cond_9

    invoke-virtual {v2, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_8

    move v9, v10

    :cond_8
    or-int/2addr v3, v9

    :cond_9
    and-int/lit8 v9, v3, 0x13

    if-eq v9, v8, :cond_a

    move v7, v14

    :cond_a
    and-int/lit8 v8, v3, 0x1

    invoke-virtual {v2, v8, v7}, Lv0/r;->R(IZ)Z

    move-result v7

    if-eqz v7, :cond_c

    and-int/lit8 v3, v3, 0xe

    or-int/lit8 v7, v3, 0x30

    const-string v8, "this week"

    invoke-static {v1, v8, v4, v2, v7}, LT2/J;->k(LY/o;Ljava/lang/String;LH0/q;Lv0/r;I)V

    iget v7, v6, LT2/u;->b:I

    const-string v8, " wkt"

    iget v6, v6, LT2/u;->a:I

    if-lez v7, :cond_b

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "/"

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_4

    :cond_b
    invoke-static {v6, v8}, LA/f;->j(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    :goto_4
    invoke-static {v1, v6, v4, v2, v3}, LT2/J;->l(LY/o;Ljava/lang/String;LH0/q;Lv0/r;I)V

    goto :goto_5

    :cond_c
    invoke-virtual {v2}, Lv0/r;->U()V

    :goto_5
    return-object v5

    :pswitch_1
    move-object/from16 v4, p1

    check-cast v4, LY/o;

    move-object/from16 v15, p2

    check-cast v15, Lv0/r;

    move-object/from16 v16, p3

    check-cast v16, Ljava/lang/Integer;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Integer;->intValue()I

    move-result v16

    invoke-static {v4, v11}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v11, v16, 0x6

    if-nez v11, :cond_e

    invoke-virtual {v15, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_d

    move v9, v10

    :cond_d
    or-int v16, v16, v9

    :cond_e
    and-int/lit8 v9, v16, 0x13

    if-eq v9, v8, :cond_f

    move v8, v14

    goto :goto_6

    :cond_f
    move v8, v7

    :goto_6
    and-int/lit8 v9, v16, 0x1

    invoke-virtual {v15, v9, v8}, Lv0/r;->R(IZ)Z

    move-result v8

    if-eqz v8, :cond_13

    sget-object v8, LO2/b;->f:Lr1/N;

    sget-wide v17, LO2/a;->j:J

    const/16 v9, 0x10

    int-to-float v9, v9

    invoke-static {v3, v9}, Landroidx/compose/foundation/layout/b;->h(LH0/q;F)LH0/q;

    move-result-object v16

    const/16 v34, 0x0

    const/16 v37, 0x1b6

    const-string v10, "weight"

    move-object v11, v15

    move-object v15, v10

    const-wide/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const-wide/16 v24, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const-wide/16 v28, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x1

    const/16 v33, 0x0

    const v38, 0x180d80

    const v39, 0xcff8

    move-object/from16 v35, v8

    move-object/from16 v36, v11

    invoke-static/range {v15 .. v39}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    iget-object v10, v6, LT2/u;->j:Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v10

    const/4 v13, 0x3

    if-lt v10, v13, :cond_11

    const v10, 0x3921f7f7

    invoke-virtual {v11, v10}, Lv0/r;->Z(I)V

    const-wide v13, 0xffe6e6e6L

    invoke-static {v13, v14}, LO0/q;->d(J)J

    move-result-wide v16

    invoke-virtual {v11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    sget-object v13, Lv0/n;->a:Lv0/U;

    if-ne v10, v13, :cond_10

    new-instance v10, LR/F0;

    invoke-direct {v10, v12}, LR/F0;-><init>(I)V

    invoke-virtual {v11, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_10
    move-object/from16 v18, v10

    check-cast v18, LK4/c;

    sget-object v10, LH0/c;->I:LH0/h;

    invoke-interface {v4, v3, v10}, LY/o;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v19

    const/16 v10, 0x28

    int-to-float v10, v10

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v20, 0x0

    const/16 v24, 0xd

    move/from16 v21, v10

    invoke-static/range {v19 .. v24}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v10

    invoke-static {v10, v1}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v1

    const/16 v10, 0x3c

    int-to-float v10, v10

    invoke-static {v1, v10}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v19

    iget-object v15, v6, LT2/u;->j:Ljava/util/ArrayList;

    const/16 v20, 0x0

    const/16 v22, 0x1b0

    const/16 v23, 0x10

    move-object/from16 v21, v11

    invoke-static/range {v15 .. v23}, LT2/J;->g(Ljava/util/ArrayList;JLK4/c;LH0/q;LK4/a;Lv0/r;II)V

    :goto_7
    invoke-virtual {v11, v7}, Lv0/r;->p(Z)V

    goto :goto_8

    :cond_11
    const v1, 0x38455e33

    invoke-virtual {v11, v1}, Lv0/r;->Z(I)V

    goto :goto_7

    :goto_8
    iget v1, v6, LT2/u;->i:F

    const/4 v6, 0x0

    cmpl-float v6, v1, v6

    if-lez v6, :cond_12

    sget-object v6, LJ2/e;->a:LJ2/e;

    invoke-static {v1}, LJ2/e;->b(F)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, LJ2/e;->c()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v2, v6}, LA/f;->l(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_9
    move-object v15, v1

    goto :goto_a

    :cond_12
    const-string v1, "\u2014"

    goto :goto_9

    :goto_a
    sget-wide v17, LO2/a;->i:J

    sget-object v1, LH0/c;->O:LH0/h;

    invoke-interface {v4, v3, v1}, LY/o;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v1

    invoke-static {v1, v9}, Landroidx/compose/foundation/layout/b;->h(LH0/q;F)LH0/q;

    move-result-object v16

    const/16 v34, 0x0

    const/16 v37, 0x180

    const-wide/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const-wide/16 v24, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const-wide/16 v28, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x1

    const/16 v33, 0x0

    const v38, 0x180d80

    const v39, 0xcff8

    move-object/from16 v35, v8

    move-object/from16 v36, v11

    invoke-static/range {v15 .. v39}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    goto :goto_b

    :cond_13
    move-object v11, v15

    invoke-virtual {v11}, Lv0/r;->U()V

    :goto_b
    return-object v5

    :pswitch_2
    move-object/from16 v2, p1

    check-cast v2, LY/o;

    move-object/from16 v15, p2

    check-cast v15, Lv0/r;

    move-object/from16 v16, p3

    check-cast v16, Ljava/lang/Integer;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Integer;->intValue()I

    move-result v16

    invoke-static {v2, v11}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v11, v16, 0x6

    if-nez v11, :cond_15

    invoke-virtual {v15, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_14

    move v9, v10

    :cond_14
    or-int v16, v16, v9

    :cond_15
    and-int/lit8 v9, v16, 0x13

    if-eq v9, v8, :cond_16

    move v8, v14

    goto :goto_c

    :cond_16
    move v8, v7

    :goto_c
    and-int/lit8 v9, v16, 0x1

    invoke-virtual {v15, v9, v8}, Lv0/r;->R(IZ)Z

    move-result v8

    if-eqz v8, :cond_1c

    and-int/lit8 v8, v16, 0xe

    or-int/lit8 v8, v8, 0x30

    const-string v9, "last workout"

    invoke-static {v2, v9, v4, v15, v8}, LT2/J;->k(LY/o;Ljava/lang/String;LH0/q;Lv0/r;I)V

    iget-object v9, v6, LT2/u;->g:Ljava/lang/String;

    if-eqz v9, :cond_1b

    const v8, 0x519ed2d7

    invoke-virtual {v15, v8}, Lv0/r;->Z(I)V

    sget-object v8, LH0/c;->O:LH0/h;

    invoke-interface {v2, v3, v8}, LY/o;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v2

    sget-object v3, LH0/c;->S:LH0/g;

    int-to-float v8, v13

    invoke-static {v8}, LY/i;->g(F)LY/g;

    move-result-object v8

    const/16 v9, 0x36

    invoke-static {v8, v3, v15, v9}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v3

    iget-wide v8, v15, Lv0/r;->T:J

    invoke-static {v8, v9}, Ljava/lang/Long;->hashCode(J)I

    move-result v8

    invoke-virtual {v15}, Lv0/r;->l()Lv0/l0;

    move-result-object v9

    invoke-static {v2, v15}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    sget-object v10, Lg1/k;->f:Lg1/j;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v10, Lg1/j;->b:Lg1/i;

    invoke-virtual {v15}, Lv0/r;->d0()V

    iget-boolean v11, v15, Lv0/r;->S:Z

    if-eqz v11, :cond_17

    invoke-virtual {v15, v10}, Lv0/r;->k(LK4/a;)V

    goto :goto_d

    :cond_17
    invoke-virtual {v15}, Lv0/r;->n0()V

    :goto_d
    sget-object v10, Lg1/j;->f:Lg1/h;

    invoke-static {v10, v3, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->e:Lg1/h;

    invoke-static {v3, v9, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->g:Lg1/h;

    iget-boolean v9, v15, Lv0/r;->S:Z

    if-nez v9, :cond_18

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v9, v10}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_19

    :cond_18
    invoke-static {v8, v15, v8, v3}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_19
    sget-object v3, Lg1/j;->d:Lg1/h;

    invoke-static {v3, v2, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v35, LO2/b;->f:Lr1/N;

    sget-wide v17, LO2/a;->i:J

    float-to-double v2, v1

    const-wide/16 v8, 0x0

    cmpl-double v2, v2, v8

    if-lez v2, :cond_1a

    goto :goto_e

    :cond_1a
    const-string v2, "invalid weight; must be greater than zero"

    invoke-static {v2}, LZ/a;->a(Ljava/lang/String;)V

    :goto_e
    new-instance v2, Landroidx/compose/foundation/layout/LayoutWeightElement;

    const v3, 0x7f7fffff    # Float.MAX_VALUE

    invoke-static {v1, v3}, LO3/y3;->b(FF)F

    move-result v1

    invoke-direct {v2, v1, v7}, Landroidx/compose/foundation/layout/LayoutWeightElement;-><init>(FZ)V

    const/16 v34, 0x0

    const/16 v37, 0x180

    iget-object v1, v6, LT2/u;->g:Ljava/lang/String;

    move-object v3, v15

    move-object v15, v1

    const-wide/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const-wide/16 v24, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const-wide/16 v28, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x1

    const/16 v33, 0x0

    const v38, 0x180c00

    const v39, 0xdff8

    move-object/from16 v16, v2

    move-object/from16 v36, v3

    invoke-static/range {v15 .. v39}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-static {v4, v3, v7}, LT2/J;->d(LH0/q;Lv0/r;I)V

    invoke-virtual {v3, v14}, Lv0/r;->p(Z)V

    invoke-virtual {v3, v7}, Lv0/r;->p(Z)V

    goto :goto_f

    :cond_1b
    move-object v3, v15

    const v1, 0x7e812c62

    invoke-virtual {v3, v1}, Lv0/r;->Z(I)V

    const-string v1, "no workouts yet"

    invoke-static {v2, v1, v4, v3, v8}, LT2/J;->l(LY/o;Ljava/lang/String;LH0/q;Lv0/r;I)V

    invoke-virtual {v3, v7}, Lv0/r;->p(Z)V

    goto :goto_f

    :cond_1c
    move-object v3, v15

    invoke-virtual {v3}, Lv0/r;->U()V

    :goto_f
    return-object v5

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
