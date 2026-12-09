.class public final LV/n0;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:Lkotlin/jvm/internal/q;

.field public N:Lkotlin/jvm/internal/q;

.field public O:I

.field public P:I

.field public synthetic Q:Ljava/lang/Object;

.field public final synthetic R:Lkotlin/jvm/internal/r;

.field public final synthetic S:Lkotlin/jvm/internal/u;

.field public final synthetic T:Lkotlin/jvm/internal/u;

.field public final synthetic U:F

.field public final synthetic V:LV/u0;

.field public final synthetic W:F

.field public final synthetic X:LV/X0;


# direct methods
.method public constructor <init>(Lkotlin/jvm/internal/r;Lkotlin/jvm/internal/u;Lkotlin/jvm/internal/u;FLV/u0;FLV/X0;LB4/d;)V
    .locals 0

    iput-object p1, p0, LV/n0;->R:Lkotlin/jvm/internal/r;

    iput-object p2, p0, LV/n0;->S:Lkotlin/jvm/internal/u;

    iput-object p3, p0, LV/n0;->T:Lkotlin/jvm/internal/u;

    iput p4, p0, LV/n0;->U:F

    iput-object p5, p0, LV/n0;->V:LV/u0;

    iput p6, p0, LV/n0;->W:F

    iput-object p7, p0, LV/n0;->X:LV/X0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p8}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 10

    new-instance v9, LV/n0;

    iget v6, p0, LV/n0;->W:F

    iget-object v7, p0, LV/n0;->X:LV/X0;

    iget-object v1, p0, LV/n0;->R:Lkotlin/jvm/internal/r;

    iget-object v2, p0, LV/n0;->S:Lkotlin/jvm/internal/u;

    iget-object v3, p0, LV/n0;->T:Lkotlin/jvm/internal/u;

    iget v4, p0, LV/n0;->U:F

    iget-object v5, p0, LV/n0;->V:LV/u0;

    move-object v0, v9

    move-object v8, p1

    invoke-direct/range {v0 .. v8}, LV/n0;-><init>(Lkotlin/jvm/internal/r;Lkotlin/jvm/internal/u;Lkotlin/jvm/internal/u;FLV/u0;FLV/X0;LB4/d;)V

    iput-object p2, v9, LV/n0;->Q:Ljava/lang/Object;

    return-object v9
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 23

    move-object/from16 v8, p0

    sget-object v9, LC4/a;->I:LC4/a;

    iget v0, v8, LV/n0;->P:I

    iget-object v10, v8, LV/n0;->S:Lkotlin/jvm/internal/u;

    iget-object v11, v8, LV/n0;->T:Lkotlin/jvm/internal/u;

    iget-object v12, v8, LV/n0;->R:Lkotlin/jvm/internal/r;

    const/4 v13, 0x3

    const/4 v14, 0x2

    const/4 v15, 0x1

    if-eqz v0, :cond_3

    if-eq v0, v15, :cond_2

    if-eq v0, v14, :cond_1

    if-ne v0, v13, :cond_0

    iget-object v0, v8, LV/n0;->N:Lkotlin/jvm/internal/q;

    iget-object v1, v8, LV/n0;->M:Lkotlin/jvm/internal/q;

    iget-object v2, v8, LV/n0;->Q:Ljava/lang/Object;

    check-cast v2, LV/U0;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object v7, v2

    move-object/from16 v20, v10

    move v15, v14

    move-object v10, v0

    move v14, v13

    move-object/from16 v0, p1

    goto/16 :goto_4

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget v0, v8, LV/n0;->O:I

    iget-object v1, v8, LV/n0;->M:Lkotlin/jvm/internal/q;

    iget-object v2, v8, LV/n0;->Q:Ljava/lang/Object;

    check-cast v2, LV/U0;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object v13, v2

    move-object/from16 v20, v10

    move v15, v14

    move-object v10, v1

    goto/16 :goto_3

    :cond_2
    iget-object v0, v8, LV/n0;->N:Lkotlin/jvm/internal/q;

    iget-object v1, v8, LV/n0;->M:Lkotlin/jvm/internal/q;

    iget-object v2, v8, LV/n0;->Q:Ljava/lang/Object;

    check-cast v2, LV/U0;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v18, v1

    move-object v7, v2

    move-object/from16 v20, v10

    move-object v1, v0

    move-object/from16 v0, p1

    move/from16 v22, v14

    move v14, v13

    move v13, v15

    move/from16 v15, v22

    goto/16 :goto_7

    :cond_3
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object v0, v8, LV/n0;->Q:Ljava/lang/Object;

    check-cast v0, LV/U0;

    new-instance v1, Lkotlin/jvm/internal/q;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-boolean v15, v1, Lkotlin/jvm/internal/q;->I:Z

    move-object v7, v0

    move-object v0, v1

    :goto_0
    iget-boolean v1, v0, Lkotlin/jvm/internal/q;->I:Z

    sget-object v16, Lx4/n;->a:Lx4/n;

    if-eqz v1, :cond_c

    const/4 v6, 0x0

    iput-boolean v6, v0, Lkotlin/jvm/internal/q;->I:Z

    iget v1, v12, Lkotlin/jvm/internal/r;->I:F

    iget-object v2, v10, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    check-cast v2, LR/m;

    iget-object v2, v2, LR/m;->J:Lv0/g0;

    invoke-virtual {v2}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    sub-float/2addr v1, v2

    iget-object v2, v11, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    check-cast v2, LV/i0;

    iget-boolean v2, v2, LV/i0;->c:Z

    iget-object v3, v8, LV/n0;->V:LV/u0;

    if-nez v2, :cond_4

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget v4, v8, LV/n0;->U:F

    cmpg-float v2, v2, v4

    if-gez v2, :cond_5

    :cond_4
    move-object v6, v0

    move-object/from16 v20, v10

    move v15, v14

    move-object v10, v7

    move v14, v13

    goto/16 :goto_6

    :cond_5
    invoke-static {v1}, Ljava/lang/Math;->signum(F)F

    move-result v1

    mul-float/2addr v1, v4

    invoke-virtual {v3, v7, v1}, LV/u0;->c(LV/U0;F)F

    iget-object v2, v10, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    check-cast v2, LR/m;

    iget-object v3, v2, LR/m;->J:Lv0/g0;

    invoke-virtual {v3}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    add-float/2addr v3, v1

    invoke-static {v2, v3}, LR/d;->h(LR/m;F)LR/m;

    move-result-object v1

    iput-object v1, v10, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    iget v2, v12, Lkotlin/jvm/internal/r;->I:F

    iget-object v1, v1, LR/m;->J:Lv0/g0;

    invoke-virtual {v1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    sub-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v2, v8, LV/n0;->W:F

    div-float/2addr v1, v2

    invoke-static {v1}, LM4/a;->f(F)I

    move-result v1

    const/16 v2, 0x64

    if-le v1, v2, :cond_6

    move v5, v2

    goto :goto_1

    :cond_6
    move v5, v1

    :goto_1
    iget-object v1, v10, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    move-object v4, v1

    check-cast v4, LR/m;

    iget v3, v12, Lkotlin/jvm/internal/r;->I:F

    new-instance v17, LV/m0;

    iget-object v2, v8, LV/n0;->X:LV/X0;

    iget-object v1, v8, LV/n0;->V:LV/u0;

    const/16 v18, 0x0

    move-object/from16 v19, v1

    move-object/from16 v1, v17

    move-object/from16 v20, v2

    move-object/from16 v2, v19

    move v15, v3

    move-object v3, v11

    move-object v13, v4

    move-object v4, v12

    move v14, v5

    move-object/from16 v5, v20

    move-object/from16 v20, v10

    move v10, v6

    move-object v6, v0

    move-object v10, v7

    move/from16 v7, v18

    invoke-direct/range {v1 .. v7}, LV/m0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    iput-object v10, v8, LV/n0;->Q:Ljava/lang/Object;

    iput-object v0, v8, LV/n0;->M:Lkotlin/jvm/internal/q;

    const/4 v1, 0x0

    iput-object v1, v8, LV/n0;->N:Lkotlin/jvm/internal/q;

    iput v14, v8, LV/n0;->O:I

    const/4 v1, 0x2

    iput v1, v8, LV/n0;->P:I

    invoke-virtual/range {v19 .. v19}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Lkotlin/jvm/internal/r;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iget-object v1, v13, LR/m;->J:Lv0/g0;

    invoke-virtual {v1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    iput v1, v2, Lkotlin/jvm/internal/r;->I:F

    new-instance v7, Ljava/lang/Float;

    invoke-direct {v7, v15}, Ljava/lang/Float;-><init>(F)V

    sget-object v1, LR/y;->b:LD/c;

    const/4 v3, 0x0

    const/4 v15, 0x2

    invoke-static {v14, v3, v1, v15}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v18

    new-instance v21, LI2/k;

    const/4 v6, 0x4

    move-object/from16 v1, v21

    move-object/from16 v3, v19

    move-object v4, v10

    move-object/from16 v5, v17

    invoke-direct/range {v1 .. v6}, LI2/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const/4 v3, 0x1

    move-object v6, v0

    move-object v0, v13

    move-object v1, v7

    move-object/from16 v2, v18

    move-object/from16 v4, v21

    move-object/from16 v5, p0

    invoke-static/range {v0 .. v5}, LR/d;->f(LR/m;Ljava/lang/Float;LR/l;ZLK4/c;LD4/j;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v9, :cond_7

    goto :goto_2

    :cond_7
    move-object/from16 v0, v16

    :goto_2
    if-ne v0, v9, :cond_8

    return-object v9

    :cond_8
    move-object v13, v10

    move v0, v14

    move-object v10, v6

    :goto_3
    iget-boolean v1, v10, Lkotlin/jvm/internal/q;->I:Z

    if-nez v1, :cond_a

    const-wide/16 v1, 0x32

    int-to-long v3, v0

    sub-long v5, v1, v3

    iput-object v13, v8, LV/n0;->Q:Ljava/lang/Object;

    iput-object v10, v8, LV/n0;->M:Lkotlin/jvm/internal/q;

    iput-object v10, v8, LV/n0;->N:Lkotlin/jvm/internal/q;

    const/4 v14, 0x3

    iput v14, v8, LV/n0;->P:I

    iget-object v3, v8, LV/n0;->X:LV/X0;

    iget-object v0, v8, LV/n0;->V:LV/u0;

    move-object v1, v11

    move-object v2, v12

    move-object/from16 v4, v20

    move-object/from16 v7, p0

    invoke-static/range {v0 .. v7}, LV/u0;->b(LV/u0;Lkotlin/jvm/internal/u;Lkotlin/jvm/internal/r;LV/X0;Lkotlin/jvm/internal/u;JLD4/c;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v9, :cond_9

    return-object v9

    :cond_9
    move-object v1, v10

    move-object v7, v13

    :goto_4
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iput-boolean v0, v10, Lkotlin/jvm/internal/q;->I:Z

    move-object v0, v1

    move v13, v14

    move v14, v15

    move-object/from16 v10, v20

    :goto_5
    const/4 v15, 0x1

    goto/16 :goto_0

    :cond_a
    move-object v0, v10

    move-object v7, v13

    move v14, v15

    move-object/from16 v10, v20

    const/4 v13, 0x3

    goto :goto_5

    :goto_6
    invoke-virtual {v3, v10, v1}, LV/u0;->c(LV/U0;F)F

    iput-object v10, v8, LV/n0;->Q:Ljava/lang/Object;

    iput-object v6, v8, LV/n0;->M:Lkotlin/jvm/internal/q;

    iput-object v6, v8, LV/n0;->N:Lkotlin/jvm/internal/q;

    const/4 v13, 0x1

    iput v13, v8, LV/n0;->P:I

    const-wide/16 v16, 0x32

    iget-object v0, v8, LV/n0;->V:LV/u0;

    iget-object v3, v8, LV/n0;->X:LV/X0;

    move-object v1, v11

    move-object v2, v12

    move-object/from16 v4, v20

    move-object/from16 v18, v6

    move-wide/from16 v5, v16

    move-object/from16 v7, p0

    invoke-static/range {v0 .. v7}, LV/u0;->b(LV/u0;Lkotlin/jvm/internal/u;Lkotlin/jvm/internal/r;LV/X0;Lkotlin/jvm/internal/u;JLD4/c;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v9, :cond_b

    return-object v9

    :cond_b
    move-object v7, v10

    move-object/from16 v1, v18

    :goto_7
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iput-boolean v0, v1, Lkotlin/jvm/internal/q;->I:Z

    move-object/from16 v0, v18

    move-object/from16 v10, v20

    move/from16 v22, v15

    move v15, v13

    move v13, v14

    move/from16 v14, v22

    goto/16 :goto_0

    :cond_c
    return-object v16
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LV/U0;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LV/n0;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV/n0;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV/n0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
