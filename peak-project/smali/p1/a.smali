.class public final Lp1/a;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LF0/A;

.field public final b:Lp1/b;

.field public final c:LO/H;

.field public d:Z

.field public e:Z

.field public f:Z

.field public g:LG1/a;

.field public h:J

.field public final i:LH1/G;

.field public final j:LN0/a;


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, LF0/A;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/16 v1, 0xc0

    new-array v2, v1, [J

    iput-object v2, v0, LF0/A;->J:Ljava/lang/Object;

    new-array v1, v1, [J

    iput-object v1, v0, LF0/A;->K:Ljava/lang/Object;

    iput-object v0, p0, Lp1/a;->a:LF0/A;

    new-instance v0, Lp1/b;

    invoke-direct {v0}, Lp1/b;-><init>()V

    iput-object v0, p0, Lp1/a;->b:Lp1/b;

    new-instance v0, LO/H;

    invoke-direct {v0}, LO/H;-><init>()V

    iput-object v0, p0, Lp1/a;->c:LO/H;

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lp1/a;->h:J

    new-instance v0, LH1/G;

    const/16 v1, 0xe

    invoke-direct {v0, v1, p0}, LH1/G;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, Lp1/a;->i:LH1/G;

    new-instance v0, LN0/a;

    invoke-direct {v0}, LN0/a;-><init>()V

    iput-object v0, p0, Lp1/a;->j:LN0/a;

    return-void
.end method

.method public static a(Lg1/j0;J)J
    .locals 6

    iget-object p0, p0, Lg1/j0;->q0:Lg1/r0;

    if-eqz p0, :cond_2

    check-cast p0, Lh1/v0;

    invoke-virtual {p0}, Lh1/v0;->b()[F

    move-result-object p0

    invoke-static {p0}, LP3/g0;->a([F)I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    and-int/lit8 v0, v0, 0x2

    if-nez v0, :cond_1

    const-wide p0, 0x7fffffff7fffffffL

    return-wide p0

    :cond_1
    const/16 v0, 0x20

    shr-long v1, p1, v0

    long-to-int v1, v1

    int-to-float v1, v1

    const-wide v2, 0xffffffffL

    and-long/2addr p1, v2

    long-to-int p1, p1

    int-to-float p1, p1

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p2

    int-to-long v4, p2

    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    int-to-long p1, p1

    shl-long v0, v4, v0

    and-long/2addr p1, v2

    or-long/2addr p1, v0

    invoke-static {p1, p2, p0}, LO0/G;->b(J[F)J

    move-result-wide p0

    invoke-static {p0, p1}, LO3/A;->a(J)J

    move-result-wide p0

    return-wide p0

    :cond_2
    :goto_0
    return-wide p1
.end method

.method public static h(Lg1/I;)J
    .locals 6

    iget-object p0, p0, Lg1/I;->m0:Lg1/f0;

    iget-object v0, p0, Lg1/f0;->d:Lg1/j0;

    iget-object p0, p0, Lg1/f0;->c:Lg1/u;

    const-wide/16 v1, 0x0

    :goto_0
    if-eqz p0, :cond_1

    if-eq p0, v0, :cond_1

    invoke-static {p0, v1, v2}, Lp1/a;->a(Lg1/j0;J)J

    move-result-wide v1

    const-wide v3, 0x7fffffff7fffffffL

    invoke-static {v1, v2, v3, v4}, LD1/j;->b(JJ)Z

    move-result v5

    if-eqz v5, :cond_0

    return-wide v3

    :cond_0
    iget-wide v3, p0, Lg1/j0;->h0:J

    invoke-static {v1, v2, v3, v4}, LD1/j;->d(JJ)J

    move-result-wide v1

    iget-object p0, p0, Lg1/j0;->Y:Lg1/j0;

    goto :goto_0

    :cond_1
    return-wide v1
.end method

.method public static i(Lg1/I;)V
    .locals 10

    iget-object v0, p0, Lg1/I;->m0:Lg1/f0;

    iget-object v0, v0, Lg1/f0;->d:Lg1/j0;

    const-wide/16 v1, 0x0

    invoke-static {v0, v1, v2}, Lp1/a;->a(Lg1/j0;J)J

    move-result-wide v1

    invoke-static {v1, v2}, LP3/g0;->b(J)Z

    move-result v3

    const-wide v4, 0x7fffffff7fffffffL

    if-nez v3, :cond_0

    iput-wide v4, p0, Lg1/I;->K:J

    return-void

    :cond_0
    iget-wide v6, v0, Lg1/j0;->h0:J

    invoke-static {v1, v2, v6, v7}, LD1/j;->d(JJ)J

    move-result-wide v0

    invoke-virtual {p0}, Lg1/I;->u()Lg1/I;

    move-result-object v2

    if-eqz v2, :cond_5

    iget-wide v6, v2, Lg1/I;->K:J

    invoke-static {v6, v7}, LP3/g0;->b(J)Z

    move-result v3

    if-nez v3, :cond_1

    invoke-static {v2}, Lp1/a;->i(Lg1/I;)V

    :cond_1
    iget-wide v6, v2, Lg1/I;->K:J

    invoke-static {v6, v7}, LP3/g0;->b(J)Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_1

    :cond_2
    iget-boolean v3, v2, Lg1/I;->N:Z

    if-eqz v3, :cond_3

    invoke-static {v2}, Lp1/a;->h(Lg1/I;)J

    move-result-wide v8

    iput-wide v8, v2, Lg1/I;->M:J

    const/4 v3, 0x0

    iput-boolean v3, v2, Lg1/I;->N:Z

    goto :goto_0

    :cond_3
    iget-wide v8, v2, Lg1/I;->M:J

    :goto_0
    invoke-static {v8, v9}, LP3/g0;->b(J)Z

    move-result v2

    if-nez v2, :cond_4

    goto :goto_1

    :cond_4
    invoke-static {v6, v7, v8, v9}, LD1/j;->d(JJ)J

    move-result-wide v2

    invoke-static {v2, v3, v0, v1}, LD1/j;->d(JJ)J

    move-result-wide v4

    goto :goto_1

    :cond_5
    move-wide v4, v0

    :goto_1
    iput-wide v4, p0, Lg1/I;->K:J

    return-void
.end method


# virtual methods
.method public final b()V
    .locals 28

    move-object/from16 v0, p0

    const/4 v1, 0x1

    sget-object v2, LH0/b;->a:Landroid/os/Handler;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-boolean v4, v0, Lp1/a;->d:Z

    const/4 v5, 0x0

    if-nez v4, :cond_1

    iget-boolean v6, v0, Lp1/a;->e:Z

    if-eqz v6, :cond_0

    goto :goto_0

    :cond_0
    move v6, v5

    goto :goto_1

    :cond_1
    :goto_0
    move v6, v1

    :goto_1
    iget-object v7, v0, Lp1/a;->a:LF0/A;

    const/4 v12, 0x7

    const/16 v15, 0x8

    iget-object v8, v0, Lp1/a;->b:Lp1/b;

    if-eqz v4, :cond_c

    iput-boolean v5, v0, Lp1/a;->d:Z

    iget-object v4, v0, Lp1/a;->c:LO/H;

    iget-object v9, v4, LO/H;->a:[Ljava/lang/Object;

    iget v4, v4, LO/H;->b:I

    :goto_2
    if-ge v5, v4, :cond_2

    aget-object v19, v9, v5

    check-cast v19, LK4/a;

    invoke-interface/range {v19 .. v19}, LK4/a;->invoke()Ljava/lang/Object;

    add-int/2addr v5, v1

    goto :goto_2

    :cond_2
    iget-object v4, v7, LF0/A;->J:Ljava/lang/Object;

    check-cast v4, [J

    iget v5, v7, LF0/A;->I:I

    const/4 v9, 0x0

    :goto_3
    array-length v10, v4

    add-int/lit8 v10, v10, -0x2

    if-ge v9, v10, :cond_5

    if-ge v9, v5, :cond_5

    add-int/lit8 v10, v9, 0x2

    aget-wide v10, v4, v10

    const/16 v21, 0x3d

    shr-long v13, v10, v21

    long-to-int v13, v13

    and-int/2addr v13, v1

    if-eqz v13, :cond_4

    aget-wide v13, v4, v9

    add-int/lit8 v13, v9, 0x1

    aget-wide v13, v4, v13

    long-to-int v10, v10

    const v11, 0x3ffffff

    and-int/2addr v10, v11

    iget-object v11, v8, Lp1/b;->a:LO/y;

    invoke-virtual {v11, v10}, LO/m;->b(I)Ljava/lang/Object;

    move-result-object v10

    if-nez v10, :cond_3

    goto :goto_4

    :cond_3
    new-instance v1, Ljava/lang/ClassCastException;

    invoke-direct {v1}, Ljava/lang/ClassCastException;-><init>()V

    throw v1

    :cond_4
    :goto_4
    add-int/lit8 v9, v9, 0x3

    goto :goto_3

    :cond_5
    iget-object v4, v8, Lp1/b;->a:LO/y;

    iget-object v5, v4, LO/m;->c:[Ljava/lang/Object;

    iget-object v4, v4, LO/m;->a:[J

    array-length v9, v4

    add-int/lit8 v9, v9, -0x2

    if-ltz v9, :cond_a

    const/4 v10, 0x0

    :goto_5
    aget-wide v13, v4, v10

    move-wide/from16 v24, v2

    not-long v1, v13

    shl-long/2addr v1, v12

    and-long/2addr v1, v13

    const-wide v21, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long v1, v1, v21

    cmp-long v1, v1, v21

    if-eqz v1, :cond_9

    sub-int v1, v10, v9

    not-int v1, v1

    ushr-int/lit8 v1, v1, 0x1f

    rsub-int/lit8 v1, v1, 0x8

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v1, :cond_8

    const-wide/16 v19, 0xff

    and-long v26, v13, v19

    const-wide/16 v16, 0x80

    cmp-long v3, v26, v16

    if-gez v3, :cond_7

    shl-int/lit8 v3, v10, 0x3

    add-int/2addr v3, v2

    aget-object v3, v5, v3

    if-nez v3, :cond_6

    goto :goto_7

    :cond_6
    new-instance v1, Ljava/lang/ClassCastException;

    invoke-direct {v1}, Ljava/lang/ClassCastException;-><init>()V

    throw v1

    :cond_7
    :goto_7
    shr-long/2addr v13, v15

    const/4 v3, 0x1

    add-int/2addr v2, v3

    goto :goto_6

    :cond_8
    const/4 v3, 0x1

    if-ne v1, v15, :cond_b

    goto :goto_8

    :cond_9
    const/4 v3, 0x1

    :goto_8
    if-eq v10, v9, :cond_b

    add-int/2addr v10, v3

    move v1, v3

    move-wide/from16 v2, v24

    goto :goto_5

    :cond_a
    move-wide/from16 v24, v2

    :cond_b
    iget-object v1, v7, LF0/A;->J:Ljava/lang/Object;

    check-cast v1, [J

    iget v2, v7, LF0/A;->I:I

    const/4 v3, 0x0

    :goto_9
    array-length v4, v1

    add-int/lit8 v4, v4, -0x2

    if-ge v3, v4, :cond_d

    if-ge v3, v2, :cond_d

    add-int/lit8 v4, v3, 0x2

    aget-wide v9, v1, v4

    const-wide v13, -0x2000000000000001L    # -2.681561585988519E154

    and-long/2addr v9, v13

    aput-wide v9, v1, v4

    add-int/lit8 v3, v3, 0x3

    goto :goto_9

    :cond_c
    move-wide/from16 v24, v2

    :cond_d
    iget-boolean v1, v0, Lp1/a;->e:Z

    if-eqz v1, :cond_12

    const/4 v1, 0x0

    iput-boolean v1, v0, Lp1/a;->e:Z

    iget-object v1, v8, Lp1/b;->a:LO/y;

    iget-object v2, v1, LO/m;->c:[Ljava/lang/Object;

    iget-object v1, v1, LO/m;->a:[J

    array-length v3, v1

    add-int/lit8 v3, v3, -0x2

    if-ltz v3, :cond_12

    const/4 v4, 0x0

    :goto_a
    aget-wide v9, v1, v4

    not-long v13, v9

    shl-long/2addr v13, v12

    and-long/2addr v13, v9

    const-wide v21, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long v13, v13, v21

    cmp-long v5, v13, v21

    if-eqz v5, :cond_11

    sub-int v5, v4, v3

    not-int v5, v5

    ushr-int/lit8 v5, v5, 0x1f

    rsub-int/lit8 v5, v5, 0x8

    move-wide v13, v9

    const/4 v9, 0x0

    :goto_b
    if-ge v9, v5, :cond_10

    const-wide/16 v19, 0xff

    and-long v26, v13, v19

    const-wide/16 v16, 0x80

    cmp-long v10, v26, v16

    if-gez v10, :cond_f

    shl-int/lit8 v10, v4, 0x3

    add-int/2addr v10, v9

    aget-object v10, v2, v10

    if-nez v10, :cond_e

    goto :goto_c

    :cond_e
    new-instance v1, Ljava/lang/ClassCastException;

    invoke-direct {v1}, Ljava/lang/ClassCastException;-><init>()V

    throw v1

    :cond_f
    :goto_c
    shr-long/2addr v13, v15

    const/4 v10, 0x1

    add-int/2addr v9, v10

    goto :goto_b

    :cond_10
    const/4 v10, 0x1

    if-ne v5, v15, :cond_12

    goto :goto_d

    :cond_11
    const/4 v10, 0x1

    :goto_d
    if-eq v4, v3, :cond_12

    add-int/2addr v4, v10

    goto :goto_a

    :cond_12
    if-eqz v6, :cond_13

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_13
    iget-boolean v1, v0, Lp1/a;->f:Z

    if-eqz v1, :cond_16

    const/4 v1, 0x0

    iput-boolean v1, v0, Lp1/a;->f:Z

    iget-object v2, v7, LF0/A;->J:Ljava/lang/Object;

    check-cast v2, [J

    iget v3, v7, LF0/A;->I:I

    iget-object v4, v7, LF0/A;->K:Ljava/lang/Object;

    check-cast v4, [J

    move v5, v1

    move v6, v5

    :goto_e
    array-length v9, v2

    add-int/lit8 v9, v9, -0x2

    if-ge v5, v9, :cond_15

    array-length v9, v4

    add-int/lit8 v9, v9, -0x2

    if-ge v6, v9, :cond_15

    if-ge v5, v3, :cond_15

    add-int/lit8 v9, v5, 0x2

    aget-wide v13, v2, v9

    const-wide v26, 0x1fffffffffffffffL

    cmp-long v10, v13, v26

    if-eqz v10, :cond_14

    aget-wide v13, v2, v5

    aput-wide v13, v4, v6

    const/4 v10, 0x1

    add-int/lit8 v13, v6, 0x1

    add-int/lit8 v14, v5, 0x1

    aget-wide v26, v2, v14

    aput-wide v26, v4, v13

    add-int/lit8 v10, v6, 0x2

    aget-wide v13, v2, v9

    aput-wide v13, v4, v10

    add-int/lit8 v6, v6, 0x3

    :cond_14
    add-int/lit8 v5, v5, 0x3

    goto :goto_e

    :cond_15
    iput v6, v7, LF0/A;->I:I

    iput-object v4, v7, LF0/A;->J:Ljava/lang/Object;

    iput-object v2, v7, LF0/A;->K:Ljava/lang/Object;

    goto :goto_f

    :cond_16
    const/4 v1, 0x0

    :goto_f
    iget-wide v2, v8, Lp1/b;->b:J

    cmp-long v2, v2, v24

    if-lez v2, :cond_17

    goto :goto_14

    :cond_17
    iget-object v2, v8, Lp1/b;->a:LO/y;

    iget-object v3, v2, LO/m;->c:[Ljava/lang/Object;

    iget-object v2, v2, LO/m;->a:[J

    array-length v4, v2

    add-int/lit8 v4, v4, -0x2

    if-ltz v4, :cond_1c

    move v5, v1

    :goto_10
    aget-wide v6, v2, v5

    not-long v9, v6

    shl-long/2addr v9, v12

    and-long/2addr v9, v6

    const-wide v13, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v9, v13

    cmp-long v9, v9, v13

    if-eqz v9, :cond_1b

    sub-int v9, v5, v4

    not-int v9, v9

    ushr-int/lit8 v9, v9, 0x1f

    rsub-int/lit8 v9, v9, 0x8

    move-wide/from16 v21, v6

    move v6, v1

    :goto_11
    if-ge v6, v9, :cond_1a

    const-wide/16 v18, 0xff

    and-long v23, v21, v18

    const-wide/16 v16, 0x80

    cmp-long v7, v23, v16

    if-gez v7, :cond_19

    shl-int/lit8 v7, v5, 0x3

    add-int/2addr v7, v6

    aget-object v7, v3, v7

    if-nez v7, :cond_18

    goto :goto_12

    :cond_18
    new-instance v1, Ljava/lang/ClassCastException;

    invoke-direct {v1}, Ljava/lang/ClassCastException;-><init>()V

    throw v1

    :cond_19
    :goto_12
    shr-long v21, v21, v15

    const/4 v7, 0x1

    add-int/2addr v6, v7

    goto :goto_11

    :cond_1a
    const/4 v7, 0x1

    const-wide/16 v16, 0x80

    const-wide/16 v18, 0xff

    if-ne v9, v15, :cond_1c

    goto :goto_13

    :cond_1b
    const/4 v7, 0x1

    const-wide/16 v16, 0x80

    const-wide/16 v18, 0xff

    :goto_13
    if-eq v5, v4, :cond_1c

    add-int/2addr v5, v7

    goto :goto_10

    :cond_1c
    const-wide/16 v1, -0x1

    iput-wide v1, v8, Lp1/b;->b:J

    :goto_14
    iget-wide v1, v8, Lp1/b;->b:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_1d

    invoke-virtual/range {p0 .. p0}, Lp1/a;->k()V

    :cond_1d
    return-void
.end method

.method public final c(Lg1/I;Z)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v1, Lg1/I;->m0:Lg1/f0;

    iget-object v2, v2, Lg1/f0;->d:Lg1/j0;

    iget-object v3, v1, Lg1/I;->n0:Lg1/M;

    iget-object v3, v3, Lg1/M;->p:Lg1/a0;

    invoke-virtual {v3}, Lg1/a0;->F0()I

    move-result v4

    invoke-virtual {v3}, Lg1/a0;->C0()I

    move-result v3

    int-to-float v4, v4

    int-to-float v3, v3

    iget-object v5, v0, Lp1/a;->j:LN0/a;

    const/4 v6, 0x0

    iput v6, v5, LN0/a;->b:F

    iput v6, v5, LN0/a;->c:F

    iput v4, v5, LN0/a;->d:F

    iput v3, v5, LN0/a;->e:F

    :goto_0
    const-wide v3, 0xffffffffL

    const/16 v6, 0x20

    if-eqz v2, :cond_1

    iget-object v7, v2, Lg1/j0;->q0:Lg1/r0;

    if-eqz v7, :cond_0

    check-cast v7, Lh1/v0;

    invoke-virtual {v7}, Lh1/v0;->b()[F

    move-result-object v7

    invoke-static {v7}, LO0/q;->y([F)Z

    move-result v8

    if-nez v8, :cond_0

    invoke-static {v7, v5}, LO0/G;->c([FLN0/a;)V

    :cond_0
    iget-wide v7, v2, Lg1/j0;->h0:J

    shr-long v9, v7, v6

    long-to-int v9, v9

    int-to-float v9, v9

    and-long/2addr v7, v3

    long-to-int v7, v7

    int-to-float v7, v7

    invoke-static {v9}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v8

    int-to-long v8, v8

    invoke-static {v7}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v7

    int-to-long v10, v7

    shl-long v7, v8, v6

    and-long v9, v10, v3

    or-long/2addr v7, v9

    shr-long v9, v7, v6

    long-to-int v6, v9

    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    and-long/2addr v3, v7

    long-to-int v3, v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    iget v4, v5, LN0/a;->b:F

    add-float/2addr v4, v6

    iput v4, v5, LN0/a;->b:F

    iget v4, v5, LN0/a;->c:F

    add-float/2addr v4, v3

    iput v4, v5, LN0/a;->c:F

    iget v4, v5, LN0/a;->d:F

    add-float/2addr v4, v6

    iput v4, v5, LN0/a;->d:F

    iget v4, v5, LN0/a;->e:F

    add-float/2addr v4, v3

    iput v4, v5, LN0/a;->e:F

    iget-object v2, v2, Lg1/j0;->Y:Lg1/j0;

    goto :goto_0

    :cond_1
    iget v2, v5, LN0/a;->b:F

    float-to-int v9, v2

    iget v2, v5, LN0/a;->c:F

    float-to-int v10, v2

    iget v2, v5, LN0/a;->d:F

    float-to-int v11, v2

    iget v2, v5, LN0/a;->e:F

    float-to-int v12, v2

    iget v8, v1, Lg1/I;->J:I

    iget-object v7, v0, Lp1/a;->a:LF0/A;

    if-nez p2, :cond_3

    const v5, 0x3ffffff

    and-int v13, v8, v5

    iget-object v14, v7, LF0/A;->J:Ljava/lang/Object;

    check-cast v14, [J

    iget v15, v7, LF0/A;->I:I

    const/16 v16, 0x0

    move/from16 v2, v16

    :goto_1
    array-length v3, v14

    add-int/lit8 v3, v3, -0x2

    if-ge v2, v3, :cond_3

    if-ge v2, v15, :cond_3

    add-int/lit8 v3, v2, 0x2

    move-object/from16 v16, v7

    aget-wide v6, v14, v3

    long-to-int v4, v6

    and-int/2addr v4, v5

    if-ne v4, v13, :cond_2

    int-to-long v4, v9

    const/16 v19, 0x20

    shl-long v4, v4, v19

    int-to-long v8, v10

    const-wide v17, 0xffffffffL

    and-long v8, v8, v17

    or-long/2addr v4, v8

    aput-wide v4, v14, v2

    const/4 v1, 0x1

    add-int/2addr v2, v1

    int-to-long v4, v11

    shl-long v4, v4, v19

    int-to-long v8, v12

    and-long v8, v8, v17

    or-long/2addr v4, v8

    aput-wide v4, v14, v2

    const-wide/high16 v1, 0x2000000000000000L

    or-long/2addr v1, v6

    aput-wide v1, v14, v3

    :goto_2
    const/4 v1, 0x1

    goto :goto_5

    :cond_2
    const-wide v17, 0xffffffffL

    const/16 v19, 0x20

    add-int/lit8 v2, v2, 0x3

    move-object/from16 v7, v16

    move/from16 v6, v19

    goto :goto_1

    :cond_3
    move-object/from16 v16, v7

    invoke-virtual/range {p1 .. p1}, Lg1/I;->u()Lg1/I;

    move-result-object v2

    if-eqz v2, :cond_4

    iget v2, v2, Lg1/I;->J:I

    :goto_3
    move v13, v2

    goto :goto_4

    :cond_4
    const/4 v2, -0x1

    goto :goto_3

    :goto_4
    const/16 v2, 0x400

    iget-object v1, v1, Lg1/I;->m0:Lg1/f0;

    invoke-virtual {v1, v2}, Lg1/f0;->d(I)Z

    move-result v14

    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Lg1/f0;->d(I)Z

    move-result v15

    move-object/from16 v7, v16

    invoke-virtual/range {v7 .. v15}, LF0/A;->f(IIIIIIZZ)V

    goto :goto_2

    :goto_5
    iput-boolean v1, v0, Lp1/a;->d:Z

    return-void
.end method

.method public final d(Lg1/I;)V
    .locals 4

    invoke-virtual {p1}, Lg1/I;->y()Lx0/b;

    move-result-object p1

    iget-object v0, p1, Lx0/b;->I:[Ljava/lang/Object;

    iget p1, p1, Lx0/b;->K:I

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, p1, :cond_0

    aget-object v3, v0, v2

    check-cast v3, Lg1/I;

    invoke-virtual {p0, v3, v1}, Lp1/a;->c(Lg1/I;Z)V

    invoke-virtual {p0, v3}, Lp1/a;->d(Lg1/I;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final e(Lg1/I;)V
    .locals 8

    const/4 v0, 0x1

    iput-boolean v0, p0, Lp1/a;->d:Z

    iget p1, p1, Lg1/I;->J:I

    const v0, 0x3ffffff

    and-int/2addr p1, v0

    iget-object v1, p0, Lp1/a;->a:LF0/A;

    iget-object v2, v1, LF0/A;->J:Ljava/lang/Object;

    check-cast v2, [J

    iget v1, v1, LF0/A;->I:I

    const/4 v3, 0x0

    :goto_0
    array-length v4, v2

    add-int/lit8 v4, v4, -0x2

    if-ge v3, v4, :cond_1

    if-ge v3, v1, :cond_1

    add-int/lit8 v4, v3, 0x2

    aget-wide v5, v2, v4

    long-to-int v7, v5

    and-int/2addr v7, v0

    if-ne v7, p1, :cond_0

    const-wide/high16 v0, 0x2000000000000000L

    or-long/2addr v0, v5

    aput-wide v0, v2, v4

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x3

    goto :goto_0

    :cond_1
    :goto_1
    invoke-virtual {p0}, Lp1/a;->k()V

    return-void
.end method

.method public final f(Lg1/I;)V
    .locals 5

    invoke-static {p1}, Lp1/a;->h(Lg1/I;)J

    move-result-wide v0

    invoke-static {v0, v1}, LP3/g0;->b(J)Z

    move-result v2

    if-eqz v2, :cond_1

    iput-wide v0, p1, Lg1/I;->M:J

    const/4 v0, 0x0

    iput-boolean v0, p1, Lg1/I;->N:Z

    invoke-virtual {p1}, Lg1/I;->y()Lx0/b;

    move-result-object v1

    iget-object v2, v1, Lx0/b;->I:[Ljava/lang/Object;

    iget v1, v1, Lx0/b;->K:I

    move v3, v0

    :goto_0
    if-ge v3, v1, :cond_0

    aget-object v4, v2, v3

    check-cast v4, Lg1/I;

    invoke-virtual {p0, v4, v0}, Lp1/a;->g(Lg1/I;Z)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Lp1/a;->e(Lg1/I;)V

    goto :goto_1

    :cond_1
    invoke-virtual {p0, p1}, Lp1/a;->d(Lg1/I;)V

    :goto_1
    return-void
.end method

.method public final g(Lg1/I;Z)V
    .locals 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v1, Lg1/I;->n0:Lg1/M;

    iget-object v2, v2, Lg1/M;->p:Lg1/a0;

    invoke-virtual {v2}, Lg1/a0;->F0()I

    move-result v3

    invoke-virtual {v2}, Lg1/a0;->C0()I

    move-result v2

    iget-wide v4, v1, Lg1/I;->K:J

    iget-wide v6, v1, Lg1/I;->L:J

    const/16 v8, 0x20

    shr-long v9, v6, v8

    long-to-int v9, v9

    const-wide v10, 0xffffffffL

    and-long/2addr v6, v10

    long-to-int v6, v6

    invoke-static/range {p1 .. p1}, Lp1/a;->i(Lg1/I;)V

    iget-wide v12, v1, Lg1/I;->K:J

    invoke-static {v12, v13}, LP3/g0;->b(J)Z

    move-result v7

    if-nez v7, :cond_0

    invoke-virtual/range {p0 .. p2}, Lp1/a;->c(Lg1/I;Z)V

    return-void

    :cond_0
    int-to-long v14, v3

    shl-long/2addr v14, v8

    move/from16 v16, v9

    int-to-long v8, v2

    and-long/2addr v8, v10

    or-long/2addr v8, v14

    iput-wide v8, v1, Lg1/I;->L:J

    const/16 v7, 0x20

    shr-long v8, v12, v7

    long-to-int v8, v8

    and-long v14, v12, v10

    long-to-int v9, v14

    add-int v14, v8, v3

    add-int v15, v9, v2

    if-nez p2, :cond_1

    invoke-static {v12, v13, v4, v5}, LD1/j;->b(JJ)Z

    move-result v4

    if-eqz v4, :cond_1

    move/from16 v4, v16

    if-ne v4, v3, :cond_1

    if-ne v6, v2, :cond_1

    return-void

    :cond_1
    iget v2, v1, Lg1/I;->J:I

    iget-object v3, v0, Lp1/a;->a:LF0/A;

    if-nez p2, :cond_a

    const v5, 0x3ffffff

    and-int v6, v2, v5

    iget-object v12, v3, LF0/A;->J:Ljava/lang/Object;

    check-cast v12, [J

    iget v13, v3, LF0/A;->I:I

    const/16 v16, 0x0

    move/from16 v7, v16

    :goto_0
    array-length v4, v12

    add-int/lit8 v4, v4, -0x2

    if-ge v7, v4, :cond_a

    if-ge v7, v13, :cond_a

    add-int/lit8 v4, v7, 0x2

    aget-wide v10, v12, v4

    move/from16 v20, v13

    long-to-int v13, v10

    and-int/2addr v13, v5

    if-ne v13, v6, :cond_9

    aget-wide v1, v12, v7

    int-to-long v5, v8

    const/16 v13, 0x20

    shl-long/2addr v5, v13

    move/from16 v21, v14

    int-to-long v13, v9

    const-wide v18, 0xffffffffL

    and-long v13, v13, v18

    or-long/2addr v5, v13

    aput-wide v5, v12, v7

    add-int/lit8 v5, v7, 0x1

    move/from16 v13, v21

    int-to-long v13, v13

    const/16 v6, 0x20

    shl-long/2addr v13, v6

    move/from16 v17, v7

    int-to-long v6, v15

    and-long v6, v6, v18

    or-long/2addr v6, v13

    aput-wide v6, v12, v5

    const-wide/high16 v5, 0x2000000000000000L

    or-long v13, v10, v5

    aput-wide v13, v12, v4

    const/16 v4, 0x20

    shr-long v12, v1, v4

    long-to-int v7, v12

    sub-int/2addr v8, v7

    long-to-int v1, v1

    sub-int/2addr v9, v1

    if-eqz v8, :cond_2

    const/4 v1, 0x1

    goto :goto_1

    :cond_2
    move/from16 v1, v16

    :goto_1
    if-eqz v9, :cond_3

    const/4 v2, 0x1

    goto :goto_2

    :cond_3
    move/from16 v2, v16

    :goto_2
    or-int/2addr v1, v2

    if-eqz v1, :cond_8

    add-int/lit8 v7, v17, 0x3

    const-wide v1, -0xffffffc000001L

    and-long/2addr v10, v1

    const v12, 0x3ffffff

    and-int/2addr v7, v12

    int-to-long v12, v7

    const/16 v7, 0x1a

    shl-long/2addr v12, v7

    or-long/2addr v10, v12

    iget-object v12, v3, LF0/A;->J:Ljava/lang/Object;

    check-cast v12, [J

    iget-object v3, v3, LF0/A;->K:Ljava/lang/Object;

    check-cast v3, [J

    aput-wide v10, v3, v16

    const/4 v10, 0x1

    :goto_3
    if-lez v10, :cond_8

    add-int/lit8 v10, v10, -0x1

    aget-wide v13, v3, v10

    long-to-int v11, v13

    const v15, 0x3ffffff

    and-int/2addr v11, v15

    shr-long v1, v13, v7

    long-to-int v1, v1

    and-int/2addr v1, v15

    const/16 v2, 0x34

    shr-long/2addr v13, v2

    long-to-int v13, v13

    const/16 v14, 0x1ff

    and-int/2addr v13, v14

    if-ne v13, v14, :cond_4

    array-length v13, v12

    goto :goto_4

    :cond_4
    add-int/2addr v13, v1

    :goto_4
    if-ltz v1, :cond_8

    :goto_5
    array-length v15, v12

    add-int/lit8 v15, v15, -0x2

    if-ge v1, v15, :cond_7

    if-ge v1, v13, :cond_7

    add-int/lit8 v15, v1, 0x2

    aget-wide v16, v12, v15

    move-object/from16 p1, v3

    shr-long v2, v16, v7

    long-to-int v2, v2

    const v3, 0x3ffffff

    and-int/2addr v2, v3

    if-ne v2, v11, :cond_6

    aget-wide v2, v12, v1

    add-int/lit8 v23, v1, 0x1

    move/from16 v25, v15

    aget-wide v14, v12, v23

    const/16 v4, 0x20

    shr-long v5, v2, v4

    long-to-int v5, v5

    add-int/2addr v5, v8

    long-to-int v2, v2

    add-int/2addr v2, v9

    int-to-long v5, v5

    shl-long/2addr v5, v4

    int-to-long v2, v2

    const-wide v18, 0xffffffffL

    and-long v2, v2, v18

    or-long/2addr v2, v5

    aput-wide v2, v12, v1

    shr-long v2, v14, v4

    long-to-int v2, v2

    add-int/2addr v2, v8

    long-to-int v3, v14

    add-int/2addr v3, v9

    int-to-long v5, v2

    shl-long/2addr v5, v4

    int-to-long v2, v3

    and-long v2, v2, v18

    or-long/2addr v2, v5

    aput-wide v2, v12, v23

    const-wide/high16 v2, 0x2000000000000000L

    or-long v5, v16, v2

    aput-wide v5, v12, v25

    const/16 v5, 0x34

    shr-long v14, v16, v5

    long-to-int v6, v14

    const/16 v14, 0x1ff

    and-int/2addr v6, v14

    if-lez v6, :cond_5

    add-int/lit8 v6, v10, 0x1

    add-int/lit8 v15, v1, 0x3

    const-wide v20, -0xffffffc000001L

    and-long v16, v16, v20

    const v22, 0x3ffffff

    and-int v15, v15, v22

    int-to-long v2, v15

    shl-long/2addr v2, v7

    or-long v2, v16, v2

    aput-wide v2, p1, v10

    move v10, v6

    goto :goto_7

    :cond_5
    :goto_6
    const-wide v20, -0xffffffc000001L

    const v22, 0x3ffffff

    goto :goto_7

    :cond_6
    const/16 v4, 0x20

    const/16 v5, 0x34

    const-wide v18, 0xffffffffL

    goto :goto_6

    :goto_7
    add-int/lit8 v1, v1, 0x3

    move-object/from16 v3, p1

    move v2, v5

    const-wide/high16 v5, 0x2000000000000000L

    goto/16 :goto_5

    :cond_7
    move-object/from16 p1, v3

    const/16 v4, 0x20

    const-wide v18, 0xffffffffL

    const-wide v20, -0xffffffc000001L

    const v22, 0x3ffffff

    move-object/from16 v3, p1

    move-wide/from16 v1, v20

    const-wide/high16 v5, 0x2000000000000000L

    goto/16 :goto_3

    :cond_8
    :goto_8
    const/4 v1, 0x1

    goto :goto_b

    :cond_9
    move/from16 v22, v5

    move/from16 v17, v7

    move v13, v14

    const/16 v4, 0x20

    const-wide v18, 0xffffffffL

    add-int/lit8 v7, v17, 0x3

    move-wide/from16 v10, v18

    move/from16 v13, v20

    goto/16 :goto_0

    :cond_a
    move v13, v14

    invoke-virtual/range {p1 .. p1}, Lg1/I;->u()Lg1/I;

    move-result-object v4

    if-eqz v4, :cond_b

    iget v4, v4, Lg1/I;->J:I

    :goto_9
    move/from16 v23, v4

    goto :goto_a

    :cond_b
    const/4 v4, -0x1

    goto :goto_9

    :goto_a
    iget-object v1, v1, Lg1/I;->m0:Lg1/f0;

    const/16 v4, 0x400

    invoke-virtual {v1, v4}, Lg1/f0;->d(I)Z

    move-result v24

    const/16 v4, 0x10

    invoke-virtual {v1, v4}, Lg1/f0;->d(I)Z

    move-result v25

    move-object/from16 v17, v3

    move/from16 v18, v2

    move/from16 v19, v8

    move/from16 v20, v9

    move/from16 v21, v13

    move/from16 v22, v15

    invoke-virtual/range {v17 .. v25}, LF0/A;->f(IIIIIIZZ)V

    goto :goto_8

    :goto_b
    iput-boolean v1, v0, Lp1/a;->d:Z

    return-void
.end method

.method public final j(Lg1/I;)V
    .locals 8

    iget p1, p1, Lg1/I;->J:I

    const v0, 0x3ffffff

    and-int/2addr p1, v0

    iget-object v1, p0, Lp1/a;->a:LF0/A;

    iget-object v2, v1, LF0/A;->J:Ljava/lang/Object;

    check-cast v2, [J

    iget v1, v1, LF0/A;->I:I

    const/4 v3, 0x0

    :goto_0
    array-length v4, v2

    add-int/lit8 v4, v4, -0x2

    const/4 v5, 0x1

    if-ge v3, v4, :cond_1

    if-ge v3, v1, :cond_1

    add-int/lit8 v4, v3, 0x2

    aget-wide v6, v2, v4

    long-to-int v6, v6

    and-int/2addr v6, v0

    if-ne v6, p1, :cond_0

    const-wide/16 v0, -0x1

    aput-wide v0, v2, v3

    add-int/2addr v3, v5

    aput-wide v0, v2, v3

    const-wide v0, 0x1fffffffffffffffL

    aput-wide v0, v2, v4

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x3

    goto :goto_0

    :cond_1
    :goto_1
    iput-boolean v5, p0, Lp1/a;->d:Z

    iput-boolean v5, p0, Lp1/a;->f:Z

    return-void
.end method

.method public final k()V
    .locals 6

    iget-object v0, p0, Lp1/a;->g:LG1/a;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lp1/a;->b:Lp1/b;

    iget-wide v2, v2, Lp1/b;->b:J

    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-gez v4, :cond_1

    if-eqz v1, :cond_1

    return-void

    :cond_1
    iget-wide v4, p0, Lp1/a;->h:J

    cmp-long v4, v4, v2

    if-nez v4, :cond_2

    if-eqz v1, :cond_2

    return-void

    :cond_2
    if-eqz v0, :cond_3

    sget-object v1, LH0/b;->a:Landroid/os/Handler;

    sget-object v1, LH0/b;->a:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_3
    sget-object v0, LH0/b;->a:Landroid/os/Handler;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const/16 v4, 0x10

    int-to-long v4, v4

    add-long/2addr v4, v0

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    iput-wide v2, p0, Lp1/a;->h:J

    sub-long/2addr v2, v0

    new-instance v0, LG1/a;

    iget-object v1, p0, Lp1/a;->i:LH1/G;

    const/16 v4, 0x9

    invoke-direct {v0, v4, v1}, LG1/a;-><init>(ILjava/lang/Object;)V

    sget-object v1, LH0/b;->a:Landroid/os/Handler;

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    iput-object v0, p0, Lp1/a;->g:LG1/a;

    return-void
.end method
