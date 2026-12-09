.class public final synthetic LP2/v;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:Ljava/lang/Object;

.field public final synthetic L:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;LP2/j0;Lv0/d0;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    iput v0, p0, LP2/v;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LP2/v;->K:Ljava/lang/Object;

    iput-object p2, p0, LP2/v;->L:Ljava/lang/Object;

    iput-object p3, p0, LP2/v;->J:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    .line 2
    iput p4, p0, LP2/v;->I:I

    iput-object p1, p0, LP2/v;->K:Ljava/lang/Object;

    iput-object p2, p0, LP2/v;->J:Ljava/lang/Object;

    iput-object p3, p0, LP2/v;->L:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 51

    move-object/from16 v1, p0

    iget v0, v1, LP2/v;->I:I

    packed-switch v0, :pswitch_data_0

    move-object/from16 v0, p1

    check-cast v0, La1/r;

    move-object/from16 v2, p2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    const-string v3, "change"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, La1/r;->a()V

    new-instance v0, LV2/o0;

    iget-object v3, v1, LP2/v;->J:Ljava/lang/Object;

    check-cast v3, LR/c;

    iget-object v4, v1, LP2/v;->L:Ljava/lang/Object;

    check-cast v4, Lv0/c0;

    const/4 v5, 0x0

    invoke-direct {v0, v3, v2, v4, v5}, LV2/o0;-><init>(LR/c;FLv0/c0;LB4/d;)V

    const/4 v2, 0x3

    iget-object v3, v1, LP2/v;->K:Ljava/lang/Object;

    check-cast v3, LU4/w;

    invoke-static {v3, v5, v5, v0, v2}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_0
    move-object/from16 v0, p1

    check-cast v0, Lv0/r;

    move-object/from16 v2, p2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    and-int/lit8 v3, v2, 0x3

    const/4 v15, 0x0

    const/4 v4, 0x2

    const/4 v6, 0x1

    if-eq v3, v4, :cond_0

    move v3, v6

    goto :goto_0

    :cond_0
    move v3, v15

    :goto_0
    and-int/2addr v2, v6

    invoke-virtual {v0, v2, v3}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_12

    const/16 v2, 0x12

    int-to-float v2, v2

    invoke-static {v2}, LY/i;->g(F)LY/g;

    move-result-object v2

    sget-object v7, LH0/n;->a:LH0/n;

    sget-object v3, LH0/c;->U:LH0/f;

    const/4 v4, 0x6

    invoke-static {v2, v3, v0, v4}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v2

    iget-wide v3, v0, Lv0/r;->T:J

    invoke-static {v3, v4}, Ljava/lang/Long;->hashCode(J)I

    move-result v3

    invoke-virtual {v0}, Lv0/r;->l()Lv0/l0;

    move-result-object v4

    invoke-static {v7, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v5

    sget-object v8, Lg1/k;->f:Lg1/j;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v14, Lg1/j;->b:Lg1/i;

    invoke-virtual {v0}, Lv0/r;->d0()V

    iget-boolean v8, v0, Lv0/r;->S:Z

    if-eqz v8, :cond_1

    invoke-virtual {v0, v14}, Lv0/r;->k(LK4/a;)V

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Lv0/r;->n0()V

    :goto_1
    sget-object v13, Lg1/j;->f:Lg1/h;

    invoke-static {v13, v2, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v11, Lg1/j;->e:Lg1/h;

    invoke-static {v11, v4, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v4, Lg1/j;->g:Lg1/h;

    iget-boolean v2, v0, Lv0/r;->S:Z

    if-nez v2, :cond_2

    invoke-virtual {v0}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v2, v8}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    :cond_2
    invoke-static {v3, v0, v3, v4}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_3
    sget-object v12, Lg1/j;->d:Lg1/h;

    invoke-static {v12, v5, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/16 v5, 0xe

    invoke-static {v5}, LO3/D;->b(I)J

    move-result-wide v27

    const/16 v2, 0x15

    invoke-static {v2}, LO3/D;->b(I)J

    move-result-wide v29

    sget-wide v31, LO2/a;->j:J

    const/16 v22, 0x0

    const/16 v24, 0xd86

    const-string v2, "this permanently deletes your account and all your training data from the server and from this phone. it cannot be undone."

    const/4 v3, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v16, 0x0

    move-object/from16 v33, v11

    move-object/from16 v34, v12

    move-wide/from16 v11, v16

    const/16 v16, 0x0

    move-object/from16 v35, v13

    move-object/from16 v13, v16

    move-object/from16 v36, v14

    move-object/from16 v14, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v25, 0x6

    const v26, 0x1fbf2

    move-object/from16 v37, v4

    move-wide/from16 v4, v31

    move-object/from16 p1, v7

    move-wide/from16 v6, v27

    move-wide/from16 v15, v29

    move-object/from16 v23, v0

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    iget-object v2, v1, LP2/v;->K:Ljava/lang/Object;

    move-object v15, v2

    check-cast v15, Lv0/Y;

    invoke-interface {v15}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_4

    const v2, 0x1d9f362b

    invoke-virtual {v0, v2}, Lv0/r;->Z(I)V

    const/16 v2, 0xd

    invoke-static {v2}, LO3/D;->b(I)J

    move-result-wide v6

    sget-wide v4, LV2/K;->a:J

    const/16 v22, 0x0

    const/16 v24, 0xd86

    const-string v2, "couldn\'t delete. check the internet and try again"

    const/4 v3, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const-wide/16 v16, 0x0

    move-object/from16 v38, v15

    move-wide/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v25, 0x0

    const v26, 0x1fff2

    move-object/from16 v23, v0

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v6, 0x0

    :goto_2
    invoke-virtual {v0, v6}, Lv0/r;->p(Z)V

    goto :goto_3

    :cond_4
    move-object/from16 v38, v15

    const/4 v6, 0x0

    const v2, 0x1d778303

    invoke-virtual {v0, v2}, Lv0/r;->Z(I)V

    goto :goto_2

    :goto_3
    iget-object v2, v1, LP2/v;->J:Ljava/lang/Object;

    move-object v14, v2

    check-cast v14, Lv0/Y;

    invoke-interface {v14}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    sget-object v7, LH0/c;->M:LH0/h;

    sget-object v15, Lv0/n;->a:Lv0/U;

    const/4 v13, 0x0

    sget-object v11, LO0/q;->a:LO0/L;

    const/high16 v12, 0x3f800000    # 1.0f

    const/4 v10, 0x3

    const/16 v8, 0x10

    if-eqz v2, :cond_d

    const/4 v4, 0x1

    if-eq v2, v4, :cond_5

    const v2, 0x1db0c813

    invoke-virtual {v0, v2}, Lv0/r;->Z(I)V

    invoke-static {v8}, LO3/D;->b(I)J

    move-result-wide v27

    const/16 v2, 0x8

    int-to-float v9, v2

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v8, 0x0

    const/16 v12, 0xd

    move-object/from16 v7, p1

    invoke-static/range {v7 .. v12}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v3

    const/16 v22, 0x0

    const/16 v24, 0xdb6

    const-string v2, "deleting\u2026"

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

    const/16 v21, 0x0

    const/16 v25, 0x0

    const v26, 0x1fff0

    move v7, v4

    move-wide/from16 v4, v31

    move-wide/from16 v6, v27

    move-object/from16 v23, v0

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v6, 0x0

    invoke-virtual {v0, v6}, Lv0/r;->p(Z)V

    const/4 v2, 0x1

    goto/16 :goto_11

    :cond_5
    const v2, 0x1da7206e

    invoke-virtual {v0, v2}, Lv0/r;->Z(I)V

    move-object/from16 v2, p1

    invoke-static {v2, v12}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v4

    sget-object v5, LH0/c;->V:LH0/f;

    const/16 v3, 0xe

    int-to-float v3, v3

    invoke-static {v3}, LY/i;->g(F)LY/g;

    move-result-object v3

    const/16 v6, 0x36

    invoke-static {v3, v5, v0, v6}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v3

    iget-wide v5, v0, Lv0/r;->T:J

    invoke-static {v5, v6}, Ljava/lang/Long;->hashCode(J)I

    move-result v5

    invoke-virtual {v0}, Lv0/r;->l()Lv0/l0;

    move-result-object v6

    invoke-static {v4, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v4

    invoke-virtual {v0}, Lv0/r;->d0()V

    iget-boolean v8, v0, Lv0/r;->S:Z

    if-eqz v8, :cond_6

    move-object/from16 v8, v36

    invoke-virtual {v0, v8}, Lv0/r;->k(LK4/a;)V

    :goto_4
    move-object/from16 v16, v15

    move-object/from16 v15, v35

    goto :goto_5

    :cond_6
    move-object/from16 v8, v36

    invoke-virtual {v0}, Lv0/r;->n0()V

    goto :goto_4

    :goto_5
    invoke-static {v15, v3, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v3, v33

    invoke-static {v3, v6, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v6, v0, Lv0/r;->S:Z

    if-nez v6, :cond_7

    invoke-virtual {v0}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v6, v9}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_8

    :cond_7
    move-object/from16 v6, v37

    goto :goto_6

    :cond_8
    move-object/from16 v9, v34

    move-object/from16 v6, v37

    goto :goto_7

    :goto_6
    invoke-static {v5, v0, v5, v6}, LA/f;->t(ILv0/r;ILg1/h;)V

    move-object/from16 v9, v34

    :goto_7
    invoke-static {v9, v4, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-object v4, v1, LP2/v;->L:Ljava/lang/Object;

    check-cast v4, Lv0/Y;

    invoke-interface {v4}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    const-string v5, "deleting in "

    invoke-static {v4, v5}, Lk/A;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v23

    const/16 v4, 0x1c

    invoke-static {v4}, LO3/D;->b(I)J

    move-result-wide v27

    new-instance v4, LC1/k;

    invoke-direct {v4, v10}, LC1/k;-><init>(I)V

    sget-wide v18, LV2/K;->a:J

    move-object/from16 v29, v4

    move-wide/from16 v4, v18

    const/16 v22, 0x0

    const/16 v24, 0xd80

    const/16 v18, 0x0

    move-object/from16 v39, v3

    move-object/from16 v3, v18

    move-object/from16 v40, v8

    move-object/from16 v8, v18

    move-object/from16 v41, v9

    move-object/from16 v9, v18

    const/16 v17, 0x0

    move-object/from16 v10, v17

    const-wide/16 v17, 0x0

    move-object/from16 v42, v11

    move-wide/from16 v11, v17

    const/16 v17, 0x0

    move-object/from16 v13, v17

    const-wide/16 v17, 0x0

    move-object/from16 v43, v15

    move-object/from16 v44, v16

    move-wide/from16 v15, v17

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v25, 0x0

    const v26, 0x1fdf2

    move-object/from16 v45, v2

    move-object/from16 v2, v23

    move-object/from16 v46, v6

    move-object/from16 v47, v7

    move-wide/from16 v6, v27

    move-object/from16 v48, v14

    move-object/from16 v14, v29

    move-object/from16 v23, v0

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v2, v45

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v2, v3}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v2

    const/16 v4, 0x18

    int-to-float v3, v4

    invoke-static {v3}, Le0/g;->b(F)Le0/f;

    move-result-object v3

    invoke-static {v2, v3}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v2

    sget-wide v3, LO2/a;->g:J

    move-object/from16 v5, v42

    invoke-static {v2, v3, v4, v5}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v2

    invoke-virtual {v0}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v6, v44

    if-ne v3, v6, :cond_9

    new-instance v3, LU2/c;

    const/16 v4, 0xe

    move-object/from16 v7, v48

    invoke-direct {v3, v7, v4}, LU2/c;-><init>(Lv0/Y;I)V

    invoke-virtual {v0, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_9
    check-cast v3, LK4/a;

    const/4 v4, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x3

    invoke-static {v2, v4, v8, v3, v9}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v2

    const/16 v10, 0x10

    int-to-float v3, v10

    const/4 v5, 0x1

    const/4 v11, 0x0

    invoke-static {v11, v3, v5, v2}, Landroidx/compose/foundation/layout/b;->j(FFILH0/q;)LH0/q;

    move-result-object v2

    move-object/from16 v12, v47

    invoke-static {v12, v4}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v3

    iget-wide v6, v0, Lv0/r;->T:J

    invoke-static {v6, v7}, Ljava/lang/Long;->hashCode(J)I

    move-result v6

    invoke-virtual {v0}, Lv0/r;->l()Lv0/l0;

    move-result-object v7

    invoke-static {v2, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    invoke-virtual {v0}, Lv0/r;->d0()V

    iget-boolean v8, v0, Lv0/r;->S:Z

    if-eqz v8, :cond_a

    move-object/from16 v13, v40

    invoke-virtual {v0, v13}, Lv0/r;->k(LK4/a;)V

    :goto_8
    move-object/from16 v14, v43

    goto :goto_9

    :cond_a
    invoke-virtual {v0}, Lv0/r;->n0()V

    goto :goto_8

    :goto_9
    invoke-static {v14, v3, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v15, v39

    invoke-static {v15, v7, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v3, v0, Lv0/r;->S:Z

    if-nez v3, :cond_b

    invoke-virtual {v0}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v3, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c

    :cond_b
    move-object/from16 v3, v46

    goto :goto_b

    :cond_c
    :goto_a
    move-object/from16 v3, v41

    goto :goto_c

    :goto_b
    invoke-static {v6, v0, v6, v3}, LA/f;->t(ILv0/r;ILg1/h;)V

    goto :goto_a

    :goto_c
    invoke-static {v3, v2, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v22, LO2/b;->f:Lr1/N;

    sget-wide v27, LO0/u;->b:J

    const/16 v21, 0x0

    const/16 v24, 0x186

    const-string v2, "cancel"

    const/4 v3, 0x0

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

    const/high16 v25, 0x180000

    const v26, 0xfffa

    move-wide/from16 v4, v27

    move-object/from16 v23, v0

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lv0/r;->p(Z)V

    invoke-virtual {v0, v2}, Lv0/r;->p(Z)V

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Lv0/r;->p(Z)V

    goto/16 :goto_11

    :cond_d
    move-object/from16 v2, p1

    move v9, v10

    move-object v5, v11

    move v3, v12

    move-object v8, v13

    move-object/from16 v50, v34

    move-object/from16 v13, v36

    move-object/from16 v49, v37

    const/16 v4, 0x18

    move v11, v6

    move-object v12, v7

    move-object v7, v14

    move-object v6, v15

    move-object/from16 v15, v33

    move-object/from16 v14, v35

    const v10, 0x21fcf2da

    invoke-virtual {v0, v10}, Lv0/r;->Z(I)V

    invoke-static {v2, v3}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v2

    int-to-float v3, v4

    invoke-static {v3}, Le0/g;->b(F)Le0/f;

    move-result-object v3

    invoke-static {v2, v3}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v2

    sget-wide v3, LO2/a;->f:J

    invoke-static {v2, v3, v4, v5}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v2

    invoke-virtual {v0}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v6, :cond_e

    new-instance v3, LI2/e;

    const/4 v4, 0x7

    move-object/from16 v5, v38

    invoke-direct {v3, v5, v7, v4}, LI2/e;-><init>(Lv0/Y;Lv0/Y;I)V

    invoke-virtual {v0, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_e
    check-cast v3, LK4/a;

    invoke-static {v2, v11, v8, v3, v9}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v2

    const/16 v3, 0x10

    int-to-float v3, v3

    const/4 v4, 0x0

    const/4 v10, 0x1

    invoke-static {v4, v3, v10, v2}, Landroidx/compose/foundation/layout/b;->j(FFILH0/q;)LH0/q;

    move-result-object v2

    invoke-static {v12, v11}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v3

    iget-wide v4, v0, Lv0/r;->T:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v4

    invoke-virtual {v0}, Lv0/r;->l()Lv0/l0;

    move-result-object v5

    invoke-static {v2, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    invoke-virtual {v0}, Lv0/r;->d0()V

    iget-boolean v6, v0, Lv0/r;->S:Z

    if-eqz v6, :cond_f

    invoke-virtual {v0, v13}, Lv0/r;->k(LK4/a;)V

    goto :goto_d

    :cond_f
    invoke-virtual {v0}, Lv0/r;->n0()V

    :goto_d
    invoke-static {v14, v3, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v15, v5, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v3, v0, Lv0/r;->S:Z

    if-nez v3, :cond_10

    invoke-virtual {v0}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v3, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_11

    :cond_10
    move-object/from16 v3, v49

    goto :goto_f

    :cond_11
    :goto_e
    move-object/from16 v3, v50

    goto :goto_10

    :goto_f
    invoke-static {v4, v0, v4, v3}, LA/f;->t(ILv0/r;ILg1/h;)V

    goto :goto_e

    :goto_10
    invoke-static {v3, v2, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v22, LO2/b;->f:Lr1/N;

    sget-wide v4, LV2/K;->a:J

    const/16 v21, 0x0

    const/16 v24, 0x186

    const-string v2, "delete my account"

    const/4 v3, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v12, 0x0

    move v15, v10

    move-object v10, v12

    const-wide/16 v12, 0x0

    move v14, v11

    move-wide v11, v12

    const/4 v13, 0x0

    const/16 v16, 0x0

    move-object/from16 v14, v16

    const-wide/16 v16, 0x0

    move-wide/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/high16 v25, 0x180000

    const v26, 0xfffa

    move-object/from16 v23, v0

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lv0/r;->p(Z)V

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Lv0/r;->p(Z)V

    :goto_11
    invoke-virtual {v0, v2}, Lv0/r;->p(Z)V

    goto :goto_12

    :cond_12
    invoke-virtual {v0}, Lv0/r;->U()V

    :goto_12
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_1
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    move-object/from16 v2, p2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, v1, LP2/v;->K:Ljava/lang/Object;

    check-cast v2, Lkotlin/jvm/internal/r;

    iget v3, v2, Lkotlin/jvm/internal/r;->I:F

    sub-float/2addr v0, v3

    iget-object v3, v1, LP2/v;->J:Ljava/lang/Object;

    check-cast v3, LV/X0;

    invoke-virtual {v3, v0}, LV/X0;->d(F)F

    move-result v0

    invoke-virtual {v3, v0}, LV/X0;->h(F)J

    move-result-wide v4

    iget-object v0, v1, LP2/v;->L:Ljava/lang/Object;

    check-cast v0, LV/U0;

    iget-object v0, v0, LV/U0;->a:LV/X0;

    iget-object v6, v0, LV/X0;->k:LV/z0;

    const/4 v7, 0x1

    invoke-virtual {v0, v6, v4, v5, v7}, LV/X0;->c(LV/z0;JI)J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, LV/X0;->g(J)F

    move-result v0

    invoke-virtual {v3, v0}, LV/X0;->d(F)F

    move-result v0

    iget v3, v2, Lkotlin/jvm/internal/r;->I:F

    add-float/2addr v3, v0

    iput v3, v2, Lkotlin/jvm/internal/r;->I:F

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_2
    move-object/from16 v0, p1

    check-cast v0, La1/r;

    move-object/from16 v2, p2

    check-cast v2, LN0/b;

    iget-object v3, v1, LP2/v;->K:Ljava/lang/Object;

    check-cast v3, LV/T;

    invoke-static {v3}, Lg1/f;->x(Lg1/m;)Lg1/j0;

    move-result-object v4

    const-wide/16 v5, 0x0

    invoke-virtual {v4, v5, v6}, Lg1/j0;->m(J)J

    move-result-wide v4

    iget-object v6, v1, LP2/v;->J:Ljava/lang/Object;

    check-cast v6, Lkotlin/jvm/internal/t;

    iget-wide v7, v6, Lkotlin/jvm/internal/t;->I:J

    invoke-static {v4, v5, v7, v8}, LN0/b;->c(JJ)Z

    move-result v7

    if-nez v7, :cond_13

    iget-wide v7, v6, Lkotlin/jvm/internal/t;->I:J

    invoke-static {v4, v5, v7, v8}, LN0/b;->g(JJ)J

    move-result-wide v7

    iget-wide v9, v3, LV/T;->f0:J

    invoke-static {v9, v10, v7, v8}, LN0/b;->h(JJ)J

    move-result-wide v7

    iput-wide v7, v3, LV/T;->f0:J

    :cond_13
    iput-wide v4, v6, Lkotlin/jvm/internal/t;->I:J

    iget-wide v4, v3, LV/T;->f0:J

    iget-object v6, v1, LP2/v;->L:Ljava/lang/Object;

    check-cast v6, LJ/g;

    invoke-static {v6, v0, v4, v5}, LO3/t4;->a(LJ/g;La1/r;J)V

    iget-object v0, v3, LV/T;->c0:LW4/c;

    if-eqz v0, :cond_14

    new-instance v3, LV/t;

    iget-wide v4, v2, LN0/b;->a:J

    invoke-direct {v3, v4, v5}, LV/t;-><init>(J)V

    invoke-interface {v0, v3}, LW4/q;->e(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_14
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_3
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    move-object/from16 v0, p2

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iget-object v0, v1, LP2/v;->K:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    const-string v4, "context"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    const-string v0, "workout"

    const/4 v5, 0x0

    invoke-virtual {v4, v0, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v6

    iget-object v0, v1, LP2/v;->L:Ljava/lang/Object;

    move-object v7, v0

    check-cast v7, LP2/j0;

    const-string v8, "history"

    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    const-string v9, "[]"

    invoke-interface {v6, v8, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v0, v9}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_13

    :catchall_0
    move-exception v0

    invoke-static {v0}, LP3/g5;->a(Ljava/lang/Throwable;)Lx4/h;

    move-result-object v0

    :goto_13
    invoke-static {v0}, Lx4/i;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v9

    if-nez v9, :cond_1c

    check-cast v0, Lorg/json/JSONArray;

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v9

    move v10, v5

    :goto_14
    if-ge v10, v9, :cond_1b

    invoke-virtual {v0, v10}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    const-string v12, "finishedAt"

    invoke-virtual {v11, v12}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v12

    iget-wide v14, v7, LP2/j0;->a:J

    cmp-long v12, v12, v14

    if-nez v12, :cond_1a

    const-string v12, "exercises"

    invoke-virtual {v11, v12}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v13

    invoke-virtual {v13, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    const-string v15, "sets"

    invoke-virtual {v14, v15}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v14

    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    move-object/from16 p2, v7

    invoke-virtual {v14}, Lorg/json/JSONArray;->length()I

    move-result v7

    move/from16 v16, v9

    const/4 v9, 0x0

    :goto_15
    if-ge v9, v7, :cond_16

    move/from16 v17, v3

    if-eq v9, v3, :cond_15

    invoke-virtual {v14, v9}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v5, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_15
    add-int/lit8 v9, v9, 0x1

    move/from16 v3, v17

    goto :goto_15

    :cond_16
    move/from16 v17, v3

    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v13}, Lorg/json/JSONArray;->length()I

    move-result v7

    const/4 v9, 0x0

    :goto_16
    if-ge v9, v7, :cond_19

    invoke-virtual {v13, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    if-ne v9, v2, :cond_17

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v18

    if-eqz v18, :cond_18

    invoke-virtual {v14, v15, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_17
    invoke-virtual {v3, v14}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_18
    add-int/lit8 v9, v9, 0x1

    goto :goto_16

    :cond_19
    invoke-virtual {v11, v12, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_17

    :cond_1a
    move/from16 v17, v3

    move-object/from16 p2, v7

    move/from16 v16, v9

    :goto_17
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v7, p2

    move/from16 v9, v16

    move/from16 v3, v17

    const/4 v5, 0x0

    goto :goto_14

    :cond_1b
    invoke-interface {v6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v8, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-static {v4}, LJ2/a;->j(Landroid/content/Context;)V

    :cond_1c
    iget-object v0, v1, LP2/v;->J:Ljava/lang/Object;

    check-cast v0, Lv0/d0;

    invoke-virtual {v0}, Lv0/d0;->h()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v0, v2}, Lv0/d0;->i(I)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_4
    move-object/from16 v6, p1

    check-cast v6, Lv0/r;

    move-object/from16 v0, p2

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    and-int/lit8 v2, v0, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eq v2, v3, :cond_1d

    move v2, v4

    goto :goto_18

    :cond_1d
    const/4 v2, 0x0

    :goto_18
    and-int/2addr v0, v4

    invoke-virtual {v6, v0, v2}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object v0, v1, LP2/v;->L:Ljava/lang/Object;

    check-cast v0, Lv0/d0;

    invoke-virtual {v0}, Lv0/d0;->h()I

    move-result v3

    iget-object v0, v1, LP2/v;->J:Ljava/lang/Object;

    check-cast v0, Lv0/d0;

    invoke-virtual {v0}, Lv0/d0;->h()I

    move-result v4

    invoke-virtual {v6, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {v6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v2, :cond_1e

    sget-object v2, Lv0/n;->a:Lv0/U;

    if-ne v5, v2, :cond_1f

    :cond_1e
    new-instance v5, LP2/l;

    const/4 v2, 0x0

    invoke-direct {v5, v0, v2}, LP2/l;-><init>(Lv0/d0;I)V

    invoke-virtual {v6, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1f
    check-cast v5, LK4/c;

    iget-object v0, v1, LP2/v;->K:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, LP2/F;

    const/16 v7, 0x8

    invoke-static/range {v2 .. v7}, LP2/E;->a(LP2/F;IILK4/c;Lv0/r;I)V

    goto :goto_19

    :cond_20
    invoke-virtual {v6}, Lv0/r;->U()V

    :goto_19
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
