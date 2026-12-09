.class public final LT/u;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements Lg1/p;
.implements Lg1/n0;
.implements Lg1/B0;


# instance fields
.field public W:J

.field public X:LO0/q;

.field public Y:F

.field public Z:LO0/P;

.field public a0:J

.field public b0:LD1/m;

.field public c0:LO0/q;

.field public d0:LO0/P;

.field public e0:LO0/q;


# virtual methods
.method public final B()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final O(Lo1/j;)V
    .locals 0

    return-void
.end method

.method public final V0()V
    .locals 2

    const-wide v0, 0x7fc000007fc00000L    # 2.247117487993712E307

    iput-wide v0, p0, LT/u;->a0:J

    const/4 v0, 0x0

    iput-object v0, p0, LT/u;->b0:LD1/m;

    iput-object v0, p0, LT/u;->c0:LO0/q;

    iput-object v0, p0, LT/u;->d0:LO0/P;

    invoke-static {p0}, Lg1/f;->m(Lg1/p;)V

    return-void
.end method

.method public final m0(Lg1/K;)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v14, p1

    iget-object v1, v0, LT/u;->Z:LO0/P;

    sget-object v2, LO0/q;->a:LO0/L;

    if-ne v1, v2, :cond_1

    iget-wide v1, v0, LT/u;->W:J

    sget-wide v3, LO0/u;->g:J

    invoke-static {v1, v2, v3, v4}, LO0/u;->c(JJ)Z

    move-result v1

    if-nez v1, :cond_0

    iget-wide v2, v0, LT/u;->W:J

    const/4 v8, 0x0

    const/16 v9, 0x7e

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v9}, LQ0/d;->J0(LQ0/d;JJJLQ0/g;I)V

    :cond_0
    iget-object v2, v0, LT/u;->X:LO0/q;

    if-eqz v2, :cond_c

    iget v7, v0, LT/u;->Y:F

    const/4 v8, 0x0

    const/16 v9, 0x76

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v9}, LQ0/d;->w0(LQ0/d;LO0/q;JJFLQ0/c;I)V

    goto/16 :goto_5

    :cond_1
    iget-object v1, v14, Lg1/K;->I:LQ0/b;

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v2

    iget-wide v4, v0, LT/u;->a0:J

    invoke-static {v2, v3, v4, v5}, LN0/e;->a(JJ)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual/range {p1 .. p1}, Lg1/K;->getLayoutDirection()LD1/m;

    move-result-object v2

    iget-object v3, v0, LT/u;->b0:LD1/m;

    if-ne v2, v3, :cond_2

    iget-object v2, v0, LT/u;->d0:LO0/P;

    iget-object v3, v0, LT/u;->Z:LO0/P;

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, v0, LT/u;->c0:LO0/q;

    invoke-static {v2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    :goto_0
    move-object v15, v2

    goto :goto_1

    :cond_2
    new-instance v2, LG0/c;

    const/4 v3, 0x6

    invoke-direct {v2, v0, v3, v14}, LG0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {v0, v2}, Lg1/f;->t(LH0/p;LK4/a;)V

    iget-object v2, v0, LT/u;->e0:LO0/q;

    const/4 v3, 0x0

    iput-object v3, v0, LT/u;->e0:LO0/q;

    goto :goto_0

    :goto_1
    iput-object v15, v0, LT/u;->c0:LO0/q;

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v1

    iput-wide v1, v0, LT/u;->a0:J

    invoke-virtual/range {p1 .. p1}, Lg1/K;->getLayoutDirection()LD1/m;

    move-result-object v1

    iput-object v1, v0, LT/u;->b0:LD1/m;

    iget-object v1, v0, LT/u;->Z:LO0/P;

    iput-object v1, v0, LT/u;->d0:LO0/P;

    invoke-static {v15}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-wide v1, v0, LT/u;->W:J

    sget-wide v3, LO0/u;->g:J

    invoke-static {v1, v2, v3, v4}, LO0/u;->c(JJ)Z

    move-result v1

    sget-object v16, LQ0/f;->b:LQ0/f;

    const/16 v17, 0x20

    const-wide v18, 0xffffffffL

    if-nez v1, :cond_7

    iget-wide v3, v0, LT/u;->W:J

    instance-of v1, v15, LO0/I;

    const/4 v12, 0x0

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v13, 0x3

    if-eqz v1, :cond_3

    move-object v1, v15

    check-cast v1, LO0/I;

    iget-object v1, v1, LO0/I;->e:LN0/c;

    iget v2, v1, LN0/c;->a:F

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v5, v2

    iget v2, v1, LN0/c;->b:F

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v7, v2

    shl-long v5, v5, v17

    and-long v7, v7, v18

    or-long/2addr v5, v7

    invoke-static {v1}, LO0/q;->D(LN0/c;)J

    move-result-wide v7

    move-object/from16 v1, p1

    move-wide v2, v3

    move-wide v4, v5

    move-wide v6, v7

    move v8, v11

    move-object/from16 v9, v16

    move-object v10, v12

    move v11, v13

    invoke-virtual/range {v1 .. v11}, Lg1/K;->b0(JJJFLQ0/c;LO0/n;I)V

    goto/16 :goto_3

    :cond_3
    instance-of v1, v15, LO0/J;

    if-eqz v1, :cond_5

    move-object v1, v15

    check-cast v1, LO0/J;

    iget-object v2, v1, LO0/J;->f:LO0/j;

    if-eqz v2, :cond_4

    :goto_2
    move-object/from16 v1, p1

    move v5, v11

    move-object/from16 v6, v16

    move-object v7, v12

    move v8, v13

    invoke-virtual/range {v1 .. v8}, Lg1/K;->K0(LO0/j;JFLQ0/c;LO0/n;I)V

    goto :goto_3

    :cond_4
    iget-object v1, v1, LO0/J;->e:LN0/d;

    iget-wide v5, v1, LN0/d;->h:J

    shr-long v5, v5, v17

    long-to-int v2, v5

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    iget v5, v1, LN0/d;->a:F

    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    int-to-long v5, v5

    iget v7, v1, LN0/d;->b:F

    invoke-static {v7}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v7

    int-to-long v7, v7

    shl-long v5, v5, v17

    and-long v7, v7, v18

    or-long/2addr v5, v7

    invoke-virtual {v1}, LN0/d;->b()F

    move-result v7

    invoke-virtual {v1}, LN0/d;->a()F

    move-result v1

    invoke-static {v7}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v7

    int-to-long v7, v7

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v9, v1

    shl-long v7, v7, v17

    and-long v9, v9, v18

    or-long/2addr v7, v9

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v9, v1

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v1, v1

    shl-long v9, v9, v17

    and-long v1, v1, v18

    or-long/2addr v9, v1

    move-object/from16 v1, p1

    move-wide v2, v3

    move-wide v4, v5

    move-wide v6, v7

    move-wide v8, v9

    move-object/from16 v10, v16

    invoke-virtual/range {v1 .. v13}, Lg1/K;->k0(JJJJLQ0/c;FLO0/n;I)V

    goto :goto_3

    :cond_5
    instance-of v1, v15, LO0/H;

    if-eqz v1, :cond_6

    move-object v1, v15

    check-cast v1, LO0/H;

    iget-object v2, v1, LO0/H;->e:LO0/j;

    goto :goto_2

    :cond_6
    new-instance v1, LD2/c;

    invoke-direct {v1}, Ljava/lang/RuntimeException;-><init>()V

    throw v1

    :cond_7
    :goto_3
    iget-object v3, v0, LT/u;->X:LO0/q;

    if-eqz v3, :cond_c

    iget v9, v0, LT/u;->Y:F

    instance-of v1, v15, LO0/I;

    const/4 v11, 0x0

    const/4 v12, 0x3

    if-eqz v1, :cond_8

    check-cast v15, LO0/I;

    iget-object v1, v15, LO0/I;->e:LN0/c;

    iget v2, v1, LN0/c;->a:F

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v4, v2

    iget v2, v1, LN0/c;->b:F

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v6, v2

    shl-long v4, v4, v17

    and-long v6, v6, v18

    or-long/2addr v4, v6

    invoke-static {v1}, LO0/q;->D(LN0/c;)J

    move-result-wide v6

    move-object/from16 v1, p1

    move-object v2, v3

    move-wide v3, v4

    move-wide v5, v6

    move v7, v9

    move-object/from16 v8, v16

    move-object v9, v11

    move v10, v12

    invoke-virtual/range {v1 .. v10}, Lg1/K;->O0(LO0/q;JJFLQ0/c;LO0/n;I)V

    goto/16 :goto_5

    :cond_8
    instance-of v1, v15, LO0/J;

    if-eqz v1, :cond_a

    check-cast v15, LO0/J;

    iget-object v2, v15, LO0/J;->f:LO0/j;

    if-eqz v2, :cond_9

    move-object/from16 v1, p1

    move v4, v9

    move-object/from16 v5, v16

    move-object v6, v11

    move v7, v12

    :goto_4
    invoke-virtual/range {v1 .. v7}, Lg1/K;->I(LO0/j;LO0/q;FLQ0/c;LO0/n;I)V

    goto :goto_5

    :cond_9
    iget-object v1, v15, LO0/J;->e:LN0/d;

    iget-wide v4, v1, LN0/d;->h:J

    shr-long v4, v4, v17

    long-to-int v2, v4

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    iget v4, v1, LN0/d;->a:F

    invoke-static {v4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v4

    int-to-long v4, v4

    iget v6, v1, LN0/d;->b:F

    invoke-static {v6}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v6

    int-to-long v6, v6

    shl-long v4, v4, v17

    and-long v6, v6, v18

    or-long/2addr v4, v6

    invoke-virtual {v1}, LN0/d;->b()F

    move-result v6

    invoke-virtual {v1}, LN0/d;->a()F

    move-result v1

    invoke-static {v6}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v6

    int-to-long v6, v6

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v12, v1

    shl-long v6, v6, v17

    and-long v12, v12, v18

    or-long/2addr v6, v12

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v12, v1

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v1, v1

    shl-long v12, v12, v17

    and-long v1, v1, v18

    or-long/2addr v12, v1

    move-object/from16 v1, p1

    move-object v2, v3

    move-wide v3, v4

    move-wide v5, v6

    move-wide v7, v12

    move-object/from16 v10, v16

    const/4 v12, 0x3

    invoke-virtual/range {v1 .. v12}, Lg1/K;->E0(LO0/q;JJJFLQ0/c;LO0/n;I)V

    goto :goto_5

    :cond_a
    instance-of v1, v15, LO0/H;

    if-eqz v1, :cond_b

    check-cast v15, LO0/H;

    iget-object v2, v15, LO0/H;->e:LO0/j;

    move-object/from16 v1, p1

    move v4, v9

    move-object/from16 v5, v16

    move-object v6, v11

    const/4 v7, 0x3

    goto :goto_4

    :cond_b
    new-instance v1, LD2/c;

    invoke-direct {v1}, Ljava/lang/RuntimeException;-><init>()V

    throw v1

    :cond_c
    :goto_5
    invoke-virtual/range {p1 .. p1}, Lg1/K;->c()V

    return-void
.end method
