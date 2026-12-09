.class public final LM2/W;
.super LD4/i;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public K:La1/r;

.field public L:Lkotlin/jvm/internal/r;

.field public M:F

.field public N:I

.field public O:I

.field public P:I

.field public synthetic Q:Ljava/lang/Object;

.field public final synthetic R:LL2/j;

.field public final synthetic S:LR/c;

.field public final synthetic T:LU4/w;

.field public final synthetic U:F

.field public final synthetic V:Lv0/Y;

.field public final synthetic W:Lv0/d0;

.field public final synthetic X:Lv0/Y;

.field public final synthetic Y:Lv0/Y;


# direct methods
.method public constructor <init>(LL2/j;LR/c;LU4/w;FLv0/Y;Lv0/d0;Lv0/Y;Lv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LM2/W;->R:LL2/j;

    iput-object p2, p0, LM2/W;->S:LR/c;

    iput-object p3, p0, LM2/W;->T:LU4/w;

    iput p4, p0, LM2/W;->U:F

    iput-object p5, p0, LM2/W;->V:Lv0/Y;

    iput-object p6, p0, LM2/W;->W:Lv0/d0;

    iput-object p7, p0, LM2/W;->X:Lv0/Y;

    iput-object p8, p0, LM2/W;->Y:Lv0/Y;

    invoke-direct {p0, p9}, LD4/i;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 11

    new-instance v10, LM2/W;

    iget-object v7, p0, LM2/W;->X:Lv0/Y;

    iget-object v8, p0, LM2/W;->Y:Lv0/Y;

    iget-object v5, p0, LM2/W;->V:Lv0/Y;

    iget-object v6, p0, LM2/W;->W:Lv0/d0;

    iget-object v1, p0, LM2/W;->R:LL2/j;

    iget-object v2, p0, LM2/W;->S:LR/c;

    iget-object v3, p0, LM2/W;->T:LU4/w;

    iget v4, p0, LM2/W;->U:F

    move-object v0, v10

    move-object v9, p1

    invoke-direct/range {v0 .. v9}, LM2/W;-><init>(LL2/j;LR/c;LU4/w;FLv0/Y;Lv0/d0;Lv0/Y;Lv0/Y;LB4/d;)V

    iput-object p2, v10, LM2/W;->Q:Ljava/lang/Object;

    return-object v10
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 23

    move-object/from16 v0, p0

    iget-object v1, v0, LM2/W;->Q:Ljava/lang/Object;

    check-cast v1, La1/F;

    sget-object v2, LC4/a;->I:LC4/a;

    iget v3, v0, LM2/W;->P:I

    iget-object v4, v0, LM2/W;->V:Lv0/Y;

    iget-object v5, v0, LM2/W;->T:LU4/w;

    sget-object v10, La1/k;->I:La1/k;

    const/4 v14, 0x2

    iget-object v6, v0, LM2/W;->R:LL2/j;

    const/16 v17, 0x20

    iget v15, v0, LM2/W;->U:F

    iget-object v12, v0, LM2/W;->S:LR/c;

    const/4 v7, 0x1

    iget-object v8, v0, LM2/W;->W:Lv0/d0;

    if-eqz v3, :cond_2

    if-eq v3, v7, :cond_1

    if-ne v3, v14, :cond_0

    iget v3, v0, LM2/W;->O:I

    iget v14, v0, LM2/W;->N:I

    iget v11, v0, LM2/W;->M:F

    iget-object v9, v0, LM2/W;->L:Lkotlin/jvm/internal/r;

    iget-object v13, v0, LM2/W;->K:La1/r;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v7, p1

    goto/16 :goto_3

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v9, p1

    goto :goto_0

    :cond_2
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iput-object v1, v0, LM2/W;->Q:Ljava/lang/Object;

    iput v7, v0, LM2/W;->P:I

    const/4 v3, 0x0

    invoke-static {v1, v3, v10, v0}, LV/x1;->b(La1/F;ZLa1/k;LB4/d;)Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v2, :cond_3

    return-object v2

    :cond_3
    :goto_0
    check-cast v9, La1/r;

    iget-wide v13, v9, La1/r;->c:J

    shr-long v13, v13, v17

    long-to-int v3, v13

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    div-float/2addr v3, v15

    const/high16 v11, 0x40800000    # 4.0f

    sub-float/2addr v3, v11

    const v11, 0x4241570a    # 48.335f

    sub-float/2addr v3, v11

    const v11, 0x433d570a    # 189.34f

    const/high16 v13, -0x3e800000    # -16.0f

    invoke-static {v3, v13, v11}, LO3/y3;->d(FFF)F

    move-result v3

    new-instance v11, Lkotlin/jvm/internal/r;

    invoke-direct {v11}, Ljava/lang/Object;-><init>()V

    iput v3, v11, Lkotlin/jvm/internal/r;->I:F

    sget-object v13, LM2/a0;->b:LR/i0;

    sget-object v13, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v4, v13}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    const v13, 0x42ad570a    # 86.67f

    div-float v14, v3, v13

    invoke-static {v14}, LM4/a;->f(F)I

    move-result v13

    const/4 v7, 0x2

    const/4 v14, 0x0

    invoke-static {v13, v14, v7}, LO3/y3;->e(III)I

    move-result v13

    invoke-virtual {v8, v13}, Lv0/d0;->i(I)V

    invoke-virtual {v8}, Lv0/d0;->h()I

    move-result v7

    invoke-virtual {v6}, LL2/j;->b()V

    invoke-virtual {v12}, LR/c;->d()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Number;

    invoke-virtual {v13}, Ljava/lang/Number;->floatValue()F

    move-result v13

    sub-float v13, v3, v13

    invoke-static {v13}, Ljava/lang/Math;->abs(F)F

    move-result v13

    const v14, 0x4241570a    # 48.335f

    cmpl-float v13, v13, v14

    if-lez v13, :cond_4

    invoke-virtual {v8}, Lv0/d0;->h()I

    move-result v13

    int-to-float v13, v13

    const v14, 0x42ad570a    # 86.67f

    mul-float/2addr v13, v14

    new-instance v14, LM2/U;

    move-object/from16 v19, v1

    const/4 v1, 0x0

    invoke-direct {v14, v12, v13, v1}, LM2/U;-><init>(LR/c;FLB4/d;)V

    const/4 v13, 0x3

    invoke-static {v5, v1, v1, v14, v13}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    goto :goto_1

    :cond_4
    move-object/from16 v19, v1

    :goto_1
    move-object v13, v9

    move-object v9, v11

    move-object/from16 v1, v19

    const/4 v14, 0x0

    move v11, v3

    move v3, v7

    :goto_2
    iput-object v1, v0, LM2/W;->Q:Ljava/lang/Object;

    iput-object v13, v0, LM2/W;->K:La1/r;

    iput-object v9, v0, LM2/W;->L:Lkotlin/jvm/internal/r;

    iput v11, v0, LM2/W;->M:F

    iput v14, v0, LM2/W;->N:I

    iput v3, v0, LM2/W;->O:I

    const/4 v7, 0x2

    iput v7, v0, LM2/W;->P:I

    invoke-virtual {v1, v10, v0}, La1/F;->c(La1/k;LB4/d;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v2, :cond_5

    return-object v2

    :cond_5
    :goto_3
    check-cast v7, La1/j;

    iget-object v7, v7, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_4
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    if-eqz v19, :cond_7

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v19

    move-object/from16 p1, v1

    move-object/from16 v1, v19

    check-cast v1, La1/r;

    move-object/from16 v20, v2

    iget-wide v1, v1, La1/r;->a:J

    move-object/from16 v21, v6

    move-object/from16 v22, v7

    iget-wide v6, v13, La1/r;->a:J

    invoke-static {v1, v2, v6, v7}, La1/q;->e(JJ)Z

    move-result v1

    if-eqz v1, :cond_6

    move-object/from16 v1, v19

    goto :goto_5

    :cond_6
    move-object/from16 v1, p1

    move-object/from16 v2, v20

    move-object/from16 v6, v21

    move-object/from16 v7, v22

    goto :goto_4

    :cond_7
    move-object/from16 p1, v1

    move-object/from16 v20, v2

    move-object/from16 v21, v6

    const/4 v1, 0x0

    :goto_5
    check-cast v1, La1/r;

    if-nez v1, :cond_8

    goto :goto_7

    :cond_8
    iget-wide v6, v1, La1/r;->c:J

    shr-long v6, v6, v17

    long-to-int v2, v6

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    div-float/2addr v2, v15

    const/high16 v6, 0x40800000    # 4.0f

    sub-float/2addr v2, v6

    const v7, 0x4241570a    # 48.335f

    sub-float/2addr v2, v7

    const v6, 0x433d570a    # 189.34f

    const/high16 v7, -0x3e800000    # -16.0f

    invoke-static {v2, v7, v6}, LO3/y3;->d(FFF)F

    move-result v2

    iput v2, v9, Lkotlin/jvm/internal/r;->I:F

    if-nez v14, :cond_9

    sub-float/2addr v2, v11

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v18, 0x41000000    # 8.0f

    cmpl-float v2, v2, v18

    if-lez v2, :cond_9

    const/4 v14, 0x1

    :cond_9
    if-eqz v14, :cond_a

    new-instance v2, LM2/V;

    const/4 v6, 0x0

    invoke-direct {v2, v12, v9, v6}, LM2/V;-><init>(LR/c;Lkotlin/jvm/internal/r;LB4/d;)V

    const/4 v7, 0x3

    invoke-static {v5, v6, v6, v2, v7}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    goto :goto_6

    :cond_a
    const/4 v6, 0x0

    const/4 v7, 0x3

    :goto_6
    iget v2, v9, Lkotlin/jvm/internal/r;->I:F

    const v16, 0x42ad570a    # 86.67f

    div-float v2, v2, v16

    invoke-static {v2}, LM4/a;->f(F)I

    move-result v2

    const/4 v6, 0x0

    const/4 v7, 0x2

    invoke-static {v2, v6, v7}, LO3/y3;->e(III)I

    move-result v2

    sget-object v6, LM2/a0;->b:LR/i0;

    invoke-virtual {v8, v2}, Lv0/d0;->i(I)V

    invoke-virtual {v8}, Lv0/d0;->h()I

    move-result v2

    if-eq v2, v3, :cond_b

    invoke-virtual/range {v21 .. v21}, LL2/j;->d()V

    invoke-virtual {v8}, Lv0/d0;->h()I

    move-result v2

    move v3, v2

    :cond_b
    iget-boolean v1, v1, La1/r;->d:Z

    if-nez v1, :cond_e

    :goto_7
    if-eqz v14, :cond_c

    sget-object v1, LM2/a0;->b:LR/i0;

    invoke-virtual {v8}, Lv0/d0;->h()I

    move-result v1

    goto :goto_8

    :cond_c
    const v1, 0x42ad570a    # 86.67f

    div-float/2addr v11, v1

    invoke-static {v11}, LM4/a;->f(F)I

    move-result v1

    const/4 v2, 0x0

    const/4 v6, 0x2

    invoke-static {v1, v2, v6}, LO3/y3;->e(III)I

    move-result v1

    :goto_8
    sget-object v2, LM2/a0;->b:LR/i0;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v4, v2}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    iget-object v2, v0, LM2/W;->X:Lv0/Y;

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    if-eq v1, v2, :cond_d

    iget-object v2, v0, LM2/W;->Y:Lv0/Y;

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LK4/c;

    new-instance v3, Ljava/lang/Integer;

    invoke-direct {v3, v1}, Ljava/lang/Integer;-><init>(I)V

    invoke-interface {v2, v3}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_d
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :cond_e
    move-object/from16 v1, p1

    move-object/from16 v2, v20

    move-object/from16 v6, v21

    goto/16 :goto_2
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, La1/F;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LM2/W;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LM2/W;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LM2/W;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
