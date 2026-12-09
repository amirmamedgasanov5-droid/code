.class public final synthetic LP2/O;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/g;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    iput p2, p0, LP2/O;->I:I

    iput-object p1, p0, LP2/O;->J:Ljava/lang/Object;

    iput-object p3, p0, LP2/O;->K:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final c(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 41

    move-object/from16 v0, p0

    iget v1, v0, LP2/O;->I:I

    packed-switch v1, :pswitch_data_0

    move-object/from16 v1, p1

    check-cast v1, LQ/l;

    move-object/from16 v2, p2

    check-cast v2, Lx2/k;

    move-object/from16 v10, p3

    check-cast v10, Lv0/r;

    move-object/from16 v3, p4

    check-cast v3, Ljava/lang/Integer;

    const-string v3, "$this$composable"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "entry"

    invoke-static {v2, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v2, Lx2/k;->S:Lx4/k;

    invoke-virtual {v1}, Lx4/k;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/lifecycle/N;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v1, Landroidx/lifecycle/N;->b:LK/d;

    iget-object v3, v1, LK/d;->L:Ljava/lang/Object;

    check-cast v3, Ljava/util/LinkedHashMap;

    const-string v4, "tab"

    invoke-interface {v3, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    iget-object v5, v1, LK/d;->I:Ljava/lang/Object;

    check-cast v5, Ljava/util/LinkedHashMap;

    const/4 v6, 0x0

    if-eqz v3, :cond_2

    iget-object v1, v1, LK/d;->L:Ljava/lang/Object;

    check-cast v1, Ljava/util/LinkedHashMap;

    invoke-virtual {v1, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_1

    invoke-interface {v5, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    invoke-interface {v5, v4, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    invoke-virtual {v5, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, LX4/F;->b(Ljava/lang/Object;)LX4/P;

    move-result-object v3

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    check-cast v3, LX4/z;

    new-instance v1, LX4/A;

    invoke-direct {v1, v3}, LX4/A;-><init>(LX4/z;)V

    goto :goto_0

    :cond_2
    iget-object v1, v1, LK/d;->K:Ljava/lang/Object;

    check-cast v1, Ljava/util/LinkedHashMap;

    invoke-virtual {v1, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_4

    invoke-interface {v5, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    invoke-interface {v5, v4, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    invoke-virtual {v5, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, LX4/F;->b(Ljava/lang/Object;)LX4/P;

    move-result-object v3

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    check-cast v3, LX4/z;

    new-instance v1, LX4/A;

    invoke-direct {v1, v3}, LX4/A;-><init>(LX4/z;)V

    :goto_0
    invoke-static {v1, v10}, Lv0/b;->j(LX4/A;Lv0/r;)Lv0/Y;

    move-result-object v1

    invoke-interface {v1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Ljava/lang/Integer;

    iget-object v1, v0, LP2/O;->J:Ljava/lang/Object;

    check-cast v1, LJ2/g;

    invoke-virtual {v1}, LJ2/g;->f()Ljava/lang/String;

    move-result-object v3

    iget-object v4, v0, LP2/O;->K:Ljava/lang/Object;

    check-cast v4, Lx2/C;

    invoke-virtual {v10, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    sget-object v7, Lv0/n;->a:Lv0/U;

    if-nez v5, :cond_5

    if-ne v6, v7, :cond_6

    :cond_5
    new-instance v6, LZ2/b;

    const/4 v5, 0x1

    invoke-direct {v6, v4, v5}, LZ2/b;-><init>(Lx2/C;I)V

    invoke-virtual {v10, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_6
    move-object v5, v6

    check-cast v5, LK4/a;

    invoke-virtual {v10, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v6

    invoke-virtual {v10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-nez v6, :cond_7

    if-ne v9, v7, :cond_8

    :cond_7
    new-instance v9, LE0/e;

    const/16 v6, 0x17

    invoke-direct {v9, v6, v4}, LE0/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v10, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_8
    move-object v6, v9

    check-cast v6, LK4/c;

    invoke-virtual {v10, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v9

    invoke-virtual {v10, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v11

    or-int/2addr v9, v11

    invoke-virtual {v10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    if-nez v9, :cond_9

    if-ne v11, v7, :cond_a

    :cond_9
    new-instance v11, LZ2/c;

    invoke-direct {v11, v4, v1}, LZ2/c;-><init>(Lx2/C;LJ2/g;)V

    invoke-virtual {v10, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_a
    move-object v9, v11

    check-cast v9, LK4/a;

    invoke-virtual {v10, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v11

    invoke-virtual {v10, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v12

    or-int/2addr v11, v12

    invoke-virtual {v10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v12

    if-nez v11, :cond_b

    if-ne v12, v7, :cond_c

    :cond_b
    new-instance v12, LZ2/c;

    invoke-direct {v12, v1, v4}, LZ2/c;-><init>(LJ2/g;Lx2/C;)V

    invoke-virtual {v10, v12}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_c
    move-object v1, v12

    check-cast v1, LK4/a;

    invoke-virtual {v10, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    invoke-virtual {v10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    if-nez v4, :cond_d

    if-ne v11, v7, :cond_e

    :cond_d
    new-instance v11, LA2/e;

    const/16 v4, 0xf

    invoke-direct {v11, v4, v2}, LA2/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v10, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_e
    move-object v2, v11

    check-cast v2, LK4/a;

    const/4 v11, 0x0

    move-object v4, v5

    move-object v5, v6

    move-object v6, v9

    move-object v7, v1

    move-object v9, v2

    invoke-static/range {v3 .. v11}, LO3/T3;->a(Ljava/lang/String;LK4/a;LK4/c;LK4/a;LK4/a;Ljava/lang/Integer;LK4/a;Lv0/r;I)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_0
    move-object/from16 v1, p1

    check-cast v1, LQ/l;

    move-object/from16 v2, p2

    check-cast v2, Lx2/k;

    move-object/from16 v3, p3

    check-cast v3, Lv0/r;

    move-object/from16 v4, p4

    check-cast v4, Ljava/lang/Integer;

    const-string v4, "$this$composable"

    invoke-static {v1, v4}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "it"

    invoke-static {v2, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v0, LP2/O;->J:Ljava/lang/Object;

    check-cast v1, Lx2/C;

    invoke-virtual {v3, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {v3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    sget-object v5, Lv0/n;->a:Lv0/U;

    iget-object v6, v0, LP2/O;->K:Ljava/lang/Object;

    check-cast v6, Lv0/Y;

    if-nez v2, :cond_f

    if-ne v4, v5, :cond_10

    :cond_f
    new-instance v4, LG0/c;

    const/16 v2, 0x14

    invoke-direct {v4, v1, v2, v6}, LG0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v3, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_10
    check-cast v4, LK4/a;

    invoke-virtual {v3, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {v3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-nez v2, :cond_11

    if-ne v7, v5, :cond_12

    :cond_11
    new-instance v7, LL2/n;

    const/16 v2, 0x1d

    invoke-direct {v7, v1, v2, v6}, LL2/n;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v3, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_12
    check-cast v7, LK4/c;

    const/4 v1, 0x0

    invoke-static {v1, v4, v7, v3}, LX2/r1;->i(ILK4/a;LK4/c;Lv0/r;)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_1
    move-object/from16 v1, p1

    check-cast v1, LQ/l;

    move-object/from16 v2, p2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    move-object/from16 v5, p3

    check-cast v5, Lv0/r;

    move-object/from16 v3, p4

    check-cast v3, Ljava/lang/Integer;

    const-string v3, "$this$AnimatedContent"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v0, LP2/O;->J:Ljava/lang/Object;

    check-cast v1, Le0/f;

    sget-object v6, LO0/q;->a:LO0/L;

    const v3, 0x3df5c28f    # 0.12f

    sget-object v15, LH0/n;->a:LH0/n;

    const/16 v4, 0x1f

    const/16 v7, 0x61

    const/4 v14, 0x1

    const/4 v12, 0x0

    if-nez v2, :cond_16

    const v2, 0x2402dab9

    invoke-virtual {v5, v2}, Lv0/r;->Z(I)V

    int-to-float v2, v7

    int-to-float v4, v4

    invoke-static {v15, v2, v4}, Landroidx/compose/foundation/layout/c;->m(LH0/q;FF)LH0/q;

    move-result-object v2

    invoke-static {v2, v1}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v1

    sget-wide v10, LP2/i0;->c:J

    invoke-static {v10, v11, v3}, LO0/u;->b(JF)J

    move-result-wide v2

    invoke-static {v1, v2, v3, v6}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v1

    sget-object v2, LH0/c;->M:LH0/h;

    invoke-static {v2, v12}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v2

    iget-wide v3, v5, Lv0/r;->T:J

    invoke-static {v3, v4}, Ljava/lang/Long;->hashCode(J)I

    move-result v3

    invoke-virtual {v5}, Lv0/r;->l()Lv0/l0;

    move-result-object v4

    invoke-static {v1, v5}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    sget-object v6, Lg1/k;->f:Lg1/j;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lg1/j;->b:Lg1/i;

    invoke-virtual {v5}, Lv0/r;->d0()V

    iget-boolean v7, v5, Lv0/r;->S:Z

    if-eqz v7, :cond_13

    invoke-virtual {v5, v6}, Lv0/r;->k(LK4/a;)V

    goto :goto_1

    :cond_13
    invoke-virtual {v5}, Lv0/r;->n0()V

    :goto_1
    sget-object v6, Lg1/j;->f:Lg1/h;

    invoke-static {v6, v2, v5}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v2, Lg1/j;->e:Lg1/h;

    invoke-static {v2, v4, v5}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v2, Lg1/j;->g:Lg1/h;

    iget-boolean v4, v5, Lv0/r;->S:Z

    if-nez v4, :cond_14

    invoke-virtual {v5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v4, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_15

    :cond_14
    invoke-static {v3, v5, v3, v2}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_15
    sget-object v2, Lg1/j;->d:Lg1/h;

    invoke-static {v2, v1, v5}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v23, LO2/b;->a:Lr1/N;

    const/16 v22, 0x0

    const/16 v25, 0x186

    const-string v3, "delete"

    const/4 v4, 0x0

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const/4 v1, 0x0

    move-wide/from16 v28, v10

    move-object v10, v1

    const/4 v11, 0x0

    const-wide/16 v1, 0x0

    move v6, v12

    move-wide v12, v1

    const/4 v1, 0x0

    move v2, v14

    move-object v14, v1

    const/4 v15, 0x0

    const-wide/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/high16 v26, 0x180000

    const v27, 0xfffa

    move-object v1, v5

    move-wide/from16 v5, v28

    move-object/from16 v24, v1

    invoke-static/range {v3 .. v27}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-virtual {v1, v2}, Lv0/r;->p(Z)V

    const/4 v5, 0x0

    invoke-virtual {v1, v5}, Lv0/r;->p(Z)V

    goto/16 :goto_8

    :cond_16
    move v2, v14

    move-object v14, v5

    move v5, v12

    const v8, 0x24070f7d

    invoke-virtual {v14, v8}, Lv0/r;->Z(I)V

    const/16 v8, -0x13

    int-to-float v8, v8

    const/4 v9, 0x2

    const/4 v10, 0x0

    invoke-static {v8, v10, v9, v15}, Landroidx/compose/foundation/layout/b;->f(FFILH0/q;)LH0/q;

    move-result-object v8

    int-to-float v7, v7

    int-to-float v4, v4

    invoke-static {v8, v7, v4}, Landroidx/compose/foundation/layout/c;->m(LH0/q;FF)LH0/q;

    move-result-object v4

    invoke-static {v4, v1}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v1

    sget-wide v12, LP2/i0;->c:J

    invoke-static {v12, v13, v3}, LO0/u;->b(JF)J

    move-result-wide v3

    invoke-static {v1, v3, v4, v6}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v1

    sget-object v11, LH0/c;->I:LH0/h;

    invoke-static {v11, v5}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v3

    iget-wide v7, v14, Lv0/r;->T:J

    invoke-static {v7, v8}, Ljava/lang/Long;->hashCode(J)I

    move-result v4

    invoke-virtual {v14}, Lv0/r;->l()Lv0/l0;

    move-result-object v7

    invoke-static {v1, v14}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    sget-object v8, Lg1/k;->f:Lg1/j;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v10, Lg1/j;->b:Lg1/i;

    invoke-virtual {v14}, Lv0/r;->d0()V

    iget-boolean v8, v14, Lv0/r;->S:Z

    if-eqz v8, :cond_17

    invoke-virtual {v14, v10}, Lv0/r;->k(LK4/a;)V

    goto :goto_2

    :cond_17
    invoke-virtual {v14}, Lv0/r;->n0()V

    :goto_2
    sget-object v9, Lg1/j;->f:Lg1/h;

    invoke-static {v9, v3, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v8, Lg1/j;->e:Lg1/h;

    invoke-static {v8, v7, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v7, Lg1/j;->g:Lg1/h;

    iget-boolean v3, v14, Lv0/r;->S:Z

    if-nez v3, :cond_18

    invoke-virtual {v14}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v3, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_19

    :cond_18
    invoke-static {v4, v14, v4, v7}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_19
    sget-object v5, Lg1/j;->d:Lg1/h;

    invoke-static {v5, v1, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, LO2/b;->a:Lr1/N;

    sget-wide v23, LO0/u;->c:J

    const-wide/high16 v3, 0x4023000000000000L    # 9.5

    double-to-float v3, v3

    const/16 v4, 0x8

    int-to-float v4, v4

    invoke-static {v15, v3, v4}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v16

    move v2, v4

    move-object/from16 v4, v16

    const/16 v22, 0x0

    const/16 v25, 0x1b6

    const-string v16, "hold to delete"

    move/from16 v30, v3

    move-object/from16 v3, v16

    const-wide/16 v16, 0x0

    move-object/from16 v32, v7

    move-object/from16 v31, v8

    move-wide/from16 v7, v16

    const/16 v16, 0x0

    move-object/from16 v33, v9

    move-object/from16 v9, v16

    move-object/from16 v34, v10

    move-object/from16 v10, v16

    move-object/from16 v35, v11

    move-object/from16 v11, v16

    const-wide/16 v16, 0x0

    move-wide/from16 v36, v12

    move-wide/from16 v12, v16

    const/16 v16, 0x0

    move-object/from16 p1, v14

    move-object/from16 v14, v16

    move-object/from16 v38, v15

    move-object/from16 v15, v16

    const-wide/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x1

    const/16 v21, 0x0

    const v26, 0x180d80

    const v27, 0xcff8

    move-object/from16 v40, v5

    move-object/from16 v39, v6

    move-wide/from16 v5, v23

    move-object/from16 v23, v1

    move-object/from16 v24, p1

    invoke-static/range {v3 .. v27}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/high16 v3, 0x3f800000    # 1.0f

    move-object/from16 v4, v38

    invoke-static {v4, v3}, Landroidx/compose/foundation/layout/c;->b(LH0/q;F)LH0/q;

    move-result-object v5

    invoke-static {v5, v3}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v3

    iget-object v5, v0, LP2/O;->K:Ljava/lang/Object;

    check-cast v5, LR/c;

    move-object/from16 v6, p1

    invoke-virtual {v6, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v7

    invoke-virtual {v6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-nez v7, :cond_1a

    sget-object v7, Lv0/n;->a:Lv0/U;

    if-ne v8, v7, :cond_1b

    :cond_1a
    new-instance v8, LL2/s;

    const/4 v7, 0x1

    invoke-direct {v8, v5, v7}, LL2/s;-><init>(LR/c;I)V

    invoke-virtual {v6, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1b
    check-cast v8, LK4/c;

    invoke-static {v3, v8}, Landroidx/compose/ui/draw/a;->c(LH0/q;LK4/c;)LH0/q;

    move-result-object v3

    move-wide/from16 v7, v36

    move-object/from16 v5, v39

    invoke-static {v3, v7, v8, v5}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v3

    move-object/from16 v7, v35

    const/4 v5, 0x0

    invoke-static {v7, v5}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v7

    iget-wide v8, v6, Lv0/r;->T:J

    invoke-static {v8, v9}, Ljava/lang/Long;->hashCode(J)I

    move-result v8

    invoke-virtual {v6}, Lv0/r;->l()Lv0/l0;

    move-result-object v9

    invoke-static {v3, v6}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v3

    invoke-virtual {v6}, Lv0/r;->d0()V

    iget-boolean v10, v6, Lv0/r;->S:Z

    if-eqz v10, :cond_1c

    move-object/from16 v10, v34

    invoke-virtual {v6, v10}, Lv0/r;->k(LK4/a;)V

    :goto_3
    move-object/from16 v10, v33

    goto :goto_4

    :cond_1c
    invoke-virtual {v6}, Lv0/r;->n0()V

    goto :goto_3

    :goto_4
    invoke-static {v10, v7, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v7, v31

    invoke-static {v7, v9, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v7, v6, Lv0/r;->S:Z

    if-nez v7, :cond_1d

    invoke-virtual {v6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v7, v9}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1e

    :cond_1d
    move-object/from16 v7, v32

    goto :goto_6

    :cond_1e
    :goto_5
    move-object/from16 v7, v40

    goto :goto_7

    :goto_6
    invoke-static {v8, v6, v8, v7}, LA/f;->t(ILv0/r;ILg1/h;)V

    goto :goto_5

    :goto_7
    invoke-static {v7, v3, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-wide v23, LO0/u;->b:J

    move/from16 v3, v30

    invoke-static {v4, v3, v2}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v4

    const/16 v22, 0x0

    const/16 v25, 0x1b6

    const-string v3, "hold to delete"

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

    const v26, 0x180d80

    const v27, 0xcff8

    move-object v2, v6

    move-wide/from16 v5, v23

    move-object/from16 v23, v1

    move-object/from16 v24, v2

    invoke-static/range {v3 .. v27}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v1, 0x1

    invoke-virtual {v2, v1}, Lv0/r;->p(Z)V

    invoke-virtual {v2, v1}, Lv0/r;->p(Z)V

    const/4 v1, 0x0

    invoke-virtual {v2, v1}, Lv0/r;->p(Z)V

    :goto_8
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
