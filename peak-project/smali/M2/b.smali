.class public final synthetic LM2/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/g;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:J


# direct methods
.method public synthetic constructor <init>(IJ)V
    .locals 0

    iput p1, p0, LM2/b;->I:I

    iput-wide p2, p0, LM2/b;->J:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final c(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 31

    move-object/from16 v0, p0

    iget v1, v0, LM2/b;->I:I

    packed-switch v1, :pswitch_data_0

    move-object/from16 v1, p1

    check-cast v1, LQ/l;

    move-object/from16 v2, p2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    move-object/from16 v15, p3

    check-cast v15, Lv0/r;

    move-object/from16 v3, p4

    check-cast v3, Ljava/lang/Integer;

    const-string v3, "$this$AnimatedContent"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v1, LH0/n;->a:LH0/n;

    const/16 v3, 0x20

    int-to-float v3, v3

    const/4 v4, 0x0

    const/4 v10, 0x2

    invoke-static {v3, v4, v10, v1}, Landroidx/compose/foundation/layout/b;->j(FFILH0/q;)LH0/q;

    move-result-object v3

    sget-object v4, LH0/c;->V:LH0/f;

    sget-object v5, LY/i;->c:LY/d;

    const/16 v6, 0x30

    invoke-static {v5, v4, v15, v6}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v4

    iget-wide v5, v15, Lv0/r;->T:J

    invoke-static {v5, v6}, Ljava/lang/Long;->hashCode(J)I

    move-result v5

    invoke-virtual {v15}, Lv0/r;->l()Lv0/l0;

    move-result-object v6

    invoke-static {v3, v15}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v3

    sget-object v7, Lg1/k;->f:Lg1/j;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v7, Lg1/j;->b:Lg1/i;

    invoke-virtual {v15}, Lv0/r;->d0()V

    iget-boolean v8, v15, Lv0/r;->S:Z

    if-eqz v8, :cond_0

    invoke-virtual {v15, v7}, Lv0/r;->k(LK4/a;)V

    goto :goto_0

    :cond_0
    invoke-virtual {v15}, Lv0/r;->n0()V

    :goto_0
    sget-object v8, Lg1/j;->f:Lg1/h;

    invoke-static {v8, v4, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v4, Lg1/j;->e:Lg1/h;

    invoke-static {v4, v6, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v6, Lg1/j;->g:Lg1/h;

    iget-boolean v9, v15, Lv0/r;->S:Z

    if-nez v9, :cond_1

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v9, v11}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_2

    :cond_1
    invoke-static {v5, v15, v5, v6}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_2
    sget-object v5, Lg1/j;->d:Lg1/h;

    invoke-static {v5, v3, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/16 v3, 0x96

    int-to-float v3, v3

    invoke-static {v1, v3}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v3

    const/16 v9, 0x118

    int-to-float v9, v9

    invoke-static {v3, v9}, Landroidx/compose/foundation/layout/c;->o(LH0/q;F)LH0/q;

    move-result-object v3

    sget-object v9, LH0/c;->M:LH0/h;

    const/4 v11, 0x0

    invoke-static {v9, v11}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v9

    iget-wide v12, v15, Lv0/r;->T:J

    invoke-static {v12, v13}, Ljava/lang/Long;->hashCode(J)I

    move-result v12

    invoke-virtual {v15}, Lv0/r;->l()Lv0/l0;

    move-result-object v13

    invoke-static {v3, v15}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v3

    invoke-virtual {v15}, Lv0/r;->d0()V

    iget-boolean v14, v15, Lv0/r;->S:Z

    if-eqz v14, :cond_3

    invoke-virtual {v15, v7}, Lv0/r;->k(LK4/a;)V

    goto :goto_1

    :cond_3
    invoke-virtual {v15}, Lv0/r;->n0()V

    :goto_1
    invoke-static {v8, v9, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v4, v13, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v4, v15, Lv0/r;->S:Z

    if-nez v4, :cond_4

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v4, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    :cond_4
    invoke-static {v12, v15, v12, v6}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_5
    invoke-static {v5, v3, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/4 v14, 0x3

    if-ne v2, v14, :cond_6

    const/16 v3, 0x1068

    goto :goto_2

    :cond_6
    const/16 v3, 0xe10

    :goto_2
    const-string v4, "tutorialCycle"

    invoke-static {v4, v15}, LR/d;->l(Ljava/lang/String;Lv0/r;)LR/I;

    move-result-object v4

    sget-object v5, LR/y;->b:LD/c;

    invoke-static {v3, v11, v5, v10}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v3

    sget-object v5, LR/T;->I:LR/T;

    invoke-static {v3, v5}, LR/d;->k(LR/D0;LR/T;)LR/E;

    move-result-object v6

    const/4 v5, 0x0

    const/16 v9, 0x71b8

    const/high16 v7, 0x3f800000    # 1.0f

    const-string v8, "t"

    move-object v3, v4

    move v4, v5

    move v5, v7

    move-object v7, v8

    move-object v8, v15

    invoke-static/range {v3 .. v9}, LR/d;->e(LR/I;FFLR/E;Ljava/lang/String;Lv0/r;I)LR/F;

    move-result-object v3

    iget-object v3, v3, LR/F;->K:Lv0/g0;

    invoke-virtual {v3}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    const/4 v5, 0x1

    if-eqz v2, :cond_9

    if-eq v2, v5, :cond_8

    if-eq v2, v10, :cond_7

    const v4, -0x61ca2f97

    invoke-virtual {v15, v4}, Lv0/r;->Z(I)V

    invoke-static {v3, v15, v11}, LX2/A1;->c(FLv0/r;I)V

    invoke-virtual {v15, v11}, Lv0/r;->p(Z)V

    goto :goto_3

    :cond_7
    const v4, -0x61ca3557

    invoke-virtual {v15, v4}, Lv0/r;->Z(I)V

    invoke-static {v3, v15, v11}, LX2/A1;->b(FLv0/r;I)V

    invoke-virtual {v15, v11}, Lv0/r;->p(Z)V

    goto :goto_3

    :cond_8
    const v4, -0x61ca3a79

    invoke-virtual {v15, v4}, Lv0/r;->Z(I)V

    invoke-static {v3, v15, v11}, LX2/A1;->d(FLv0/r;I)V

    invoke-virtual {v15, v11}, Lv0/r;->p(Z)V

    goto :goto_3

    :cond_9
    const v4, -0x61ca3f7a

    invoke-virtual {v15, v4}, Lv0/r;->Z(I)V

    invoke-static {v3, v15, v11}, LX2/A1;->a(FLv0/r;I)V

    invoke-virtual {v15, v11}, Lv0/r;->p(Z)V

    :goto_3
    invoke-virtual {v15, v5}, Lv0/r;->p(Z)V

    const/16 v3, 0x1c

    int-to-float v3, v3

    invoke-static {v1, v3}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v3

    invoke-static {v3, v15}, LY/c;->d(LH0/q;Lv0/r;)V

    sget-object v6, LX2/A1;->a:Ljava/util/List;

    invoke-interface {v6, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LX2/t0;

    iget-object v3, v3, LX2/t0;->a:Ljava/lang/String;

    sget-object v23, LO2/b;->b:Lr1/N;

    sget-wide v28, LO0/u;->c:J

    new-instance v12, LC1/k;

    invoke-direct {v12, v14}, LC1/k;-><init>(I)V

    const/16 v22, 0x0

    const/16 v25, 0x180

    const/4 v4, 0x0

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v16, 0x0

    move-object/from16 v24, v12

    move-wide/from16 v12, v16

    const/16 v16, 0x0

    move-object/from16 v14, v16

    const-wide/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/high16 v26, 0x180000

    const v27, 0xfdfa

    move-object/from16 v30, v6

    move-wide/from16 v5, v28

    move-object/from16 p1, v15

    move-object/from16 v15, v24

    move-object/from16 v24, p1

    invoke-static/range {v3 .. v27}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/16 v3, 0xa

    int-to-float v3, v3

    invoke-static {v1, v3}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v3

    move-object/from16 v15, p1

    invoke-static {v3, v15}, LY/c;->d(LH0/q;Lv0/r;)V

    move-object/from16 v3, v30

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LX2/t0;

    iget-object v3, v2, LX2/t0;->b:Ljava/lang/String;

    sget-object v23, LO2/b;->p:Lr1/N;

    const/16 v2, 0x12c

    int-to-float v2, v2

    invoke-static {v1, v2}, Landroidx/compose/foundation/layout/c;->o(LH0/q;F)LH0/q;

    move-result-object v4

    new-instance v1, LC1/k;

    const/4 v2, 0x3

    invoke-direct {v1, v2}, LC1/k;-><init>(I)V

    const/16 v22, 0x0

    const/16 v25, 0x1b0

    iget-wide v5, v0, LM2/b;->J:J

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const-wide/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/high16 v26, 0x180000

    const v27, 0xfdf8

    move-object v2, v15

    move-object v15, v1

    move-object/from16 v24, v2

    invoke-static/range {v3 .. v27}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v1, 0x1

    invoke-virtual {v2, v1}, Lv0/r;->p(Z)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_0
    move-object/from16 v1, p1

    check-cast v1, LQ/l;

    move-object/from16 v2, p2

    check-cast v2, Ljava/lang/String;

    move-object/from16 v23, p3

    check-cast v23, Lv0/r;

    move-object/from16 v3, p4

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const-string v4, "$this$AnimatedContent"

    invoke-static {v1, v4}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "v"

    invoke-static {v2, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v22, LO2/b;->l:Lr1/N;

    shr-int/lit8 v1, v3, 0x3

    and-int/lit8 v24, v1, 0xe

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/4 v3, 0x0

    iget-wide v4, v0, LM2/b;->J:J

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

    const/16 v25, 0x0

    const v26, 0xfffa

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_1
    move-object/from16 v1, p1

    check-cast v1, LQ/l;

    move-object/from16 v2, p2

    check-cast v2, Ljava/lang/String;

    move-object/from16 v23, p3

    check-cast v23, Lv0/r;

    move-object/from16 v3, p4

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const-string v4, "$this$AnimatedContent"

    invoke-static {v1, v4}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "label"

    invoke-static {v2, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v22, LO2/b;->r:Lr1/N;

    new-instance v14, LC1/k;

    const/4 v1, 0x3

    invoke-direct {v14, v1}, LC1/k;-><init>(I)V

    shr-int/lit8 v1, v3, 0x3

    and-int/lit8 v24, v1, 0xe

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/4 v3, 0x0

    iget-wide v4, v0, LM2/b;->J:J

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const-wide/16 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/high16 v25, 0x180000

    const v26, 0xfdfa

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
