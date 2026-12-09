.class public final synthetic LR2/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/String;

.field public final synthetic K:LK4/a;

.field public final synthetic L:Ljava/lang/Object;

.field public final synthetic M:Ljava/lang/Object;

.field public final synthetic N:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(LT/H0;LT2/u;Ljava/lang/String;LO0/g;LK4/a;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    iput v0, p0, LR2/h;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LR2/h;->L:Ljava/lang/Object;

    iput-object p2, p0, LR2/h;->M:Ljava/lang/Object;

    iput-object p3, p0, LR2/h;->J:Ljava/lang/String;

    iput-object p4, p0, LR2/h;->N:Ljava/lang/Object;

    iput-object p5, p0, LR2/h;->K:LK4/a;

    return-void
.end method

.method public synthetic constructor <init>(LU4/w;LR/c;LK4/a;Ljava/lang/String;LD0/g;)V
    .locals 1

    .line 2
    const/4 v0, 0x2

    iput v0, p0, LR2/h;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LR2/h;->L:Ljava/lang/Object;

    iput-object p2, p0, LR2/h;->M:Ljava/lang/Object;

    iput-object p3, p0, LR2/h;->K:LK4/a;

    iput-object p4, p0, LR2/h;->J:Ljava/lang/String;

    iput-object p5, p0, LR2/h;->N:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;LK4/a;LK4/c;LK4/c;)V
    .locals 1

    .line 3
    const/4 v0, 0x0

    iput v0, p0, LR2/h;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LR2/h;->J:Ljava/lang/String;

    iput-object p2, p0, LR2/h;->L:Ljava/lang/Object;

    iput-object p3, p0, LR2/h;->K:LK4/a;

    iput-object p4, p0, LR2/h;->M:Ljava/lang/Object;

    iput-object p5, p0, LR2/h;->N:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 56

    move-object/from16 v0, p0

    iget v1, v0, LR2/h;->I:I

    packed-switch v1, :pswitch_data_0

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

    if-nez v3, :cond_1

    invoke-virtual {v4, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x4

    goto :goto_0

    :cond_0
    move v3, v5

    :goto_0
    or-int/2addr v2, v3

    :cond_1
    and-int/lit8 v3, v2, 0x13

    const/16 v6, 0x12

    const/4 v15, 0x0

    const/4 v14, 0x1

    if-eq v3, v6, :cond_2

    move v3, v14

    goto :goto_1

    :cond_2
    move v3, v15

    :goto_1
    and-int/2addr v2, v14

    invoke-virtual {v4, v2, v3}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_c

    const/16 v2, 0x60

    int-to-float v2, v2

    iget v13, v1, LL2/f;->b:F

    add-float/2addr v2, v13

    sget-object v11, LH0/n;->a:LH0/n;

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

    invoke-static {v5, v6, v4, v15}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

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

    sget-object v12, Lg1/j;->b:Lg1/i;

    invoke-virtual {v4}, Lv0/r;->d0()V

    iget-boolean v8, v4, Lv0/r;->S:Z

    if-eqz v8, :cond_3

    invoke-virtual {v4, v12}, Lv0/r;->k(LK4/a;)V

    goto :goto_2

    :cond_3
    invoke-virtual {v4}, Lv0/r;->n0()V

    :goto_2
    sget-object v10, Lg1/j;->f:Lg1/h;

    invoke-static {v10, v5, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v5, Lg1/j;->e:Lg1/h;

    invoke-static {v5, v7, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v9, Lg1/j;->g:Lg1/h;

    iget-boolean v7, v4, Lv0/r;->S:Z

    if-nez v7, :cond_4

    invoke-virtual {v4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v7, v8}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_5

    :cond_4
    invoke-static {v6, v4, v6, v9}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_5
    sget-object v8, Lg1/j;->d:Lg1/h;

    invoke-static {v8, v3, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v11, v2}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v2

    invoke-static {v2, v4}, LY/c;->d(LH0/q;Lv0/r;)V

    sget-object v22, LO2/b;->b:Lr1/N;

    sget-wide v27, LO2/a;->i:J

    iget-object v2, v0, LR2/h;->J:Ljava/lang/String;

    const/16 v21, 0x0

    const/16 v24, 0x0

    const/4 v3, 0x0

    const-wide/16 v6, 0x0

    const/16 v16, 0x0

    move-object/from16 v29, v8

    move-object/from16 v8, v16

    move-object/from16 v30, v9

    move-object/from16 v9, v16

    move-object/from16 v31, v10

    move-object/from16 v10, v16

    const-wide/16 v16, 0x0

    move-object/from16 v32, v11

    move-object/from16 v33, v12

    move-wide/from16 v11, v16

    const/16 v16, 0x0

    move/from16 v34, v13

    move-object/from16 v13, v16

    move-object/from16 v14, v16

    const-wide/16 v16, 0x0

    move/from16 p1, v15

    move-wide/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v25, 0x0

    const v26, 0xfffa

    move-object/from16 p2, v4

    move-object/from16 v36, v5

    move-wide/from16 v4, v27

    move-object/from16 v23, p2

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/16 v2, 0x18

    int-to-float v2, v2

    move-object/from16 v3, v32

    invoke-static {v3, v2}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v4

    move-object/from16 v10, p2

    invoke-static {v4, v10}, LY/c;->d(LH0/q;Lv0/r;)V

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-object v5, v0, LR2/h;->N:Ljava/lang/Object;

    check-cast v5, LD0/g;

    invoke-virtual {v5, v10, v4}, LD0/g;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v4, 0x3c

    int-to-float v4, v4

    invoke-static {v3, v4}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v4

    invoke-static {v4, v10}, LY/c;->d(LH0/q;Lv0/r;)V

    const/4 v11, 0x1

    invoke-virtual {v10, v11}, Lv0/r;->p(Z)V

    sget-object v4, LH0/c;->I:LH0/h;

    invoke-virtual {v1, v3, v4}, LL2/f;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v1

    const/16 v4, 0x8

    int-to-float v4, v4

    const/16 v5, 0x2c

    int-to-float v5, v5

    add-float v5, v5, v34

    invoke-static {v1, v4, v5}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v1

    const/16 v4, 0x30

    int-to-float v4, v4

    invoke-static {v1, v4}, Landroidx/compose/foundation/layout/c;->l(LH0/q;F)LH0/q;

    move-result-object v1

    sget-object v4, LL2/g;->J:LL2/g;

    iget-object v5, v0, LR2/h;->L:Ljava/lang/Object;

    check-cast v5, LU4/w;

    invoke-virtual {v10, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v6

    iget-object v7, v0, LR2/h;->M:Ljava/lang/Object;

    check-cast v7, LR/c;

    invoke-virtual {v10, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v8

    or-int/2addr v6, v8

    iget-object v8, v0, LR2/h;->K:LK4/a;

    invoke-virtual {v10, v8}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v9

    or-int/2addr v6, v9

    invoke-virtual {v10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    sget-object v12, Lv0/n;->a:Lv0/U;

    if-nez v6, :cond_6

    if-ne v9, v12, :cond_7

    :cond_6
    new-instance v9, LV2/a;

    const/4 v6, 0x2

    invoke-direct {v9, v5, v7, v8, v6}, LV2/a;-><init>(LU4/w;LR/c;LK4/a;I)V

    invoke-virtual {v10, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_7
    check-cast v9, LK4/a;

    move/from16 v5, p1

    invoke-static {v1, v5, v4, v9, v11}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v1

    sget-object v4, LH0/c;->M:LH0/h;

    invoke-static {v4, v5}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v4

    iget-wide v6, v10, Lv0/r;->T:J

    invoke-static {v6, v7}, Ljava/lang/Long;->hashCode(J)I

    move-result v6

    invoke-virtual {v10}, Lv0/r;->l()Lv0/l0;

    move-result-object v7

    invoke-static {v1, v10}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    invoke-virtual {v10}, Lv0/r;->d0()V

    iget-boolean v8, v10, Lv0/r;->S:Z

    if-eqz v8, :cond_8

    move-object/from16 v8, v33

    invoke-virtual {v10, v8}, Lv0/r;->k(LK4/a;)V

    :goto_3
    move-object/from16 v8, v31

    goto :goto_4

    :cond_8
    invoke-virtual {v10}, Lv0/r;->n0()V

    goto :goto_3

    :goto_4
    invoke-static {v8, v4, v10}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v4, v36

    invoke-static {v4, v7, v10}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v4, v10, Lv0/r;->S:Z

    if-nez v4, :cond_9

    invoke-virtual {v10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v4, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_a

    :cond_9
    move-object/from16 v4, v30

    goto :goto_6

    :cond_a
    :goto_5
    move-object/from16 v4, v29

    goto :goto_7

    :goto_6
    invoke-static {v6, v10, v6, v4}, LA/f;->t(ILv0/r;ILg1/h;)V

    goto :goto_5

    :goto_7
    invoke-static {v4, v1, v10}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const v1, 0x7f070074

    invoke-static {v1, v10, v5}, LP3/V;->a(ILv0/r;I)LT0/b;

    move-result-object v1

    sget-wide v5, LO0/u;->c:J

    invoke-static {v3, v2}, Landroidx/compose/foundation/layout/c;->l(LH0/q;F)LH0/q;

    move-result-object v2

    invoke-virtual {v10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v12, :cond_b

    new-instance v3, LV2/n;

    const/4 v4, 0x4

    invoke-direct {v3, v4}, LV2/n;-><init>(I)V

    invoke-virtual {v10, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_b
    check-cast v3, LK4/c;

    invoke-static {v2, v3}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v4

    const/16 v8, 0xdb0

    const/4 v9, 0x0

    const-string v3, "close"

    move-object v2, v1

    move-object v7, v10

    invoke-static/range {v2 .. v9}, LO3/Q2;->a(LT0/b;Ljava/lang/String;LH0/q;JLv0/r;II)V

    invoke-virtual {v10, v11}, Lv0/r;->p(Z)V

    goto :goto_8

    :cond_c
    move-object v10, v4

    invoke-virtual {v10}, Lv0/r;->U()V

    :goto_8
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_0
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

    and-int/lit8 v1, v2, 0x11

    const/4 v5, 0x0

    const/4 v15, 0x1

    const/16 v14, 0x10

    if-eq v1, v14, :cond_d

    move v1, v15

    goto :goto_9

    :cond_d
    move v1, v5

    :goto_9
    and-int/2addr v2, v15

    invoke-virtual {v4, v2, v1}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_23

    sget-object v1, LH0/n;->a:LH0/n;

    sget-object v2, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    iget-object v3, v0, LR2/h;->L:Ljava/lang/Object;

    check-cast v3, LT/H0;

    invoke-static {v2, v3}, LO3/M3;->b(LH0/q;LT/H0;)LH0/q;

    move-result-object v3

    sget-object v13, LY/i;->c:LY/d;

    sget-object v11, LH0/c;->U:LH0/f;

    invoke-static {v13, v11, v4, v5}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v6

    iget-wide v7, v4, Lv0/r;->T:J

    invoke-static {v7, v8}, Ljava/lang/Long;->hashCode(J)I

    move-result v7

    invoke-virtual {v4}, Lv0/r;->l()Lv0/l0;

    move-result-object v8

    invoke-static {v3, v4}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v3

    sget-object v9, Lg1/k;->f:Lg1/j;

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v12, Lg1/j;->b:Lg1/i;

    invoke-virtual {v4}, Lv0/r;->d0()V

    iget-boolean v9, v4, Lv0/r;->S:Z

    if-eqz v9, :cond_e

    invoke-virtual {v4, v12}, Lv0/r;->k(LK4/a;)V

    goto :goto_a

    :cond_e
    invoke-virtual {v4}, Lv0/r;->n0()V

    :goto_a
    sget-object v10, Lg1/j;->f:Lg1/h;

    invoke-static {v10, v6, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v9, Lg1/j;->e:Lg1/h;

    invoke-static {v9, v8, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v8, Lg1/j;->g:Lg1/h;

    iget-boolean v6, v4, Lv0/r;->S:Z

    if-nez v6, :cond_f

    invoke-virtual {v4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v6, v14}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_10

    :cond_f
    invoke-static {v7, v4, v7, v8}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_10
    sget-object v14, Lg1/j;->d:Lg1/h;

    invoke-static {v14, v3, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v1, v6}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v3

    const/16 v7, 0x122

    int-to-float v7, v7

    invoke-static {v3, v7}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v3

    sget-object v7, LH0/c;->I:LH0/h;

    invoke-static {v7, v5}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v6

    move-object/from16 v16, v6

    iget-wide v5, v4, Lv0/r;->T:J

    invoke-static {v5, v6}, Ljava/lang/Long;->hashCode(J)I

    move-result v5

    invoke-virtual {v4}, Lv0/r;->l()Lv0/l0;

    move-result-object v6

    invoke-static {v3, v4}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v3

    invoke-virtual {v4}, Lv0/r;->d0()V

    iget-boolean v15, v4, Lv0/r;->S:Z

    if-eqz v15, :cond_11

    invoke-virtual {v4, v12}, Lv0/r;->k(LK4/a;)V

    :goto_b
    move-object/from16 v15, v16

    goto :goto_c

    :cond_11
    invoke-virtual {v4}, Lv0/r;->n0()V

    goto :goto_b

    :goto_c
    invoke-static {v10, v15, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v9, v6, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v6, v4, Lv0/r;->S:Z

    if-nez v6, :cond_12

    invoke-virtual {v4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-static {v6, v15}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_13

    :cond_12
    invoke-static {v5, v4, v5, v8}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_13
    invoke-static {v14, v3, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v5, Landroidx/compose/foundation/layout/a;->a:Landroidx/compose/foundation/layout/a;

    iget-object v3, v0, LR2/h;->M:Ljava/lang/Object;

    move-object v15, v3

    check-cast v15, LT2/u;

    iget v3, v15, LT2/u;->m:I

    sget-object v6, LO0/q;->a:LO0/L;

    move-object/from16 v16, v13

    if-lez v3, :cond_18

    const v3, 0x65c51555

    invoke-virtual {v4, v3}, Lv0/r;->Z(I)V

    sget-object v3, LH0/c;->K:LH0/h;

    invoke-virtual {v5, v1, v3}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v18

    const/16 v3, 0x15

    int-to-float v3, v3

    const/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v19, 0x0

    const/16 v23, 0xb

    move/from16 v21, v3

    invoke-static/range {v18 .. v23}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v3

    const/16 v13, 0x39

    int-to-float v13, v13

    move-object/from16 v22, v2

    move-object/from16 v18, v11

    const/4 v2, 0x1

    const/4 v11, 0x0

    invoke-static {v11, v13, v2, v3}, Landroidx/compose/foundation/layout/b;->f(FFILH0/q;)LH0/q;

    move-result-object v3

    const/16 v2, 0x10

    int-to-float v13, v2

    invoke-static {v13}, Le0/g;->b(F)Le0/f;

    move-result-object v13

    invoke-static {v3, v13}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v3

    move-object/from16 p1, v12

    sget-wide v11, LO2/a;->e:J

    invoke-static {v3, v11, v12, v6}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v3

    const/16 v11, 0x12

    int-to-float v11, v11

    const/16 v12, 0x8

    int-to-float v12, v12

    invoke-static {v3, v11, v12}, Landroidx/compose/foundation/layout/b;->i(LH0/q;FF)LH0/q;

    move-result-object v3

    const/4 v11, 0x0

    invoke-static {v7, v11}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v12

    move-object/from16 p3, v14

    iget-wide v13, v4, Lv0/r;->T:J

    invoke-static {v13, v14}, Ljava/lang/Long;->hashCode(J)I

    move-result v13

    invoke-virtual {v4}, Lv0/r;->l()Lv0/l0;

    move-result-object v14

    invoke-static {v3, v4}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v3

    invoke-virtual {v4}, Lv0/r;->d0()V

    iget-boolean v2, v4, Lv0/r;->S:Z

    if-eqz v2, :cond_14

    move-object/from16 v2, p1

    invoke-virtual {v4, v2}, Lv0/r;->k(LK4/a;)V

    goto :goto_d

    :cond_14
    move-object/from16 v2, p1

    invoke-virtual {v4}, Lv0/r;->n0()V

    :goto_d
    invoke-static {v10, v12, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v9, v14, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v12, v4, Lv0/r;->S:Z

    if-nez v12, :cond_16

    invoke-virtual {v4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v12

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v12, v14}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_15

    goto :goto_f

    :cond_15
    :goto_e
    move-object/from16 v14, p3

    goto :goto_10

    :cond_16
    :goto_f
    invoke-static {v13, v4, v13, v8}, LA/f;->t(ILv0/r;ILg1/h;)V

    goto :goto_e

    :goto_10
    invoke-static {v14, v3, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget v3, v15, LT2/u;->m:I

    const/4 v13, 0x1

    if-ne v3, v13, :cond_17

    const-string v3, "1 week"

    :goto_11
    move-object/from16 v23, v3

    goto :goto_12

    :cond_17
    const-string v12, " weeks"

    invoke-static {v3, v12}, LA/f;->j(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_11

    :goto_12
    sget-object v27, LO2/b;->h:Lr1/N;

    sget-wide v28, LO2/a;->g:J

    const/16 v21, 0x0

    const/16 v24, 0x180

    const/4 v3, 0x0

    const-wide/16 v25, 0x0

    move-object/from16 v38, v6

    move-object/from16 v37, v7

    const/high16 v12, 0x3f800000    # 1.0f

    move-wide/from16 v6, v25

    const/16 v17, 0x0

    move-object/from16 v39, v8

    move-object/from16 v8, v17

    move-object/from16 v40, v9

    move-object/from16 v9, v17

    move-object/from16 v41, v10

    move-object/from16 v10, v17

    move-object/from16 v42, v2

    move/from16 v30, v11

    move-object/from16 v2, v18

    const/16 v17, 0x0

    move-wide/from16 v11, v25

    const/16 v18, 0x0

    move-object/from16 v43, v16

    move/from16 v16, v13

    move-object/from16 v13, v18

    const/16 v17, 0x0

    move-object/from16 v44, v14

    move-object/from16 v14, v17

    const-wide/16 v17, 0x0

    move-object/from16 v45, v15

    move-wide/from16 v15, v17

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x1

    const/16 v20, 0x0

    const v25, 0x180d80

    const v26, 0xcffa

    move-object/from16 v47, v2

    move-object/from16 v46, v22

    move-object/from16 v2, v23

    move-object/from16 p1, v4

    move-object/from16 v48, v5

    move-wide/from16 v4, v28

    move-object/from16 v22, v27

    move-object/from16 v23, p1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v14, p1

    const/4 v4, 0x1

    invoke-virtual {v14, v4}, Lv0/r;->p(Z)V

    const/4 v5, 0x0

    :goto_13
    invoke-virtual {v14, v5}, Lv0/r;->p(Z)V

    goto :goto_14

    :cond_18
    move-object/from16 v46, v2

    move-object/from16 v48, v5

    move-object/from16 v38, v6

    move-object/from16 v37, v7

    move-object/from16 v39, v8

    move-object/from16 v40, v9

    move-object/from16 v41, v10

    move-object/from16 v47, v11

    move-object/from16 v42, v12

    move-object/from16 v44, v14

    move-object/from16 v45, v15

    move-object/from16 v43, v16

    const/4 v5, 0x0

    move-object v14, v4

    const/4 v4, 0x1

    const v2, 0x6590ca4c

    invoke-virtual {v14, v2}, Lv0/r;->Z(I)V

    goto :goto_13

    :goto_14
    sget-object v2, LH0/c;->J:LH0/h;

    move-object/from16 v3, v48

    invoke-virtual {v3, v1, v2}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v2

    const/16 v6, 0x7a

    int-to-float v6, v6

    const/4 v7, 0x0

    invoke-static {v7, v6, v4, v2}, Landroidx/compose/foundation/layout/b;->f(FFILH0/q;)LH0/q;

    move-result-object v2

    const/16 v6, 0x9d

    int-to-float v6, v6

    invoke-static {v2, v6}, Landroidx/compose/foundation/layout/c;->o(LH0/q;F)LH0/q;

    move-result-object v2

    sget-object v6, LH0/c;->V:LH0/f;

    const/16 v7, 0x13

    int-to-float v7, v7

    invoke-static {v7}, LY/i;->g(F)LY/g;

    move-result-object v7

    const/16 v8, 0x36

    invoke-static {v7, v6, v14, v8}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v6

    iget-wide v7, v14, Lv0/r;->T:J

    invoke-static {v7, v8}, Ljava/lang/Long;->hashCode(J)I

    move-result v7

    invoke-virtual {v14}, Lv0/r;->l()Lv0/l0;

    move-result-object v8

    invoke-static {v2, v14}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    invoke-virtual {v14}, Lv0/r;->d0()V

    iget-boolean v9, v14, Lv0/r;->S:Z

    if-eqz v9, :cond_19

    move-object/from16 v15, v42

    invoke-virtual {v14, v15}, Lv0/r;->k(LK4/a;)V

    :goto_15
    move-object/from16 v13, v41

    goto :goto_16

    :cond_19
    move-object/from16 v15, v42

    invoke-virtual {v14}, Lv0/r;->n0()V

    goto :goto_15

    :goto_16
    invoke-static {v13, v6, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v11, v40

    invoke-static {v11, v8, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v6, v14, Lv0/r;->S:Z

    if-nez v6, :cond_1a

    invoke-virtual {v14}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v6, v8}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1b

    :cond_1a
    move-object/from16 v12, v39

    goto :goto_18

    :cond_1b
    move-object/from16 v12, v39

    :goto_17
    move-object/from16 v10, v44

    goto :goto_19

    :goto_18
    invoke-static {v7, v14, v7, v12}, LA/f;->t(ILv0/r;ILg1/h;)V

    goto :goto_17

    :goto_19
    invoke-static {v10, v2, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/16 v2, 0x64

    int-to-float v2, v2

    invoke-static {v1, v2}, Landroidx/compose/foundation/layout/c;->l(LH0/q;F)LH0/q;

    move-result-object v2

    const/16 v6, 0x18

    int-to-float v6, v6

    invoke-static {v6}, Le0/g;->b(F)Le0/f;

    move-result-object v6

    invoke-static {v2, v6}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v2

    sget-wide v6, LO2/a;->c:J

    move-object/from16 v8, v38

    invoke-static {v2, v6, v7, v8}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v2

    move-object/from16 v6, v37

    invoke-static {v6, v5}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v6

    iget-wide v4, v14, Lv0/r;->T:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v4

    invoke-virtual {v14}, Lv0/r;->l()Lv0/l0;

    move-result-object v5

    invoke-static {v2, v14}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    invoke-virtual {v14}, Lv0/r;->d0()V

    iget-boolean v7, v14, Lv0/r;->S:Z

    if-eqz v7, :cond_1c

    invoke-virtual {v14, v15}, Lv0/r;->k(LK4/a;)V

    goto :goto_1a

    :cond_1c
    invoke-virtual {v14}, Lv0/r;->n0()V

    :goto_1a
    invoke-static {v13, v6, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v11, v5, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v5, v14, Lv0/r;->S:Z

    if-nez v5, :cond_1d

    invoke-virtual {v14}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v5, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1e

    :cond_1d
    invoke-static {v4, v14, v4, v12}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_1e
    invoke-static {v10, v2, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-object v2, v0, LR2/h;->N:Ljava/lang/Object;

    check-cast v2, LO0/g;

    if-eqz v2, :cond_1f

    const v3, -0x537328eb

    invoke-virtual {v14, v3}, Lv0/r;->Z(I)V

    const/16 v3, 0x61b0

    const/4 v4, 0x0

    move-object/from16 v5, v46

    invoke-static {v2, v4, v5, v14, v3}, LO3/L3;->b(LO0/g;Ljava/lang/String;LH0/q;Lv0/r;I)V

    const/4 v2, 0x0

    invoke-virtual {v14, v2}, Lv0/r;->p(Z)V

    const/4 v4, 0x0

    :goto_1b
    const/4 v5, 0x1

    goto :goto_1c

    :cond_1f
    const v2, -0x343d6651    # -2.5506654E7f

    invoke-virtual {v14, v2}, Lv0/r;->Z(I)V

    sget-object v2, LH0/c;->M:LH0/h;

    invoke-virtual {v3, v1, v2}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v2

    const/16 v3, 0x28

    int-to-float v3, v3

    invoke-static {v2, v3}, Landroidx/compose/foundation/layout/c;->l(LH0/q;F)LH0/q;

    move-result-object v2

    sget-object v3, Le0/g;->a:Le0/f;

    invoke-static {v2, v3}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v2

    sget-wide v3, LT2/N;->a:J

    invoke-static {v2, v3, v4, v8}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v2

    const/4 v4, 0x0

    invoke-static {v2, v14, v4}, LY/l;->a(LH0/q;Lv0/r;I)V

    invoke-virtual {v14, v4}, Lv0/r;->p(Z)V

    goto :goto_1b

    :goto_1c
    invoke-virtual {v14, v5}, Lv0/r;->p(Z)V

    sget-object v22, LO2/b;->j:Lr1/N;

    sget-wide v27, LO2/a;->i:J

    const/16 v2, 0x8f

    int-to-float v2, v2

    invoke-static {v1, v2}, Landroidx/compose/foundation/layout/c;->o(LH0/q;F)LH0/q;

    move-result-object v3

    new-instance v9, LC1/k;

    const/4 v2, 0x3

    invoke-direct {v9, v2}, LC1/k;-><init>(I)V

    const/16 v21, 0x0

    const/16 v24, 0x1b0

    iget-object v2, v0, LR2/h;->J:Ljava/lang/String;

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/16 v16, 0x0

    move-object/from16 v23, v9

    move-object/from16 v9, v16

    move-object/from16 v49, v10

    move-object/from16 v10, v16

    const-wide/16 v16, 0x0

    move-object/from16 v50, v11

    move-object/from16 v51, v12

    move-wide/from16 v11, v16

    const/16 v16, 0x0

    move-object/from16 v52, v13

    move-object/from16 v13, v16

    const-wide/16 v16, 0x0

    move-object/from16 v53, v15

    move-wide/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x1

    const/16 v20, 0x0

    const v25, 0x180c00

    const v26, 0xddf8

    move-wide/from16 v4, v27

    move-object/from16 p1, v14

    move-object/from16 v14, v23

    move-object/from16 v23, p1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v2, p1

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lv0/r;->p(Z)V

    invoke-virtual {v2, v3}, Lv0/r;->p(Z)V

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v1, v4}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v4

    move-object/from16 v6, v43

    move-object/from16 v7, v47

    const/4 v5, 0x0

    invoke-static {v6, v7, v2, v5}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v5

    iget-wide v6, v2, Lv0/r;->T:J

    invoke-static {v6, v7}, Ljava/lang/Long;->hashCode(J)I

    move-result v6

    invoke-virtual {v2}, Lv0/r;->l()Lv0/l0;

    move-result-object v7

    invoke-static {v4, v2}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v4

    invoke-virtual {v2}, Lv0/r;->d0()V

    iget-boolean v8, v2, Lv0/r;->S:Z

    if-eqz v8, :cond_20

    move-object/from16 v8, v53

    invoke-virtual {v2, v8}, Lv0/r;->k(LK4/a;)V

    :goto_1d
    move-object/from16 v8, v52

    goto :goto_1e

    :cond_20
    invoke-virtual {v2}, Lv0/r;->n0()V

    goto :goto_1d

    :goto_1e
    invoke-static {v8, v5, v2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v5, v50

    invoke-static {v5, v7, v2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v5, v2, Lv0/r;->S:Z

    if-nez v5, :cond_21

    invoke-virtual {v2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v5, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_22

    :cond_21
    move-object/from16 v5, v51

    goto :goto_20

    :cond_22
    :goto_1f
    move-object/from16 v5, v49

    goto :goto_21

    :goto_20
    invoke-static {v6, v2, v6, v5}, LA/f;->t(ILv0/r;ILg1/h;)V

    goto :goto_1f

    :goto_21
    invoke-static {v5, v4, v2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/16 v4, 0x14

    int-to-float v4, v4

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/16 v11, 0xa

    move-object v6, v1

    move v7, v4

    move v9, v4

    invoke-static/range {v6 .. v11}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v5

    const/16 v12, 0x30

    move-object/from16 v13, v45

    invoke-static {v13, v5, v2, v12}, LT2/J;->c(LT2/u;LH0/q;Lv0/r;I)V

    const/16 v5, 0x10

    int-to-float v5, v5

    invoke-static {v1, v5}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v6

    invoke-static {v6, v2}, LY/c;->d(LH0/q;Lv0/r;)V

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/16 v11, 0xa

    move-object v6, v1

    move v7, v4

    move v9, v4

    invoke-static/range {v6 .. v11}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v4

    const/16 v6, 0x180

    iget-object v7, v0, LR2/h;->K:LK4/a;

    invoke-static {v13, v7, v4, v2, v6}, LT2/J;->a(LT2/u;LK4/a;LH0/q;Lv0/r;I)V

    invoke-static {v1, v5}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v4

    invoke-static {v4, v2}, LY/c;->d(LH0/q;Lv0/r;)V

    const/16 v4, 0x11

    int-to-float v7, v4

    const/16 v4, 0x17

    int-to-float v9, v4

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/16 v11, 0xa

    move-object v6, v1

    invoke-static/range {v6 .. v11}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v4

    invoke-static {v13, v4, v2, v12}, LT2/J;->b(LT2/u;LH0/q;Lv0/r;I)V

    invoke-virtual {v2, v3}, Lv0/r;->p(Z)V

    const/16 v4, 0x7c

    int-to-float v4, v4

    invoke-static {v1, v4}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v1

    invoke-static {v1, v2}, LY/c;->d(LH0/q;Lv0/r;)V

    invoke-virtual {v2, v3}, Lv0/r;->p(Z)V

    goto :goto_22

    :cond_23
    move-object v2, v4

    invoke-virtual {v2}, Lv0/r;->U()V

    :goto_22
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_1
    move-object/from16 v2, p1

    check-cast v2, LL2/f;

    move-object/from16 v1, p2

    check-cast v1, Lv0/r;

    move-object/from16 v3, p3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const-string v4, "$this$FigmaFrame"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v4, v3, 0x6

    if-nez v4, :cond_25

    invoke-virtual {v1, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_24

    const/4 v4, 0x4

    goto :goto_23

    :cond_24
    const/4 v4, 0x2

    :goto_23
    or-int/2addr v3, v4

    :cond_25
    move v13, v3

    and-int/lit8 v3, v13, 0x13

    const/16 v4, 0x12

    const/4 v5, 0x0

    if-eq v3, v4, :cond_26

    const/4 v3, 0x1

    goto :goto_24

    :cond_26
    move v3, v5

    :goto_24
    and-int/lit8 v4, v13, 0x1

    invoke-virtual {v1, v4, v3}, Lv0/r;->R(IZ)Z

    move-result v3

    if-eqz v3, :cond_5a

    invoke-static {v1}, LO3/P2;->a(Lv0/r;)LL2/j;

    move-result-object v3

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    sget-object v12, Lv0/n;->a:Lv0/U;

    if-ne v4, v12, :cond_27

    invoke-static {v1}, Lv0/b;->k(Lv0/r;)LU4/w;

    move-result-object v4

    invoke-virtual {v1, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_27
    check-cast v4, LU4/w;

    sget-object v6, Lh1/n0;->i:Lv0/U0;

    invoke-virtual {v1, v6}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v6

    move-object v11, v6

    check-cast v11, LM0/j;

    sget-object v6, Lh1/n0;->h:Lv0/U0;

    invoke-virtual {v1, v6}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, LD1/c;

    const/16 v7, 0xa

    int-to-float v7, v7

    invoke-interface {v6, v7}, LD1/c;->o0(F)F

    move-result v6

    const/high16 v7, 0x42380000    # 46.0f

    mul-float/2addr v6, v7

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    const/4 v8, 0x0

    if-ne v7, v12, :cond_28

    invoke-static {v8}, LR/d;->a(F)LR/c;

    move-result-object v7

    invoke-virtual {v1, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_28
    check-cast v7, LR/c;

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v15

    if-ne v15, v12, :cond_29

    invoke-static {v8}, LR/d;->a(F)LR/c;

    move-result-object v15

    invoke-virtual {v1, v15}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_29
    check-cast v15, LR/c;

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v14

    if-ne v14, v12, :cond_2a

    invoke-static {v8}, LR/d;->a(F)LR/c;

    move-result-object v14

    invoke-virtual {v1, v14}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2a
    check-cast v14, LR/c;

    new-array v8, v5, [Ljava/lang/Object;

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    if-ne v10, v12, :cond_2b

    new-instance v10, LB2/a;

    const/16 v9, 0x10

    invoke-direct {v10, v9}, LB2/a;-><init>(I)V

    invoke-virtual {v1, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2b
    check-cast v10, LK4/a;

    invoke-static {v8, v10, v1}, LE0/p;->b([Ljava/lang/Object;LK4/a;Lv0/r;)Ljava/lang/Object;

    move-result-object v8

    move-object v10, v8

    check-cast v10, Lv0/Y;

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v12, :cond_2c

    new-instance v8, Lv0/d0;

    invoke-direct {v8, v5}, Lv0/d0;-><init>(I)V

    invoke-virtual {v1, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2c
    move-object/from16 v28, v8

    check-cast v28, Lv0/d0;

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v12, :cond_2d

    sget-object v8, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v8}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v8

    invoke-virtual {v1, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2d
    check-cast v8, Lv0/Y;

    iget-object v9, v0, LR2/h;->J:Ljava/lang/String;

    invoke-static {v9}, LR2/q;->e(Ljava/lang/String;)Z

    move-result v5

    move-object/from16 v16, v15

    const-string v15, "s"

    move/from16 v30, v13

    iget-object v13, v0, LR2/h;->L:Ljava/lang/Object;

    check-cast v13, Ljava/lang/String;

    invoke-static {v13, v15}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v15, LR2/q;->d:LS4/i;

    invoke-virtual {v15, v13}, LS4/i;->a(Ljava/lang/String;)Z

    move-result v15

    if-eqz v5, :cond_2e

    if-eqz v15, :cond_2e

    const/16 v31, 0x1

    goto :goto_25

    :cond_2e
    const/16 v31, 0x0

    :goto_25
    invoke-interface {v10}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/lang/Boolean;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v17

    if-eqz v17, :cond_30

    move-object/from16 v33, v2

    move-object/from16 v32, v11

    if-nez v5, :cond_2f

    :goto_26
    const/4 v0, 0x1

    goto :goto_29

    :cond_2f
    :goto_27
    const/4 v0, 0x0

    goto :goto_29

    :cond_30
    move-object/from16 v32, v11

    const/4 v11, 0x0

    :goto_28
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v0

    if-ge v11, v0, :cond_32

    invoke-virtual {v9, v11}, Ljava/lang/String;->charAt(I)C

    move-result v0

    move-object/from16 v33, v2

    sget-object v2, LR2/q;->a:LS4/i;

    invoke-static {v0}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, LS4/i;->a(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_31

    goto :goto_26

    :cond_31
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v2, v33

    goto :goto_28

    :cond_32
    move-object/from16 v33, v2

    goto :goto_27

    :goto_29
    invoke-interface {v10}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_34

    if-nez v15, :cond_33

    move-object/from16 v34, v10

    :goto_2a
    const/4 v2, 0x1

    goto :goto_2c

    :cond_33
    move-object/from16 v34, v10

    const/4 v2, 0x0

    goto :goto_2c

    :cond_34
    const/4 v2, 0x0

    :goto_2b
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v11

    if-ge v2, v11, :cond_33

    invoke-virtual {v13, v2}, Ljava/lang/String;->charAt(I)C

    move-result v11

    move-object/from16 v34, v10

    sget-object v10, LR2/q;->b:LS4/i;

    invoke-static {v11}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, LS4/i;->a(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_35

    goto :goto_2a

    :cond_35
    add-int/lit8 v2, v2, 0x1

    move-object/from16 v10, v34

    goto :goto_2b

    :goto_2c
    const/4 v10, 0x0

    :goto_2d
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v11

    if-ge v10, v11, :cond_37

    invoke-virtual {v9, v10}, Ljava/lang/String;->charAt(I)C

    move-result v11

    move/from16 v17, v15

    sget-object v15, LR2/q;->a:LS4/i;

    invoke-static {v11}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v15, v11}, LS4/i;->a(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_36

    const/4 v10, 0x1

    goto :goto_2e

    :cond_36
    add-int/lit8 v10, v10, 0x1

    move/from16 v15, v17

    goto :goto_2d

    :cond_37
    move/from16 v17, v15

    const/4 v10, 0x0

    :goto_2e
    const/4 v11, 0x0

    :goto_2f
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v15

    if-ge v11, v15, :cond_39

    invoke-virtual {v13, v11}, Ljava/lang/String;->charAt(I)C

    move-result v15

    move/from16 v35, v2

    sget-object v2, LR2/q;->b:LS4/i;

    invoke-static {v15}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v2, v15}, LS4/i;->a(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_38

    const/4 v2, 0x1

    goto :goto_30

    :cond_38
    add-int/lit8 v11, v11, 0x1

    move/from16 v2, v35

    goto :goto_2f

    :cond_39
    move/from16 v35, v2

    const/4 v2, 0x0

    :goto_30
    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    invoke-virtual {v1, v10}, Lv0/r;->g(Z)Z

    move-result v15

    invoke-virtual {v1, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v18

    or-int v15, v15, v18

    invoke-virtual {v1, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v18

    or-int v15, v15, v18

    invoke-virtual {v1, v6}, Lv0/r;->c(F)Z

    move-result v18

    or-int v15, v15, v18

    move-object/from16 v36, v13

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v13

    if-nez v15, :cond_3b

    if-ne v13, v12, :cond_3a

    goto :goto_31

    :cond_3a
    move/from16 v37, v0

    move-object/from16 v38, v9

    move-object/from16 v0, v16

    move/from16 v9, v17

    goto :goto_32

    :cond_3b
    :goto_31
    new-instance v13, LR2/i;

    const/16 v20, 0x0

    move/from16 v37, v0

    move-object/from16 v38, v9

    move-object/from16 v0, v16

    move/from16 v9, v17

    move-object v15, v13

    move/from16 v16, v10

    move-object/from16 v17, v3

    move-object/from16 v18, v7

    move/from16 v19, v6

    invoke-direct/range {v15 .. v20}, LR2/i;-><init>(ZLL2/j;LR/c;FLB4/d;)V

    invoke-virtual {v1, v13}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_32
    check-cast v13, LK4/e;

    invoke-static {v13, v11, v1}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    invoke-virtual {v1, v2}, Lv0/r;->g(Z)Z

    move-result v11

    invoke-virtual {v1, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v13

    or-int/2addr v11, v13

    invoke-virtual {v1, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v13

    or-int/2addr v11, v13

    invoke-virtual {v1, v6}, Lv0/r;->c(F)Z

    move-result v13

    or-int/2addr v11, v13

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v13

    if-nez v11, :cond_3c

    if-ne v13, v12, :cond_3d

    :cond_3c
    new-instance v13, LR2/j;

    const/16 v20, 0x0

    move-object v15, v13

    move/from16 v16, v2

    move-object/from16 v17, v3

    move-object/from16 v18, v0

    move/from16 v19, v6

    invoke-direct/range {v15 .. v20}, LR2/j;-><init>(ZLL2/j;LR/c;FLB4/d;)V

    invoke-virtual {v1, v13}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3d
    check-cast v13, LK4/e;

    invoke-static {v13, v10, v1}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-virtual/range {v28 .. v28}, Lv0/d0;->h()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v10

    invoke-virtual {v1, v5}, Lv0/r;->g(Z)Z

    move-result v11

    or-int/2addr v10, v11

    invoke-virtual {v1, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v11

    or-int/2addr v10, v11

    invoke-virtual {v1, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v11

    or-int/2addr v10, v11

    invoke-virtual {v1, v6}, Lv0/r;->c(F)Z

    move-result v11

    or-int/2addr v10, v11

    invoke-virtual {v1, v9}, Lv0/r;->g(Z)Z

    move-result v11

    or-int/2addr v10, v11

    invoke-virtual {v1, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v11

    or-int/2addr v10, v11

    invoke-virtual {v1, v14}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v11

    or-int/2addr v10, v11

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    if-nez v10, :cond_3e

    if-ne v11, v12, :cond_3f

    :cond_3e
    new-instance v11, LR2/m;

    const/16 v26, 0x0

    move-object v15, v11

    move-object/from16 v16, v3

    move/from16 v17, v5

    move-object/from16 v18, v4

    move/from16 v19, v9

    move-object/from16 v20, v14

    move/from16 v21, v6

    move-object/from16 v22, v28

    move-object/from16 v23, v8

    move-object/from16 v24, v7

    move-object/from16 v25, v0

    invoke-direct/range {v15 .. v26}, LR2/m;-><init>(LL2/j;ZLU4/w;ZLR/c;FLv0/d0;Lv0/Y;LR/c;LR/c;LB4/d;)V

    invoke-virtual {v1, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3f
    check-cast v11, LK4/e;

    invoke-static {v11, v2, v1}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static/range {v31 .. v31}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    move/from16 v13, v31

    invoke-virtual {v1, v13}, Lv0/r;->g(Z)Z

    move-result v3

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    const/4 v9, 0x0

    if-nez v3, :cond_40

    if-ne v4, v12, :cond_41

    :cond_40
    new-instance v4, LR2/n;

    invoke-direct {v4, v13, v8, v9}, LR2/n;-><init>(ZLv0/Y;LB4/d;)V

    invoke-virtual {v1, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_41
    check-cast v4, LK4/e;

    invoke-static {v4, v2, v1}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-interface {v8}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_42

    if-nez v13, :cond_42

    const/16 v29, 0x1

    goto :goto_33

    :cond_42
    const/16 v29, 0x0

    :goto_33
    if-eqz v29, :cond_43

    sget-wide v2, LO2/a;->d:J

    :goto_34
    move-wide v3, v2

    goto :goto_35

    :cond_43
    sget-wide v2, LO2/a;->g:J

    goto :goto_34

    :goto_35
    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v10, 0x43be0000    # 380.0f

    const/4 v5, 0x4

    invoke-static {v2, v10, v9, v5}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v6

    const/16 v8, 0x1b0

    const-string v11, "buttonColor"

    move-object v5, v6

    move-object v6, v11

    move-object v11, v7

    move-object v7, v1

    const/4 v15, 0x0

    invoke-static/range {v3 .. v8}, LQ/Y;->a(JLR/z;Ljava/lang/String;Lv0/r;I)Lv0/T0;

    move-result-object v22

    if-eqz v29, :cond_44

    sget-wide v3, LO2/a;->i:J

    :goto_36
    const/4 v5, 0x4

    goto :goto_37

    :cond_44
    sget-wide v3, LO2/a;->h:J

    goto :goto_36

    :goto_37
    invoke-static {v2, v10, v9, v5}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v5

    const/16 v8, 0x1b0

    const-string v6, "buttonText"

    move-object v7, v1

    invoke-static/range {v3 .. v8}, LQ/Y;->a(JLR/z;Ljava/lang/String;Lv0/r;I)Lv0/T0;

    move-result-object v23

    sget-object v3, LH0/n;->a:LH0/n;

    sget-object v4, LH0/c;->L:LH0/h;

    move-object/from16 v10, v33

    invoke-virtual {v10, v3, v4}, LL2/f;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v3

    invoke-static {v3, v2}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v2

    const/16 v3, 0x14

    int-to-float v3, v3

    const/4 v4, 0x2

    invoke-static {v3, v15, v4, v2}, Landroidx/compose/foundation/layout/b;->j(FFILH0/q;)LH0/q;

    move-result-object v2

    const/16 v3, 0x1b

    int-to-float v3, v3

    invoke-static {v3}, LY/i;->g(F)LY/g;

    move-result-object v3

    sget-object v4, LH0/c;->U:LH0/f;

    const/4 v5, 0x6

    invoke-static {v3, v4, v1, v5}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v3

    iget-wide v4, v1, Lv0/r;->T:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v4

    invoke-virtual {v1}, Lv0/r;->l()Lv0/l0;

    move-result-object v5

    invoke-static {v2, v1}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    sget-object v6, Lg1/k;->f:Lg1/j;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lg1/j;->b:Lg1/i;

    invoke-virtual {v1}, Lv0/r;->d0()V

    iget-boolean v7, v1, Lv0/r;->S:Z

    if-eqz v7, :cond_45

    invoke-virtual {v1, v6}, Lv0/r;->k(LK4/a;)V

    goto :goto_38

    :cond_45
    invoke-virtual {v1}, Lv0/r;->n0()V

    :goto_38
    sget-object v6, Lg1/j;->f:Lg1/h;

    invoke-static {v6, v3, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->e:Lg1/h;

    invoke-static {v3, v5, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->g:Lg1/h;

    iget-boolean v5, v1, Lv0/r;->S:Z

    if-nez v5, :cond_46

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v5, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_47

    :cond_46
    invoke-static {v4, v1, v4, v3}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_47
    sget-object v3, Lg1/j;->d:Lg1/h;

    invoke-static {v3, v2, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v2, p0

    iget-object v3, v2, LR2/h;->M:Ljava/lang/Object;

    check-cast v3, LK4/c;

    invoke-virtual {v1, v3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v4, :cond_48

    if-ne v5, v12, :cond_49

    :cond_48
    new-instance v5, LF0/p;

    const/4 v4, 0x3

    invoke-direct {v5, v4, v3}, LF0/p;-><init>(ILK4/c;)V

    invoke-virtual {v1, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_49
    move-object v6, v5

    check-cast v6, LK4/c;

    invoke-virtual {v1, v11}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v3, :cond_4a

    if-ne v4, v12, :cond_4b

    :cond_4a
    new-instance v4, LM2/s;

    const/4 v3, 0x6

    invoke-direct {v4, v11, v3}, LM2/s;-><init>(LR/c;I)V

    invoke-virtual {v1, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_4b
    move-object v8, v4

    check-cast v8, LK4/a;

    move-object/from16 v11, v32

    invoke-virtual {v1, v11}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v3, :cond_4c

    if-ne v4, v12, :cond_4d

    :cond_4c
    new-instance v4, LA2/e;

    const/16 v3, 0x8

    invoke-direct {v4, v3, v11}, LA2/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v1, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_4d
    move-object v15, v4

    check-cast v15, LK4/a;

    const-string v4, "enter your name"

    const/4 v9, 0x6

    const-string v3, "enter your name"

    const v16, 0x180036

    move-object/from16 v5, v38

    move/from16 v7, v37

    move-object/from16 v24, v10

    move-object/from16 v54, v34

    move-object v10, v15

    move-object v15, v11

    move-object v11, v1

    move-object/from16 p2, v14

    move-object v14, v12

    move/from16 v12, v16

    invoke-static/range {v3 .. v12}, LR2/q;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;LK4/c;ZLK4/a;ILK4/a;Lv0/r;I)V

    iget-object v3, v2, LR2/h;->N:Ljava/lang/Object;

    check-cast v3, LK4/c;

    invoke-virtual {v1, v3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v4, :cond_4e

    if-ne v5, v14, :cond_4f

    :cond_4e
    new-instance v5, LF0/p;

    const/4 v4, 0x4

    invoke-direct {v5, v4, v3}, LF0/p;-><init>(ILK4/c;)V

    invoke-virtual {v1, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_4f
    move-object v6, v5

    check-cast v6, LK4/c;

    invoke-virtual {v1, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v3, :cond_50

    if-ne v4, v14, :cond_51

    :cond_50
    new-instance v4, LM2/s;

    const/4 v3, 0x7

    invoke-direct {v4, v0, v3}, LM2/s;-><init>(LR/c;I)V

    invoke-virtual {v1, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_51
    move-object v8, v4

    check-cast v8, LK4/a;

    invoke-virtual {v1, v15}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual {v1, v13}, Lv0/r;->g(Z)Z

    move-result v3

    or-int/2addr v0, v3

    iget-object v12, v2, LR2/h;->K:LK4/a;

    invoke-virtual {v1, v12}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    or-int/2addr v0, v3

    move-object/from16 v11, v54

    invoke-virtual {v1, v11}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    or-int/2addr v0, v3

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v0, :cond_53

    if-ne v3, v14, :cond_52

    goto :goto_39

    :cond_52
    move-object v0, v15

    goto :goto_3a

    :cond_53
    :goto_39
    new-instance v3, LR2/o;

    const/16 v21, 0x0

    move-object v0, v15

    move-object v15, v3

    move-object/from16 v16, v0

    move/from16 v17, v13

    move-object/from16 v18, v12

    move-object/from16 v19, v11

    move-object/from16 v20, v28

    invoke-direct/range {v15 .. v21}, LR2/o;-><init>(LM0/j;ZLK4/a;Lv0/Y;Lv0/d0;I)V

    invoke-virtual {v1, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_3a
    move-object v10, v3

    check-cast v10, LK4/a;

    const-string v4, "enter your username"

    const/4 v9, 0x7

    const-string v3, "username"

    const v15, 0x180036

    move-object/from16 v5, v36

    move/from16 v7, v35

    move-object/from16 v55, v11

    move-object v11, v1

    move-object v2, v12

    move v12, v15

    invoke-static/range {v3 .. v12}, LR2/q;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;LK4/c;ZLK4/a;ILK4/a;Lv0/r;I)V

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Lv0/r;->p(Z)V

    if-eqz v29, :cond_54

    const-string v3, "Name: letters only. Username: a-z, 0-9, _ and ."

    goto :goto_3b

    :cond_54
    const-string v3, "next"

    :goto_3b
    const/16 v4, 0x37

    int-to-float v4, v4

    if-eqz v13, :cond_55

    sget-object v5, LL2/g;->J:LL2/g;

    goto :goto_3c

    :cond_55
    sget-object v5, LL2/g;->I:LL2/g;

    :goto_3c
    invoke-virtual {v1, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v6

    invoke-virtual {v1, v13}, Lv0/r;->g(Z)Z

    move-result v7

    or-int/2addr v6, v7

    invoke-virtual {v1, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v7

    or-int/2addr v6, v7

    move-object/from16 v8, v55

    invoke-virtual {v1, v8}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v7

    or-int/2addr v6, v7

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-nez v6, :cond_56

    if-ne v7, v14, :cond_57

    :cond_56
    new-instance v7, LR2/o;

    const/16 v21, 0x1

    move-object v15, v7

    move-object/from16 v16, v0

    move/from16 v17, v13

    move-object/from16 v18, v2

    move-object/from16 v19, v8

    move-object/from16 v20, v28

    invoke-direct/range {v15 .. v21}, LR2/o;-><init>(LM0/j;ZLK4/a;Lv0/Y;Lv0/d0;I)V

    invoke-virtual {v1, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_57
    move-object v6, v7

    check-cast v6, LK4/a;

    invoke-interface/range {v22 .. v22}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LO0/u;

    iget-wide v7, v0, LO0/u;->a:J

    invoke-interface/range {v23 .. v23}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LO0/u;

    iget-wide v9, v0, LO0/u;->a:J

    move-object/from16 v0, p2

    invoke-virtual {v1, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    if-nez v2, :cond_58

    if-ne v11, v14, :cond_59

    :cond_58
    new-instance v11, LM2/s;

    const/4 v2, 0x5

    invoke-direct {v11, v0, v2}, LM2/s;-><init>(LR/c;I)V

    invoke-virtual {v1, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_59
    check-cast v11, LK4/a;

    and-int/lit8 v0, v30, 0xe

    or-int/lit16 v13, v0, 0x180

    const/4 v14, 0x0

    move-object/from16 v2, v24

    move-object v12, v1

    invoke-static/range {v2 .. v14}, LR2/f;->b(LL2/f;Ljava/lang/String;FLL2/g;LK4/a;JJLK4/a;Lv0/r;II)V

    goto :goto_3d

    :cond_5a
    invoke-virtual {v1}, Lv0/r;->U()V

    :goto_3d
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
