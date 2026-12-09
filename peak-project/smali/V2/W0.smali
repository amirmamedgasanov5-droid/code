.class public final synthetic LV2/W0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:LK4/c;

.field public final synthetic J:LV2/P;

.field public final synthetic K:LU4/w;

.field public final synthetic L:Landroid/content/Context;

.field public final synthetic M:LL2/j;

.field public final synthetic N:Lv0/Y;

.field public final synthetic O:Lv0/Y;

.field public final synthetic P:Lv0/Y;

.field public final synthetic Q:Lv0/T0;

.field public final synthetic R:Lv0/Y;

.field public final synthetic S:Lv0/Y;

.field public final synthetic T:Lv0/Y;

.field public final synthetic U:Lv0/Y;

.field public final synthetic V:Lv0/Y;


# direct methods
.method public synthetic constructor <init>(LK4/c;LV2/P;LU4/w;Landroid/content/Context;LL2/j;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/T0;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LV2/W0;->I:LK4/c;

    iput-object p2, p0, LV2/W0;->J:LV2/P;

    iput-object p3, p0, LV2/W0;->K:LU4/w;

    iput-object p4, p0, LV2/W0;->L:Landroid/content/Context;

    iput-object p5, p0, LV2/W0;->M:LL2/j;

    iput-object p6, p0, LV2/W0;->N:Lv0/Y;

    iput-object p7, p0, LV2/W0;->O:Lv0/Y;

    iput-object p8, p0, LV2/W0;->P:Lv0/Y;

    iput-object p9, p0, LV2/W0;->Q:Lv0/T0;

    iput-object p10, p0, LV2/W0;->R:Lv0/Y;

    iput-object p11, p0, LV2/W0;->S:Lv0/Y;

    iput-object p12, p0, LV2/W0;->T:Lv0/Y;

    iput-object p13, p0, LV2/W0;->U:Lv0/Y;

    iput-object p14, p0, LV2/W0;->V:Lv0/Y;

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 40

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    check-cast v1, LQ/x;

    move-object/from16 v4, p2

    check-cast v4, Lv0/r;

    move-object/from16 v2, p3

    check-cast v2, Ljava/lang/Integer;

    const-string v2, "$this$AnimatedVisibility"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v1, LH0/n;->a:LH0/n;

    sget-object v5, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    sget-object v15, LH0/c;->I:LH0/h;

    const/4 v14, 0x0

    invoke-static {v15, v14}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v2

    iget-wide v6, v4, Lv0/r;->T:J

    invoke-static {v6, v7}, Ljava/lang/Long;->hashCode(J)I

    move-result v3

    invoke-virtual {v4}, Lv0/r;->l()Lv0/l0;

    move-result-object v6

    invoke-static {v5, v4}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v7

    sget-object v8, Lg1/k;->f:Lg1/j;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v13, Lg1/j;->b:Lg1/i;

    invoke-virtual {v4}, Lv0/r;->d0()V

    iget-boolean v8, v4, Lv0/r;->S:Z

    if-eqz v8, :cond_0

    invoke-virtual {v4, v13}, Lv0/r;->k(LK4/a;)V

    goto :goto_0

    :cond_0
    invoke-virtual {v4}, Lv0/r;->n0()V

    :goto_0
    sget-object v11, Lg1/j;->f:Lg1/h;

    invoke-static {v11, v2, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v12, Lg1/j;->e:Lg1/h;

    invoke-static {v12, v6, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v10, Lg1/j;->g:Lg1/h;

    iget-boolean v2, v4, Lv0/r;->S:Z

    if-nez v2, :cond_1

    invoke-virtual {v4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v2, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    :cond_1
    invoke-static {v3, v4, v3, v10}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_2
    sget-object v9, Lg1/j;->d:Lg1/h;

    invoke-static {v9, v7, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v8, Landroidx/compose/foundation/layout/a;->a:Landroidx/compose/foundation/layout/a;

    sget-object v22, LO2/b;->b:Lr1/N;

    sget-wide v27, LO2/a;->i:J

    const/16 v2, 0x14

    int-to-float v6, v2

    const/16 v2, 0x38

    int-to-float v2, v2

    new-instance v3, LD1/f;

    invoke-direct {v3, v2}, LD1/f;-><init>(F)V

    iget-object v7, v0, LV2/W0;->I:LK4/c;

    invoke-interface {v7, v3}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LD1/f;

    iget v2, v2, LD1/f;->I:F

    invoke-static {v1, v6, v2}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v3

    const/16 v21, 0x0

    const/16 v24, 0x186

    const-string v2, "Take a photo of your weight"

    const-wide/16 v16, 0x0

    move/from16 v29, v6

    move-object/from16 v30, v7

    move-wide/from16 v6, v16

    const/16 v16, 0x0

    move-object/from16 v31, v8

    move-object/from16 v8, v16

    move-object/from16 v32, v9

    move-object/from16 v9, v16

    move-object/from16 v33, v10

    move-object/from16 v10, v16

    const-wide/16 v16, 0x0

    move-object/from16 v34, v11

    move-object/from16 v35, v12

    move-wide/from16 v11, v16

    const/16 v16, 0x0

    move-object/from16 v36, v13

    move-object/from16 v13, v16

    move-object/from16 v14, v16

    const-wide/16 v16, 0x0

    move-object/from16 v37, v15

    move-wide/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/high16 v25, 0x180000

    const v26, 0xfff8

    move-object/from16 p1, v4

    move-object/from16 v38, v5

    move-wide/from16 v4, v27

    move-object/from16 v23, p1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/16 v2, 0xa

    invoke-static {v2}, LO3/D;->b(I)J

    move-result-wide v6

    sget-wide v4, LO2/a;->j:J

    const/16 v2, 0x6b

    int-to-float v2, v2

    new-instance v3, LD1/f;

    invoke-direct {v3, v2}, LD1/f;-><init>(F)V

    move-object/from16 v15, v30

    invoke-interface {v15, v3}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LD1/f;

    iget v2, v2, LD1/f;->I:F

    move/from16 v3, v29

    invoke-static {v1, v3, v2}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v3

    const/16 v22, 0x0

    const/16 v24, 0xd86

    const-string v2, "Keep the scale display clearly visible"

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const-wide/16 v16, 0x0

    move-object/from16 v39, v15

    move-wide/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v25, 0x0

    const v26, 0x1fff0

    move-object/from16 v23, p1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/16 v2, 0x90

    int-to-float v2, v2

    new-instance v3, LD1/f;

    invoke-direct {v3, v2}, LD1/f;-><init>(F)V

    move-object/from16 v2, v39

    invoke-interface {v2, v3}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LD1/f;

    iget v3, v3, LD1/f;->I:F

    const/4 v4, 0x0

    const/4 v14, 0x1

    invoke-static {v4, v3, v14, v1}, Landroidx/compose/foundation/layout/b;->f(FFILH0/q;)LH0/q;

    move-result-object v3

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v3, v5}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v3

    const/16 v5, 0x296

    int-to-float v5, v5

    invoke-static {v3, v5}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v3

    const/16 v5, 0x1e

    int-to-float v5, v5

    const/4 v6, 0x3

    invoke-static {v4, v4, v5, v5, v6}, Le0/g;->c(FFFFI)Le0/f;

    move-result-object v4

    invoke-static {v3, v4}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v3

    const-wide v4, 0xff111112L

    invoke-static {v4, v5}, LO0/q;->d(J)J

    move-result-wide v4

    sget-object v6, LO0/q;->a:LO0/L;

    invoke-static {v3, v4, v5, v6}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v3

    move-object/from16 v4, v37

    const/4 v5, 0x0

    invoke-static {v4, v5}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v4

    move-object/from16 v8, p1

    iget-wide v9, v8, Lv0/r;->T:J

    invoke-static {v9, v10}, Ljava/lang/Long;->hashCode(J)I

    move-result v7

    invoke-virtual {v8}, Lv0/r;->l()Lv0/l0;

    move-result-object v9

    invoke-static {v3, v8}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v3

    invoke-virtual {v8}, Lv0/r;->d0()V

    iget-boolean v10, v8, Lv0/r;->S:Z

    if-eqz v10, :cond_3

    move-object/from16 v10, v36

    invoke-virtual {v8, v10}, Lv0/r;->k(LK4/a;)V

    :goto_1
    move-object/from16 v10, v34

    goto :goto_2

    :cond_3
    invoke-virtual {v8}, Lv0/r;->n0()V

    goto :goto_1

    :goto_2
    invoke-static {v10, v4, v8}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v4, v35

    invoke-static {v4, v9, v8}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v4, v8, Lv0/r;->S:Z

    if-nez v4, :cond_4

    invoke-virtual {v8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v4, v9}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    :cond_4
    move-object/from16 v4, v33

    goto :goto_4

    :cond_5
    :goto_3
    move-object/from16 v4, v32

    goto :goto_5

    :goto_4
    invoke-static {v7, v8, v7, v4}, LA/f;->t(ILv0/r;ILg1/h;)V

    goto :goto_3

    :goto_5
    invoke-static {v4, v3, v8}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-object v3, v0, LV2/W0;->N:Lv0/Y;

    invoke-interface {v3}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    sget-object v4, Lv0/n;->a:Lv0/U;

    iget-object v7, v0, LV2/W0;->O:Lv0/Y;

    iget-object v9, v0, LV2/W0;->P:Lv0/Y;

    if-eqz v3, :cond_8

    const v3, 0x395a1f33

    invoke-virtual {v8, v3}, Lv0/r;->Z(I)V

    invoke-virtual {v8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v4, :cond_6

    new-instance v3, LI2/h;

    const/16 v10, 0xf

    invoke-direct {v3, v7, v10}, LI2/h;-><init>(Lv0/Y;I)V

    invoke-virtual {v8, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_6
    check-cast v3, LK4/c;

    invoke-virtual {v8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    if-ne v10, v4, :cond_7

    new-instance v10, LI2/h;

    const/16 v11, 0x10

    invoke-direct {v10, v9, v11}, LI2/h;-><init>(Lv0/Y;I)V

    invoke-virtual {v8, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_7
    check-cast v10, LK4/c;

    const/16 v11, 0x1b6

    move-object/from16 v12, v38

    invoke-static {v11, v12, v3, v10, v8}, LV2/s1;->b(ILH0/q;LK4/c;LK4/c;Lv0/r;)V

    :goto_6
    invoke-virtual {v8, v5}, Lv0/r;->p(Z)V

    goto :goto_7

    :cond_8
    move-object/from16 v12, v38

    const v3, 0x38cb687d

    invoke-virtual {v8, v3}, Lv0/r;->Z(I)V

    goto :goto_6

    :goto_7
    sget-object v3, LV2/P;->J:LV2/P;

    iget-object v10, v0, LV2/W0;->J:LV2/P;

    if-ne v10, v3, :cond_9

    move v11, v14

    goto :goto_8

    :cond_9
    move v11, v5

    :goto_8
    invoke-static {v11, v8, v5}, LV2/s1;->d(ZLv0/r;I)V

    sget-wide v14, LO0/u;->c:J

    iget-object v11, v0, LV2/W0;->Q:Lv0/T0;

    invoke-interface {v11}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->floatValue()F

    move-result v11

    invoke-static {v14, v15, v11}, LO0/u;->b(JF)J

    move-result-wide v13

    invoke-static {v12, v13, v14, v6}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v6

    invoke-static {v6, v8, v5}, LY/l;->a(LH0/q;Lv0/r;I)V

    const/4 v6, 0x1

    invoke-virtual {v8, v6}, Lv0/r;->p(Z)V

    sget-object v6, LV2/P;->I:LV2/P;

    if-ne v10, v6, :cond_a

    invoke-interface {v9}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lx/y;

    if-eqz v6, :cond_a

    const/4 v6, 0x1

    goto :goto_9

    :cond_a
    move v6, v5

    :goto_9
    if-ne v10, v3, :cond_b

    const/4 v3, 0x1

    goto :goto_a

    :cond_b
    move v3, v5

    :goto_a
    iget-object v5, v0, LV2/W0;->K:LU4/w;

    invoke-virtual {v8, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v10

    iget-object v11, v0, LV2/W0;->L:Landroid/content/Context;

    invoke-virtual {v8, v11}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v12

    or-int/2addr v10, v12

    iget-object v12, v0, LV2/W0;->M:LL2/j;

    invoke-virtual {v8, v12}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v13

    or-int/2addr v10, v13

    invoke-virtual {v8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v13

    if-nez v10, :cond_d

    if-ne v13, v4, :cond_c

    goto :goto_b

    :cond_c
    move/from16 p2, v3

    goto :goto_c

    :cond_d
    :goto_b
    new-instance v13, LV2/p1;

    iget-object v4, v0, LV2/W0;->T:Lv0/Y;

    iget-object v10, v0, LV2/W0;->U:Lv0/Y;

    iget-object v14, v0, LV2/W0;->V:Lv0/Y;

    iget-object v15, v0, LV2/W0;->R:Lv0/Y;

    move/from16 p2, v3

    iget-object v3, v0, LV2/W0;->S:Lv0/Y;

    move-object/from16 v18, v15

    move-object v15, v13

    move-object/from16 v16, v5

    move-object/from16 v17, v9

    move-object/from16 v19, v3

    move-object/from16 v20, v4

    move-object/from16 v21, v11

    move-object/from16 v22, v12

    move-object/from16 v23, v7

    move-object/from16 v24, v10

    move-object/from16 v25, v14

    invoke-direct/range {v15 .. v25}, LV2/p1;-><init>(LU4/w;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Landroid/content/Context;LL2/j;Lv0/Y;Lv0/Y;Lv0/Y;)V

    invoke-virtual {v8, v13}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_c
    move-object v4, v13

    check-cast v4, LK4/a;

    sget-object v3, LH0/c;->K:LH0/h;

    move-object/from16 v5, v31

    invoke-virtual {v5, v1, v3}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v1

    const-wide v9, -0x3fcd800000000000L    # -18.5

    double-to-float v3, v9

    const/16 v5, 0x33f

    int-to-float v5, v5

    new-instance v7, LD1/f;

    invoke-direct {v7, v5}, LD1/f;-><init>(F)V

    invoke-interface {v2, v7}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LD1/f;

    iget v2, v2, LD1/f;->I:F

    invoke-static {v1, v3, v2}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v5

    const/4 v7, 0x0

    move v2, v6

    move/from16 v3, p2

    move-object v6, v8

    invoke-static/range {v2 .. v7}, LV2/s1;->c(ZZLK4/a;LH0/q;Lv0/r;I)V

    const/4 v1, 0x1

    invoke-virtual {v8, v1}, Lv0/r;->p(Z)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method
