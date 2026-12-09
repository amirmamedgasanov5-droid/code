.class public final synthetic LA1/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    iput p2, p0, LA1/a;->I:I

    iput-object p1, p0, LA1/a;->J:Ljava/lang/Object;

    iput-object p3, p0, LA1/a;->K:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 36

    move-object/from16 v0, p0

    iget v1, v0, LA1/a;->I:I

    packed-switch v1, :pswitch_data_0

    move-object/from16 v1, p1

    check-cast v1, La0/c;

    move-object/from16 v15, p2

    check-cast v15, Lv0/r;

    move-object/from16 v2, p3

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const-string v3, "$this$item"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v1, v2, 0x11

    const/16 v3, 0x10

    const/4 v14, 0x1

    const/4 v4, 0x0

    if-eq v1, v3, :cond_0

    move v1, v14

    goto :goto_0

    :cond_0
    move v1, v4

    :goto_0
    and-int/2addr v2, v14

    invoke-virtual {v15, v2, v1}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_6

    sget-object v1, LH0/n;->a:LH0/n;

    const/16 v2, 0xa

    int-to-float v7, v2

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/16 v10, 0xd

    move-object v5, v1

    invoke-static/range {v5 .. v10}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v2

    sget-object v3, LH0/c;->I:LH0/h;

    invoke-static {v3, v4}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v3

    iget-wide v5, v15, Lv0/r;->T:J

    invoke-static {v5, v6}, Ljava/lang/Long;->hashCode(J)I

    move-result v5

    invoke-virtual {v15}, Lv0/r;->l()Lv0/l0;

    move-result-object v6

    invoke-static {v2, v15}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    sget-object v7, Lg1/k;->f:Lg1/j;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v7, Lg1/j;->b:Lg1/i;

    invoke-virtual {v15}, Lv0/r;->d0()V

    iget-boolean v8, v15, Lv0/r;->S:Z

    if-eqz v8, :cond_1

    invoke-virtual {v15, v7}, Lv0/r;->k(LK4/a;)V

    goto :goto_1

    :cond_1
    invoke-virtual {v15}, Lv0/r;->n0()V

    :goto_1
    sget-object v7, Lg1/j;->f:Lg1/h;

    invoke-static {v7, v3, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->e:Lg1/h;

    invoke-static {v3, v6, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->g:Lg1/h;

    iget-boolean v6, v15, Lv0/r;->S:Z

    if-nez v6, :cond_2

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v6, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    :cond_2
    invoke-static {v5, v15, v5, v3}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_3
    sget-object v3, Lg1/j;->d:Lg1/h;

    invoke-static {v3, v2, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v22, LO2/b;->f:Lr1/N;

    sget-object v2, LL2/g;->J:LL2/g;

    iget-object v3, v0, LA1/a;->J:Ljava/lang/Object;

    check-cast v3, LY2/i;

    invoke-virtual {v15, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    iget-object v6, v0, LA1/a;->K:Ljava/lang/Object;

    check-cast v6, LY2/g;

    invoke-virtual {v15, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v7

    or-int/2addr v5, v7

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-nez v5, :cond_4

    sget-object v5, Lv0/n;->a:Lv0/U;

    if-ne v7, v5, :cond_5

    :cond_4
    new-instance v7, LG0/c;

    const/16 v5, 0x11

    invoke-direct {v7, v3, v5, v6}, LG0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v15, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5
    check-cast v7, LK4/a;

    invoke-static {v1, v4, v2, v7, v14}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v8

    const/16 v1, 0x30

    int-to-float v11, v1

    const/16 v1, 0x8

    int-to-float v12, v1

    const/4 v9, 0x0

    const/4 v13, 0x1

    move v10, v12

    invoke-static/range {v8 .. v13}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v3

    sget-wide v4, LX2/r1;->a:J

    const/16 v21, 0x0

    const/16 v24, 0x186

    const-string v2, "+ add set"

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const/4 v1, 0x0

    move-object v14, v1

    const-wide/16 v16, 0x0

    move-object v1, v15

    move-wide/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/high16 v25, 0x180000

    const v26, 0xfff8

    move-object/from16 v23, v1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lv0/r;->p(Z)V

    goto :goto_2

    :cond_6
    move-object v1, v15

    invoke-virtual {v1}, Lv0/r;->U()V

    :goto_2
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_0
    move-object/from16 v1, p1

    check-cast v1, La0/c;

    move-object/from16 v4, p2

    check-cast v4, Lv0/r;

    move-object/from16 v2, p3

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const-string v3, "$this$item"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v3, v2, 0x6

    if-nez v3, :cond_8

    invoke-virtual {v4, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    const/4 v3, 0x4

    goto :goto_3

    :cond_7
    const/4 v3, 0x2

    :goto_3
    or-int/2addr v2, v3

    :cond_8
    and-int/lit8 v3, v2, 0x13

    const/16 v5, 0x12

    const/4 v6, 0x1

    if-eq v3, v5, :cond_9

    move v3, v6

    goto :goto_4

    :cond_9
    const/4 v3, 0x0

    :goto_4
    and-int/2addr v2, v6

    invoke-virtual {v4, v2, v3}, Lv0/r;->R(IZ)Z

    move-result v2

    sget-object v5, Lx4/n;->a:Lx4/n;

    if-eqz v2, :cond_c

    iget-object v2, v0, LA1/a;->J:Ljava/lang/Object;

    check-cast v2, LY2/g;

    sget-object v22, LO2/b;->b:Lr1/N;

    sget-wide v27, LO0/u;->c:J

    sget-object v3, LH0/n;->a:LH0/n;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v3, v6}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v3

    iget-object v6, v0, LA1/a;->K:Ljava/lang/Object;

    check-cast v6, LK4/a;

    invoke-virtual {v4, v6}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v7

    invoke-virtual {v4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-nez v7, :cond_a

    sget-object v7, Lv0/n;->a:Lv0/U;

    if-ne v8, v7, :cond_b

    :cond_a
    new-instance v8, LT2/m;

    const/4 v7, 0x3

    invoke-direct {v8, v6, v7}, LT2/m;-><init>(LK4/a;I)V

    invoke-virtual {v4, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_b
    check-cast v8, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    invoke-static {v3, v5, v8}, La1/B;->a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;

    move-result-object v3

    invoke-static {v1, v3}, La0/c;->a(La0/c;LH0/q;)LH0/q;

    move-result-object v6

    const/16 v1, 0x9

    int-to-float v10, v1

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v7, 0x0

    const/4 v11, 0x7

    invoke-static/range {v6 .. v11}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v3

    const/16 v21, 0x0

    const/16 v24, 0x180

    iget-object v2, v2, LY2/g;->b:Ljava/lang/String;

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const-wide/16 v15, 0x0

    const/16 v17, 0x2

    const/16 v18, 0x0

    const/16 v19, 0x1

    const/16 v20, 0x0

    const v25, 0x180c30

    const v26, 0xd7f8

    move-object v1, v4

    move-object/from16 v29, v5

    move-wide/from16 v4, v27

    move-object/from16 v23, v1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    goto :goto_5

    :cond_c
    move-object v1, v4

    move-object/from16 v29, v5

    invoke-virtual {v1}, Lv0/r;->U()V

    :goto_5
    return-object v29

    :pswitch_1
    move-object/from16 v1, p1

    check-cast v1, LQ/x;

    move-object/from16 v2, p2

    check-cast v2, Lv0/r;

    move-object/from16 v3, p3

    check-cast v3, Ljava/lang/Integer;

    const-string v3, "$this$AnimatedVisibility"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v0, LA1/a;->J:Ljava/lang/Object;

    check-cast v1, LY2/l;

    invoke-virtual {v2, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {v2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v3, :cond_d

    sget-object v3, Lv0/n;->a:Lv0/U;

    if-ne v4, v3, :cond_e

    :cond_d
    new-instance v4, LG0/c;

    iget-object v3, v0, LA1/a;->K:Ljava/lang/Object;

    check-cast v3, Lv0/Y;

    const/16 v5, 0x10

    invoke-direct {v4, v1, v5, v3}, LG0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v2, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_e
    check-cast v4, LK4/a;

    const/4 v1, 0x0

    invoke-static {v4, v2, v1}, LX2/A1;->f(LK4/a;Lv0/r;I)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_2
    move-object/from16 v1, p1

    check-cast v1, LQ/x;

    move-object/from16 v2, p2

    check-cast v2, Lv0/r;

    move-object/from16 v3, p3

    check-cast v3, Ljava/lang/Integer;

    const-string v3, "$this$AnimatedVisibility"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v0, LA1/a;->J:Ljava/lang/Object;

    check-cast v1, LY2/i;

    invoke-virtual {v2, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {v2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    sget-object v5, Lv0/n;->a:Lv0/U;

    iget-object v6, v0, LA1/a;->K:Ljava/lang/Object;

    check-cast v6, Lv0/Y;

    if-nez v3, :cond_f

    if-ne v4, v5, :cond_10

    :cond_f
    new-instance v4, LL2/n;

    const/16 v3, 0x18

    invoke-direct {v4, v1, v3, v6}, LL2/n;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v2, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_10
    check-cast v4, LK4/c;

    invoke-virtual {v2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v5, :cond_11

    new-instance v1, LX2/M0;

    const/4 v3, 0x0

    invoke-direct {v1, v6, v3}, LX2/M0;-><init>(Lv0/Y;I)V

    invoke-virtual {v2, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_11
    check-cast v1, LK4/a;

    const/16 v3, 0x30

    invoke-static {v3, v1, v4, v2}, LX2/u1;->a(ILK4/a;LK4/c;Lv0/r;)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_3
    move-object/from16 v1, p1

    check-cast v1, LQ/x;

    move-object/from16 v15, p2

    check-cast v15, Lv0/r;

    move-object/from16 v2, p3

    check-cast v2, Ljava/lang/Integer;

    const-string v2, "$this$AnimatedVisibility"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v0, LA1/a;->K:Ljava/lang/Object;

    check-cast v1, Lv0/Y;

    invoke-interface {v1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LW2/b;

    const/4 v10, 0x0

    if-eqz v1, :cond_18

    const v2, -0x67a52a8a

    invoke-virtual {v15, v2}, Lv0/r;->Z(I)V

    sget-object v3, LH0/n;->a:LH0/n;

    const/16 v2, 0x10

    int-to-float v4, v2

    const/4 v5, 0x0

    const/4 v6, 0x2

    invoke-static {v4, v5, v6, v3}, Landroidx/compose/foundation/layout/b;->j(FFILH0/q;)LH0/q;

    move-result-object v4

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v4, v5}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v4

    sget-wide v7, LW2/s;->a:J

    sget-object v5, LW2/s;->b:Le0/c;

    invoke-static {v4, v7, v8, v5}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v4

    int-to-float v6, v6

    sget-wide v7, LO2/a;->g:J

    invoke-static {v4, v6, v7, v8, v5}, LO3/H3;->a(LH0/q;FJLO0/P;)LH0/q;

    move-result-object v16

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    sget-object v5, Lv0/n;->a:Lv0/U;

    if-ne v4, v5, :cond_12

    new-instance v4, LW/i;

    invoke-direct {v4}, LW/i;-><init>()V

    invoke-virtual {v15, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_12
    move-object/from16 v17, v4

    check-cast v17, LW/i;

    iget-object v4, v0, LA1/a;->J:Ljava/lang/Object;

    check-cast v4, LW2/d;

    invoke-virtual {v15, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v6

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-nez v6, :cond_13

    if-ne v7, v5, :cond_14

    :cond_13
    new-instance v7, LA2/e;

    const/16 v5, 0xe

    invoke-direct {v7, v5, v4}, LA2/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v15, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_14
    move-object/from16 v21, v7

    check-cast v21, LK4/a;

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v18, 0x0

    const/16 v22, 0x1c

    invoke-static/range {v16 .. v22}, Landroidx/compose/foundation/a;->c(LH0/q;LW/i;LT/b0;ZLo1/g;LK4/a;I)LH0/q;

    move-result-object v4

    const/16 v5, 0xa

    int-to-float v5, v5

    const/4 v6, 0x5

    int-to-float v6, v6

    invoke-static {v4, v5, v6}, Landroidx/compose/foundation/layout/b;->i(LH0/q;FF)LH0/q;

    move-result-object v4

    sget-object v6, LH0/c;->S:LH0/g;

    sget-object v7, LY/i;->a:LY/b;

    const/16 v8, 0x30

    invoke-static {v7, v6, v15, v8}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v6

    iget-wide v11, v15, Lv0/r;->T:J

    invoke-static {v11, v12}, Ljava/lang/Long;->hashCode(J)I

    move-result v7

    invoke-virtual {v15}, Lv0/r;->l()Lv0/l0;

    move-result-object v9

    invoke-static {v4, v15}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v4

    sget-object v11, Lg1/k;->f:Lg1/j;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v11, Lg1/j;->b:Lg1/i;

    invoke-virtual {v15}, Lv0/r;->d0()V

    iget-boolean v12, v15, Lv0/r;->S:Z

    if-eqz v12, :cond_15

    invoke-virtual {v15, v11}, Lv0/r;->k(LK4/a;)V

    goto :goto_6

    :cond_15
    invoke-virtual {v15}, Lv0/r;->n0()V

    :goto_6
    sget-object v11, Lg1/j;->f:Lg1/h;

    invoke-static {v11, v6, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v6, Lg1/j;->e:Lg1/h;

    invoke-static {v6, v9, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v6, Lg1/j;->g:Lg1/h;

    iget-boolean v9, v15, Lv0/r;->S:Z

    if-nez v9, :cond_16

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v9, v11}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_17

    :cond_16
    invoke-static {v7, v15, v7, v6}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_17
    sget-object v6, Lg1/j;->d:Lg1/h;

    invoke-static {v6, v4, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/16 v4, 0x24

    int-to-float v4, v4

    iget-object v6, v1, LW2/b;->b:LW2/e;

    const/4 v7, 0x0

    invoke-static {v6, v4, v7, v15, v8}, LW2/l;->a(LW2/e;FLH0/q;Lv0/r;I)V

    sget-object v16, Lv1/n;->K:Lv1/A;

    sget-object v9, Lv1/y;->O:Lv1/y;

    const/16 v4, 0xc

    invoke-static {v4}, LO3/D;->b(I)J

    move-result-wide v27

    invoke-static {v2}, LO3/D;->b(I)J

    move-result-wide v29

    sget-wide v31, LO0/u;->c:J

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v2, 0x0

    const/16 v8, 0xe

    move v4, v5

    move v5, v2

    invoke-static/range {v3 .. v8}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v3

    const/16 v22, 0x0

    const v24, 0x30db0

    iget-object v2, v1, LW2/b;->c:Ljava/lang/String;

    const/4 v8, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x3

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v25, 0xc06

    const v26, 0x1db90

    move-wide/from16 v4, v31

    move-wide/from16 v6, v27

    move v1, v10

    move-object/from16 v10, v16

    move-object/from16 p1, v15

    move-wide/from16 v15, v29

    move-object/from16 v23, p1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v2, 0x1

    move-object/from16 v3, p1

    invoke-virtual {v3, v2}, Lv0/r;->p(Z)V

    :goto_7
    invoke-virtual {v3, v1}, Lv0/r;->p(Z)V

    goto :goto_8

    :cond_18
    move v1, v10

    move-object v3, v15

    const v2, -0x67dc1d27

    invoke-virtual {v3, v2}, Lv0/r;->Z(I)V

    goto :goto_7

    :goto_8
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_4
    move-object/from16 v1, p1

    check-cast v1, La1/r;

    move-object/from16 v2, p2

    check-cast v2, La1/r;

    move-object/from16 v3, p3

    check-cast v3, LN0/b;

    iget-object v4, v0, LA1/a;->J:Ljava/lang/Object;

    check-cast v4, LV/T;

    const-wide/16 v5, 0x0

    iput-wide v5, v4, LV/T;->f0:J

    iget-object v7, v4, LV/T;->Z:LK4/c;

    invoke-interface {v7, v1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    if-eqz v7, :cond_1b

    iget-boolean v7, v4, LV/T;->e0:Z

    if-nez v7, :cond_1a

    iget-object v7, v4, LV/T;->c0:LW4/c;

    const/4 v8, 0x0

    if-nez v7, :cond_19

    const v7, 0x7fffffff

    const/4 v9, 0x6

    invoke-static {v7, v9, v8}, LW4/j;->a(IILW4/a;)LW4/c;

    move-result-object v7

    iput-object v7, v4, LV/T;->c0:LW4/c;

    :cond_19
    const/4 v7, 0x1

    iput-boolean v7, v4, LV/T;->e0:Z

    invoke-virtual {v4}, LH0/p;->Y0()LU4/w;

    move-result-object v7

    new-instance v9, LV/S;

    invoke-direct {v9, v4, v8}, LV/S;-><init>(LV/T;LB4/d;)V

    const/4 v10, 0x3

    invoke-static {v7, v8, v8, v9, v10}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    :cond_1a
    iget-object v7, v0, LA1/a;->K:Ljava/lang/Object;

    check-cast v7, LJ/g;

    invoke-static {v7, v1, v5, v6}, LO3/t4;->a(LJ/g;La1/r;J)V

    iget-wide v1, v2, La1/r;->c:J

    iget-wide v5, v3, LN0/b;->a:J

    invoke-static {v1, v2, v5, v6}, LN0/b;->g(JJ)J

    move-result-wide v1

    iget-object v3, v4, LV/T;->c0:LW4/c;

    if-eqz v3, :cond_1b

    new-instance v4, LV/u;

    invoke-direct {v4, v1, v2}, LV/u;-><init>(J)V

    invoke-interface {v3, v4}, LW4/q;->e(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1b
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_5
    move-object/from16 v1, p1

    check-cast v1, LY/o;

    move-object/from16 v4, p2

    check-cast v4, Lv0/r;

    move-object/from16 v2, p3

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const-string v3, "$this$Tile"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v3, v2, 0x6

    if-nez v3, :cond_1d

    invoke-virtual {v4, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1c

    const/4 v3, 0x4

    goto :goto_9

    :cond_1c
    const/4 v3, 0x2

    :goto_9
    or-int/2addr v2, v3

    :cond_1d
    move/from16 v27, v2

    and-int/lit8 v2, v27, 0x13

    const/4 v5, 0x1

    const/16 v3, 0x12

    const/4 v15, 0x0

    if-eq v2, v3, :cond_1e

    move v2, v5

    goto :goto_a

    :cond_1e
    move v2, v15

    :goto_a
    and-int/lit8 v3, v27, 0x1

    invoke-virtual {v4, v3, v2}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_24

    sget-object v14, LH0/n;->a:LH0/n;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v14, v2}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v2

    const/16 v3, 0x13

    int-to-float v3, v3

    invoke-static {v2, v3}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v2

    sget-object v3, LH0/c;->I:LH0/h;

    invoke-interface {v1, v2, v3}, LY/o;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v2

    sget-object v3, LY/i;->e:LY/e;

    sget-object v6, LH0/c;->S:LH0/g;

    const/16 v7, 0x36

    invoke-static {v3, v6, v4, v7}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v3

    iget-wide v6, v4, Lv0/r;->T:J

    invoke-static {v6, v7}, Ljava/lang/Long;->hashCode(J)I

    move-result v6

    invoke-virtual {v4}, Lv0/r;->l()Lv0/l0;

    move-result-object v7

    invoke-static {v2, v4}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    sget-object v8, Lg1/k;->f:Lg1/j;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v8, Lg1/j;->b:Lg1/i;

    invoke-virtual {v4}, Lv0/r;->d0()V

    iget-boolean v9, v4, Lv0/r;->S:Z

    if-eqz v9, :cond_1f

    invoke-virtual {v4, v8}, Lv0/r;->k(LK4/a;)V

    goto :goto_b

    :cond_1f
    invoke-virtual {v4}, Lv0/r;->n0()V

    :goto_b
    sget-object v8, Lg1/j;->f:Lg1/h;

    invoke-static {v8, v3, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->e:Lg1/h;

    invoke-static {v3, v7, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->g:Lg1/h;

    iget-boolean v7, v4, Lv0/r;->S:Z

    if-nez v7, :cond_20

    invoke-virtual {v4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v7, v8}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_21

    :cond_20
    invoke-static {v6, v4, v6, v3}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_21
    sget-object v3, Lg1/j;->d:Lg1/h;

    invoke-static {v3, v2, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v22, LO2/b;->f:Lr1/N;

    sget-wide v28, LO2/a;->j:J

    const/16 v21, 0x0

    const/16 v24, 0x186

    const-string v2, "new pr\'s"

    const/4 v3, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const/16 v16, 0x0

    move-object/from16 v33, v14

    move-object/from16 v14, v16

    const-wide/16 v16, 0x0

    move-wide/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x1

    const/16 v20, 0x0

    const v25, 0x180d80

    const v26, 0xcffa

    move-object/from16 p1, v4

    move-wide/from16 v4, v28

    move-object/from16 v23, p1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    sget-object v3, Lv0/n;->a:Lv0/U;

    iget-object v4, v0, LA1/a;->K:Ljava/lang/Object;

    check-cast v4, Lv0/Y;

    if-ne v2, v3, :cond_22

    new-instance v2, LI2/h;

    const/16 v3, 0x9

    invoke-direct {v2, v4, v3}, LI2/h;-><init>(Lv0/Y;I)V

    move-object/from16 v5, p1

    invoke-virtual {v5, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    goto :goto_c

    :cond_22
    move-object/from16 v5, p1

    :goto_c
    check-cast v2, LK4/c;

    const/4 v3, 0x0

    const/4 v6, 0x6

    invoke-static {v6, v3, v2, v5}, LT2/J;->f(ILH0/q;LK4/c;Lv0/r;)V

    const/4 v2, 0x1

    invoke-virtual {v5, v2}, Lv0/r;->p(Z)V

    invoke-interface {v4}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_23

    const v2, -0x7a2e13e6

    invoke-virtual {v5, v2}, Lv0/r;->Z(I)V

    sget-object v22, LO2/b;->i:Lr1/N;

    sget-object v2, LH0/c;->O:LH0/h;

    move-object/from16 v3, v33

    invoke-interface {v1, v3, v2}, LY/o;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v3

    const/16 v21, 0x0

    const/16 v24, 0x186

    const-string v2, "last 7 days"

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

    const/16 v19, 0x3

    const/16 v20, 0x0

    const v25, 0x180c00

    const v26, 0xdff8

    move-object v1, v5

    move-wide/from16 v4, v28

    move-object/from16 v23, v1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lv0/r;->p(Z)V

    goto :goto_d

    :cond_23
    move-object v4, v5

    const/4 v2, 0x0

    const v5, -0x7a2b96f2

    invoke-virtual {v4, v5}, Lv0/r;->Z(I)V

    iget-object v5, v0, LA1/a;->J:Ljava/lang/Object;

    check-cast v5, LT2/u;

    iget v5, v5, LT2/u;->c:I

    const-string v6, " new pr\'s"

    invoke-static {v5, v6}, LA/f;->j(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    and-int/lit8 v6, v27, 0xe

    invoke-static {v1, v5, v3, v4, v6}, LT2/J;->l(LY/o;Ljava/lang/String;LH0/q;Lv0/r;I)V

    invoke-virtual {v4, v2}, Lv0/r;->p(Z)V

    goto :goto_d

    :cond_24
    invoke-virtual {v4}, Lv0/r;->U()V

    :goto_d
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_6
    move-object/from16 v1, p1

    check-cast v1, Le1/N;

    move-object/from16 v2, p2

    check-cast v2, Le1/K;

    move-object/from16 v3, p3

    check-cast v3, LD1/a;

    const-string v3, "$this$layout"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "measurable"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, v0, LA1/a;->J:Ljava/lang/Object;

    check-cast v3, LR/c;

    invoke-virtual {v3}, LR/c;->d()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    const/high16 v4, -0x3ceb0000    # -149.0f

    mul-float/2addr v3, v4

    const/high16 v4, 0x43470000    # 199.0f

    add-float/2addr v3, v4

    iget-object v4, v0, LA1/a;->K:Ljava/lang/Object;

    check-cast v4, LD1/c;

    invoke-interface {v4}, LD1/c;->j()F

    move-result v5

    mul-float/2addr v5, v3

    float-to-int v3, v5

    const/4 v5, 0x0

    if-gez v3, :cond_25

    move v3, v5

    :cond_25
    const/high16 v6, 0x42480000    # 50.0f

    invoke-interface {v4}, LD1/c;->j()F

    move-result v4

    mul-float/2addr v4, v6

    float-to-int v4, v4

    const/4 v6, 0x1

    if-ltz v3, :cond_26

    move v7, v6

    goto :goto_e

    :cond_26
    move v7, v5

    :goto_e
    if-ltz v4, :cond_27

    move v5, v6

    :cond_27
    and-int/2addr v5, v7

    if-nez v5, :cond_28

    const-string v5, "width and height must be >= 0"

    invoke-static {v5}, LD1/i;->a(Ljava/lang/String;)V

    :cond_28
    invoke-static {v3, v3, v4, v4}, LD1/b;->h(IIII)J

    move-result-wide v5

    invoke-interface {v2, v5, v6}, Le1/K;->q(J)Le1/X;

    move-result-object v2

    new-instance v5, LR2/B;

    const/4 v6, 0x0

    invoke-direct {v5, v2, v6}, LR2/B;-><init>(Le1/X;I)V

    sget-object v2, Ly4/t;->I:Ly4/t;

    invoke-interface {v1, v3, v4, v2, v5}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object v1

    return-object v1

    :pswitch_7
    move-object/from16 v1, p1

    check-cast v1, LK4/e;

    move-object/from16 v4, p2

    check-cast v4, Lv0/r;

    move-object/from16 v2, p3

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const-string v3, "inner"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v3, v2, 0x6

    if-nez v3, :cond_2a

    invoke-virtual {v4, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_29

    const/4 v3, 0x4

    goto :goto_f

    :cond_29
    const/4 v3, 0x2

    :goto_f
    or-int/2addr v2, v3

    :cond_2a
    move/from16 v27, v2

    and-int/lit8 v2, v27, 0x13

    const/4 v5, 0x1

    const/16 v3, 0x12

    const/4 v15, 0x0

    if-eq v2, v3, :cond_2b

    move v2, v5

    goto :goto_10

    :cond_2b
    move v2, v15

    :goto_10
    and-int/lit8 v3, v27, 0x1

    invoke-virtual {v4, v3, v2}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_30

    sget-object v6, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    const/16 v14, 0xe

    int-to-float v7, v14

    const/16 v2, 0x2a

    int-to-float v9, v2

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/16 v11, 0xa

    invoke-static/range {v6 .. v11}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v2

    sget-object v3, LH0/c;->L:LH0/h;

    invoke-static {v3, v15}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v3

    iget-wide v6, v4, Lv0/r;->T:J

    invoke-static {v6, v7}, Ljava/lang/Long;->hashCode(J)I

    move-result v6

    invoke-virtual {v4}, Lv0/r;->l()Lv0/l0;

    move-result-object v7

    invoke-static {v2, v4}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    sget-object v8, Lg1/k;->f:Lg1/j;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v8, Lg1/j;->b:Lg1/i;

    invoke-virtual {v4}, Lv0/r;->d0()V

    iget-boolean v9, v4, Lv0/r;->S:Z

    if-eqz v9, :cond_2c

    invoke-virtual {v4, v8}, Lv0/r;->k(LK4/a;)V

    goto :goto_11

    :cond_2c
    invoke-virtual {v4}, Lv0/r;->n0()V

    :goto_11
    sget-object v8, Lg1/j;->f:Lg1/h;

    invoke-static {v8, v3, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->e:Lg1/h;

    invoke-static {v3, v7, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->g:Lg1/h;

    iget-boolean v7, v4, Lv0/r;->S:Z

    if-nez v7, :cond_2d

    invoke-virtual {v4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v7, v8}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2e

    :cond_2d
    invoke-static {v6, v4, v6, v3}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_2e
    sget-object v3, Lg1/j;->d:Lg1/h;

    invoke-static {v3, v2, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-object v2, v0, LA1/a;->J:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_2f

    const v2, 0x69ebb15e

    invoke-virtual {v4, v2}, Lv0/r;->Z(I)V

    sget-object v22, LO2/b;->p:Lr1/N;

    sget-wide v28, LO2/a;->j:J

    iget-object v2, v0, LA1/a;->K:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    const/16 v21, 0x0

    const/16 v24, 0x180

    const/4 v3, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const/16 v16, 0x0

    move/from16 v30, v14

    move-object/from16 v14, v16

    const-wide/16 v16, 0x0

    move-wide/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/high16 v25, 0x180000

    const v26, 0xfffa

    move-object/from16 p1, v4

    move-wide/from16 v4, v28

    move-object/from16 v23, p1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v2, p1

    const/4 v3, 0x0

    :goto_12
    invoke-virtual {v2, v3}, Lv0/r;->p(Z)V

    goto :goto_13

    :cond_2f
    move-object v2, v4

    move/from16 v30, v14

    move v3, v15

    const v4, 0x694b47d0

    invoke-virtual {v2, v4}, Lv0/r;->Z(I)V

    goto :goto_12

    :goto_13
    and-int/lit8 v3, v27, 0xe

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v2, v3}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x1

    invoke-virtual {v2, v1}, Lv0/r;->p(Z)V

    goto :goto_14

    :cond_30
    move-object v2, v4

    invoke-virtual {v2}, Lv0/r;->U()V

    :goto_14
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_8
    move-object/from16 v1, p1

    check-cast v1, LL2/f;

    move-object/from16 v4, p2

    check-cast v4, Lv0/r;

    move-object/from16 v2, p3

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const-string v3, "$this$FigmaFrame"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v3, v2, 0x6

    const/4 v5, 0x2

    const/4 v15, 0x4

    if-nez v3, :cond_32

    invoke-virtual {v4, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_31

    move v3, v15

    goto :goto_15

    :cond_31
    move v3, v5

    :goto_15
    or-int/2addr v2, v3

    :cond_32
    and-int/lit8 v3, v2, 0x13

    const/4 v14, 0x1

    const/16 v6, 0x12

    const/4 v13, 0x0

    if-eq v3, v6, :cond_33

    move v3, v14

    goto :goto_16

    :cond_33
    move v3, v13

    :goto_16
    and-int/2addr v2, v14

    invoke-virtual {v4, v2, v3}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_40

    invoke-virtual {v4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    sget-object v3, Lv0/n;->a:Lv0/U;

    if-ne v2, v3, :cond_34

    invoke-static {v4}, Lv0/b;->k(Lv0/r;)LU4/w;

    move-result-object v2

    invoke-virtual {v4, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_34
    move-object/from16 v27, v2

    check-cast v27, LU4/w;

    invoke-static {v4}, LO3/P2;->a(Lv0/r;)LL2/j;

    move-result-object v28

    invoke-virtual {v4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v3, :cond_35

    new-instance v2, LF0/v;

    invoke-direct {v2}, LF0/v;-><init>()V

    invoke-virtual {v4, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_35
    move-object v11, v2

    check-cast v11, LF0/v;

    const/16 v2, 0x17e

    int-to-float v2, v2

    iget v1, v1, LL2/f;->b:F

    add-float/2addr v2, v1

    sget-object v1, LH0/n;->a:LH0/n;

    sget-object v3, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    invoke-static {v4}, LO3/M3;->a(Lv0/r;)LT/H0;

    move-result-object v6

    invoke-static {v3, v6}, LO3/M3;->b(LH0/q;LT/H0;)LH0/q;

    move-result-object v3

    const/16 v6, 0x14

    int-to-float v6, v6

    const/4 v7, 0x0

    invoke-static {v6, v7, v5, v3}, Landroidx/compose/foundation/layout/b;->j(FFILH0/q;)LH0/q;

    move-result-object v3

    sget-object v5, LY/i;->c:LY/d;

    sget-object v6, LH0/c;->U:LH0/f;

    invoke-static {v5, v6, v4, v13}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v5

    iget-wide v6, v4, Lv0/r;->T:J

    invoke-static {v6, v7}, Ljava/lang/Long;->hashCode(J)I

    move-result v6

    invoke-virtual {v4}, Lv0/r;->l()Lv0/l0;

    move-result-object v7

    invoke-static {v3, v4}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v3

    sget-object v8, Lg1/k;->f:Lg1/j;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v8, Lg1/j;->b:Lg1/i;

    invoke-virtual {v4}, Lv0/r;->d0()V

    iget-boolean v9, v4, Lv0/r;->S:Z

    if-eqz v9, :cond_36

    invoke-virtual {v4, v8}, Lv0/r;->k(LK4/a;)V

    goto :goto_17

    :cond_36
    invoke-virtual {v4}, Lv0/r;->n0()V

    :goto_17
    sget-object v8, Lg1/j;->f:Lg1/h;

    invoke-static {v8, v5, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v5, Lg1/j;->e:Lg1/h;

    invoke-static {v5, v7, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v5, Lg1/j;->g:Lg1/h;

    iget-boolean v7, v4, Lv0/r;->S:Z

    if-nez v7, :cond_37

    invoke-virtual {v4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v7, v8}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_38

    :cond_37
    invoke-static {v6, v4, v6, v5}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_38
    sget-object v5, Lg1/j;->d:Lg1/h;

    invoke-static {v5, v3, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v1, v2}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v2

    invoke-static {v2, v4}, LY/c;->d(LH0/q;Lv0/r;)V

    iget-object v2, v0, LA1/a;->J:Ljava/lang/Object;

    move-object v5, v2

    check-cast v5, LY2/g;

    sget-object v22, LO2/b;->b:Lr1/N;

    sget-wide v29, LO0/u;->c:J

    const/16 v2, 0xca

    int-to-float v2, v2

    invoke-static {v1, v2}, Landroidx/compose/foundation/layout/c;->o(LH0/q;F)LH0/q;

    move-result-object v3

    const/16 v21, 0x0

    const/16 v24, 0x1b0

    iget-object v2, v5, LY2/g;->b:Ljava/lang/String;

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v16, 0x0

    move-object/from16 v34, v11

    move-wide/from16 v11, v16

    const/16 v16, 0x0

    move-object/from16 v13, v16

    move-object/from16 v14, v16

    const-wide/16 v16, 0x0

    move-wide/from16 v15, v16

    const/16 v17, 0x2

    const/16 v18, 0x0

    const/16 v19, 0x1

    const/16 v20, 0x0

    const v25, 0x180c30

    const v26, 0xd7f8

    move-object/from16 p1, v4

    move-object/from16 v35, v5

    move-wide/from16 v4, v29

    move-object/from16 v23, p1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/16 v2, 0x1b

    int-to-float v2, v2

    invoke-static {v1, v2}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v2

    move-object/from16 v11, p1

    invoke-static {v2, v11}, LY/c;->d(LH0/q;Lv0/r;)V

    const v2, -0xb894410

    invoke-virtual {v11, v2}, Lv0/r;->Z(I)V

    move-object/from16 v2, v35

    iget-object v12, v2, LY2/g;->c:Ljava/util/List;

    invoke-interface {v12}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    const/16 v22, 0x0

    :goto_18
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3f

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v14, v22, 0x1

    const/4 v3, 0x0

    if-ltz v22, :cond_3e

    check-cast v2, LY2/h;

    iget-boolean v4, v2, LY2/h;->d:Z

    if-eqz v4, :cond_39

    const-string v4, "W"

    :goto_19
    move-object/from16 v17, v4

    goto :goto_1c

    :cond_39
    invoke-static {v12, v14}, Ly4/l;->J(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_3a

    const/4 v5, 0x0

    goto :goto_1b

    :cond_3a
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v5, 0x0

    :cond_3b
    :goto_1a
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3d

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, LY2/h;

    iget-boolean v6, v6, LY2/h;->d:Z

    if-nez v6, :cond_3b

    add-int/lit8 v5, v5, 0x1

    if-ltz v5, :cond_3c

    goto :goto_1a

    :cond_3c
    invoke-static {}, LP3/v5;->i()V

    throw v3

    :cond_3d
    :goto_1b
    const-string v4, " set"

    invoke-static {v5, v4}, LA/f;->j(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_19

    :goto_1c
    iget-wide v4, v2, LY2/h;->a:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    move-object/from16 v15, v34

    invoke-virtual {v15, v4}, LF0/v;->contains(Ljava/lang/Object;)Z

    move-result v4

    const/4 v10, 0x1

    xor-int/2addr v4, v10

    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v6, 0x44020000    # 520.0f

    const/4 v9, 0x4

    invoke-static {v5, v6, v3, v9}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v5

    const/16 v6, 0xe

    invoke-static {v5, v6}, LQ/K;->h(LR/i0;I)LQ/Q;

    move-result-object v5

    const/4 v6, 0x3

    invoke-static {v3, v6}, LQ/K;->d(LR/D0;I)LQ/Q;

    move-result-object v3

    invoke-virtual {v5, v3}, LQ/Q;->a(LQ/Q;)LQ/Q;

    move-result-object v5

    new-instance v3, LP2/N;

    iget-object v6, v0, LA1/a;->K:Ljava/lang/Object;

    move-object/from16 v21, v6

    check-cast v21, LK4/c;

    move-object/from16 v16, v3

    move-object/from16 v18, v2

    move-object/from16 v19, v28

    move-object/from16 v20, v27

    move-object/from16 v23, v15

    invoke-direct/range {v16 .. v23}, LP2/N;-><init>(Ljava/lang/String;LY2/h;LL2/j;LU4/w;LK4/c;ILF0/v;)V

    const v2, 0x3ef45835

    invoke-static {v2, v3, v11}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v7

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v3, 0x0

    const v16, 0x186006

    const/16 v17, 0x16

    move v2, v4

    move-object v4, v6

    move-object v6, v8

    move-object v8, v11

    move/from16 v18, v9

    move/from16 v9, v16

    move-object/from16 v16, v12

    move v12, v10

    move/from16 v10, v17

    invoke-static/range {v2 .. v10}, Landroidx/compose/animation/b;->d(ZLH0/q;LQ/P;LQ/Q;Ljava/lang/String;LD0/g;Lv0/r;II)V

    move/from16 v22, v14

    move-object/from16 v34, v15

    move-object/from16 v12, v16

    goto/16 :goto_18

    :cond_3e
    invoke-static {}, LP3/v5;->j()V

    throw v3

    :cond_3f
    const/4 v2, 0x0

    const/4 v12, 0x1

    invoke-virtual {v11, v2}, Lv0/r;->p(Z)V

    const/16 v2, 0x8c

    int-to-float v2, v2

    invoke-static {v1, v2}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v1

    invoke-static {v1, v11}, LY/c;->d(LH0/q;Lv0/r;)V

    invoke-virtual {v11, v12}, Lv0/r;->p(Z)V

    goto :goto_1d

    :cond_40
    move-object v11, v4

    invoke-virtual {v11}, Lv0/r;->U()V

    :goto_1d
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_9
    move-object/from16 v1, p1

    check-cast v1, Lr1/E;

    move-object/from16 v2, p2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    move-object/from16 v3, p3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    new-instance v4, Lu1/b;

    iget-object v5, v1, Lr1/E;->f:Lv1/n;

    iget-object v6, v1, Lr1/E;->c:Lv1/y;

    if-nez v6, :cond_41

    sget-object v6, Lv1/y;->M:Lv1/y;

    :cond_41
    iget-object v7, v1, Lr1/E;->d:Lv1/u;

    if-eqz v7, :cond_42

    iget v7, v7, Lv1/u;->a:I

    goto :goto_1e

    :cond_42
    const/4 v7, 0x0

    :goto_1e
    iget-object v1, v1, Lr1/E;->e:Lv1/v;

    if-eqz v1, :cond_43

    iget v1, v1, Lv1/v;->a:I

    goto :goto_1f

    :cond_43
    const v1, 0xffff

    :goto_1f
    iget-object v8, v0, LA1/a;->K:Ljava/lang/Object;

    check-cast v8, LZ2/e;

    iget-object v8, v8, LZ2/e;->J:Ljava/lang/Object;

    check-cast v8, Lz1/c;

    iget-object v9, v8, Lz1/c;->M:Lv1/m;

    check-cast v9, Lv1/o;

    invoke-virtual {v9, v5, v6, v7, v1}, Lv1/o;->b(Lv1/n;Lv1/y;II)Lv1/L;

    move-result-object v1

    instance-of v5, v1, Lv1/K;

    const-string v6, "null cannot be cast to non-null type android.graphics.Typeface"

    if-nez v5, :cond_44

    new-instance v5, Lz1/l;

    iget-object v7, v8, Lz1/c;->R:Lz1/l;

    invoke-direct {v5, v1, v7}, Lz1/l;-><init>(Lv1/L;Lz1/l;)V

    iput-object v5, v8, Lz1/c;->R:Lz1/l;

    iget-object v1, v5, Lz1/l;->c:Ljava/lang/Object;

    invoke-static {v1, v6}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/graphics/Typeface;

    goto :goto_20

    :cond_44
    check-cast v1, Lv1/K;

    iget-object v1, v1, Lv1/K;->I:Ljava/lang/Object;

    invoke-static {v1, v6}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/graphics/Typeface;

    :goto_20
    const/4 v5, 0x1

    invoke-direct {v4, v5, v1}, Lu1/b;-><init>(ILjava/lang/Object;)V

    const/16 v1, 0x21

    iget-object v5, v0, LA1/a;->J:Ljava/lang/Object;

    check-cast v5, Landroid/text/Spannable;

    invoke-interface {v5, v4, v2, v3, v1}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
