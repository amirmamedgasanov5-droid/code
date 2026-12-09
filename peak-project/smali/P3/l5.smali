.class public abstract LP3/l5;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(Ly2/p;Lv0/r;I)V
    .locals 19

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move/from16 v8, p2

    const v0, 0x118f13d0

    invoke-virtual {v7, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v8, 0x6

    const/4 v1, 0x2

    const/4 v9, 0x4

    if-nez v0, :cond_1

    invoke-virtual {v7, v6}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v9

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    or-int/2addr v0, v8

    move v10, v0

    goto :goto_1

    :cond_1
    move v10, v8

    :goto_1
    and-int/lit8 v0, v10, 0x3

    if-ne v0, v1, :cond_3

    invoke-virtual/range {p1 .. p1}, Lv0/r;->D()Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual/range {p1 .. p1}, Lv0/r;->U()V

    goto/16 :goto_7

    :cond_3
    :goto_2
    invoke-static/range {p1 .. p1}, LE0/p;->e(Lv0/r;)LE0/i;

    move-result-object v11

    invoke-virtual/range {p0 .. p0}, Lx2/M;->b()Lx2/m;

    move-result-object v0

    iget-object v0, v0, Lx2/m;->e:LX4/A;

    invoke-static {v0, v7}, Lv0/b;->j(LX4/A;Lv0/r;)Lv0/Y;

    move-result-object v0

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    sget-object v2, Lh1/y0;->a:Lv0/U0;

    invoke-virtual {v7, v2}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {v7, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    sget-object v12, Lv0/n;->a:Lv0/U;

    if-nez v3, :cond_4

    if-ne v4, v12, :cond_8

    :cond_4
    new-instance v4, LF0/v;

    invoke-direct {v4}, LF0/v;-><init>()V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_5
    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v13, v5

    check-cast v13, Lx2/k;

    if-eqz v2, :cond_6

    goto :goto_4

    :cond_6
    iget-object v13, v13, Lx2/k;->P:Landroidx/lifecycle/w;

    iget-object v13, v13, Landroidx/lifecycle/w;->c:Landroidx/lifecycle/p;

    sget-object v14, Landroidx/lifecycle/p;->L:Landroidx/lifecycle/p;

    invoke-virtual {v13, v14}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v13

    if-ltz v13, :cond_5

    :goto_4
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_7
    invoke-virtual {v4, v3}, LF0/v;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v7, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_8
    check-cast v4, LF0/v;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    const/4 v13, 0x0

    invoke-static {v4, v0, v7, v13}, LP3/l5;->b(LF0/v;Ljava/util/List;Lv0/r;I)V

    invoke-virtual/range {p0 .. p0}, Lx2/M;->b()Lx2/m;

    move-result-object v0

    iget-object v0, v0, Lx2/m;->f:LX4/A;

    invoke-static {v0, v7}, Lv0/b;->j(LX4/A;Lv0/r;)Lv0/Y;

    move-result-object v14

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v12, :cond_9

    new-instance v0, LF0/v;

    invoke-direct {v0}, LF0/v;-><init>()V

    invoke-virtual {v7, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_9
    move-object v15, v0

    check-cast v15, LF0/v;

    const v0, 0x511fc6cf

    invoke-virtual {v7, v0}, Lv0/r;->Z(I)V

    invoke-virtual {v4}, LF0/v;->listIterator()Ljava/util/ListIterator;

    move-result-object v16

    :goto_5
    move-object/from16 v0, v16

    check-cast v0, LF0/B;

    invoke-virtual {v0}, LF0/B;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_d

    invoke-virtual {v0}, LF0/B;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lx2/k;

    iget-object v0, v1, Lx2/k;->J:Lx2/w;

    const-string v3, "null cannot be cast to non-null type androidx.navigation.compose.DialogNavigator.Destination"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v5, v0

    check-cast v5, Ly2/o;

    and-int/lit8 v0, v10, 0xe

    if-ne v0, v9, :cond_a

    goto :goto_6

    :cond_a
    move v2, v13

    :goto_6
    invoke-virtual {v7, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    or-int/2addr v0, v2

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v0, :cond_b

    if-ne v2, v12, :cond_c

    :cond_b
    new-instance v2, LL0/c;

    const/16 v0, 0xa

    invoke-direct {v2, v6, v0, v1}, LL0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v7, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_c
    move-object/from16 v17, v2

    check-cast v17, LK4/a;

    new-instance v4, Ly2/k;

    move-object v0, v4

    move-object/from16 v2, p0

    move-object v3, v11

    move-object v9, v4

    move-object v4, v15

    move-object/from16 v18, v5

    invoke-direct/range {v0 .. v5}, Ly2/k;-><init>(Lx2/k;Ly2/p;LE0/i;LF0/v;Ly2/o;)V

    const v0, 0x43541ebc

    invoke-static {v0, v9, v7}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v2

    const/4 v5, 0x0

    move-object/from16 v0, v18

    iget-object v1, v0, Ly2/o;->R:LH1/D;

    const/16 v4, 0x180

    move-object/from16 v0, v17

    move-object/from16 v3, p1

    invoke-static/range {v0 .. v5}, LO3/M;->a(LK4/a;LH1/D;LD0/g;Lv0/r;II)V

    const/4 v9, 0x4

    goto :goto_5

    :cond_d
    invoke-virtual {v7, v13}, Lv0/r;->p(Z)V

    invoke-interface {v14}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    invoke-virtual {v7, v14}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    and-int/lit8 v3, v10, 0xe

    const/4 v4, 0x4

    if-ne v3, v4, :cond_e

    move v13, v2

    :cond_e
    or-int/2addr v1, v13

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v1, :cond_f

    if-ne v2, v12, :cond_10

    :cond_f
    new-instance v2, Ly2/l;

    const/4 v1, 0x0

    invoke-direct {v2, v14, v6, v15, v1}, Ly2/l;-><init>(Lv0/Y;Ly2/p;LF0/v;LB4/d;)V

    invoke-virtual {v7, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_10
    check-cast v2, LK4/e;

    invoke-static {v0, v15, v2, v7}, Lv0/b;->f(Ljava/lang/Object;Ljava/lang/Object;LK4/e;Lv0/r;)V

    :goto_7
    invoke-virtual/range {p1 .. p1}, Lv0/r;->t()Lv0/p0;

    move-result-object v0

    if-eqz v0, :cond_11

    new-instance v1, LH1/B;

    const/4 v2, 0x4

    invoke-direct {v1, v8, v2, v6}, LH1/B;-><init>(IILjava/lang/Object;)V

    iput-object v1, v0, Lv0/p0;->d:LK4/e;

    :cond_11
    return-void
.end method

.method public static final b(LF0/v;Ljava/util/List;Lv0/r;I)V
    .locals 6

    const v0, 0x5baa69c3

    invoke-virtual {p2, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p3, 0x6

    if-nez v0, :cond_1

    invoke-virtual {p2, p0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, p3

    goto :goto_1

    :cond_1
    move v0, p3

    :goto_1
    and-int/lit8 v1, p3, 0x30

    if-nez v1, :cond_3

    invoke-virtual {p2, p1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x20

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit8 v0, v0, 0x13

    const/16 v1, 0x12

    if-ne v0, v1, :cond_5

    invoke-virtual {p2}, Lv0/r;->D()Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_3

    :cond_4
    invoke-virtual {p2}, Lv0/r;->U()V

    goto :goto_5

    :cond_5
    :goto_3
    sget-object v0, Lh1/y0;->a:Lv0/U0;

    invoke-virtual {p2, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lx2/k;

    iget-object v3, v2, Lx2/k;->P:Landroidx/lifecycle/w;

    invoke-virtual {p2, v0}, Lv0/r;->g(Z)Z

    move-result v4

    invoke-virtual {p2, p0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    or-int/2addr v4, v5

    invoke-virtual {p2, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    or-int/2addr v4, v5

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v4, :cond_6

    sget-object v4, Lv0/n;->a:Lv0/U;

    if-ne v5, v4, :cond_7

    :cond_6
    new-instance v5, Ly2/n;

    invoke-direct {v5, p0, v2, v0}, Ly2/n;-><init>(LF0/v;Lx2/k;Z)V

    invoke-virtual {p2, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_7
    check-cast v5, LK4/c;

    invoke-static {v3, v5, p2}, Lv0/b;->c(Ljava/lang/Object;LK4/c;Lv0/r;)V

    goto :goto_4

    :cond_8
    :goto_5
    invoke-virtual {p2}, Lv0/r;->t()Lv0/p0;

    move-result-object p2

    if-eqz p2, :cond_9

    new-instance v0, Lh1/M;

    const/4 v1, 0x1

    invoke-direct {v0, p0, p1, p3, v1}, Lh1/M;-><init>(Ljava/lang/Object;Ljava/lang/Object;II)V

    iput-object v0, p2, Lv0/p0;->d:LK4/e;

    :cond_9
    return-void
.end method
