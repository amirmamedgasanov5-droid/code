.class public final synthetic LL2/r;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, LL2/r;->I:I

    iput-object p2, p0, LL2/r;->J:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 41

    move-object/from16 v0, p0

    const-string v2, "$this$AnimatedVisibility"

    const/16 v3, 0x14

    const/4 v4, 0x7

    const/4 v5, 0x0

    const-wide v6, 0xffffffffL

    const/16 v8, 0x20

    sget-object v10, Lx4/n;->a:Lx4/n;

    const/4 v11, 0x1

    iget-object v12, v0, LL2/r;->J:Ljava/lang/Object;

    iget v13, v0, LL2/r;->I:I

    packed-switch v13, :pswitch_data_0

    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    move-object/from16 v2, p2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    move-object/from16 v3, p3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    check-cast v12, Lo0/h;

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_0
    iget-object v4, v12, Lo0/h;->d0:LV1/g;

    invoke-virtual {v4, v1}, LV1/g;->b(I)I

    :goto_0
    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    iget-object v4, v12, Lo0/h;->d0:LV1/g;

    invoke-virtual {v4, v2}, LV1/g;->b(I)I

    :goto_1
    iget-boolean v4, v12, Lo0/h;->c0:Z

    if-nez v4, :cond_2

    :goto_2
    const/4 v9, 0x0

    goto :goto_5

    :cond_2
    iget-object v4, v12, Lo0/h;->Z:Lw1/u;

    iget-wide v13, v4, Lw1/u;->b:J

    sget v4, Lr1/M;->c:I

    shr-long v9, v13, v8

    long-to-int v4, v9

    if-ne v1, v4, :cond_3

    and-long/2addr v6, v13

    long-to-int v4, v6

    if-ne v2, v4, :cond_3

    goto :goto_2

    :cond_3
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v4

    sget-object v6, Lf0/G;->I:Lf0/G;

    if-ltz v4, :cond_6

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v4

    iget-object v7, v12, Lo0/h;->Z:Lw1/u;

    iget-object v7, v7, Lw1/u;->a:Lr1/g;

    iget-object v7, v7, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-gt v4, v7, :cond_6

    if-nez v3, :cond_5

    if-ne v1, v2, :cond_4

    goto :goto_3

    :cond_4
    iget-object v3, v12, Lo0/h;->e0:Lq0/Z;

    invoke-virtual {v3, v11}, Lq0/Z;->h(Z)V

    goto :goto_4

    :cond_5
    :goto_3
    iget-object v3, v12, Lo0/h;->e0:Lq0/Z;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lq0/Z;->t(Z)V

    invoke-virtual {v3, v6}, Lq0/Z;->q(Lf0/G;)V

    :goto_4
    iget-object v3, v12, Lo0/h;->a0:Lf0/T;

    iget-object v3, v3, Lf0/T;->v:Lf0/q;

    new-instance v4, Lw1/u;

    iget-object v6, v12, Lo0/h;->Z:Lw1/u;

    iget-object v6, v6, Lw1/u;->a:Lr1/g;

    invoke-static {v1, v2}, Lr1/D;->b(II)J

    move-result-wide v1

    invoke-direct {v4, v6, v1, v2, v5}, Lw1/u;-><init>(Lr1/g;JLr1/M;)V

    invoke-virtual {v3, v4}, Lf0/q;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move v9, v11

    goto :goto_5

    :cond_6
    iget-object v1, v12, Lo0/h;->e0:Lq0/Z;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lq0/Z;->t(Z)V

    invoke-virtual {v1, v6}, Lq0/Z;->q(Lf0/G;)V

    goto :goto_2

    :goto_5
    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_0
    move-object/from16 v1, p1

    check-cast v1, Le1/N;

    move-object/from16 v2, p2

    check-cast v2, Le1/K;

    move-object/from16 v3, p3

    check-cast v3, LD1/a;

    check-cast v12, Lf0/t0;

    iget-wide v9, v12, Lf0/t0;->f:J

    shr-long v11, v9, v8

    long-to-int v5, v11

    iget-wide v14, v3, LD1/a;->a:J

    invoke-static {v14, v15}, LD1/a;->j(J)I

    move-result v8

    iget-wide v11, v3, LD1/a;->a:J

    invoke-static {v11, v12}, LD1/a;->h(J)I

    move-result v3

    invoke-static {v5, v8, v3}, LO3/y3;->e(III)I

    move-result v3

    and-long v5, v9, v6

    long-to-int v5, v5

    invoke-static {v11, v12}, LD1/a;->i(J)I

    move-result v6

    invoke-static {v11, v12}, LD1/a;->g(J)I

    move-result v7

    invoke-static {v5, v6, v7}, LO3/y3;->e(III)I

    move-result v13

    const/4 v12, 0x0

    const/4 v5, 0x0

    const/16 v6, 0xa

    move v11, v3

    move-wide v7, v14

    move v14, v5

    move v15, v6

    move-wide/from16 v16, v7

    invoke-static/range {v11 .. v17}, LD1/a;->a(IIIIIJ)J

    move-result-wide v5

    invoke-interface {v2, v5, v6}, Le1/K;->q(J)Le1/X;

    move-result-object v2

    iget v3, v2, Le1/X;->I:I

    iget v5, v2, Le1/X;->J:I

    new-instance v6, LR2/B;

    invoke-direct {v6, v2, v4}, LR2/B;-><init>(Le1/X;I)V

    sget-object v2, Ly4/t;->I:Ly4/t;

    invoke-interface {v1, v3, v5, v2, v6}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object v1

    return-object v1

    :pswitch_1
    move-object/from16 v1, p1

    check-cast v1, La0/c;

    move-object/from16 v2, p2

    check-cast v2, Lv0/r;

    move-object/from16 v4, p3

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const-string v5, "$this$item"

    invoke-static {v1, v5}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v1, v4, 0x11

    const/16 v5, 0x10

    if-eq v1, v5, :cond_7

    move v9, v11

    goto :goto_6

    :cond_7
    const/4 v9, 0x0

    :goto_6
    and-int/lit8 v1, v4, 0x1

    invoke-virtual {v2, v1, v9}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_8

    check-cast v12, Ljava/util/List;

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v1

    const-string v4, " exercises"

    invoke-static {v1, v4}, LA/f;->j(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v16

    sget-object v36, LO2/b;->i:Lr1/N;

    sget-object v1, LH0/n;->a:LH0/n;

    int-to-float v3, v3

    const/16 v4, 0x8

    int-to-float v4, v4

    invoke-static {v1, v3, v4}, Landroidx/compose/foundation/layout/b;->i(LH0/q;FF)LH0/q;

    move-result-object v17

    sget-wide v18, LX2/u1;->a:J

    const/16 v35, 0x0

    const/16 v38, 0x1b0

    const-wide/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const-wide/16 v25, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const-wide/16 v29, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v39, 0x0

    const v40, 0xfff8

    move-object/from16 v37, v2

    invoke-static/range {v16 .. v40}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    goto :goto_7

    :cond_8
    invoke-virtual {v2}, Lv0/r;->U()V

    :goto_7
    return-object v10

    :pswitch_2
    move-object/from16 v1, p1

    check-cast v1, LQ/x;

    move-object/from16 v7, p2

    check-cast v7, Lv0/r;

    move-object/from16 v3, p3

    check-cast v3, Ljava/lang/Integer;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v12, LY2/i;

    iget-object v1, v12, LY2/i;->d:Lv0/e0;

    invoke-virtual {v1}, Lv0/e0;->h()J

    move-result-wide v3

    iget-object v1, v12, LY2/i;->e:Lv0/e0;

    invoke-virtual {v1}, Lv0/e0;->h()J

    move-result-wide v5

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, LX2/r;->f(JJLv0/r;I)V

    return-object v10

    :pswitch_3
    move-object/from16 v4, p1

    check-cast v4, LQ/x;

    move-object/from16 v6, p2

    check-cast v6, Lv0/r;

    move-object/from16 v7, p3

    check-cast v7, Ljava/lang/Integer;

    invoke-static {v4, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v2, LH0/n;->a:LH0/n;

    int-to-float v3, v3

    const/16 v4, 0xe

    int-to-float v4, v4

    const/16 v18, 0x0

    const/16 v21, 0x2

    move-object/from16 v16, v2

    move/from16 v17, v3

    move/from16 v19, v3

    move/from16 v20, v4

    invoke-static/range {v16 .. v21}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v4

    sget-object v7, LY/i;->c:LY/d;

    sget-object v8, LH0/c;->U:LH0/f;

    const/4 v9, 0x0

    invoke-static {v7, v8, v6, v9}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v7

    iget-wide v8, v6, Lv0/r;->T:J

    invoke-static {v8, v9}, Ljava/lang/Long;->hashCode(J)I

    move-result v8

    invoke-virtual {v6}, Lv0/r;->l()Lv0/l0;

    move-result-object v9

    invoke-static {v4, v6}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v4

    sget-object v13, Lg1/k;->f:Lg1/j;

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v13, Lg1/j;->b:Lg1/i;

    invoke-virtual {v6}, Lv0/r;->d0()V

    iget-boolean v14, v6, Lv0/r;->S:Z

    if-eqz v14, :cond_9

    invoke-virtual {v6, v13}, Lv0/r;->k(LK4/a;)V

    goto :goto_8

    :cond_9
    invoke-virtual {v6}, Lv0/r;->n0()V

    :goto_8
    sget-object v13, Lg1/j;->f:Lg1/h;

    invoke-static {v13, v7, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v7, Lg1/j;->e:Lg1/h;

    invoke-static {v7, v9, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v7, Lg1/j;->g:Lg1/h;

    iget-boolean v9, v6, Lv0/r;->S:Z

    if-nez v9, :cond_a

    invoke-virtual {v6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v9, v13}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_b

    :cond_a
    invoke-static {v8, v6, v8, v7}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_b
    sget-object v7, Lg1/j;->d:Lg1/h;

    invoke-static {v7, v4, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const v4, -0x6f7afba9

    invoke-virtual {v6, v4}, Lv0/r;->Z(I)V

    check-cast v12, LV2/U0;

    iget-object v4, v12, LV2/U0;->b:Ljava/util/List;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v7, 0x0

    :goto_9
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_14

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v9, v7, 0x1

    if-ltz v7, :cond_13

    check-cast v8, Ljava/lang/String;

    if-nez v7, :cond_c

    const/4 v7, 0x0

    int-to-float v12, v7

    move/from16 v18, v12

    goto :goto_a

    :cond_c
    const/16 v7, 0xa

    int-to-float v7, v7

    move/from16 v18, v7

    :goto_a
    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v17, 0x0

    const/16 v21, 0xd

    move-object/from16 v16, v2

    invoke-static/range {v16 .. v21}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v7

    sget-object v12, LY/i;->a:LY/b;

    sget-object v13, LH0/c;->R:LH0/g;

    const/4 v14, 0x0

    invoke-static {v12, v13, v6, v14}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v12

    iget-wide v13, v6, Lv0/r;->T:J

    invoke-static {v13, v14}, Ljava/lang/Long;->hashCode(J)I

    move-result v13

    invoke-virtual {v6}, Lv0/r;->l()Lv0/l0;

    move-result-object v14

    invoke-static {v7, v6}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v7

    sget-object v16, Lg1/k;->f:Lg1/j;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v15, Lg1/j;->b:Lg1/i;

    invoke-virtual {v6}, Lv0/r;->d0()V

    iget-boolean v5, v6, Lv0/r;->S:Z

    if-eqz v5, :cond_d

    invoke-virtual {v6, v15}, Lv0/r;->k(LK4/a;)V

    goto :goto_b

    :cond_d
    invoke-virtual {v6}, Lv0/r;->n0()V

    :goto_b
    sget-object v5, Lg1/j;->f:Lg1/h;

    invoke-static {v5, v12, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v12, Lg1/j;->e:Lg1/h;

    invoke-static {v12, v14, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v14, Lg1/j;->g:Lg1/h;

    iget-boolean v1, v6, Lv0/r;->S:Z

    if-nez v1, :cond_e

    invoke-virtual {v6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v1, v11}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f

    :cond_e
    invoke-static {v13, v6, v13, v14}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_f
    sget-object v1, Lg1/j;->d:Lg1/h;

    invoke-static {v1, v7, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/4 v7, 0x1

    int-to-float v11, v7

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v17, 0x0

    const/16 v21, 0xd

    move-object/from16 v16, v2

    move/from16 v18, v11

    invoke-static/range {v16 .. v21}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v7

    invoke-static {v7, v3}, Landroidx/compose/foundation/layout/c;->l(LH0/q;F)LH0/q;

    move-result-object v7

    sget-object v11, Le0/g;->a:Le0/f;

    invoke-static {v7, v11}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v7

    move v11, v3

    move-object/from16 p2, v4

    sget-wide v3, LO2/a;->g:J

    sget-object v13, LO0/q;->a:LO0/L;

    invoke-static {v7, v3, v4, v13}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v3

    sget-object v4, LH0/c;->M:LH0/h;

    const/4 v7, 0x0

    invoke-static {v4, v7}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v4

    move-object/from16 p1, v8

    iget-wide v7, v6, Lv0/r;->T:J

    invoke-static {v7, v8}, Ljava/lang/Long;->hashCode(J)I

    move-result v7

    invoke-virtual {v6}, Lv0/r;->l()Lv0/l0;

    move-result-object v8

    invoke-static {v3, v6}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v3

    invoke-virtual {v6}, Lv0/r;->d0()V

    iget-boolean v13, v6, Lv0/r;->S:Z

    if-eqz v13, :cond_10

    invoke-virtual {v6, v15}, Lv0/r;->k(LK4/a;)V

    goto :goto_c

    :cond_10
    invoke-virtual {v6}, Lv0/r;->n0()V

    :goto_c
    invoke-static {v5, v4, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v12, v8, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v4, v6, Lv0/r;->S:Z

    if-nez v4, :cond_11

    invoke-virtual {v6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v4, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_12

    :cond_11
    invoke-static {v7, v6, v7, v14}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_12
    invoke-static {v1, v3, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v16

    const/16 v1, 0xb

    invoke-static {v1}, LO3/D;->b(I)J

    move-result-wide v20

    sget-wide v18, LO0/u;->b:J

    const/16 v36, 0x0

    const/16 v38, 0xd80

    const/16 v17, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const-wide/16 v25, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const-wide/16 v29, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v39, 0x0

    const v40, 0x1fff2

    move-object/from16 v37, v6

    invoke-static/range {v16 .. v40}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v1, 0x1

    invoke-virtual {v6, v1}, Lv0/r;->p(Z)V

    const/16 v1, 0xd

    invoke-static {v1}, LO3/D;->b(I)J

    move-result-wide v3

    const/16 v1, 0x13

    invoke-static {v1}, LO3/D;->b(I)J

    move-result-wide v29

    sget-wide v7, LO2/a;->i:J

    const/16 v1, 0xc

    int-to-float v1, v1

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v18, 0x0

    const/16 v21, 0xe

    move-object/from16 v16, v2

    move/from16 v17, v1

    invoke-static/range {v16 .. v21}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v1

    const/16 v5, 0x118

    int-to-float v5, v5

    invoke-static {v1, v5}, Landroidx/compose/foundation/layout/c;->o(LH0/q;F)LH0/q;

    move-result-object v17

    const/16 v36, 0x0

    const/16 v38, 0xc30

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const-wide/16 v25, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v39, 0x6

    const v40, 0x1fbf0

    move-object/from16 v16, p1

    move-wide/from16 v18, v7

    move-wide/from16 v20, v3

    move-object/from16 v37, v6

    invoke-static/range {v16 .. v40}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v1, 0x1

    invoke-virtual {v6, v1}, Lv0/r;->p(Z)V

    move-object/from16 v4, p2

    move v7, v9

    move v3, v11

    const/4 v5, 0x0

    move v11, v1

    goto/16 :goto_9

    :cond_13
    invoke-static {}, LP3/v5;->j()V

    const/4 v1, 0x0

    throw v1

    :cond_14
    move v1, v11

    const/4 v2, 0x0

    invoke-virtual {v6, v2}, Lv0/r;->p(Z)V

    invoke-virtual {v6, v1}, Lv0/r;->p(Z)V

    return-object v10

    :pswitch_4
    move-object/from16 v1, p1

    check-cast v1, La1/r;

    move-object/from16 v1, p2

    check-cast v1, La1/r;

    move-object/from16 v2, p3

    check-cast v2, LN0/b;

    iget-wide v1, v1, La1/r;->c:J

    check-cast v12, Lf0/U;

    iget-object v3, v12, Lf0/U;->J:Lf0/d0;

    invoke-interface {v3, v1, v2}, Lf0/d0;->c(J)V

    return-object v10

    :pswitch_5
    move-object/from16 v1, p1

    check-cast v1, LY/q;

    move-object/from16 v2, p2

    check-cast v2, Lv0/r;

    move-object/from16 v3, p3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const-string v5, "$this$BoxWithConstraints"

    invoke-static {v1, v5}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v5, v3, 0x6

    if-nez v5, :cond_16

    invoke-virtual {v2, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_15

    const/4 v5, 0x4

    goto :goto_d

    :cond_15
    const/4 v5, 0x2

    :goto_d
    or-int/2addr v3, v5

    :cond_16
    const/16 v5, 0x13

    and-int/2addr v5, v3

    const/16 v6, 0x12

    if-eq v5, v6, :cond_17

    const/4 v5, 0x1

    :goto_e
    const/4 v6, 0x1

    goto :goto_f

    :cond_17
    const/4 v5, 0x0

    goto :goto_e

    :goto_f
    and-int/2addr v3, v6

    invoke-virtual {v2, v3, v5}, Lv0/r;->R(IZ)Z

    move-result v3

    if-eqz v3, :cond_19

    invoke-interface {v1}, LY/q;->b()F

    move-result v3

    const/high16 v5, 0x43c40000    # 392.0f

    div-float/2addr v3, v5

    invoke-interface {v1}, LY/q;->a()F

    move-result v1

    const v5, 0x445f8000    # 894.0f

    div-float/2addr v1, v5

    invoke-static {v3, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const v3, 0x3f4ccccd    # 0.8f

    invoke-static {v1, v3}, LO3/y3;->a(FF)F

    move-result v1

    const v3, 0x3f7ae148    # 0.98f

    cmpg-float v3, v1, v3

    sget-object v5, LH2/a;->a:LD0/g;

    if-gez v3, :cond_18

    const v3, 0x48e02820    # 459073.0f

    invoke-virtual {v2, v3}, Lv0/r;->Z(I)V

    sget-object v3, Lh1/n0;->h:Lv0/U0;

    check-cast v12, LD1/c;

    invoke-interface {v12}, LD1/c;->j()F

    move-result v5

    mul-float/2addr v5, v1

    invoke-interface {v12}, LD1/c;->L()F

    move-result v1

    new-instance v6, LD1/d;

    invoke-direct {v6, v5, v1}, LD1/d;-><init>(FF)V

    invoke-virtual {v3, v6}, Lv0/U0;->a(Ljava/lang/Object;)Lq/u0;

    move-result-object v1

    new-instance v3, LB4/b;

    invoke-direct {v3, v4}, LB4/b;-><init>(I)V

    const v4, 0x3203a35e

    invoke-static {v4, v3, v2}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v3

    const/16 v4, 0x38

    invoke-static {v1, v3, v2, v4}, Lv0/b;->a(Lq/u0;LK4/e;Lv0/r;I)V

    const/4 v1, 0x0

    invoke-virtual {v2, v1}, Lv0/r;->p(Z)V

    goto :goto_10

    :cond_18
    const/4 v1, 0x0

    const v3, 0x48e2201e

    invoke-virtual {v2, v3}, Lv0/r;->Z(I)V

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v5, v2, v3}, LD0/g;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v2, v1}, Lv0/r;->p(Z)V

    goto :goto_10

    :cond_19
    invoke-virtual {v2}, Lv0/r;->U()V

    :goto_10
    return-object v10

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
