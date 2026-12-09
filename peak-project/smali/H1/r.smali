.class public final LH1/r;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    iput p2, p0, LH1/r;->I:I

    iput-object p1, p0, LH1/r;->J:Ljava/lang/Object;

    iput-object p3, p0, LH1/r;->K:Ljava/lang/Object;

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v0, p0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x2

    sget-object v4, Lx4/n;->a:Lx4/n;

    iget-object v5, v0, LH1/r;->K:Ljava/lang/Object;

    iget-object v6, v0, LH1/r;->J:Ljava/lang/Object;

    iget v7, v0, LH1/r;->I:I

    packed-switch v7, :pswitch_data_0

    move-object/from16 v1, p1

    check-cast v1, Lv0/r;

    move-object/from16 v7, p2

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    and-int/lit8 v7, v7, 0x3

    if-ne v7, v3, :cond_1

    invoke-virtual {v1}, Lv0/r;->D()Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Lv0/r;->U()V

    goto :goto_1

    :cond_1
    :goto_0
    check-cast v6, Lx2/k;

    iget-object v3, v6, Lx2/k;->J:Lx2/w;

    const-string v7, "null cannot be cast to non-null type androidx.navigation.compose.ComposeNavigator.Destination"

    invoke-static {v3, v7}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ly2/h;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, v3, Ly2/h;->R:LD0/g;

    check-cast v5, LQ/l;

    invoke-virtual {v3, v5, v6, v1, v2}, LD0/g;->c(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_1
    return-object v4

    :pswitch_0
    move-object/from16 v1, p1

    check-cast v1, Lv0/r;

    move-object/from16 v7, p2

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    and-int/lit8 v7, v7, 0x3

    if-ne v7, v3, :cond_3

    invoke-virtual {v1}, Lv0/r;->D()Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {v1}, Lv0/r;->U()V

    goto :goto_3

    :cond_3
    :goto_2
    check-cast v5, LD0/g;

    check-cast v6, LE0/i;

    invoke-static {v6, v5, v1, v2}, LP3/m5;->b(LE0/i;LD0/g;Lv0/r;I)V

    :goto_3
    return-object v4

    :pswitch_1
    move-object/from16 v1, p1

    check-cast v1, Lv0/r;

    move-object/from16 v7, p2

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    and-int/lit8 v7, v7, 0x3

    if-ne v7, v3, :cond_5

    invoke-virtual {v1}, Lv0/r;->D()Z

    move-result v3

    if-nez v3, :cond_4

    goto :goto_4

    :cond_4
    invoke-virtual {v1}, Lv0/r;->U()V

    goto :goto_5

    :cond_5
    :goto_4
    check-cast v6, Ly2/o;

    iget-object v3, v6, Ly2/o;->S:LD0/g;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    check-cast v5, Lx2/k;

    invoke-virtual {v3, v5, v1, v2}, LD0/g;->d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_5
    return-object v4

    :pswitch_2
    move-object/from16 v2, p1

    check-cast v2, Lv0/r;

    move-object/from16 v7, p2

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    and-int/lit8 v7, v7, 0x3

    if-ne v7, v3, :cond_7

    invoke-virtual {v2}, Lv0/r;->D()Z

    move-result v3

    if-nez v3, :cond_6

    goto :goto_6

    :cond_6
    invoke-virtual {v2}, Lv0/r;->U()V

    goto :goto_8

    :cond_7
    :goto_6
    sget v3, Ls0/b;->b:F

    sget v7, Ls0/b;->c:F

    invoke-static {v3, v7}, Landroidx/compose/foundation/layout/c;->a(FF)LH0/q;

    move-result-object v3

    check-cast v6, LY/b0;

    invoke-static {v3, v6}, Landroidx/compose/foundation/layout/b;->g(LH0/q;LY/b0;)LH0/q;

    move-result-object v3

    sget-object v6, LY/i;->d:LY/e;

    sget-object v7, LH0/c;->S:LH0/g;

    const/16 v8, 0x36

    invoke-static {v6, v7, v2, v8}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v6

    invoke-static {v2}, Lv0/b;->n(Lv0/r;)I

    move-result v7

    invoke-virtual {v2}, Lv0/r;->l()Lv0/l0;

    move-result-object v8

    invoke-static {v3, v2}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v3

    sget-object v9, Lg1/k;->f:Lg1/j;

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v9, Lg1/j;->b:Lg1/i;

    invoke-virtual {v2}, Lv0/r;->d0()V

    iget-boolean v10, v2, Lv0/r;->S:Z

    if-eqz v10, :cond_8

    invoke-virtual {v2, v9}, Lv0/r;->k(LK4/a;)V

    goto :goto_7

    :cond_8
    invoke-virtual {v2}, Lv0/r;->n0()V

    :goto_7
    sget-object v9, Lg1/j;->f:Lg1/h;

    invoke-static {v9, v6, v2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v6, Lg1/j;->e:Lg1/h;

    invoke-static {v6, v8, v2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v6, Lg1/j;->g:Lg1/h;

    iget-boolean v8, v2, Lv0/r;->S:Z

    if-nez v8, :cond_9

    invoke-virtual {v2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v8, v9}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_a

    :cond_9
    invoke-static {v7, v2, v7, v6}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_a
    sget-object v6, Lg1/j;->d:Lg1/h;

    invoke-static {v6, v3, v2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, LY/k0;->a:LY/k0;

    const/4 v6, 0x6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    check-cast v5, LD0/g;

    invoke-virtual {v5, v3, v2, v6}, LD0/g;->d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v2, v1}, Lv0/r;->p(Z)V

    :goto_8
    return-object v4

    :pswitch_3
    move-object/from16 v3, p1

    check-cast v3, LO0/s;

    move-object/from16 v7, p2

    check-cast v7, LR0/c;

    check-cast v6, Lg1/j0;

    iget-object v8, v6, Lg1/j0;->W:Lg1/I;

    invoke-virtual {v8}, Lg1/I;->I()Z

    move-result v8

    if-eqz v8, :cond_b

    iput-object v3, v6, Lg1/j0;->m0:LO0/s;

    iput-object v7, v6, Lg1/j0;->l0:LR0/c;

    iget-object v1, v6, Lg1/j0;->W:Lg1/I;

    invoke-static {v1}, Lg1/L;->a(Lg1/I;)Lg1/s0;

    move-result-object v1

    check-cast v1, Lh1/v;

    invoke-virtual {v1}, Lh1/v;->getSnapshotObserver()Lg1/u0;

    move-result-object v1

    sget-object v3, Lg1/j0;->s0:LO0/M;

    sget-object v3, Lg1/e;->L:Lg1/e;

    check-cast v5, Lg1/g0;

    invoke-virtual {v1, v6, v3, v5}, Lg1/u0;->a(Lg1/t0;LK4/c;LK4/a;)V

    iput-boolean v2, v6, Lg1/j0;->p0:Z

    goto :goto_9

    :cond_b
    iput-boolean v1, v6, Lg1/j0;->p0:Z

    :goto_9
    return-object v4

    :pswitch_4
    move-object/from16 v7, p1

    check-cast v7, Lv0/r;

    move-object/from16 v8, p2

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    move-result v8

    and-int/lit8 v9, v8, 0x3

    if-eq v9, v3, :cond_c

    move v3, v1

    goto :goto_a

    :cond_c
    move v3, v2

    :goto_a
    and-int/2addr v1, v8

    invoke-virtual {v7, v1, v3}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_12

    check-cast v6, Le1/A;

    iget-object v1, v6, Le1/A;->g:Lv0/g0;

    invoke-virtual {v1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    invoke-virtual {v7, v1}, Lv0/r;->c0(Ljava/lang/Object;)V

    invoke-virtual {v7, v3}, Lv0/r;->g(Z)Z

    move-result v1

    if-eqz v3, :cond_d

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    check-cast v5, LK4/e;

    invoke-interface {v5, v7, v1}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_c

    :cond_d
    iget v3, v7, Lv0/r;->l:I

    if-nez v3, :cond_e

    goto :goto_b

    :cond_e
    const-string v3, "No nodes can be emitted before calling dactivateToEndGroup"

    invoke-static {v3}, Lv0/s;->c(Ljava/lang/String;)V

    :goto_b
    iget-boolean v3, v7, Lv0/r;->S:Z

    if-nez v3, :cond_10

    if-nez v1, :cond_f

    invoke-virtual {v7}, Lv0/r;->T()V

    goto :goto_c

    :cond_f
    iget-object v1, v7, Lv0/r;->G:Lv0/B0;

    iget v3, v1, Lv0/B0;->g:I

    iget v1, v1, Lv0/B0;->h:I

    iget-object v5, v7, Lv0/r;->M:Lw0/b;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v5, v2}, Lw0/b;->e(Z)V

    iget-object v5, v5, Lw0/b;->b:Lw0/a;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lw0/i;->c:Lw0/i;

    iget-object v5, v5, Lw0/a;->a:Lw0/L;

    invoke-virtual {v5, v6}, Lw0/L;->e(Lw0/J;)V

    iget-object v5, v7, Lv0/r;->s:Ljava/util/ArrayList;

    invoke-static {v5, v3, v1}, Lv0/s;->a(Ljava/util/ArrayList;II)V

    iget-object v1, v7, Lv0/r;->G:Lv0/B0;

    invoke-virtual {v1}, Lv0/B0;->t()V

    :cond_10
    :goto_c
    iget-boolean v1, v7, Lv0/r;->y:Z

    if-eqz v1, :cond_11

    iget-object v1, v7, Lv0/r;->G:Lv0/B0;

    iget v1, v1, Lv0/B0;->i:I

    iget v3, v7, Lv0/r;->z:I

    if-ne v1, v3, :cond_11

    const/4 v1, -0x1

    iput v1, v7, Lv0/r;->z:I

    iput-boolean v2, v7, Lv0/r;->y:Z

    :cond_11
    invoke-virtual {v7, v2}, Lv0/r;->p(Z)V

    goto :goto_d

    :cond_12
    invoke-virtual {v7}, Lv0/r;->U()V

    :goto_d
    return-object v4

    :pswitch_5
    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    move-object/from16 v2, p2

    check-cast v2, Lo1/o;

    check-cast v6, Lh1/I0;

    iget-object v3, v6, Lh1/I0;->b:LO/z;

    iget v6, v2, Lo1/o;->g:I

    invoke-virtual {v3, v6}, LO/z;->b(I)Z

    move-result v3

    if-nez v3, :cond_13

    check-cast v5, LJ0/d;

    invoke-virtual {v5, v1, v2}, LJ0/d;->j(ILo1/o;)V

    iget-object v1, v5, LJ0/d;->P:LW4/c;

    invoke-interface {v1, v4}, LW4/q;->e(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_13
    return-object v4

    :pswitch_6
    move-object/from16 v7, p1

    check-cast v7, Lv0/r;

    move-object/from16 v8, p2

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    move-result v8

    and-int/lit8 v9, v8, 0x3

    if-eq v9, v3, :cond_14

    move v3, v1

    goto :goto_e

    :cond_14
    move v3, v2

    :goto_e
    and-int/2addr v8, v1

    invoke-virtual {v7, v8, v3}, Lv0/r;->R(IZ)Z

    move-result v3

    if-eqz v3, :cond_1e

    sget-object v3, LH0/n;->a:LH0/n;

    invoke-virtual {v7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    sget-object v9, Lv0/n;->a:Lv0/U;

    if-ne v8, v9, :cond_15

    sget-object v8, LH1/f;->M:LH1/f;

    invoke-virtual {v7, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_15
    check-cast v8, LK4/c;

    invoke-static {v3, v8}, Lo1/l;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v3

    check-cast v6, LH1/J;

    invoke-virtual {v7, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v8

    invoke-virtual {v7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    if-nez v8, :cond_16

    if-ne v10, v9, :cond_17

    :cond_16
    new-instance v10, LH1/o;

    invoke-direct {v10, v6, v1}, LH1/o;-><init>(LH1/J;I)V

    invoke-virtual {v7, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_17
    check-cast v10, LK4/c;

    invoke-static {v3, v10}, Landroidx/compose/ui/layout/a;->d(LH0/q;LK4/c;)LH0/q;

    move-result-object v11

    invoke-virtual {v6}, LH1/J;->getCanCalculatePosition()Z

    move-result v3

    const/high16 v6, 0x3f800000    # 1.0f

    if-eqz v3, :cond_18

    move v12, v6

    goto :goto_f

    :cond_18
    const/4 v3, 0x0

    move v12, v3

    :goto_f
    cmpg-float v3, v12, v6

    if-nez v3, :cond_19

    goto :goto_10

    :cond_19
    const/4 v14, 0x0

    const/4 v15, 0x1

    const/4 v13, 0x0

    const v16, 0x7effb

    invoke-static/range {v11 .. v16}, Landroidx/compose/ui/graphics/a;->c(LH0/q;FFLO0/P;ZI)LH0/q;

    move-result-object v11

    :goto_10
    check-cast v5, Lv0/Y;

    invoke-interface {v5}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LK4/e;

    invoke-virtual {v7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v9, :cond_1a

    sget-object v5, LH1/i;->c:LH1/i;

    invoke-virtual {v7, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1a
    check-cast v5, Le1/L;

    iget-wide v8, v7, Lv0/r;->T:J

    invoke-static {v8, v9}, Ljava/lang/Long;->hashCode(J)I

    move-result v6

    invoke-virtual {v7}, Lv0/r;->l()Lv0/l0;

    move-result-object v8

    invoke-static {v11, v7}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v9

    sget-object v10, Lg1/k;->f:Lg1/j;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v10, Lg1/j;->b:Lg1/i;

    invoke-virtual {v7}, Lv0/r;->d0()V

    iget-boolean v11, v7, Lv0/r;->S:Z

    if-eqz v11, :cond_1b

    invoke-virtual {v7, v10}, Lv0/r;->k(LK4/a;)V

    goto :goto_11

    :cond_1b
    invoke-virtual {v7}, Lv0/r;->n0()V

    :goto_11
    sget-object v10, Lg1/j;->f:Lg1/h;

    invoke-static {v10, v5, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v5, Lg1/j;->e:Lg1/h;

    invoke-static {v5, v8, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v5, Lg1/j;->g:Lg1/h;

    iget-boolean v8, v7, Lv0/r;->S:Z

    if-nez v8, :cond_1c

    invoke-virtual {v7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v8, v10}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_1d

    :cond_1c
    invoke-static {v6, v7, v6, v5}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_1d
    sget-object v5, Lg1/j;->d:Lg1/h;

    invoke-static {v5, v9, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v3, v7, v2}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v7, v1}, Lv0/r;->p(Z)V

    goto :goto_12

    :cond_1e
    invoke-virtual {v7}, Lv0/r;->U()V

    :goto_12
    return-object v4

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
