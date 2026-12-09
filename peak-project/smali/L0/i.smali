.class public final LL0/i;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements Lg1/z;
.implements Lg1/p;


# instance fields
.field public W:LT0/b;

.field public X:Z

.field public Y:LH0/d;

.field public Z:Le1/S;

.field public a0:F

.field public b0:LO0/n;


# direct methods
.method public static l1(J)Z
    .locals 2

    const-wide v0, 0x7fc000007fc00000L    # 2.247117487993712E307

    invoke-static {p0, p1, v0, v1}, LN0/e;->a(JJ)Z

    move-result v0

    if-nez v0, :cond_0

    const-wide v0, 0xffffffffL

    and-long/2addr p0, v0

    long-to-int p0, p0

    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p0

    const p1, 0x7fffffff

    and-int/2addr p0, p1

    const/high16 p1, 0x7f800000    # Float.POSITIVE_INFINITY

    if-ge p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static m1(J)Z
    .locals 2

    const-wide v0, 0x7fc000007fc00000L    # 2.247117487993712E307

    invoke-static {p0, p1, v0, v1}, LN0/e;->a(JJ)Z

    move-result v0

    if-nez v0, :cond_0

    const/16 v0, 0x20

    shr-long/2addr p0, v0

    long-to-int p0, p0

    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p0

    const p1, 0x7fffffff

    and-int/2addr p0, p1

    const/high16 p1, 0x7f800000    # Float.POSITIVE_INFINITY

    if-ge p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method public final N(Lg1/Q;Le1/K;I)I
    .locals 2

    invoke-virtual {p0}, LL0/i;->k1()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x7

    const/4 v0, 0x0

    invoke-static {v0, p3, p1}, LD1/b;->b(III)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, LL0/i;->n1(J)J

    move-result-wide v0

    invoke-interface {p2, p3}, Le1/K;->x0(I)I

    move-result p1

    invoke-static {v0, v1}, LD1/a;->j(J)I

    move-result p2

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    goto :goto_0

    :cond_0
    invoke-interface {p2, p3}, Le1/K;->x0(I)I

    move-result p1

    :goto_0
    return p1
.end method

.method public final Z(Lg1/Q;Le1/K;I)I
    .locals 2

    invoke-virtual {p0}, LL0/i;->k1()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x7

    const/4 v0, 0x0

    invoke-static {v0, p3, p1}, LD1/b;->b(III)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, LL0/i;->n1(J)J

    move-result-wide v0

    invoke-interface {p2, p3}, Le1/K;->m0(I)I

    move-result p1

    invoke-static {v0, v1}, LD1/a;->j(J)I

    move-result p2

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    goto :goto_0

    :cond_0
    invoke-interface {p2, p3}, Le1/K;->m0(I)I

    move-result p1

    :goto_0
    return p1
.end method

.method public final Z0()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final g0(Lg1/Q;Le1/K;I)I
    .locals 2

    invoke-virtual {p0}, LL0/i;->k1()Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0xd

    const/4 v0, 0x0

    invoke-static {p3, v0, p1}, LD1/b;->b(III)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, LL0/i;->n1(J)J

    move-result-wide v0

    invoke-interface {p2, p3}, Le1/K;->y(I)I

    move-result p1

    invoke-static {v0, v1}, LD1/a;->i(J)I

    move-result p2

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    goto :goto_0

    :cond_0
    invoke-interface {p2, p3}, Le1/K;->y(I)I

    move-result p1

    :goto_0
    return p1
.end method

.method public final k1()Z
    .locals 4

    iget-boolean v0, p0, LL0/i;->X:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, LL0/i;->W:LT0/b;

    invoke-virtual {v0}, LT0/b;->d()J

    move-result-wide v0

    const-wide v2, 0x7fc000007fc00000L    # 2.247117487993712E307

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final m(Le1/N;Le1/K;J)Le1/M;
    .locals 2

    invoke-virtual {p0, p3, p4}, LL0/i;->n1(J)J

    move-result-wide p3

    invoke-interface {p2, p3, p4}, Le1/K;->q(J)Le1/X;

    move-result-object p2

    iget p3, p2, Le1/X;->I:I

    iget p4, p2, Le1/X;->J:I

    new-instance v0, LH1/s;

    const/4 v1, 0x1

    invoke-direct {v0, p2, v1}, LH1/s;-><init>(Le1/X;I)V

    sget-object p2, Ly4/t;->I:Ly4/t;

    invoke-interface {p1, p3, p4, p2, v0}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object p1

    return-object p1
.end method

.method public final m0(Lg1/K;)V
    .locals 18

    move-object/from16 v1, p0

    iget-object v0, v1, LL0/i;->W:LT0/b;

    invoke-virtual {v0}, LT0/b;->d()J

    move-result-wide v2

    invoke-static {v2, v3}, LL0/i;->m1(J)Z

    move-result v0

    move-object/from16 v10, p1

    iget-object v11, v10, Lg1/K;->I:LQ0/b;

    const/16 v4, 0x20

    if-eqz v0, :cond_0

    shr-long v5, v2, v4

    long-to-int v0, v5

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    goto :goto_0

    :cond_0
    invoke-interface {v11}, LQ0/d;->a()J

    move-result-wide v5

    shr-long/2addr v5, v4

    long-to-int v0, v5

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    :goto_0
    invoke-static {v2, v3}, LL0/i;->l1(J)Z

    move-result v5

    const-wide v6, 0xffffffffL

    if-eqz v5, :cond_1

    and-long/2addr v2, v6

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    goto :goto_1

    :cond_1
    invoke-interface {v11}, LQ0/d;->a()J

    move-result-wide v2

    and-long/2addr v2, v6

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    :goto_1
    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v8, v0

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v2, v0

    shl-long/2addr v8, v4

    and-long/2addr v2, v6

    or-long/2addr v2, v8

    invoke-interface {v11}, LQ0/d;->a()J

    move-result-wide v8

    shr-long/2addr v8, v4

    long-to-int v0, v8

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    const/4 v5, 0x0

    cmpg-float v0, v0, v5

    if-nez v0, :cond_2

    goto :goto_2

    :cond_2
    invoke-interface {v11}, LQ0/d;->a()J

    move-result-wide v8

    and-long/2addr v8, v6

    long-to-int v0, v8

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    cmpg-float v0, v0, v5

    if-nez v0, :cond_3

    :goto_2
    const-wide/16 v2, 0x0

    goto :goto_3

    :cond_3
    iget-object v0, v1, LL0/i;->Z:Le1/S;

    invoke-interface {v11}, LQ0/d;->a()J

    move-result-wide v8

    invoke-virtual {v0, v2, v3, v8, v9}, Le1/S;->a(JJ)J

    move-result-wide v8

    invoke-static {v2, v3, v8, v9}, Le1/d0;->k(JJ)J

    move-result-wide v2

    :goto_3
    iget-object v12, v1, LL0/i;->Y:LH0/d;

    shr-long v8, v2, v4

    long-to-int v0, v8

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    and-long v8, v2, v6

    long-to-int v5, v8

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    int-to-long v8, v0

    shl-long/2addr v8, v4

    int-to-long v13, v5

    and-long/2addr v13, v6

    or-long/2addr v13, v8

    invoke-interface {v11}, LQ0/d;->a()J

    move-result-wide v8

    shr-long/2addr v8, v4

    long-to-int v0, v8

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-interface {v11}, LQ0/d;->a()J

    move-result-wide v8

    and-long/2addr v8, v6

    long-to-int v5, v8

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    int-to-long v8, v0

    shl-long/2addr v8, v4

    int-to-long v4, v5

    and-long/2addr v4, v6

    or-long v15, v8, v4

    invoke-virtual/range {p1 .. p1}, Lg1/K;->getLayoutDirection()LD1/m;

    move-result-object v17

    invoke-interface/range {v12 .. v17}, LH0/d;->a(JJLD1/m;)J

    move-result-wide v4

    const/16 v0, 0x20

    shr-long v8, v4, v0

    long-to-int v0, v8

    int-to-float v12, v0

    and-long/2addr v4, v6

    long-to-int v0, v4

    int-to-float v13, v0

    iget-object v0, v11, LQ0/b;->J:LB/d;

    iget-object v0, v0, LB/d;->J:Ljava/lang/Object;

    check-cast v0, LC/f;

    invoke-virtual {v0, v12, v13}, LC/f;->x(FF)V

    :try_start_0
    iget-object v4, v1, LL0/i;->W:LT0/b;

    iget v8, v1, LL0/i;->a0:F

    iget-object v9, v1, LL0/i;->b0:LO0/n;

    move-object/from16 v5, p1

    move-wide v6, v2

    invoke-virtual/range {v4 .. v9}, LT0/b;->c(Lg1/K;JFLO0/n;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v11, LQ0/b;->J:LB/d;

    iget-object v0, v0, LB/d;->J:Ljava/lang/Object;

    check-cast v0, LC/f;

    neg-float v2, v12

    neg-float v3, v13

    invoke-virtual {v0, v2, v3}, LC/f;->x(FF)V

    invoke-virtual/range {p1 .. p1}, Lg1/K;->c()V

    return-void

    :catchall_0
    move-exception v0

    iget-object v2, v11, LQ0/b;->J:LB/d;

    iget-object v2, v2, LB/d;->J:Ljava/lang/Object;

    check-cast v2, LC/f;

    neg-float v3, v12

    neg-float v4, v13

    invoke-virtual {v2, v3, v4}, LC/f;->x(FF)V

    throw v0
.end method

.method public final n1(J)J
    .locals 14

    move-object v0, p0

    move-wide v6, p1

    invoke-static/range {p1 .. p2}, LD1/a;->d(J)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    invoke-static/range {p1 .. p2}, LD1/a;->c(J)Z

    move-result v1

    if-eqz v1, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    invoke-static/range {p1 .. p2}, LD1/a;->f(J)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-static/range {p1 .. p2}, LD1/a;->e(J)Z

    move-result v4

    if-eqz v4, :cond_1

    move v2, v3

    :cond_1
    invoke-virtual {p0}, LL0/i;->k1()Z

    move-result v3

    if-nez v3, :cond_2

    if-nez v1, :cond_3

    :cond_2
    if-eqz v2, :cond_4

    :cond_3
    invoke-static/range {p1 .. p2}, LD1/a;->h(J)I

    move-result v1

    invoke-static/range {p1 .. p2}, LD1/a;->g(J)I

    move-result v3

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/16 v5, 0xa

    move-wide v6, p1

    invoke-static/range {v1 .. v7}, LD1/a;->a(IIIIIJ)J

    move-result-wide v1

    return-wide v1

    :cond_4
    iget-object v1, v0, LL0/i;->W:LT0/b;

    invoke-virtual {v1}, LT0/b;->d()J

    move-result-wide v1

    invoke-static {v1, v2}, LL0/i;->m1(J)Z

    move-result v3

    const/16 v4, 0x20

    if-eqz v3, :cond_5

    shr-long v8, v1, v4

    long-to-int v3, v8

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    goto :goto_1

    :cond_5
    invoke-static/range {p1 .. p2}, LD1/a;->j(J)I

    move-result v3

    :goto_1
    invoke-static {v1, v2}, LL0/i;->l1(J)Z

    move-result v5

    const-wide v8, 0xffffffffL

    if-eqz v5, :cond_6

    and-long/2addr v1, v8

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    goto :goto_2

    :cond_6
    invoke-static/range {p1 .. p2}, LD1/a;->i(J)I

    move-result v1

    :goto_2
    invoke-static {v3, v6, v7}, LD1/b;->g(IJ)I

    move-result v2

    invoke-static {v1, v6, v7}, LD1/b;->f(IJ)I

    move-result v1

    int-to-float v2, v2

    int-to-float v1, v1

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v2, v2

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v10, v1

    shl-long v1, v2, v4

    and-long/2addr v10, v8

    or-long/2addr v1, v10

    invoke-virtual {p0}, LL0/i;->k1()Z

    move-result v3

    if-nez v3, :cond_7

    goto/16 :goto_6

    :cond_7
    iget-object v3, v0, LL0/i;->W:LT0/b;

    invoke-virtual {v3}, LT0/b;->d()J

    move-result-wide v10

    invoke-static {v10, v11}, LL0/i;->m1(J)Z

    move-result v3

    if-nez v3, :cond_8

    shr-long v10, v1, v4

    long-to-int v3, v10

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    goto :goto_3

    :cond_8
    iget-object v3, v0, LL0/i;->W:LT0/b;

    invoke-virtual {v3}, LT0/b;->d()J

    move-result-wide v10

    shr-long/2addr v10, v4

    long-to-int v3, v10

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    :goto_3
    iget-object v5, v0, LL0/i;->W:LT0/b;

    invoke-virtual {v5}, LT0/b;->d()J

    move-result-wide v10

    invoke-static {v10, v11}, LL0/i;->l1(J)Z

    move-result v5

    if-nez v5, :cond_9

    and-long v10, v1, v8

    long-to-int v5, v10

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    goto :goto_4

    :cond_9
    iget-object v5, v0, LL0/i;->W:LT0/b;

    invoke-virtual {v5}, LT0/b;->d()J

    move-result-wide v10

    and-long/2addr v10, v8

    long-to-int v5, v10

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    :goto_4
    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    int-to-long v10, v3

    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    int-to-long v12, v3

    shl-long/2addr v10, v4

    and-long/2addr v12, v8

    or-long/2addr v10, v12

    shr-long v12, v1, v4

    long-to-int v3, v12

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    const/4 v5, 0x0

    cmpg-float v3, v3, v5

    if-nez v3, :cond_a

    goto :goto_5

    :cond_a
    and-long v12, v1, v8

    long-to-int v3, v12

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    cmpg-float v3, v3, v5

    if-nez v3, :cond_b

    :goto_5
    const-wide/16 v1, 0x0

    goto :goto_6

    :cond_b
    iget-object v3, v0, LL0/i;->Z:Le1/S;

    invoke-virtual {v3, v10, v11, v1, v2}, Le1/S;->a(JJ)J

    move-result-wide v1

    invoke-static {v10, v11, v1, v2}, Le1/d0;->k(JJ)J

    move-result-wide v1

    :goto_6
    shr-long v3, v1, v4

    long-to-int v3, v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v3, v6, v7}, LD1/b;->g(IJ)I

    move-result v3

    and-long/2addr v1, v8

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v1, v6, v7}, LD1/b;->f(IJ)I

    move-result v4

    const/4 v2, 0x0

    const/4 v5, 0x0

    const/16 v8, 0xa

    move v1, v3

    move v3, v4

    move v4, v5

    move v5, v8

    move-wide v6, p1

    invoke-static/range {v1 .. v7}, LD1/a;->a(IIIIIJ)J

    move-result-wide v1

    return-wide v1
.end method

.method public final p0(Lg1/Q;Le1/K;I)I
    .locals 2

    invoke-virtual {p0}, LL0/i;->k1()Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0xd

    const/4 v0, 0x0

    invoke-static {p3, v0, p1}, LD1/b;->b(III)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, LL0/i;->n1(J)J

    move-result-wide v0

    invoke-interface {p2, p3}, Le1/K;->z0(I)I

    move-result p1

    invoke-static {v0, v1}, LD1/a;->i(J)I

    move-result p2

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    goto :goto_0

    :cond_0
    invoke-interface {p2, p3}, Le1/K;->z0(I)I

    move-result p1

    :goto_0
    return p1
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "PainterModifier(painter="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, LL0/i;->W:LT0/b;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", sizeToIntrinsics="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, LL0/i;->X:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", alignment="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, LL0/i;->Y:LH0/d;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", alpha="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, LL0/i;->a0:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", colorFilter="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, LL0/i;->b0:LO0/n;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
