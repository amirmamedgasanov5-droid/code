.class public final synthetic LV2/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lv0/Y;

.field public final synthetic K:Ljava/lang/Object;

.field public final synthetic L:Ljava/lang/Object;

.field public final synthetic M:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(LK4/a;LK4/a;LK4/a;Lv0/Y;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    iput v0, p0, LV2/h;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LV2/h;->K:Ljava/lang/Object;

    iput-object p2, p0, LV2/h;->L:Ljava/lang/Object;

    iput-object p3, p0, LV2/h;->M:Ljava/lang/Object;

    iput-object p4, p0, LV2/h;->J:Lv0/Y;

    return-void
.end method

.method public synthetic constructor <init>(LU4/w;Landroid/content/Context;Lv0/Y;Lv0/Y;)V
    .locals 1

    .line 2
    const/4 v0, 0x1

    iput v0, p0, LV2/h;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LV2/h;->K:Ljava/lang/Object;

    iput-object p2, p0, LV2/h;->L:Ljava/lang/Object;

    iput-object p3, p0, LV2/h;->J:Lv0/Y;

    iput-object p4, p0, LV2/h;->M:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 53

    move-object/from16 v0, p0

    sget-object v1, Lx4/n;->a:Lx4/n;

    const-string v3, ""

    iget-object v4, v0, LV2/h;->M:Ljava/lang/Object;

    const-string v7, " open"

    sget-object v10, Lv0/n;->a:Lv0/U;

    iget-object v11, v0, LV2/h;->L:Ljava/lang/Object;

    iget-object v12, v0, LV2/h;->K:Ljava/lang/Object;

    const/4 v13, 0x6

    sget-object v14, LH0/n;->a:LH0/n;

    const/4 v2, 0x2

    const/4 v15, 0x3

    const/4 v5, 0x1

    iget v6, v0, LV2/h;->I:I

    packed-switch v6, :pswitch_data_0

    move-object/from16 v6, p1

    check-cast v6, Lv0/r;

    move-object/from16 v17, p2

    check-cast v17, Ljava/lang/Integer;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Integer;->intValue()I

    move-result v17

    and-int/lit8 v8, v17, 0x3

    if-eq v8, v2, :cond_0

    move v8, v5

    goto :goto_0

    :cond_0
    const/4 v8, 0x0

    :goto_0
    and-int/lit8 v2, v17, 0x1

    invoke-virtual {v6, v2, v8}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_2e

    const/16 v2, 0x10

    int-to-float v8, v2

    invoke-static {v8}, LY/i;->g(F)LY/g;

    move-result-object v2

    sget-object v15, LH0/c;->U:LH0/f;

    invoke-static {v2, v15, v6, v13}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v2

    move-object/from16 v44, v10

    iget-wide v9, v6, Lv0/r;->T:J

    invoke-static {v9, v10}, Ljava/lang/Long;->hashCode(J)I

    move-result v9

    invoke-virtual {v6}, Lv0/r;->l()Lv0/l0;

    move-result-object v10

    invoke-static {v14, v6}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v5

    sget-object v17, Lg1/k;->f:Lg1/j;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v13, Lg1/j;->b:Lg1/i;

    invoke-virtual {v6}, Lv0/r;->d0()V

    move-object/from16 v45, v3

    iget-boolean v3, v6, Lv0/r;->S:Z

    if-eqz v3, :cond_1

    invoke-virtual {v6, v13}, Lv0/r;->k(LK4/a;)V

    goto :goto_1

    :cond_1
    invoke-virtual {v6}, Lv0/r;->n0()V

    :goto_1
    sget-object v3, Lg1/j;->f:Lg1/h;

    invoke-static {v3, v2, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v2, Lg1/j;->e:Lg1/h;

    invoke-static {v2, v10, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v10, Lg1/j;->g:Lg1/h;

    move-object/from16 v46, v1

    iget-boolean v1, v6, Lv0/r;->S:Z

    if-nez v1, :cond_2

    invoke-virtual {v6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v47, v4

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v1, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_2

    :cond_2
    move-object/from16 v47, v4

    :goto_2
    invoke-static {v9, v6, v9, v10}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_3
    sget-object v1, Lg1/j;->d:Lg1/h;

    invoke-static {v1, v5, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v4, LJ2/d;->a:Lv0/g0;

    invoke-virtual {v4}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v14, v5}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v9

    const/16 v5, 0x14

    int-to-float v5, v5

    move-object/from16 v48, v7

    invoke-static {v5}, Le0/g;->b(F)Le0/f;

    move-result-object v7

    invoke-static {v9, v7}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v7

    move-object v9, v11

    move-object/from16 v49, v12

    sget-wide v11, LV2/S0;->a:J

    move/from16 v50, v5

    sget-object v5, LO0/q;->a:LO0/L;

    invoke-static {v7, v11, v12, v5}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v7

    invoke-static {v7, v8}, Landroidx/compose/foundation/layout/b;->h(LH0/q;F)LH0/q;

    move-result-object v7

    const/16 v11, 0xa

    int-to-float v11, v11

    invoke-static {v11}, LY/i;->g(F)LY/g;

    move-result-object v11

    const/4 v12, 0x6

    invoke-static {v11, v15, v6, v12}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v11

    move-object v12, v14

    move-object/from16 v51, v15

    iget-wide v14, v6, Lv0/r;->T:J

    invoke-static {v14, v15}, Ljava/lang/Long;->hashCode(J)I

    move-result v14

    invoke-virtual {v6}, Lv0/r;->l()Lv0/l0;

    move-result-object v15

    invoke-static {v7, v6}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v7

    invoke-virtual {v6}, Lv0/r;->d0()V

    move/from16 v52, v8

    iget-boolean v8, v6, Lv0/r;->S:Z

    if-eqz v8, :cond_4

    invoke-virtual {v6, v13}, Lv0/r;->k(LK4/a;)V

    goto :goto_3

    :cond_4
    invoke-virtual {v6}, Lv0/r;->n0()V

    :goto_3
    invoke-static {v3, v11, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v2, v15, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v2, v6, Lv0/r;->S:Z

    if-nez v2, :cond_5

    invoke-virtual {v6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    :cond_5
    invoke-static {v14, v6, v14, v10}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_6
    invoke-static {v1, v7, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    if-eqz v4, :cond_7

    const-string v1, "guest login: on"

    :goto_4
    move-object/from16 v17, v1

    goto :goto_5

    :cond_7
    const-string v1, "guest login: off"

    goto :goto_4

    :goto_5
    sget-object v37, LO2/b;->f:Lr1/N;

    if-eqz v4, :cond_8

    sget-wide v1, LO2/a;->g:J

    :goto_6
    move-wide/from16 v19, v1

    goto :goto_7

    :cond_8
    sget-wide v1, LO2/a;->j:J

    goto :goto_6

    :goto_7
    const/16 v36, 0x0

    const/16 v39, 0x0

    const/16 v18, 0x0

    const-wide/16 v21, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const-wide/16 v26, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const-wide/16 v30, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v40, 0x0

    const v41, 0xfffa

    move-object/from16 v38, v6

    invoke-static/range {v17 .. v41}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    if-eqz v4, :cond_9

    const-string v1, "tap to turn off"

    :goto_8
    move-object/from16 v17, v1

    goto :goto_9

    :cond_9
    const-string v1, "tap to turn on"

    goto :goto_8

    :goto_9
    move-object/from16 v1, v49

    check-cast v1, LU4/w;

    invoke-virtual {v6, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    move-object v11, v9

    check-cast v11, Landroid/content/Context;

    invoke-virtual {v6, v11}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    or-int/2addr v2, v3

    invoke-virtual {v6, v4}, Lv0/r;->g(Z)Z

    move-result v3

    or-int/2addr v2, v3

    invoke-virtual {v6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v2, :cond_a

    move-object/from16 v2, v44

    if-ne v3, v2, :cond_b

    goto :goto_a

    :cond_a
    move-object/from16 v2, v44

    :goto_a
    new-instance v3, LV2/C0;

    invoke-direct {v3, v1, v11, v4}, LV2/C0;-><init>(LU4/w;Landroid/content/Context;Z)V

    invoke-virtual {v6, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_b
    move-object/from16 v19, v3

    check-cast v19, LK4/a;

    const/16 v21, 0x0

    const/16 v22, 0x2

    const/16 v18, 0x0

    move-object/from16 v20, v6

    invoke-static/range {v17 .. v22}, LV2/S0;->a(Ljava/lang/String;ZLK4/a;Lv0/r;II)V

    const/4 v3, 0x1

    invoke-virtual {v6, v3}, Lv0/r;->p(Z)V

    iget-object v3, v0, LV2/h;->J:Lv0/Y;

    invoke-interface {v3}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    const-string v7, "open"

    if-eqz v4, :cond_f

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_c

    goto :goto_c

    :cond_c
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    const/4 v9, 0x0

    :cond_d
    :goto_b
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_10

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, LV2/T0;

    iget-object v10, v10, LV2/T0;->f:Ljava/lang/String;

    invoke-virtual {v10, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_d

    const/4 v10, 0x1

    add-int/2addr v9, v10

    if-ltz v9, :cond_e

    goto :goto_b

    :cond_e
    invoke-static {}, LP3/v5;->i()V

    const/4 v10, 0x0

    throw v10

    :cond_f
    :goto_c
    const/4 v9, 0x0

    :cond_10
    sget-object v8, LH0/c;->S:LH0/g;

    const/16 v10, 0xc

    int-to-float v13, v10

    invoke-static {v13}, LY/i;->g(F)LY/g;

    move-result-object v14

    const/16 v15, 0x36

    invoke-static {v14, v8, v6, v15}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v8

    iget-wide v14, v6, Lv0/r;->T:J

    invoke-static {v14, v15}, Ljava/lang/Long;->hashCode(J)I

    move-result v14

    invoke-virtual {v6}, Lv0/r;->l()Lv0/l0;

    move-result-object v15

    invoke-static {v12, v6}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v10

    sget-object v17, Lg1/k;->f:Lg1/j;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lg1/j;->b:Lg1/i;

    invoke-virtual {v6}, Lv0/r;->d0()V

    move/from16 v43, v13

    iget-boolean v13, v6, Lv0/r;->S:Z

    if-eqz v13, :cond_11

    invoke-virtual {v6, v0}, Lv0/r;->k(LK4/a;)V

    goto :goto_d

    :cond_11
    invoke-virtual {v6}, Lv0/r;->n0()V

    :goto_d
    sget-object v0, Lg1/j;->f:Lg1/h;

    invoke-static {v0, v8, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v0, Lg1/j;->e:Lg1/h;

    invoke-static {v0, v15, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v0, Lg1/j;->g:Lg1/h;

    iget-boolean v8, v6, Lv0/r;->S:Z

    if-nez v8, :cond_12

    invoke-virtual {v6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v8, v13}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_13

    :cond_12
    invoke-static {v14, v6, v14, v0}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_13
    sget-object v0, Lg1/j;->d:Lg1/h;

    invoke-static {v0, v10, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v8, v48

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v17

    sget-object v37, LO2/b;->f:Lr1/N;

    sget-wide v19, LO2/a;->g:J

    const/16 v36, 0x0

    const/16 v39, 0x0

    const/16 v18, 0x0

    const-wide/16 v21, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const-wide/16 v26, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const-wide/16 v30, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v40, 0x0

    const v41, 0xfffa

    move-object/from16 v38, v6

    invoke-static/range {v17 .. v41}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-virtual {v6, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual {v6, v11}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v8

    or-int/2addr v0, v8

    invoke-virtual {v6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-nez v0, :cond_14

    if-ne v8, v2, :cond_15

    :cond_14
    new-instance v8, LL2/o;

    const/4 v0, 0x3

    invoke-direct {v8, v1, v11, v3, v0}, LL2/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v6, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_15
    move-object/from16 v19, v8

    check-cast v19, LK4/a;

    const-string v17, "refresh"

    const/16 v18, 0x0

    const/16 v21, 0x6

    const/16 v22, 0x2

    move-object/from16 v20, v6

    invoke-static/range {v17 .. v22}, LV2/S0;->a(Ljava/lang/String;ZLK4/a;Lv0/r;II)V

    const/4 v0, 0x1

    invoke-virtual {v6, v0}, Lv0/r;->p(Z)V

    if-eqz v4, :cond_2d

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_16

    goto/16 :goto_1c

    :cond_16
    const v0, 0x66bd652a

    invoke-virtual {v6, v0}, Lv0/r;->Z(I)V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LV2/T0;

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-static {v12, v8}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v9

    invoke-static/range {v50 .. v50}, Le0/g;->b(F)Le0/f;

    move-result-object v10

    invoke-static {v9, v10}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v9

    sget-wide v13, LV2/S0;->a:J

    invoke-static {v9, v13, v14, v5}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v9

    move/from16 v10, v52

    invoke-static {v9, v10}, Landroidx/compose/foundation/layout/b;->h(LH0/q;F)LH0/q;

    move-result-object v9

    const/16 v13, 0x8

    int-to-float v14, v13

    invoke-static {v14}, LY/i;->g(F)LY/g;

    move-result-object v13

    move-object/from16 v14, v51

    const/4 v15, 0x6

    invoke-static {v13, v14, v6, v15}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v13

    move-object v15, v9

    iget-wide v8, v6, Lv0/r;->T:J

    invoke-static {v8, v9}, Ljava/lang/Long;->hashCode(J)I

    move-result v8

    invoke-virtual {v6}, Lv0/r;->l()Lv0/l0;

    move-result-object v9

    invoke-static {v15, v6}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v15

    sget-object v16, Lg1/k;->f:Lg1/j;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object/from16 v16, v0

    sget-object v0, Lg1/j;->b:Lg1/i;

    invoke-virtual {v6}, Lv0/r;->d0()V

    move-object/from16 v42, v5

    iget-boolean v5, v6, Lv0/r;->S:Z

    if-eqz v5, :cond_17

    invoke-virtual {v6, v0}, Lv0/r;->k(LK4/a;)V

    goto :goto_f

    :cond_17
    invoke-virtual {v6}, Lv0/r;->n0()V

    :goto_f
    sget-object v0, Lg1/j;->f:Lg1/h;

    invoke-static {v0, v13, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v0, Lg1/j;->e:Lg1/h;

    invoke-static {v0, v9, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v0, Lg1/j;->g:Lg1/h;

    iget-boolean v5, v6, Lv0/r;->S:Z

    if-nez v5, :cond_18

    invoke-virtual {v6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v5, v9}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_19

    :cond_18
    invoke-static {v8, v6, v8, v0}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_19
    sget-object v0, Lg1/j;->d:Lg1/h;

    invoke-static {v0, v15, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-object v0, v4, LV2/T0;->b:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u00b7 "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v4, LV2/T0;->c:Ljava/lang/String;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v9, 0x2

    new-array v13, v9, [C

    fill-array-data v13, :array_0

    const-string v9, "<this>"

    invoke-static {v5, v9}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v9

    const/4 v15, 0x1

    sub-int/2addr v9, v15

    const/4 v8, 0x0

    const/16 v17, 0x0

    :goto_10
    if-gt v8, v9, :cond_1e

    if-nez v17, :cond_1a

    move v15, v8

    goto :goto_11

    :cond_1a
    move v15, v9

    :goto_11
    invoke-virtual {v5, v15}, Ljava/lang/String;->charAt(I)C

    move-result v15

    invoke-static {v13, v15}, Ly4/k;->b([CC)Z

    move-result v15

    if-nez v17, :cond_1c

    if-nez v15, :cond_1b

    const/4 v15, 0x1

    const/16 v17, 0x1

    goto :goto_10

    :cond_1b
    const/16 v18, 0x1

    add-int/lit8 v8, v8, 0x1

    :goto_12
    move/from16 v15, v18

    goto :goto_10

    :cond_1c
    const/16 v18, 0x1

    if-nez v15, :cond_1d

    goto :goto_13

    :cond_1d
    add-int/lit8 v9, v9, -0x1

    goto :goto_12

    :cond_1e
    move/from16 v18, v15

    :goto_13
    add-int/lit8 v9, v9, 0x1

    invoke-virtual {v5, v8, v9}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v17

    const/16 v5, 0xd

    invoke-static {v5}, LO3/D;->b(I)J

    move-result-wide v21

    sget-wide v8, LO2/a;->j:J

    const/16 v37, 0x0

    const/16 v39, 0xc00

    const/16 v18, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const-wide/16 v26, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const-wide/16 v30, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x1

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v40, 0xc00

    const v41, 0x1dff2

    move-wide/from16 v19, v8

    move-object/from16 v38, v6

    invoke-static/range {v17 .. v41}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    iget-object v5, v4, LV2/T0;->g:Ljava/lang/String;

    const/16 v13, 0x10

    invoke-static {v13, v5}, LS4/j;->x(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/16 v15, 0x54

    const/16 v13, 0x20

    invoke-static {v5, v15, v13}, LS4/q;->g(Ljava/lang/String;CC)Ljava/lang/String;

    move-result-object v5

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v4, LV2/T0;->f:Ljava/lang/String;

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v17

    const/16 v5, 0xc

    invoke-static {v5}, LO3/D;->b(I)J

    move-result-wide v21

    invoke-virtual {v0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1f

    sget-wide v8, LO2/a;->g:J

    :cond_1f
    move-wide/from16 v19, v8

    const/16 v37, 0x0

    const/16 v39, 0xc00

    const/16 v18, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const-wide/16 v26, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const-wide/16 v30, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v40, 0x0

    const v41, 0x1fff2

    move-object/from16 v38, v6

    invoke-static/range {v17 .. v41}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/16 v5, 0xf

    invoke-static {v5}, LO3/D;->b(I)J

    move-result-wide v21

    const/16 v8, 0x15

    invoke-static {v8}, LO3/D;->b(I)J

    move-result-wide v30

    sget-wide v19, LO2/a;->i:J

    iget-object v8, v4, LV2/T0;->d:Ljava/lang/String;

    move-object/from16 v17, v8

    const/16 v37, 0x0

    const/16 v39, 0xc00

    const/16 v18, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const-wide/16 v26, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v40, 0x6

    const v41, 0x1fbf2

    move-object/from16 v38, v6

    invoke-static/range {v17 .. v41}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    iget-object v8, v4, LV2/T0;->e:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    const v13, -0x391cab90

    if-lez v9, :cond_20

    const v9, -0x385e99ea

    invoke-virtual {v6, v9}, Lv0/r;->Z(I)V

    const/16 v9, 0xc

    invoke-static {v9}, LO3/D;->b(I)J

    move-result-wide v21

    sget-wide v19, LO2/a;->g:J

    const/16 v37, 0x0

    const/16 v39, 0xc06

    const-string v17, "answer"

    const/16 v18, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const-wide/16 v26, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const-wide/16 v30, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v40, 0x0

    const v41, 0x1fff2

    move-object/from16 v38, v6

    invoke-static/range {v17 .. v41}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-static {v5}, LO3/D;->b(I)J

    move-result-wide v21

    const/16 v5, 0x15

    invoke-static {v5}, LO3/D;->b(I)J

    move-result-wide v30

    sget-wide v19, LO0/u;->c:J

    const/16 v37, 0x0

    const/16 v39, 0xd80

    const/16 v18, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const-wide/16 v26, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v40, 0x6

    const v41, 0x1fbf2

    move-object/from16 v17, v8

    move-object/from16 v38, v6

    invoke-static/range {v17 .. v41}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v5, 0x0

    :goto_14
    invoke-virtual {v6, v5}, Lv0/r;->p(Z)V

    goto :goto_15

    :cond_20
    const/4 v5, 0x0

    const/16 v9, 0xc

    invoke-virtual {v6, v13}, Lv0/r;->Z(I)V

    goto :goto_14

    :goto_15
    const-string v5, "closed"

    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2b

    const v0, -0x385a1eac

    invoke-virtual {v6, v0}, Lv0/r;->Z(I)V

    move-object/from16 v0, v47

    check-cast v0, Lv0/Y;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map;

    iget-object v8, v4, LV2/T0;->a:Ljava/lang/String;

    invoke-interface {v5, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-nez v5, :cond_21

    move-object/from16 v5, v45

    :cond_21
    invoke-virtual {v6, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v8

    invoke-virtual {v6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v13

    if-nez v8, :cond_23

    if-ne v13, v2, :cond_22

    goto :goto_16

    :cond_22
    const/16 v8, 0x15

    goto :goto_17

    :cond_23
    :goto_16
    new-instance v13, LL2/n;

    const/16 v8, 0x15

    invoke-direct {v13, v0, v8, v4}, LL2/n;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v6, v13}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_17
    move-object/from16 v18, v13

    check-cast v18, LK4/c;

    const-string v19, "write a reply"

    const/16 v20, 0x3c

    const/16 v22, 0xd80

    const/16 v23, 0x0

    move-object/from16 v17, v5

    move-object/from16 v21, v6

    invoke-static/range {v17 .. v23}, LV2/S0;->c(Ljava/lang/String;LK4/c;Ljava/lang/String;ILv0/r;II)V

    invoke-static/range {v43 .. v43}, LY/i;->g(F)LY/g;

    move-result-object v13

    sget-object v15, LH0/c;->R:LH0/g;

    const/4 v8, 0x6

    invoke-static {v13, v15, v6, v8}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v13

    move/from16 v52, v10

    iget-wide v9, v6, Lv0/r;->T:J

    invoke-static {v9, v10}, Ljava/lang/Long;->hashCode(J)I

    move-result v8

    invoke-virtual {v6}, Lv0/r;->l()Lv0/l0;

    move-result-object v9

    invoke-static {v12, v6}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v10

    sget-object v15, Lg1/k;->f:Lg1/j;

    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v15, Lg1/j;->b:Lg1/i;

    invoke-virtual {v6}, Lv0/r;->d0()V

    move-object/from16 v25, v7

    iget-boolean v7, v6, Lv0/r;->S:Z

    if-eqz v7, :cond_24

    invoke-virtual {v6, v15}, Lv0/r;->k(LK4/a;)V

    goto :goto_18

    :cond_24
    invoke-virtual {v6}, Lv0/r;->n0()V

    :goto_18
    sget-object v7, Lg1/j;->f:Lg1/h;

    invoke-static {v7, v13, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v7, Lg1/j;->e:Lg1/h;

    invoke-static {v7, v9, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v7, Lg1/j;->g:Lg1/h;

    iget-boolean v9, v6, Lv0/r;->S:Z

    if-nez v9, :cond_25

    invoke-virtual {v6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v9, v13}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_26

    :cond_25
    invoke-static {v8, v6, v8, v7}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_26
    sget-object v7, Lg1/j;->d:Lg1/h;

    invoke-static {v7, v10, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v5}, LS4/j;->r(Ljava/lang/CharSequence;)Z

    move-result v7

    const/4 v8, 0x1

    xor-int/2addr v7, v8

    invoke-virtual {v6, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v8

    invoke-virtual {v6, v11}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v9

    or-int/2addr v8, v9

    invoke-virtual {v6, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v9

    or-int/2addr v8, v9

    invoke-virtual {v6, v5}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v9

    or-int/2addr v8, v9

    invoke-virtual {v6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-nez v8, :cond_27

    if-ne v9, v2, :cond_28

    :cond_27
    new-instance v9, LE0/b;

    move-object/from16 v18, v9

    move-object/from16 v19, v1

    move-object/from16 v20, v0

    move-object/from16 v21, v4

    move-object/from16 v22, v11

    move-object/from16 v23, v5

    move-object/from16 v24, v3

    invoke-direct/range {v18 .. v24}, LE0/b;-><init>(LU4/w;Lv0/Y;LV2/T0;Landroid/content/Context;Ljava/lang/String;Lv0/Y;)V

    invoke-virtual {v6, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_28
    move-object/from16 v19, v9

    check-cast v19, LK4/a;

    const/16 v21, 0x6

    const/16 v22, 0x0

    const-string v17, "reply"

    move/from16 v18, v7

    move-object/from16 v20, v6

    invoke-static/range {v17 .. v22}, LV2/S0;->a(Ljava/lang/String;ZLK4/a;Lv0/r;II)V

    invoke-virtual {v6, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual {v6, v11}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    or-int/2addr v0, v5

    invoke-virtual {v6, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    or-int/2addr v0, v5

    invoke-virtual {v6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v0, :cond_29

    if-ne v5, v2, :cond_2a

    :cond_29
    new-instance v5, LR/J;

    const/16 v23, 0x3

    move-object/from16 v18, v5

    move-object/from16 v19, v1

    move-object/from16 v20, v11

    move-object/from16 v21, v4

    move-object/from16 v22, v3

    invoke-direct/range {v18 .. v23}, LR/J;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Lv0/Y;I)V

    invoke-virtual {v6, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2a
    move-object/from16 v19, v5

    check-cast v19, LK4/a;

    const-string v17, "close"

    const/16 v18, 0x0

    const/16 v21, 0x6

    const/16 v22, 0x2

    move-object/from16 v20, v6

    invoke-static/range {v17 .. v22}, LV2/S0;->a(Ljava/lang/String;ZLK4/a;Lv0/r;II)V

    const/4 v0, 0x1

    invoke-virtual {v6, v0}, Lv0/r;->p(Z)V

    const/4 v4, 0x0

    :goto_19
    invoke-virtual {v6, v4}, Lv0/r;->p(Z)V

    goto :goto_1a

    :cond_2b
    move-object/from16 v25, v7

    move/from16 v52, v10

    const/4 v0, 0x1

    const/4 v4, 0x0

    invoke-virtual {v6, v13}, Lv0/r;->Z(I)V

    goto :goto_19

    :goto_1a
    invoke-virtual {v6, v0}, Lv0/r;->p(Z)V

    move-object/from16 v51, v14

    move-object/from16 v0, v16

    move-object/from16 v7, v25

    move-object/from16 v5, v42

    goto/16 :goto_e

    :cond_2c
    const/4 v4, 0x0

    invoke-virtual {v6, v4}, Lv0/r;->p(Z)V

    :goto_1b
    const/4 v0, 0x1

    goto :goto_1d

    :cond_2d
    :goto_1c
    const v0, 0x66bae39c

    invoke-virtual {v6, v0}, Lv0/r;->Z(I)V

    const/16 v0, 0xe

    invoke-static {v0}, LO3/D;->b(I)J

    move-result-wide v21

    sget-wide v19, LO2/a;->j:J

    const/16 v37, 0x0

    const/16 v39, 0xc06

    const-string v17, "no messages yet"

    const/16 v18, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const-wide/16 v26, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const-wide/16 v30, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v40, 0x0

    const v41, 0x1fff2

    move-object/from16 v38, v6

    invoke-static/range {v17 .. v41}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v0, 0x0

    invoke-virtual {v6, v0}, Lv0/r;->p(Z)V

    goto :goto_1b

    :goto_1d
    invoke-virtual {v6, v0}, Lv0/r;->p(Z)V

    goto :goto_1e

    :cond_2e
    move-object/from16 v46, v1

    invoke-virtual {v6}, Lv0/r;->U()V

    :goto_1e
    return-object v46

    :pswitch_0
    move-object/from16 v46, v1

    move-object/from16 v45, v3

    move-object/from16 v47, v4

    move-object v8, v7

    move-object v2, v10

    move-object v9, v11

    move-object/from16 v49, v12

    move-object v12, v14

    const/4 v0, 0x0

    const/4 v10, 0x0

    move-object/from16 v1, p1

    check-cast v1, Lv0/r;

    move-object/from16 v3, p2

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v4, 0x3

    and-int/2addr v4, v3

    const/4 v5, 0x2

    if-eq v4, v5, :cond_2f

    const/4 v0, 0x1

    const/4 v15, 0x1

    goto :goto_1f

    :cond_2f
    move v15, v0

    const/4 v0, 0x1

    :goto_1f
    and-int/2addr v3, v0

    invoke-virtual {v1, v3, v15}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_37

    const/16 v0, 0xe

    int-to-float v0, v0

    invoke-static {v0}, LY/i;->g(F)LY/g;

    move-result-object v0

    sget-object v3, LH0/c;->U:LH0/f;

    const/4 v4, 0x6

    invoke-static {v0, v3, v1, v4}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v0

    iget-wide v3, v1, Lv0/r;->T:J

    invoke-static {v3, v4}, Ljava/lang/Long;->hashCode(J)I

    move-result v3

    invoke-virtual {v1}, Lv0/r;->l()Lv0/l0;

    move-result-object v4

    invoke-static {v12, v1}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v5

    sget-object v6, Lg1/k;->f:Lg1/j;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lg1/j;->b:Lg1/i;

    invoke-virtual {v1}, Lv0/r;->d0()V

    iget-boolean v7, v1, Lv0/r;->S:Z

    if-eqz v7, :cond_30

    invoke-virtual {v1, v6}, Lv0/r;->k(LK4/a;)V

    goto :goto_20

    :cond_30
    invoke-virtual {v1}, Lv0/r;->n0()V

    :goto_20
    sget-object v6, Lg1/j;->f:Lg1/h;

    invoke-static {v6, v0, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v0, Lg1/j;->e:Lg1/h;

    invoke-static {v0, v4, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v0, Lg1/j;->g:Lg1/h;

    iget-boolean v4, v1, Lv0/r;->S:Z

    if-nez v4, :cond_31

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v4, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_32

    :cond_31
    invoke-static {v3, v1, v3, v0}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_32
    sget-object v0, Lg1/j;->d:Lg1/h;

    invoke-static {v0, v5, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const-string v12, "record single reps of squats, curls and others with the phone in your pocket, then check how accurate the auto count is."

    move-object/from16 v14, v49

    check-cast v14, LK4/a;

    const-string v11, "rep movements"

    const-string v13, ""

    const/16 v16, 0x1b6

    move-object v15, v1

    invoke-static/range {v11 .. v16}, LV2/H;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;LK4/a;Lv0/r;I)V

    move-object/from16 v0, p0

    iget-object v3, v0, LV2/h;->J:Lv0/Y;

    invoke-interface {v3}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    if-eqz v3, :cond_33

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    invoke-static {v3, v8}, LA/f;->j(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_21

    :cond_33
    move-object v3, v10

    :goto_21
    if-nez v3, :cond_34

    move-object/from16 v3, v45

    :cond_34
    const-string v7, "support inbox"

    move-object v10, v9

    check-cast v10, LK4/a;

    const-string v8, "read messages from users and answer them. users see your answer in the app."

    const/16 v12, 0x36

    move-object v9, v3

    move-object v11, v1

    invoke-static/range {v7 .. v12}, LV2/H;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;LK4/a;Lv0/r;I)V

    sget-object v3, LI2/a;->a:Lv0/g0;

    invoke-virtual {v3}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    move-object/from16 v4, v47

    check-cast v4, LK4/a;

    invoke-virtual {v1, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v5, :cond_35

    if-ne v6, v2, :cond_36

    :cond_35
    new-instance v6, LM2/f;

    const/16 v2, 0x8

    invoke-direct {v6, v4, v2}, LM2/f;-><init>(LK4/a;I)V

    invoke-virtual {v1, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_36
    check-cast v6, LK4/a;

    const/16 v2, 0x36

    invoke-static {v3, v6, v1, v2}, LV2/H;->d(ZLK4/a;Lv0/r;I)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lv0/r;->p(Z)V

    goto :goto_22

    :cond_37
    move-object/from16 v0, p0

    invoke-virtual {v1}, Lv0/r;->U()V

    :goto_22
    return-object v46

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch

    :array_0
    .array-data 2
        0x20s
        0xb7s
    .end array-data
.end method
