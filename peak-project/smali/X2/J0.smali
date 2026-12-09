.class public final synthetic LX2/J0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:Ljava/lang/Boolean;

.field public final synthetic J:LY2/i;

.field public final synthetic K:LX2/U;

.field public final synthetic L:Landroid/content/Context;

.field public final synthetic M:LK4/a;

.field public final synthetic N:LL2/j;

.field public final synthetic O:Lv0/Y;

.field public final synthetic P:Lv0/Y;

.field public final synthetic Q:Lv0/Y;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Boolean;LY2/i;LX2/U;Landroid/content/Context;LK4/a;LL2/j;Lv0/Y;Lv0/Y;Lv0/Y;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LX2/J0;->I:Ljava/lang/Boolean;

    iput-object p2, p0, LX2/J0;->J:LY2/i;

    iput-object p3, p0, LX2/J0;->K:LX2/U;

    iput-object p4, p0, LX2/J0;->L:Landroid/content/Context;

    iput-object p5, p0, LX2/J0;->M:LK4/a;

    iput-object p6, p0, LX2/J0;->N:LL2/j;

    iput-object p7, p0, LX2/J0;->O:Lv0/Y;

    iput-object p8, p0, LX2/J0;->P:Lv0/Y;

    iput-object p9, p0, LX2/J0;->Q:Lv0/Y;

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 33

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    check-cast v1, LL2/f;

    move-object/from16 v15, p2

    check-cast v15, Lv0/r;

    move-object/from16 v2, p3

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const-string v3, "$this$FigmaFrame"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v3, v2, 0x6

    if-nez v3, :cond_1

    invoke-virtual {v15, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x4

    goto :goto_0

    :cond_0
    const/4 v3, 0x2

    :goto_0
    or-int/2addr v2, v3

    :cond_1
    and-int/lit8 v3, v2, 0x13

    const/16 v4, 0x12

    const/4 v14, 0x1

    const/4 v13, 0x0

    if-eq v3, v4, :cond_2

    move v3, v14

    goto :goto_1

    :cond_2
    move v3, v13

    :goto_1
    and-int/2addr v2, v14

    invoke-virtual {v15, v2, v3}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_10

    iget-object v2, v0, LX2/J0;->I:Ljava/lang/Boolean;

    const/4 v3, 0x0

    invoke-static {v2, v3, v15, v13}, LX2/X;->a(Ljava/lang/Boolean;LH0/q;Lv0/r;I)V

    iget-object v11, v0, LX2/J0;->J:LY2/i;

    invoke-virtual {v11}, LY2/i;->b()LY2/g;

    move-result-object v4

    sget-object v12, LH0/c;->M:LH0/h;

    sget-object v10, Lv0/n;->a:Lv0/U;

    sget-object v9, LL2/g;->J:LL2/g;

    sget-object v8, LH0/n;->a:LH0/n;

    const/16 v6, 0x18

    iget v7, v1, LL2/f;->b:F

    if-nez v4, :cond_4

    const v2, 0x54c53eff

    invoke-virtual {v15, v2}, Lv0/r;->Z(I)V

    sget-object v22, LO2/b;->f:Lr1/N;

    invoke-virtual {v1, v8, v12}, LL2/f;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v2

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v10, :cond_3

    new-instance v3, LX2/M0;

    iget-object v4, v0, LX2/J0;->O:Lv0/Y;

    const/4 v5, 0x2

    invoke-direct {v3, v4, v5}, LX2/M0;-><init>(Lv0/Y;I)V

    invoke-virtual {v15, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3
    check-cast v3, LK4/a;

    invoke-static {v2, v13, v9, v3, v14}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v2

    int-to-float v3, v6

    invoke-static {v2, v3}, Landroidx/compose/foundation/layout/b;->h(LH0/q;F)LH0/q;

    move-result-object v3

    sget-wide v4, LX2/r1;->a:J

    const/16 v21, 0x0

    const/16 v24, 0x186

    const-string v2, "add exercise "

    const-wide/16 v16, 0x0

    move/from16 v27, v7

    move-wide/from16 v6, v16

    const/16 v16, 0x0

    move-object/from16 v28, v8

    move-object/from16 v8, v16

    move-object/from16 v29, v9

    move-object/from16 v9, v16

    move-object/from16 v30, v10

    move-object/from16 v10, v16

    const-wide/16 v16, 0x0

    move-object/from16 p1, v11

    move-object/from16 v31, v12

    move-wide/from16 v11, v16

    const/16 v16, 0x0

    move-object/from16 v13, v16

    move-object/from16 v14, v16

    const-wide/16 v16, 0x0

    move-object/from16 p2, v15

    move-wide/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/high16 v25, 0x180000

    const v26, 0xfff8

    move-object/from16 v23, p2

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v11, p2

    const/4 v12, 0x0

    invoke-virtual {v11, v12}, Lv0/r;->p(Z)V

    move-object/from16 v14, p1

    move-object/from16 v13, v30

    goto :goto_2

    :cond_4
    move/from16 v27, v7

    move-object/from16 v28, v8

    move-object/from16 v29, v9

    move-object/from16 v30, v10

    move-object/from16 p1, v11

    move-object/from16 v31, v12

    move v12, v13

    move-object v11, v15

    const v2, 0x54cb0f9a

    invoke-virtual {v11, v2}, Lv0/r;->Z(I)V

    const/16 v2, 0x97

    int-to-float v2, v2

    add-float v2, v2, v27

    invoke-virtual {v11, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    iget-object v5, v0, LX2/J0;->L:Landroid/content/Context;

    invoke-virtual {v11, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v6

    or-int/2addr v3, v6

    invoke-virtual {v11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    move-object/from16 v13, v30

    if-nez v3, :cond_5

    if-ne v6, v13, :cond_6

    :cond_5
    new-instance v6, LL2/o;

    iget-object v3, v0, LX2/J0;->P:Lv0/Y;

    const/4 v7, 0x7

    invoke-direct {v6, v4, v5, v3, v7}, LL2/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v11, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_6
    check-cast v6, LK4/a;

    const/4 v8, 0x0

    iget-object v5, v0, LX2/J0;->K:LX2/U;

    move-object/from16 v3, p1

    move-object v7, v11

    invoke-static/range {v2 .. v8}, LX2/r1;->a(FLY2/i;LY2/g;LX2/U;LK4/a;Lv0/r;I)V

    invoke-virtual {v11, v12}, Lv0/r;->p(Z)V

    move-object/from16 v14, p1

    :goto_2
    iget-object v2, v14, LY2/i;->d:Lv0/e0;

    invoke-virtual {v2}, Lv0/e0;->h()J

    move-result-wide v2

    iget-object v4, v14, LY2/i;->e:Lv0/e0;

    invoke-virtual {v4}, Lv0/e0;->h()J

    move-result-wide v4

    invoke-virtual {v14}, LY2/i;->c()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    const/4 v15, 0x1

    xor-int/2addr v6, v15

    invoke-virtual {v11, v14}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v7

    iget-object v8, v0, LX2/J0;->M:LK4/a;

    invoke-virtual {v11, v8}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v9

    or-int/2addr v7, v9

    invoke-virtual {v11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-nez v7, :cond_7

    if-ne v9, v13, :cond_8

    :cond_7
    new-instance v9, LG0/c;

    const/16 v7, 0x12

    invoke-direct {v9, v14, v7, v8}, LG0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v11, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_8
    move-object v7, v9

    check-cast v7, LK4/a;

    sget-object v10, LH0/c;->I:LH0/h;

    move-object/from16 v9, v28

    invoke-virtual {v1, v9, v10}, LL2/f;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v8

    const/16 v12, 0x14

    int-to-float v12, v12

    const/16 v15, 0x3c

    int-to-float v15, v15

    add-float v15, v15, v27

    invoke-static {v8, v12, v15}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v8

    const/4 v12, 0x0

    move-object v15, v9

    move-object v9, v11

    move-object/from16 v32, v10

    move v10, v12

    invoke-static/range {v2 .. v10}, LX2/r1;->f(JJZLK4/a;LH0/q;Lv0/r;I)V

    sget-object v2, LH0/c;->K:LH0/h;

    invoke-virtual {v1, v15, v2}, LL2/f;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v2

    const/4 v3, -0x8

    int-to-float v3, v3

    const/16 v4, 0x34

    int-to-float v4, v4

    add-float v4, v4, v27

    invoke-static {v2, v3, v4}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v2

    const/16 v3, 0x30

    int-to-float v3, v3

    invoke-static {v2, v3}, Landroidx/compose/foundation/layout/c;->l(LH0/q;F)LH0/q;

    move-result-object v2

    invoke-virtual {v11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v13, :cond_9

    new-instance v3, LX2/M0;

    iget-object v4, v0, LX2/J0;->Q:Lv0/Y;

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, LX2/M0;-><init>(Lv0/Y;I)V

    invoke-virtual {v11, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_9
    check-cast v3, LK4/a;

    move-object/from16 v6, v29

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-static {v2, v5, v6, v3, v4}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v2

    move-object/from16 v3, v31

    invoke-static {v3, v5}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v3

    iget-wide v4, v11, Lv0/r;->T:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v4

    invoke-virtual {v11}, Lv0/r;->l()Lv0/l0;

    move-result-object v5

    invoke-static {v2, v11}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    sget-object v6, Lg1/k;->f:Lg1/j;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lg1/j;->b:Lg1/i;

    invoke-virtual {v11}, Lv0/r;->d0()V

    iget-boolean v7, v11, Lv0/r;->S:Z

    if-eqz v7, :cond_a

    invoke-virtual {v11, v6}, Lv0/r;->k(LK4/a;)V

    goto :goto_3

    :cond_a
    invoke-virtual {v11}, Lv0/r;->n0()V

    :goto_3
    sget-object v6, Lg1/j;->f:Lg1/h;

    invoke-static {v6, v3, v11}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->e:Lg1/h;

    invoke-static {v3, v5, v11}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->g:Lg1/h;

    iget-boolean v5, v11, Lv0/r;->S:Z

    if-nez v5, :cond_b

    invoke-virtual {v11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v5, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_c

    :cond_b
    invoke-static {v4, v11, v4, v3}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_c
    sget-object v3, Lg1/j;->d:Lg1/h;

    invoke-static {v3, v2, v11}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const v2, 0x7f070076

    const/4 v3, 0x0

    invoke-static {v2, v11, v3}, LP3/V;->a(ILv0/r;I)LT0/b;

    move-result-object v2

    sget-wide v5, LO0/u;->c:J

    const/16 v3, 0x18

    int-to-float v3, v3

    invoke-static {v15, v3}, Landroidx/compose/foundation/layout/c;->l(LH0/q;F)LH0/q;

    move-result-object v4

    const/16 v8, 0xdb0

    const/4 v9, 0x0

    const-string v3, "menu"

    move-object v7, v11

    invoke-static/range {v2 .. v9}, LO3/Q2;->a(LT0/b;Ljava/lang/String;LH0/q;JLv0/r;II)V

    const/4 v2, 0x1

    invoke-virtual {v11, v2}, Lv0/r;->p(Z)V

    iget-object v2, v14, LY2/i;->f:Lv0/g0;

    invoke-virtual {v2}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LY2/a;

    if-eqz v2, :cond_d

    const/4 v2, 0x1

    goto :goto_4

    :cond_d
    const/4 v2, 0x0

    :goto_4
    iget-object v3, v0, LX2/J0;->N:LL2/j;

    invoke-virtual {v11, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    invoke-virtual {v11, v14}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    or-int/2addr v4, v5

    invoke-virtual {v11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v4, :cond_e

    if-ne v5, v13, :cond_f

    :cond_e
    new-instance v5, LG0/c;

    const/16 v4, 0x13

    invoke-direct {v5, v3, v4, v14}, LG0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v11, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_f
    check-cast v5, LK4/a;

    move-object/from16 v3, v32

    invoke-virtual {v1, v15, v3}, LL2/f;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v1

    const/16 v3, 0x2f0

    int-to-float v3, v3

    add-float v3, v3, v27

    const/4 v4, 0x0

    const/4 v6, 0x1

    invoke-static {v4, v3, v6, v1}, Landroidx/compose/foundation/layout/b;->f(FFILH0/q;)LH0/q;

    move-result-object v1

    const/4 v3, 0x0

    invoke-static {v3, v1, v5, v11, v2}, LX2/r1;->g(ILH0/q;LK4/a;Lv0/r;Z)V

    goto :goto_5

    :cond_10
    move-object v11, v15

    invoke-virtual {v11}, Lv0/r;->U()V

    :goto_5
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method
