.class public final LU2/n;
.super LD4/i;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public K:La1/r;

.field public L:LJ/g;

.field public M:F

.field public N:F

.field public O:I

.field public P:I

.field public synthetic Q:Ljava/lang/Object;

.field public final synthetic R:F

.field public final synthetic S:LU4/w;

.field public final synthetic T:F

.field public final synthetic U:F

.field public final synthetic V:F

.field public final synthetic W:Lv0/Y;

.field public final synthetic X:Lv0/Y;

.field public final synthetic Y:Lv0/Y;

.field public final synthetic Z:Lv0/Y;

.field public final synthetic a0:Lv0/Y;

.field public final synthetic b0:Lv0/Y;

.field public final synthetic c0:Lv0/Y;

.field public final synthetic d0:Lv0/Y;

.field public final synthetic e0:Lv0/Y;

.field public final synthetic f0:Lv0/Y;

.field public final synthetic g0:Lv0/Y;

.field public final synthetic h0:Lv0/Y;

.field public final synthetic i0:Lv0/d0;

.field public final synthetic j0:LR/c;

.field public final synthetic k0:LL2/j;


# direct methods
.method public constructor <init>(FLU4/w;FFFLv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/d0;LR/c;LL2/j;LB4/d;)V
    .locals 2

    move-object v0, p0

    move v1, p1

    iput v1, v0, LU2/n;->R:F

    move-object v1, p2

    iput-object v1, v0, LU2/n;->S:LU4/w;

    move v1, p3

    iput v1, v0, LU2/n;->T:F

    move v1, p4

    iput v1, v0, LU2/n;->U:F

    move v1, p5

    iput v1, v0, LU2/n;->V:F

    move-object v1, p6

    iput-object v1, v0, LU2/n;->W:Lv0/Y;

    move-object v1, p7

    iput-object v1, v0, LU2/n;->X:Lv0/Y;

    move-object v1, p8

    iput-object v1, v0, LU2/n;->Y:Lv0/Y;

    move-object v1, p9

    iput-object v1, v0, LU2/n;->Z:Lv0/Y;

    move-object v1, p10

    iput-object v1, v0, LU2/n;->a0:Lv0/Y;

    move-object v1, p11

    iput-object v1, v0, LU2/n;->b0:Lv0/Y;

    move-object v1, p12

    iput-object v1, v0, LU2/n;->c0:Lv0/Y;

    move-object v1, p13

    iput-object v1, v0, LU2/n;->d0:Lv0/Y;

    move-object/from16 v1, p14

    iput-object v1, v0, LU2/n;->e0:Lv0/Y;

    move-object/from16 v1, p15

    iput-object v1, v0, LU2/n;->f0:Lv0/Y;

    move-object/from16 v1, p16

    iput-object v1, v0, LU2/n;->g0:Lv0/Y;

    move-object/from16 v1, p17

    iput-object v1, v0, LU2/n;->h0:Lv0/Y;

    move-object/from16 v1, p18

    iput-object v1, v0, LU2/n;->i0:Lv0/d0;

    move-object/from16 v1, p19

    iput-object v1, v0, LU2/n;->j0:LR/c;

    move-object/from16 v1, p20

    iput-object v1, v0, LU2/n;->k0:LL2/j;

    move-object/from16 v1, p21

    invoke-direct {p0, v1}, LD4/i;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 24

    move-object/from16 v0, p0

    move-object/from16 v22, p1

    new-instance v15, LU2/n;

    move-object v1, v15

    iget-object v2, v0, LU2/n;->j0:LR/c;

    move-object/from16 v20, v2

    iget-object v2, v0, LU2/n;->k0:LL2/j;

    move-object/from16 v21, v2

    iget v2, v0, LU2/n;->R:F

    iget-object v3, v0, LU2/n;->S:LU4/w;

    iget v4, v0, LU2/n;->T:F

    iget v5, v0, LU2/n;->U:F

    iget v6, v0, LU2/n;->V:F

    iget-object v7, v0, LU2/n;->W:Lv0/Y;

    iget-object v8, v0, LU2/n;->X:Lv0/Y;

    iget-object v9, v0, LU2/n;->Y:Lv0/Y;

    iget-object v10, v0, LU2/n;->Z:Lv0/Y;

    iget-object v11, v0, LU2/n;->a0:Lv0/Y;

    iget-object v12, v0, LU2/n;->b0:Lv0/Y;

    iget-object v13, v0, LU2/n;->c0:Lv0/Y;

    iget-object v14, v0, LU2/n;->d0:Lv0/Y;

    move-object/from16 p1, v15

    iget-object v15, v0, LU2/n;->e0:Lv0/Y;

    move-object/from16 v23, p1

    move-object/from16 p1, v1

    iget-object v1, v0, LU2/n;->f0:Lv0/Y;

    move-object/from16 v16, v1

    iget-object v1, v0, LU2/n;->g0:Lv0/Y;

    move-object/from16 v17, v1

    iget-object v1, v0, LU2/n;->h0:Lv0/Y;

    move-object/from16 v18, v1

    iget-object v1, v0, LU2/n;->i0:Lv0/d0;

    move-object/from16 v19, v1

    move-object/from16 v1, p1

    invoke-direct/range {v1 .. v22}, LU2/n;-><init>(FLU4/w;FFFLv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/d0;LR/c;LL2/j;LB4/d;)V

    move-object/from16 v1, p2

    move-object/from16 v2, v23

    iput-object v1, v2, LU2/n;->Q:Ljava/lang/Object;

    return-object v2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 21

    move-object/from16 v0, p0

    iget-object v1, v0, LU2/n;->Q:Ljava/lang/Object;

    check-cast v1, La1/F;

    sget-object v2, LC4/a;->I:LC4/a;

    iget v3, v0, LU2/n;->P:I

    sget-object v4, Lx4/n;->a:Lx4/n;

    const/4 v5, 0x1

    const/4 v6, 0x2

    if-eqz v3, :cond_2

    if-eq v3, v5, :cond_1

    if-ne v3, v6, :cond_0

    iget v3, v0, LU2/n;->O:I

    iget v9, v0, LU2/n;->N:F

    iget v10, v0, LU2/n;->M:F

    iget-object v11, v0, LU2/n;->L:LJ/g;

    iget-object v12, v0, LU2/n;->K:La1/r;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v13, p1

    goto/16 :goto_2

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v3, p1

    goto :goto_0

    :cond_2
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iput-object v1, v0, LU2/n;->Q:Ljava/lang/Object;

    iput v5, v0, LU2/n;->P:I

    invoke-static {v1, v0, v6}, LV/x1;->c(La1/F;LB4/d;I)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v2, :cond_3

    return-object v2

    :cond_3
    :goto_0
    check-cast v3, La1/r;

    iget-object v9, v0, LU2/n;->W:Lv0/Y;

    invoke-interface {v9}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    if-nez v9, :cond_4

    iget-object v9, v0, LU2/n;->X:Lv0/Y;

    invoke-interface {v9}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    if-nez v9, :cond_4

    iget-object v9, v0, LU2/n;->Y:Lv0/Y;

    invoke-interface {v9}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    if-nez v9, :cond_4

    iget-object v9, v0, LU2/n;->Z:Lv0/Y;

    invoke-interface {v9}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    if-nez v9, :cond_4

    iget-object v9, v0, LU2/n;->a0:Lv0/Y;

    invoke-interface {v9}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    if-nez v9, :cond_4

    iget-object v9, v0, LU2/n;->b0:Lv0/Y;

    invoke-interface {v9}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    if-nez v9, :cond_4

    iget-object v9, v0, LU2/n;->c0:Lv0/Y;

    invoke-interface {v9}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    if-nez v9, :cond_4

    iget-object v9, v0, LU2/n;->d0:Lv0/Y;

    invoke-interface {v9}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    if-nez v9, :cond_4

    iget-object v9, v0, LU2/n;->e0:Lv0/Y;

    invoke-interface {v9}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    if-nez v9, :cond_4

    iget-object v9, v0, LU2/n;->f0:Lv0/Y;

    invoke-interface {v9}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    if-nez v9, :cond_4

    iget-object v9, v0, LU2/n;->g0:Lv0/Y;

    invoke-interface {v9}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    if-nez v9, :cond_4

    iget-object v9, v0, LU2/n;->h0:Lv0/Y;

    invoke-interface {v9}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, LP2/j0;

    if-eqz v9, :cond_5

    :cond_4
    move-object/from16 v16, v4

    goto/16 :goto_12

    :cond_5
    new-instance v9, LJ/g;

    invoke-direct {v9}, LJ/g;-><init>()V

    iget-wide v10, v3, La1/r;->b:J

    iget-wide v12, v3, La1/r;->c:J

    invoke-virtual {v9, v10, v11, v12, v13}, LJ/g;->e(JJ)V

    move-object v12, v3

    move-object v11, v9

    const/4 v3, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_1
    iput-object v1, v0, LU2/n;->Q:Ljava/lang/Object;

    iput-object v12, v0, LU2/n;->K:La1/r;

    iput-object v11, v0, LU2/n;->L:LJ/g;

    iput v10, v0, LU2/n;->M:F

    iput v9, v0, LU2/n;->N:F

    iput v3, v0, LU2/n;->O:I

    iput v6, v0, LU2/n;->P:I

    sget-object v13, La1/k;->J:La1/k;

    invoke-virtual {v1, v13, v0}, La1/F;->c(La1/k;LB4/d;)Ljava/lang/Object;

    move-result-object v13

    if-ne v13, v2, :cond_6

    return-object v2

    :cond_6
    :goto_2
    check-cast v13, La1/j;

    iget-object v13, v13, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_3
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    const/4 v15, 0x0

    if-eqz v14, :cond_8

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    move-object v6, v14

    check-cast v6, La1/r;

    iget-wide v5, v6, La1/r;->a:J

    iget-wide v7, v12, La1/r;->a:J

    invoke-static {v5, v6, v7, v8}, La1/q;->e(JJ)Z

    move-result v5

    if-eqz v5, :cond_7

    goto :goto_4

    :cond_7
    const/4 v5, 0x1

    const/4 v6, 0x2

    goto :goto_3

    :cond_8
    move-object v14, v15

    :goto_4
    check-cast v14, La1/r;

    iget-object v5, v0, LU2/n;->S:LU4/w;

    iget-object v8, v0, LU2/n;->j0:LR/c;

    iget-object v13, v0, LU2/n;->i0:Lv0/d0;

    if-nez v14, :cond_a

    :cond_9
    move-object/from16 v16, v4

    move-object v6, v5

    goto :goto_5

    :cond_a
    iget-boolean v7, v14, La1/r;->d:Z

    if-eqz v7, :cond_9

    invoke-virtual {v14}, La1/r;->b()Z

    move-result v7

    if-eqz v7, :cond_b

    if-eqz v3, :cond_9

    :cond_b
    iget-wide v6, v14, La1/r;->g:J

    move-object/from16 v16, v4

    move-object/from16 v17, v5

    iget-wide v4, v14, La1/r;->c:J

    invoke-static {v4, v5, v6, v7}, LN0/b;->g(JJ)J

    move-result-wide v6

    const/16 v18, 0x20

    move-object/from16 v20, v1

    move-object/from16 v19, v2

    shr-long v1, v6, v18

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    add-float/2addr v10, v1

    const-wide v1, 0xffffffffL

    and-long/2addr v1, v6

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    add-float/2addr v9, v1

    iget-wide v1, v14, La1/r;->b:J

    invoke-virtual {v11, v1, v2, v4, v5}, LJ/g;->e(JJ)V

    if-nez v3, :cond_e

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v2, v0, LU2/n;->R:F

    const/high16 v4, 0x3fc00000    # 1.5f

    mul-float/2addr v4, v2

    cmpl-float v1, v1, v4

    if-lez v1, :cond_d

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v1

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v4

    cmpl-float v1, v1, v4

    if-gtz v1, :cond_c

    goto :goto_6

    :cond_c
    move-object/from16 v6, v17

    :goto_5
    const/4 v1, 0x1

    goto/16 :goto_b

    :cond_d
    :goto_6
    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpl-float v1, v1, v2

    if-lez v1, :cond_e

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v1

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const v4, 0x3f99999a    # 1.2f

    mul-float/2addr v2, v4

    cmpl-float v1, v1, v2

    if-lez v1, :cond_e

    const/4 v3, 0x1

    :cond_e
    if-eqz v3, :cond_11

    invoke-virtual {v14}, La1/r;->a()V

    invoke-virtual {v13}, Lv0/d0;->h()I

    move-result v1

    const/4 v2, 0x0

    cmpg-float v4, v10, v2

    if-gez v4, :cond_f

    const/4 v7, 0x1

    goto :goto_7

    :cond_f
    const/4 v7, -0x1

    :goto_7
    add-int/2addr v1, v7

    if-ltz v1, :cond_10

    const/4 v2, 0x3

    if-ge v1, v2, :cond_10

    const v1, 0x3f4ccccd    # 0.8f

    :goto_8
    move-object/from16 v2, v20

    goto :goto_9

    :cond_10
    const/high16 v1, 0x3e800000    # 0.25f

    goto :goto_8

    :goto_9
    iget-object v4, v2, La1/F;->N:La1/H;

    iget-wide v4, v4, La1/H;->g0:J

    shr-long v4, v4, v18

    long-to-int v4, v4

    int-to-float v4, v4

    div-float v4, v10, v4

    mul-float/2addr v4, v1

    const v1, -0x41333333    # -0.4f

    const v5, 0x3ecccccd    # 0.4f

    invoke-static {v4, v1, v5}, LO3/y3;->d(FFF)F

    move-result v1

    sget-object v4, LU4/x;->L:LU4/x;

    new-instance v5, LU2/l;

    invoke-direct {v5, v8, v1, v15}, LU2/l;-><init>(LR/c;FLB4/d;)V

    move-object/from16 v6, v17

    const/4 v1, 0x1

    invoke-static {v6, v15, v4, v5, v1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    goto :goto_a

    :cond_11
    move-object/from16 v2, v20

    const/4 v1, 0x1

    :goto_a
    move v5, v1

    move-object v1, v2

    move-object/from16 v4, v16

    move-object/from16 v2, v19

    const/4 v6, 0x2

    goto/16 :goto_1

    :goto_b
    if-nez v3, :cond_12

    return-object v16

    :cond_12
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const v2, 0x7f7fffff    # Float.MAX_VALUE

    invoke-static {v2, v2}, LO3/E;->a(FF)J

    move-result-wide v2

    invoke-virtual {v11, v2, v3}, LJ/g;->f(J)J

    move-result-wide v2

    invoke-static {v2, v3}, LD1/q;->b(J)F

    move-result v2

    const/4 v3, 0x0

    cmpg-float v4, v10, v3

    if-gez v4, :cond_13

    move v7, v1

    goto :goto_c

    :cond_13
    const/4 v7, -0x1

    :goto_c
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v5

    iget v9, v0, LU2/n;->T:F

    cmpl-float v5, v5, v9

    if-lez v5, :cond_16

    cmpg-float v2, v2, v3

    if-gez v2, :cond_14

    move v2, v1

    goto :goto_d

    :cond_14
    const/4 v2, 0x0

    :goto_d
    if-gez v4, :cond_15

    move v3, v1

    goto :goto_e

    :cond_15
    const/4 v3, 0x0

    :goto_e
    if-ne v2, v3, :cond_16

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget v3, v0, LU2/n;->U:F

    cmpl-float v2, v2, v3

    if-lez v2, :cond_16

    move v5, v1

    goto :goto_f

    :cond_16
    const/4 v5, 0x0

    :goto_f
    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v2, v0, LU2/n;->V:F

    cmpl-float v1, v1, v2

    if-gtz v1, :cond_18

    if-eqz v5, :cond_17

    goto :goto_10

    :cond_17
    const/4 v2, 0x3

    goto :goto_11

    :cond_18
    :goto_10
    invoke-virtual {v13}, Lv0/d0;->h()I

    move-result v1

    add-int/2addr v1, v7

    if-ltz v1, :cond_17

    const/4 v2, 0x3

    if-ge v1, v2, :cond_1a

    invoke-virtual {v13}, Lv0/d0;->h()I

    move-result v1

    add-int/2addr v1, v7

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-static {v1, v3, v2}, LO3/y3;->e(III)I

    move-result v1

    invoke-virtual {v13}, Lv0/d0;->h()I

    move-result v2

    if-ne v1, v2, :cond_19

    goto :goto_12

    :cond_19
    invoke-virtual {v13, v1}, Lv0/d0;->i(I)V

    iget-object v1, v0, LU2/n;->k0:LL2/j;

    invoke-virtual {v1}, LL2/j;->d()V

    new-instance v1, LU2/p;

    invoke-direct {v1, v7, v15, v8}, LU2/p;-><init>(ILB4/d;LR/c;)V

    const/4 v2, 0x3

    invoke-static {v6, v15, v15, v1, v2}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    goto :goto_12

    :cond_1a
    :goto_11
    new-instance v1, LU2/m;

    invoke-direct {v1, v8, v15}, LU2/m;-><init>(LR/c;LB4/d;)V

    invoke-static {v6, v15, v15, v1, v2}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    :goto_12
    return-object v16
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, La1/F;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LU2/n;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LU2/n;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LU2/n;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
