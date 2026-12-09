.class public final LX2/o0;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:F

.field public final synthetic O:LR/c;

.field public final synthetic P:F

.field public final synthetic Q:F

.field public final synthetic R:LL2/j;

.field public final synthetic S:Lv0/Y;

.field public final synthetic T:Ljava/lang/Float;

.field public final synthetic U:LK4/c;

.field public final synthetic V:Lv0/Y;

.field public final synthetic W:Lv0/Y;

.field public final synthetic X:Lv0/Y;


# direct methods
.method public constructor <init>(FLR/c;FFLL2/j;Lv0/Y;Ljava/lang/Float;LK4/c;Lv0/Y;Lv0/Y;Lv0/Y;LB4/d;)V
    .locals 0

    iput p1, p0, LX2/o0;->N:F

    iput-object p2, p0, LX2/o0;->O:LR/c;

    iput p3, p0, LX2/o0;->P:F

    iput p4, p0, LX2/o0;->Q:F

    iput-object p5, p0, LX2/o0;->R:LL2/j;

    iput-object p6, p0, LX2/o0;->S:Lv0/Y;

    iput-object p7, p0, LX2/o0;->T:Ljava/lang/Float;

    iput-object p8, p0, LX2/o0;->U:LK4/c;

    iput-object p9, p0, LX2/o0;->V:Lv0/Y;

    iput-object p10, p0, LX2/o0;->W:Lv0/Y;

    iput-object p11, p0, LX2/o0;->X:Lv0/Y;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p12}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 13

    new-instance p2, LX2/o0;

    iget-object v11, p0, LX2/o0;->X:Lv0/Y;

    iget-object v8, p0, LX2/o0;->U:LK4/c;

    iget-object v9, p0, LX2/o0;->V:Lv0/Y;

    iget v1, p0, LX2/o0;->N:F

    iget-object v2, p0, LX2/o0;->O:LR/c;

    iget v3, p0, LX2/o0;->P:F

    iget v4, p0, LX2/o0;->Q:F

    iget-object v5, p0, LX2/o0;->R:LL2/j;

    iget-object v6, p0, LX2/o0;->S:Lv0/Y;

    iget-object v7, p0, LX2/o0;->T:Ljava/lang/Float;

    iget-object v10, p0, LX2/o0;->W:Lv0/Y;

    move-object v0, p2

    move-object v12, p1

    invoke-direct/range {v0 .. v12}, LX2/o0;-><init>(FLR/c;FFLL2/j;Lv0/Y;Ljava/lang/Float;LK4/c;Lv0/Y;Lv0/Y;Lv0/Y;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 21

    move-object/from16 v12, p0

    sget-object v13, LC4/a;->I:LC4/a;

    iget v0, v12, LX2/o0;->M:I

    iget-object v14, v12, LX2/o0;->X:Lv0/Y;

    iget-object v15, v12, LX2/o0;->S:Lv0/Y;

    const/4 v11, 0x2

    iget-object v10, v12, LX2/o0;->O:LR/c;

    const/4 v9, 0x1

    if-eqz v0, :cond_2

    if-eq v0, v9, :cond_1

    if-ne v0, v11, :cond_0

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto/16 :goto_5

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object v9, v10

    move-object/from16 v19, v15

    goto/16 :goto_0

    :cond_2
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget v0, v12, LX2/o0;->N:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v2, 0x3fc00000    # 1.5f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_4

    sget v1, LX2/s0;->a:F

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v15, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    new-instance v8, Ljava/lang/Float;

    invoke-direct {v8, v0}, Ljava/lang/Float;-><init>(F)V

    new-instance v0, LQ/U;

    const v1, 0x404ccccd    # 3.2f

    const v2, 0x3dcccccd    # 0.1f

    invoke-direct {v0, v1, v2}, LQ/U;-><init>(FF)V

    new-instance v7, LR/w;

    invoke-direct {v7, v0}, LR/w;-><init>(LR/B;)V

    new-instance v0, LX2/n0;

    iget-object v6, v12, LX2/o0;->W:Lv0/Y;

    iget-object v2, v12, LX2/o0;->O:LR/c;

    iget v3, v12, LX2/o0;->P:F

    iget v4, v12, LX2/o0;->Q:F

    iget-object v5, v12, LX2/o0;->T:Ljava/lang/Float;

    iget-object v1, v12, LX2/o0;->R:LL2/j;

    iget-object v9, v12, LX2/o0;->U:LK4/c;

    iget-object v11, v12, LX2/o0;->V:Lv0/Y;

    move-object/from16 v18, v10

    iget-object v10, v12, LX2/o0;->S:Lv0/Y;

    move-object/from16 v19, v1

    move-object v1, v0

    move-object/from16 v20, v6

    move-object/from16 v6, v19

    move-object/from16 v19, v15

    move-object v15, v7

    move-object v7, v9

    move-object v9, v8

    move-object v8, v11

    move-object/from16 v16, v13

    const/4 v11, 0x1

    move-object v13, v9

    move-object v9, v10

    move-object/from16 p1, v18

    move-object/from16 v10, v20

    move-object/from16 v17, v0

    move v0, v11

    move-object v11, v14

    invoke-direct/range {v1 .. v11}, LX2/n0;-><init>(LR/c;FFLjava/lang/Float;LL2/j;LK4/c;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;)V

    iput v0, v12, LX2/o0;->M:I

    invoke-virtual/range {p1 .. p1}, LR/c;->d()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v9, p1

    iget-object v1, v9, LR/c;->a:LR/E0;

    iget-object v2, v1, LR/E0;->a:LK4/c;

    invoke-interface {v2, v13}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LR/r;

    new-instance v4, LR/v;

    invoke-direct {v4, v15, v1, v0, v2}, LR/v;-><init>(LR/w;LR/E0;Ljava/lang/Object;LR/r;)V

    iget-object v0, v9, LR/c;->c:LR/m;

    iget-wide v5, v0, LR/m;->L:J

    new-instance v0, LR/a;

    const/4 v8, 0x0

    move-object v1, v0

    move-object v2, v9

    move-object v3, v13

    move-object/from16 v7, v17

    invoke-direct/range {v1 .. v8}, LR/a;-><init>(LR/c;Ljava/lang/Object;LR/h;JLK4/c;LB4/d;)V

    iget-object v1, v9, LR/c;->f:LR/Q;

    invoke-static {v1, v0, v12}, LR/Q;->a(LR/Q;LK4/c;LB4/d;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v13, v16

    if-ne v0, v13, :cond_3

    return-object v13

    :cond_3
    :goto_0
    sget v0, LX2/s0;->a:F

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    move-object/from16 v1, v19

    invoke-interface {v1, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    goto :goto_1

    :cond_4
    move-object v9, v10

    :goto_1
    invoke-virtual {v9}, LR/c;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    iget v1, v12, LX2/o0;->P:F

    const v2, 0x3c23d70a    # 0.01f

    add-float/2addr v1, v2

    cmpg-float v0, v0, v1

    if-lez v0, :cond_6

    invoke-virtual {v9}, LR/c;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    iget v1, v12, LX2/o0;->Q:F

    sub-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_5

    goto :goto_3

    :cond_5
    :goto_2
    const/4 v0, 0x2

    goto :goto_4

    :cond_6
    :goto_3
    const/16 v5, 0x8c

    const/high16 v6, 0x3f000000    # 0.5f

    iget-object v1, v12, LX2/o0;->R:LL2/j;

    const/4 v2, 0x0

    const-wide/16 v3, 0xf

    invoke-virtual/range {v1 .. v6}, LL2/j;->c(IJIF)V

    goto :goto_2

    :goto_4
    iput v0, v12, LX2/o0;->M:I

    iget-object v9, v12, LX2/o0;->W:Lv0/Y;

    iget-object v0, v12, LX2/o0;->O:LR/c;

    iget v1, v12, LX2/o0;->P:F

    iget v2, v12, LX2/o0;->Q:F

    const/high16 v3, 0x3f800000    # 1.0f

    iget-object v4, v12, LX2/o0;->T:Ljava/lang/Float;

    iget-object v5, v12, LX2/o0;->R:LL2/j;

    iget-object v6, v12, LX2/o0;->U:LK4/c;

    iget-object v7, v12, LX2/o0;->V:Lv0/Y;

    iget-object v8, v12, LX2/o0;->S:Lv0/Y;

    move-object v10, v14

    move-object/from16 v11, p0

    invoke-static/range {v0 .. v11}, LX2/s0;->d(LR/c;FFFLjava/lang/Float;LL2/j;LK4/c;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;LD4/c;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v13, :cond_7

    return-object v13

    :cond_7
    :goto_5
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LX2/o0;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LX2/o0;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LX2/o0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
