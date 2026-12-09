.class public final LM2/G;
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

.field public final synthetic V:I

.field public final synthetic W:Lv0/Y;

.field public final synthetic X:Lv0/d0;

.field public final synthetic Y:Lv0/Y;

.field public final synthetic Z:Lv0/Y;


# direct methods
.method public constructor <init>(LL2/j;LR/c;LU4/w;FILv0/Y;Lv0/d0;Lv0/Y;Lv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LM2/G;->R:LL2/j;

    iput-object p2, p0, LM2/G;->S:LR/c;

    iput-object p3, p0, LM2/G;->T:LU4/w;

    iput p4, p0, LM2/G;->U:F

    iput p5, p0, LM2/G;->V:I

    iput-object p6, p0, LM2/G;->W:Lv0/Y;

    iput-object p7, p0, LM2/G;->X:Lv0/d0;

    iput-object p8, p0, LM2/G;->Y:Lv0/Y;

    iput-object p9, p0, LM2/G;->Z:Lv0/Y;

    invoke-direct {p0, p10}, LD4/i;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 12

    new-instance v11, LM2/G;

    iget-object v8, p0, LM2/G;->Y:Lv0/Y;

    iget-object v9, p0, LM2/G;->Z:Lv0/Y;

    iget-object v6, p0, LM2/G;->W:Lv0/Y;

    iget-object v7, p0, LM2/G;->X:Lv0/d0;

    iget-object v1, p0, LM2/G;->R:LL2/j;

    iget-object v2, p0, LM2/G;->S:LR/c;

    iget-object v3, p0, LM2/G;->T:LU4/w;

    iget v4, p0, LM2/G;->U:F

    iget v5, p0, LM2/G;->V:I

    move-object v0, v11

    move-object v10, p1

    invoke-direct/range {v0 .. v10}, LM2/G;-><init>(LL2/j;LR/c;LU4/w;FILv0/Y;Lv0/d0;Lv0/Y;Lv0/Y;LB4/d;)V

    iput-object p2, v11, LM2/G;->Q:Ljava/lang/Object;

    return-object v11
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 26

    move-object/from16 v0, p0

    const/4 v1, 0x1

    iget-object v2, v0, LM2/G;->Q:Ljava/lang/Object;

    check-cast v2, La1/F;

    sget-object v3, LC4/a;->I:LC4/a;

    iget v4, v0, LM2/G;->P:I

    iget-object v5, v0, LM2/G;->W:Lv0/Y;

    iget-object v6, v0, LM2/G;->T:LU4/w;

    sget-object v11, La1/k;->I:La1/k;

    iget-object v7, v0, LM2/G;->R:LL2/j;

    const/16 v17, 0x20

    iget v14, v0, LM2/G;->U:F

    const/4 v8, 0x2

    iget-object v9, v0, LM2/G;->S:LR/c;

    iget v15, v0, LM2/G;->V:I

    iget-object v12, v0, LM2/G;->X:Lv0/d0;

    if-eqz v4, :cond_2

    if-eq v4, v1, :cond_1

    if-ne v4, v8, :cond_0

    iget v4, v0, LM2/G;->O:I

    iget v8, v0, LM2/G;->N:I

    iget v10, v0, LM2/G;->M:F

    iget-object v13, v0, LM2/G;->L:Lkotlin/jvm/internal/r;

    iget-object v1, v0, LM2/G;->K:La1/r;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v21, v3

    move-object v3, v13

    move v13, v10

    move v10, v8

    move v8, v4

    move-object v4, v2

    move-object v2, v1

    move-object/from16 v1, p1

    goto/16 :goto_3

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v4, p1

    goto :goto_0

    :cond_2
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iput-object v2, v0, LM2/G;->Q:Ljava/lang/Object;

    const/4 v1, 0x1

    iput v1, v0, LM2/G;->P:I

    const/4 v1, 0x0

    invoke-static {v2, v1, v11, v0}, LV/x1;->b(La1/F;ZLa1/k;LB4/d;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v3, :cond_3

    return-object v3

    :cond_3
    :goto_0
    check-cast v4, La1/r;

    move-object v8, v2

    iget-wide v1, v4, La1/r;->c:J

    shr-long v1, v1, v17

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    div-float/2addr v1, v14

    const/high16 v2, 0x40800000    # 4.0f

    sub-float/2addr v1, v2

    const/high16 v2, 0x42400000    # 48.0f

    sub-float/2addr v1, v2

    const/4 v2, 0x1

    add-int/lit8 v10, v15, -0x1

    int-to-float v2, v10

    const/high16 v13, 0x42c00000    # 96.0f

    mul-float/2addr v2, v13

    const/high16 v13, 0x41800000    # 16.0f

    add-float/2addr v2, v13

    const/high16 v13, -0x3e800000    # -16.0f

    invoke-static {v1, v13, v2}, LO3/y3;->d(FFF)F

    move-result v1

    new-instance v2, Lkotlin/jvm/internal/r;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput v1, v2, Lkotlin/jvm/internal/r;->I:F

    sget-object v13, LM2/I;->a:LR/i0;

    sget-object v13, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v5, v13}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    const/high16 v13, 0x42c00000    # 96.0f

    div-float v21, v1, v13

    invoke-static/range {v21 .. v21}, LM4/a;->f(F)I

    move-result v13

    move-object/from16 p1, v2

    const/4 v2, 0x0

    invoke-static {v13, v2, v10}, LO3/y3;->e(III)I

    move-result v10

    invoke-virtual {v12, v10}, Lv0/d0;->i(I)V

    invoke-virtual {v12}, Lv0/d0;->h()I

    move-result v2

    invoke-virtual {v7}, LL2/j;->b()V

    invoke-virtual {v9}, LR/c;->d()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->floatValue()F

    move-result v10

    sub-float v10, v1, v10

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v10

    const/high16 v13, 0x42400000    # 48.0f

    cmpl-float v10, v10, v13

    if-lez v10, :cond_4

    invoke-virtual {v12}, Lv0/d0;->h()I

    move-result v10

    int-to-float v10, v10

    const/high16 v13, 0x42c00000    # 96.0f

    mul-float/2addr v10, v13

    new-instance v13, LM2/E;

    move/from16 v21, v1

    const/4 v1, 0x0

    invoke-direct {v13, v9, v10, v1}, LM2/E;-><init>(LR/c;FLB4/d;)V

    const/4 v10, 0x3

    invoke-static {v6, v1, v1, v13, v10}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    goto :goto_1

    :cond_4
    move/from16 v21, v1

    :goto_1
    move-object/from16 v13, p1

    move-object v1, v4

    move/from16 v10, v21

    move v4, v2

    move-object v2, v8

    const/4 v8, 0x0

    :goto_2
    iput-object v2, v0, LM2/G;->Q:Ljava/lang/Object;

    iput-object v1, v0, LM2/G;->K:La1/r;

    iput-object v13, v0, LM2/G;->L:Lkotlin/jvm/internal/r;

    iput v10, v0, LM2/G;->M:F

    iput v8, v0, LM2/G;->N:I

    iput v4, v0, LM2/G;->O:I

    move-object/from16 v21, v1

    const/4 v1, 0x2

    iput v1, v0, LM2/G;->P:I

    invoke-virtual {v2, v11, v0}, La1/F;->c(La1/k;LB4/d;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v3, :cond_5

    return-object v3

    :cond_5
    move/from16 v25, v4

    move-object v4, v2

    move-object/from16 v2, v21

    move-object/from16 v21, v3

    move-object v3, v13

    move v13, v10

    move v10, v8

    move/from16 v8, v25

    :goto_3
    check-cast v1, La1/j;

    iget-object v1, v1, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v22

    if-eqz v22, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v22

    move-object/from16 p1, v1

    move-object/from16 v1, v22

    check-cast v1, La1/r;

    iget-wide v0, v1, La1/r;->a:J

    move-object/from16 v24, v4

    move-object/from16 v23, v5

    iget-wide v4, v2, La1/r;->a:J

    invoke-static {v0, v1, v4, v5}, La1/q;->e(JJ)Z

    move-result v0

    if-eqz v0, :cond_6

    move-object/from16 v1, v22

    goto :goto_5

    :cond_6
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v5, v23

    move-object/from16 v4, v24

    goto :goto_4

    :cond_7
    move-object/from16 v24, v4

    move-object/from16 v23, v5

    const/4 v1, 0x0

    :goto_5
    check-cast v1, La1/r;

    if-nez v1, :cond_8

    goto :goto_8

    :cond_8
    iget-wide v4, v1, La1/r;->c:J

    shr-long v4, v4, v17

    long-to-int v0, v4

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    div-float/2addr v0, v14

    const/high16 v4, 0x40800000    # 4.0f

    sub-float/2addr v0, v4

    const/high16 v5, 0x42400000    # 48.0f

    sub-float/2addr v0, v5

    const/16 v20, 0x1

    add-int/lit8 v4, v15, -0x1

    int-to-float v5, v4

    const/high16 v19, 0x42c00000    # 96.0f

    mul-float v5, v5, v19

    const/high16 v18, 0x41800000    # 16.0f

    add-float v5, v5, v18

    move-object/from16 v22, v2

    const/high16 v2, -0x3e800000    # -16.0f

    invoke-static {v0, v2, v5}, LO3/y3;->d(FFF)F

    move-result v0

    iput v0, v3, Lkotlin/jvm/internal/r;->I:F

    if-nez v10, :cond_9

    sub-float/2addr v0, v13

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v5, 0x41000000    # 8.0f

    cmpl-float v0, v0, v5

    if-lez v0, :cond_9

    const/4 v10, 0x1

    :cond_9
    if-eqz v10, :cond_a

    new-instance v0, LM2/F;

    const/4 v5, 0x0

    invoke-direct {v0, v9, v3, v5}, LM2/F;-><init>(LR/c;Lkotlin/jvm/internal/r;LB4/d;)V

    const/4 v2, 0x3

    invoke-static {v6, v5, v5, v0, v2}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    goto :goto_6

    :cond_a
    const/4 v2, 0x3

    const/4 v5, 0x0

    :goto_6
    iget v0, v3, Lkotlin/jvm/internal/r;->I:F

    const/high16 v16, 0x42c00000    # 96.0f

    div-float v0, v0, v16

    invoke-static {v0}, LM4/a;->f(F)I

    move-result v0

    const/4 v2, 0x0

    invoke-static {v0, v2, v4}, LO3/y3;->e(III)I

    move-result v0

    sget-object v2, LM2/I;->a:LR/i0;

    invoke-virtual {v12, v0}, Lv0/d0;->i(I)V

    invoke-virtual {v12}, Lv0/d0;->h()I

    move-result v0

    if-eq v0, v8, :cond_b

    invoke-virtual {v7}, LL2/j;->d()V

    invoke-virtual {v12}, Lv0/d0;->h()I

    move-result v0

    move v4, v0

    goto :goto_7

    :cond_b
    move v4, v8

    :goto_7
    iget-boolean v0, v1, La1/r;->d:Z

    if-nez v0, :cond_e

    :goto_8
    if-eqz v10, :cond_c

    sget-object v0, LM2/I;->a:LR/i0;

    invoke-virtual {v12}, Lv0/d0;->h()I

    move-result v0

    goto :goto_9

    :cond_c
    const/high16 v0, 0x42c00000    # 96.0f

    div-float/2addr v13, v0

    invoke-static {v13}, LM4/a;->f(F)I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v15, v1

    const/4 v2, 0x0

    invoke-static {v0, v2, v15}, LO3/y3;->e(III)I

    move-result v0

    :goto_9
    sget-object v1, LM2/I;->a:LR/i0;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    move-object/from16 v8, v23

    invoke-interface {v8, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    move-object/from16 v1, p0

    iget-object v2, v1, LM2/G;->Y:Lv0/Y;

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    if-eq v0, v2, :cond_d

    iget-object v2, v1, LM2/G;->Z:Lv0/Y;

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LK4/c;

    new-instance v3, Ljava/lang/Integer;

    invoke-direct {v3, v0}, Ljava/lang/Integer;-><init>(I)V

    invoke-interface {v2, v3}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_d
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :cond_e
    move-object/from16 v0, p0

    move v8, v10

    move v10, v13

    move-object/from16 v1, v22

    move-object/from16 v5, v23

    move-object/from16 v2, v24

    move-object v13, v3

    move-object/from16 v3, v21

    goto/16 :goto_2
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, La1/F;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LM2/G;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LM2/G;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LM2/G;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
