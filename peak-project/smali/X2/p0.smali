.class public final LX2/p0;
.super LD4/i;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public K:LJ/g;

.field public L:Z

.field public M:I

.field public synthetic N:Ljava/lang/Object;

.field public final synthetic O:LR/c;

.field public final synthetic P:LU4/w;

.field public final synthetic Q:F

.field public final synthetic R:Lv0/Y;

.field public final synthetic S:F

.field public final synthetic T:F

.field public final synthetic U:Ljava/lang/Float;

.field public final synthetic V:LL2/j;

.field public final synthetic W:LK4/c;

.field public final synthetic X:Lv0/Y;

.field public final synthetic Y:Lv0/Y;

.field public final synthetic Z:Lv0/Y;

.field public final synthetic a0:Lv0/Y;

.field public final synthetic b0:Lv0/Y;


# direct methods
.method public constructor <init>(LR/c;LU4/w;FLv0/Y;FFLjava/lang/Float;LL2/j;LK4/c;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LX2/p0;->O:LR/c;

    iput-object p2, p0, LX2/p0;->P:LU4/w;

    iput p3, p0, LX2/p0;->Q:F

    iput-object p4, p0, LX2/p0;->R:Lv0/Y;

    iput p5, p0, LX2/p0;->S:F

    iput p6, p0, LX2/p0;->T:F

    iput-object p7, p0, LX2/p0;->U:Ljava/lang/Float;

    iput-object p8, p0, LX2/p0;->V:LL2/j;

    iput-object p9, p0, LX2/p0;->W:LK4/c;

    iput-object p10, p0, LX2/p0;->X:Lv0/Y;

    iput-object p11, p0, LX2/p0;->Y:Lv0/Y;

    iput-object p12, p0, LX2/p0;->Z:Lv0/Y;

    iput-object p13, p0, LX2/p0;->a0:Lv0/Y;

    iput-object p14, p0, LX2/p0;->b0:Lv0/Y;

    invoke-direct {p0, p15}, LD4/i;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 18

    move-object/from16 v0, p0

    new-instance v15, LX2/p0;

    iget-object v14, v0, LX2/p0;->a0:Lv0/Y;

    iget-object v13, v0, LX2/p0;->b0:Lv0/Y;

    iget-object v5, v0, LX2/p0;->R:Lv0/Y;

    iget-object v12, v0, LX2/p0;->Y:Lv0/Y;

    iget-object v11, v0, LX2/p0;->Z:Lv0/Y;

    iget-object v2, v0, LX2/p0;->O:LR/c;

    iget-object v3, v0, LX2/p0;->P:LU4/w;

    iget v4, v0, LX2/p0;->Q:F

    iget v6, v0, LX2/p0;->S:F

    iget v7, v0, LX2/p0;->T:F

    iget-object v8, v0, LX2/p0;->U:Ljava/lang/Float;

    iget-object v9, v0, LX2/p0;->V:LL2/j;

    iget-object v10, v0, LX2/p0;->W:LK4/c;

    iget-object v1, v0, LX2/p0;->X:Lv0/Y;

    move-object/from16 v16, v1

    move-object v1, v15

    move-object/from16 v17, v11

    move-object/from16 v11, v16

    move-object/from16 v16, v13

    move-object/from16 v13, v17

    move-object v0, v15

    move-object/from16 v15, v16

    move-object/from16 v16, p1

    invoke-direct/range {v1 .. v16}, LX2/p0;-><init>(LR/c;LU4/w;FLv0/Y;FFLjava/lang/Float;LL2/j;LK4/c;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;LB4/d;)V

    move-object/from16 v1, p2

    iput-object v1, v0, LX2/p0;->N:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 29

    move-object/from16 v0, p0

    iget-object v1, v0, LX2/p0;->N:Ljava/lang/Object;

    check-cast v1, La1/F;

    sget-object v2, LC4/a;->I:LC4/a;

    iget v3, v0, LX2/p0;->M:I

    iget-object v4, v0, LX2/p0;->b0:Lv0/Y;

    sget-object v5, Lx4/n;->a:Lx4/n;

    const/4 v6, 0x1

    const/4 v7, 0x2

    iget-object v15, v0, LX2/p0;->a0:Lv0/Y;

    iget-object v14, v0, LX2/p0;->P:LU4/w;

    const/4 v13, 0x3

    const/4 v12, 0x0

    iget-object v8, v0, LX2/p0;->O:LR/c;

    if-eqz v3, :cond_3

    if-eq v3, v6, :cond_2

    if-eq v3, v7, :cond_1

    if-ne v3, v13, :cond_0

    iget-object v1, v0, LX2/p0;->K:LJ/g;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v24, v4

    move-object/from16 v22, v5

    move-object v3, v12

    move-object/from16 p1, v14

    move-object/from16 v23, v15

    goto/16 :goto_3

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    iget-boolean v3, v0, LX2/p0;->L:Z

    iget-object v7, v0, LX2/p0;->K:LJ/g;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move v6, v3

    move-object/from16 v3, p1

    goto :goto_1

    :cond_2
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v3, p1

    goto :goto_0

    :cond_3
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iput-object v1, v0, LX2/p0;->N:Ljava/lang/Object;

    iput v6, v0, LX2/p0;->M:I

    invoke-static {v1, v0, v7}, LV/x1;->c(La1/F;LB4/d;I)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v2, :cond_4

    return-object v2

    :cond_4
    :goto_0
    check-cast v3, La1/r;

    iget-object v9, v0, LX2/p0;->R:Lv0/Y;

    sget v10, LX2/s0;->a:F

    invoke-interface {v9}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    if-eqz v9, :cond_5

    return-object v5

    :cond_5
    invoke-virtual {v8}, LR/c;->f()Z

    move-result v9

    new-instance v10, LX2/j0;

    invoke-direct {v10, v8, v12}, LX2/j0;-><init>(LR/c;LB4/d;)V

    invoke-static {v14, v12, v12, v10, v13}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    new-instance v10, LJ/g;

    invoke-direct {v10}, LJ/g;-><init>()V

    iget-wide v12, v3, La1/r;->b:J

    iget-wide v6, v3, La1/r;->c:J

    invoke-virtual {v10, v12, v13, v6, v7}, LJ/g;->e(JJ)V

    new-instance v6, LB4/b;

    const/16 v7, 0xa

    invoke-direct {v6, v7}, LB4/b;-><init>(I)V

    iput-object v1, v0, LX2/p0;->N:Ljava/lang/Object;

    iput-object v10, v0, LX2/p0;->K:LJ/g;

    iput-boolean v9, v0, LX2/p0;->L:Z

    const/4 v7, 0x2

    iput v7, v0, LX2/p0;->M:I

    iget-wide v12, v3, La1/r;->a:J

    invoke-static {v1, v12, v13, v6, v0}, LV/K;->e(La1/F;JLB4/b;LD4/a;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v2, :cond_6

    return-object v2

    :cond_6
    move v6, v9

    move-object v7, v10

    :goto_1
    check-cast v3, La1/r;

    if-nez v3, :cond_8

    if-eqz v6, :cond_7

    new-instance v1, LX2/k0;

    iget-object v2, v0, LX2/p0;->Y:Lv0/Y;

    iget-object v3, v0, LX2/p0;->Z:Lv0/Y;

    iget-object v9, v0, LX2/p0;->O:LR/c;

    iget v10, v0, LX2/p0;->S:F

    iget v11, v0, LX2/p0;->T:F

    iget-object v12, v0, LX2/p0;->U:Ljava/lang/Float;

    iget-object v13, v0, LX2/p0;->V:LL2/j;

    iget-object v4, v0, LX2/p0;->W:LK4/c;

    iget-object v6, v0, LX2/p0;->X:Lv0/Y;

    const/16 v19, 0x0

    move-object v8, v1

    const/4 v7, 0x0

    const/4 v0, 0x3

    move-object/from16 v22, v5

    move-object v5, v14

    move-object v14, v4

    move-object/from16 v23, v15

    move-object v15, v6

    move-object/from16 v16, v2

    move-object/from16 v17, v3

    move-object/from16 v18, v23

    invoke-direct/range {v8 .. v19}, LX2/k0;-><init>(LR/c;FFLjava/lang/Float;LL2/j;LK4/c;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;LB4/d;)V

    invoke-static {v5, v7, v7, v1, v0}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    goto :goto_2

    :cond_7
    move-object/from16 v22, v5

    :goto_2
    return-object v22

    :cond_8
    move-object/from16 v22, v5

    move-object v5, v14

    move-object/from16 v23, v15

    const/4 v0, 0x3

    const/4 v15, 0x0

    sget v9, LX2/s0;->a:F

    sget-object v9, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v4, v9}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    sget-object v9, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    move v14, v0

    move-object/from16 v0, p0

    iget-object v10, v0, LX2/p0;->Y:Lv0/Y;

    invoke-interface {v10, v9}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    sget-object v9, LU4/x;->L:LU4/x;

    new-instance v10, LX2/l0;

    invoke-direct {v10, v8, v15}, LX2/l0;-><init>(LR/c;LB4/d;)V

    const/4 v8, 0x1

    invoke-static {v5, v15, v9, v10, v8}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    new-instance v13, LX2/i0;

    iget-object v12, v0, LX2/p0;->Z:Lv0/Y;

    iget-object v10, v0, LX2/p0;->P:LU4/w;

    iget-object v11, v0, LX2/p0;->O:LR/c;

    iget v9, v0, LX2/p0;->Q:F

    iget v8, v0, LX2/p0;->S:F

    iget v14, v0, LX2/p0;->T:F

    iget-object v15, v0, LX2/p0;->U:Ljava/lang/Float;

    move-object/from16 p1, v5

    iget-object v5, v0, LX2/p0;->V:LL2/j;

    move-object/from16 v24, v4

    iget-object v4, v0, LX2/p0;->W:LK4/c;

    move-object/from16 v25, v2

    iget-object v2, v0, LX2/p0;->X:Lv0/Y;

    move-object/from16 v26, v1

    iget-object v1, v0, LX2/p0;->Y:Lv0/Y;

    move/from16 v18, v8

    move-object v8, v13

    move/from16 v19, v9

    move-object v9, v7

    move-object/from16 v20, v12

    move/from16 v12, v19

    move-object/from16 v27, v13

    move/from16 v13, v18

    move-object/from16 v28, v3

    const/4 v3, 0x3

    const/4 v3, 0x0

    move-object/from16 v16, v5

    move-object/from16 v17, v4

    move-object/from16 v18, v2

    move-object/from16 v19, v1

    move-object/from16 v21, v23

    invoke-direct/range {v8 .. v21}, LX2/i0;-><init>(LJ/g;LU4/w;LR/c;FFFLjava/lang/Float;LL2/j;LK4/c;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;)V

    iput-object v3, v0, LX2/p0;->N:Ljava/lang/Object;

    iput-object v7, v0, LX2/p0;->K:LJ/g;

    iput-boolean v6, v0, LX2/p0;->L:Z

    const/4 v1, 0x3

    iput v1, v0, LX2/p0;->M:I

    move-object/from16 v1, v28

    iget-wide v1, v1, La1/r;->a:J

    move-object/from16 v4, v26

    move-object/from16 v5, v27

    invoke-static {v4, v1, v2, v5, v0}, LV/K;->k(La1/F;JLK4/c;LD4/a;)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v2, v25

    if-ne v1, v2, :cond_9

    return-object v2

    :cond_9
    move-object v1, v7

    :goto_3
    sget v2, LX2/s0;->a:F

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    move-object/from16 v4, v24

    invoke-interface {v4, v2}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const v2, 0x7f7fffff    # Float.MAX_VALUE

    invoke-static {v2, v2}, LO3/E;->a(FF)J

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, LJ/g;->f(J)J

    move-result-wide v1

    invoke-static {v1, v2}, LD1/q;->c(J)F

    move-result v1

    neg-float v1, v1

    iget v2, v0, LX2/p0;->Q:F

    div-float/2addr v1, v2

    const/high16 v2, -0x3ea00000    # -14.0f

    const/high16 v4, 0x41600000    # 14.0f

    invoke-static {v1, v2, v4}, LO3/y3;->d(FFF)F

    move-result v9

    new-instance v1, LX2/o0;

    iget-object v2, v0, LX2/p0;->X:Lv0/Y;

    iget-object v4, v0, LX2/p0;->Z:Lv0/Y;

    iget-object v10, v0, LX2/p0;->O:LR/c;

    iget v11, v0, LX2/p0;->S:F

    iget v12, v0, LX2/p0;->T:F

    iget-object v13, v0, LX2/p0;->V:LL2/j;

    iget-object v14, v0, LX2/p0;->Y:Lv0/Y;

    iget-object v15, v0, LX2/p0;->U:Ljava/lang/Float;

    iget-object v5, v0, LX2/p0;->W:LK4/c;

    const/16 v20, 0x0

    move-object v8, v1

    move-object/from16 v16, v5

    move-object/from16 v17, v2

    move-object/from16 v18, v4

    move-object/from16 v19, v23

    invoke-direct/range {v8 .. v20}, LX2/o0;-><init>(FLR/c;FFLL2/j;Lv0/Y;Ljava/lang/Float;LK4/c;Lv0/Y;Lv0/Y;Lv0/Y;LB4/d;)V

    move-object/from16 v2, p1

    const/4 v4, 0x3

    invoke-static {v2, v3, v3, v1, v4}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    return-object v22
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, La1/F;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LX2/p0;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LX2/p0;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LX2/p0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
