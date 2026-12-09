.class public final synthetic LW2/m;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lv0/Y;


# direct methods
.method public synthetic constructor <init>(Lv0/Y;I)V
    .locals 0

    iput p2, p0, LW2/m;->I:I

    iput-object p1, p0, LW2/m;->J:Lv0/Y;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 29

    move-object/from16 v0, p0

    iget v1, v0, LW2/m;->I:I

    packed-switch v1, :pswitch_data_0

    move-object/from16 v1, p1

    check-cast v1, La0/c;

    move-object/from16 v2, p2

    check-cast v2, Lv0/r;

    move-object/from16 v3, p3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const-string v4, "$this$item"

    invoke-static {v1, v4}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v1, v3, 0x11

    const/16 v4, 0x10

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eq v1, v4, :cond_0

    move v1, v6

    goto :goto_0

    :cond_0
    move v1, v5

    :goto_0
    and-int/2addr v3, v6

    invoke-virtual {v2, v3, v1}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, v0, LW2/m;->J:Lv0/Y;

    invoke-interface {v1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-nez v3, :cond_1

    move v5, v6

    :cond_1
    invoke-virtual {v2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    sget-object v4, Lv0/n;->a:Lv0/U;

    if-ne v3, v4, :cond_2

    new-instance v3, LX2/M0;

    const/4 v4, 0x4

    invoke-direct {v3, v1, v4}, LX2/M0;-><init>(Lv0/Y;I)V

    invoke-virtual {v2, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2
    check-cast v3, LK4/a;

    const/16 v1, 0x186

    const-string v4, "All"

    invoke-static {v4, v5, v3, v2, v1}, LX2/u1;->b(Ljava/lang/String;ZLK4/a;Lv0/r;I)V

    goto :goto_1

    :cond_3
    invoke-virtual {v2}, Lv0/r;->U()V

    :goto_1
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_0
    move-object/from16 v1, p1

    check-cast v1, LK4/e;

    move-object/from16 v15, p2

    check-cast v15, Lv0/r;

    move-object/from16 v2, p3

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const-string v3, "inner"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v3, v2, 0x6

    const/4 v4, 0x2

    if-nez v3, :cond_5

    invoke-virtual {v15, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/4 v3, 0x4

    goto :goto_2

    :cond_4
    move v3, v4

    :goto_2
    or-int/2addr v2, v3

    :cond_5
    move/from16 v27, v2

    and-int/lit8 v2, v27, 0x13

    const/4 v14, 0x1

    const/16 v3, 0x12

    const/4 v13, 0x0

    if-eq v2, v3, :cond_6

    move v2, v14

    goto :goto_3

    :cond_6
    move v2, v13

    :goto_3
    and-int/lit8 v3, v27, 0x1

    invoke-virtual {v15, v3, v2}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_b

    sget-object v2, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    const/16 v11, 0xe

    int-to-float v3, v11

    const/4 v5, 0x0

    invoke-static {v3, v5, v4, v2}, Landroidx/compose/foundation/layout/b;->j(FFILH0/q;)LH0/q;

    move-result-object v2

    sget-object v3, LH0/c;->L:LH0/h;

    invoke-static {v3, v13}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v3

    iget-wide v4, v15, Lv0/r;->T:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v4

    invoke-virtual {v15}, Lv0/r;->l()Lv0/l0;

    move-result-object v5

    invoke-static {v2, v15}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    sget-object v6, Lg1/k;->f:Lg1/j;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lg1/j;->b:Lg1/i;

    invoke-virtual {v15}, Lv0/r;->d0()V

    iget-boolean v7, v15, Lv0/r;->S:Z

    if-eqz v7, :cond_7

    invoke-virtual {v15, v6}, Lv0/r;->k(LK4/a;)V

    goto :goto_4

    :cond_7
    invoke-virtual {v15}, Lv0/r;->n0()V

    :goto_4
    sget-object v6, Lg1/j;->f:Lg1/h;

    invoke-static {v6, v3, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->e:Lg1/h;

    invoke-static {v3, v5, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->g:Lg1/h;

    iget-boolean v5, v15, Lv0/r;->S:Z

    if-nez v5, :cond_8

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v5, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_9

    :cond_8
    invoke-static {v4, v15, v4, v3}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_9
    sget-object v3, Lg1/j;->d:Lg1/h;

    invoke-static {v3, v2, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-object v2, v0, LW2/m;->J:Lv0/Y;

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_a

    const v2, 0x4aa9f59d    # 5569230.5f

    invoke-virtual {v15, v2}, Lv0/r;->Z(I)V

    sget-object v22, LO2/b;->p:Lr1/N;

    sget-wide v4, LX2/u1;->a:J

    const/16 v21, 0x0

    const/16 v24, 0x186

    const-string v2, "search exercise"

    const/4 v3, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v16, 0x0

    move/from16 v28, v11

    move-wide/from16 v11, v16

    const/16 v16, 0x0

    move-object/from16 v13, v16

    move-object/from16 v14, v16

    const-wide/16 v16, 0x0

    move-object/from16 p1, v15

    move-wide/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v25, 0x0

    const v26, 0xfffa

    move-object/from16 v23, p1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v2, p1

    const/4 v3, 0x0

    :goto_5
    invoke-virtual {v2, v3}, Lv0/r;->p(Z)V

    goto :goto_6

    :cond_a
    move/from16 v28, v11

    move v3, v13

    move-object v2, v15

    const v4, 0x4a50747f    # 3415327.8f

    invoke-virtual {v2, v4}, Lv0/r;->Z(I)V

    goto :goto_5

    :goto_6
    and-int/lit8 v3, v27, 0xe

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v2, v3}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x1

    invoke-virtual {v2, v1}, Lv0/r;->p(Z)V

    goto :goto_7

    :cond_b
    move-object v2, v15

    invoke-virtual {v2}, Lv0/r;->U()V

    :goto_7
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_1
    move-object/from16 v1, p1

    check-cast v1, LQ/x;

    move-object/from16 v23, p2

    check-cast v23, Lv0/r;

    move-object/from16 v2, p3

    check-cast v2, Ljava/lang/Integer;

    const-string v2, "$this$AnimatedVisibility"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v0, LW2/m;->J:Lv0/Y;

    invoke-interface {v1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LX2/T;

    if-eqz v1, :cond_c

    iget-object v2, v1, LX2/T;->b:Ljava/lang/String;

    goto :goto_8

    :cond_c
    const/4 v2, 0x0

    :goto_8
    if-nez v2, :cond_d

    const-string v2, ""

    :cond_d
    sget-object v22, LO2/b;->f:Lr1/N;

    if-eqz v1, :cond_e

    sget-object v3, LX2/V;->K:LX2/V;

    iget-object v1, v1, LX2/T;->a:LX2/V;

    if-eq v1, v3, :cond_e

    sget-wide v3, LX2/X;->c:J

    :goto_9
    move-wide v4, v3

    goto :goto_a

    :cond_e
    sget-wide v3, LX2/X;->d:J

    goto :goto_9

    :goto_a
    sget-object v6, LH0/n;->a:LH0/n;

    const/16 v1, 0x12

    int-to-float v7, v1

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v8, 0x0

    const/16 v11, 0xe

    invoke-static/range {v6 .. v11}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v3

    const/16 v21, 0x0

    const/16 v24, 0x30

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

    const/16 v19, 0x1

    const/16 v20, 0x0

    const v25, 0x180d80

    const v26, 0xcff8

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_2
    move-object/from16 v1, p1

    check-cast v1, LQ/x;

    move-object/from16 v15, p2

    check-cast v15, Lv0/r;

    move-object/from16 v2, p3

    check-cast v2, Ljava/lang/Integer;

    const-string v2, "$this$AnimatedVisibility"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lv0/n;->a:Lv0/U;

    iget-object v3, v0, LW2/m;->J:Lv0/Y;

    if-ne v1, v2, :cond_f

    invoke-interface {v3}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v1

    invoke-virtual {v15, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_f
    check-cast v1, Lv0/Y;

    invoke-interface {v3}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_10

    invoke-interface {v3}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1, v2}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    :cond_10
    invoke-interface {v1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_11

    const-string v1, ""

    :cond_11
    move-object v2, v1

    sget-object v10, Lv1/n;->K:Lv1/A;

    sget-object v9, Lv1/y;->O:Lv1/y;

    const/16 v1, 0xb

    invoke-static {v1}, LO3/D;->b(I)J

    move-result-wide v6

    const/16 v1, 0xe

    invoke-static {v1}, LO3/D;->b(I)J

    move-result-wide v27

    sget-wide v4, LO0/u;->c:J

    sget-object v16, LH0/n;->a:LH0/n;

    const/4 v1, 0x2

    int-to-float v1, v1

    const/16 v3, 0x28

    int-to-float v3, v3

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v21, 0x6

    move/from16 v17, v1

    move/from16 v20, v3

    invoke-static/range {v16 .. v21}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v1

    const/16 v3, 0x7e

    int-to-float v3, v3

    const/4 v8, 0x1

    const/4 v11, 0x0

    invoke-static {v11, v3, v8, v1}, Landroidx/compose/foundation/layout/c;->p(FFILH0/q;)LH0/q;

    move-result-object v1

    sget-wide v11, LW2/s;->a:J

    sget-object v3, LW2/s;->b:Le0/c;

    invoke-static {v1, v11, v12, v3}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v1

    const-wide/high16 v11, 0x3ff8000000000000L    # 1.5

    double-to-float v8, v11

    sget-wide v11, LO2/a;->g:J

    invoke-static {v1, v8, v11, v12, v3}, LO3/H3;->a(LH0/q;FJLO0/P;)LH0/q;

    move-result-object v1

    const/16 v3, 0x8

    int-to-float v3, v3

    const/4 v8, 0x6

    int-to-float v8, v8

    invoke-static {v1, v3, v8}, Landroidx/compose/foundation/layout/b;->i(LH0/q;FF)LH0/q;

    move-result-object v3

    const/16 v22, 0x0

    const v24, 0x30db0

    const/4 v8, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x4

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v25, 0xc06

    const v26, 0x1db90

    move-object v1, v15

    move-wide/from16 v15, v27

    move-object/from16 v23, v1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
