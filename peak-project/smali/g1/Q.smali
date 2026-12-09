.class public abstract Lg1/Q;
.super Le1/X;
.source "SourceFile"

# interfaces
.implements Lg1/c0;
.implements Le1/N;


# instance fields
.field public N:Lg1/N;

.field public O:LK4/c;

.field public P:Lg1/w0;

.field public Q:Z

.field public R:Z

.field public S:Z

.field public final T:Le1/I;

.field public U:Lg1/A0;

.field public V:LO/L;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Le1/X;-><init>()V

    new-instance v0, Le1/I;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0}, Le1/I;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, Lg1/Q;->T:Le1/I;

    return-void
.end method

.method public static f1(Lg1/j0;)V
    .locals 1

    iget-object v0, p0, Lg1/j0;->X:Lg1/j0;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lg1/j0;->W:Lg1/I;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-object p0, p0, Lg1/j0;->W:Lg1/I;

    invoke-static {v0, p0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object p0, p0, Lg1/I;->n0:Lg1/M;

    iget-object p0, p0, Lg1/M;->p:Lg1/a0;

    iget-object p0, p0, Lg1/a0;->g0:Lg1/J;

    invoke-virtual {p0}, Lg1/J;->f()V

    goto :goto_1

    :cond_1
    iget-object p0, p0, Lg1/I;->n0:Lg1/M;

    iget-object p0, p0, Lg1/M;->p:Lg1/a0;

    invoke-virtual {p0}, Lg1/a0;->G()Lg1/a;

    move-result-object p0

    if-eqz p0, :cond_2

    check-cast p0, Lg1/a0;

    iget-object p0, p0, Lg1/a0;->g0:Lg1/J;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lg1/J;->f()V

    :cond_2
    :goto_1
    return-void
.end method


# virtual methods
.method public final A0(Le1/l;)I
    .locals 4

    invoke-virtual {p0}, Lg1/Q;->Z0()Z

    move-result v0

    const/high16 v1, -0x80000000

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p0, p1}, Lg1/Q;->Q0(Le1/l;)I

    move-result p1

    if-ne p1, v1, :cond_1

    return v1

    :cond_1
    iget-wide v0, p0, Le1/X;->M:J

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    long-to-int v0, v0

    add-int/2addr p1, v0

    return p1
.end method

.method public final P0(Lg1/I;Le1/n;)V
    .locals 30

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    iget-object v2, v0, Lg1/Q;->V:LO/L;

    const-wide/16 v5, 0xff

    const/4 v7, 0x7

    const-wide v8, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    const/16 v10, 0x8

    if-eqz v2, :cond_a

    iget-object v12, v2, LO/L;->c:[Ljava/lang/Object;

    iget-object v2, v2, LO/L;->a:[J

    array-length v13, v2

    add-int/lit8 v13, v13, -0x2

    if-ltz v13, :cond_a

    move-object/from16 v16, v12

    const/4 v14, 0x0

    :goto_0
    aget-wide v11, v2, v14

    not-long v3, v11

    shl-long/2addr v3, v7

    and-long/2addr v3, v11

    and-long/2addr v3, v8

    cmp-long v3, v3, v8

    if-eqz v3, :cond_9

    sub-int v3, v14, v13

    not-int v3, v3

    ushr-int/lit8 v3, v3, 0x1f

    rsub-int/lit8 v3, v3, 0x8

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v3, :cond_8

    and-long v19, v11, v5

    const-wide/16 v17, 0x80

    cmp-long v19, v19, v17

    if-gez v19, :cond_7

    shl-int/lit8 v19, v14, 0x3

    add-int v19, v19, v4

    aget-object v19, v16, v19

    move-object/from16 v15, v19

    check-cast v15, LO/M;

    iget-object v5, v15, LO/M;->b:[Ljava/lang/Object;

    iget-object v6, v15, LO/M;->a:[J

    array-length v10, v6

    add-int/lit8 v10, v10, -0x2

    move-object v9, v2

    if-ltz v10, :cond_5

    const/4 v8, 0x0

    :goto_2
    aget-wide v1, v6, v8

    move/from16 v25, v13

    move/from16 v26, v14

    not-long v13, v1

    shl-long/2addr v13, v7

    and-long/2addr v13, v1

    const-wide v23, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long v13, v13, v23

    cmp-long v13, v13, v23

    if-eqz v13, :cond_4

    sub-int v13, v8, v10

    not-int v13, v13

    ushr-int/lit8 v13, v13, 0x1f

    const/16 v14, 0x8

    rsub-int/lit8 v13, v13, 0x8

    const/4 v14, 0x0

    :goto_3
    if-ge v14, v13, :cond_3

    const-wide/16 v21, 0xff

    and-long v27, v1, v21

    const-wide/16 v17, 0x80

    cmp-long v27, v27, v17

    if-gez v27, :cond_2

    shl-int/lit8 v27, v8, 0x3

    add-int v7, v27, v14

    aget-object v27, v5, v7

    check-cast v27, Lg1/I0;

    invoke-virtual/range {v27 .. v27}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v27

    check-cast v27, Lg1/I;

    move-object/from16 v29, v5

    if-eqz v27, :cond_0

    invoke-virtual/range {v27 .. v27}, Lg1/I;->H()Z

    move-result v5

    move-object/from16 v27, v6

    const/4 v6, 0x1

    if-ne v5, v6, :cond_1

    goto :goto_4

    :cond_0
    move-object/from16 v27, v6

    :cond_1
    invoke-virtual {v15, v7}, LO/M;->m(I)V

    :goto_4
    const/16 v5, 0x8

    goto :goto_5

    :cond_2
    move-object/from16 v29, v5

    move-object/from16 v27, v6

    goto :goto_4

    :goto_5
    shr-long/2addr v1, v5

    add-int/lit8 v14, v14, 0x1

    move-object/from16 v6, v27

    move-object/from16 v5, v29

    const/4 v7, 0x7

    goto :goto_3

    :cond_3
    move-object/from16 v29, v5

    move-object/from16 v27, v6

    const/16 v5, 0x8

    if-ne v13, v5, :cond_6

    goto :goto_6

    :cond_4
    move-object/from16 v29, v5

    move-object/from16 v27, v6

    :goto_6
    if-eq v8, v10, :cond_6

    add-int/lit8 v8, v8, 0x1

    move/from16 v13, v25

    move/from16 v14, v26

    move-object/from16 v6, v27

    move-object/from16 v5, v29

    const/4 v7, 0x7

    goto :goto_2

    :cond_5
    move/from16 v25, v13

    move/from16 v26, v14

    :cond_6
    const/16 v1, 0x8

    goto :goto_7

    :cond_7
    move-object v9, v2

    move/from16 v25, v13

    move/from16 v26, v14

    move v1, v10

    :goto_7
    shr-long/2addr v11, v1

    add-int/lit8 v4, v4, 0x1

    move v10, v1

    move-object v2, v9

    move/from16 v13, v25

    move/from16 v14, v26

    const-wide/16 v5, 0xff

    const/4 v7, 0x7

    const-wide v8, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    move-object/from16 v1, p2

    goto/16 :goto_1

    :cond_8
    move-object v9, v2

    move v1, v10

    move/from16 v25, v13

    move/from16 v26, v14

    if-ne v3, v1, :cond_a

    move/from16 v13, v25

    move/from16 v11, v26

    goto :goto_8

    :cond_9
    move-object v9, v2

    move v11, v14

    :goto_8
    if-eq v11, v13, :cond_a

    add-int/lit8 v14, v11, 0x1

    move-object/from16 v1, p2

    move-object v2, v9

    const-wide/16 v5, 0xff

    const/4 v7, 0x7

    const-wide v8, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    const/16 v10, 0x8

    goto/16 :goto_0

    :cond_a
    iget-object v1, v0, Lg1/Q;->V:LO/L;

    if-eqz v1, :cond_e

    iget-object v2, v1, LO/L;->a:[J

    array-length v3, v2

    add-int/lit8 v3, v3, -0x2

    if-ltz v3, :cond_e

    const/4 v4, 0x0

    :goto_9
    aget-wide v5, v2, v4

    not-long v7, v5

    const/4 v9, 0x7

    shl-long/2addr v7, v9

    and-long/2addr v7, v5

    const-wide v10, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v7, v10

    cmp-long v7, v7, v10

    if-eqz v7, :cond_d

    sub-int v7, v4, v3

    not-int v7, v7

    ushr-int/lit8 v7, v7, 0x1f

    const/16 v8, 0x8

    rsub-int/lit8 v7, v7, 0x8

    const/4 v8, 0x0

    :goto_a
    if-ge v8, v7, :cond_c

    const-wide/16 v12, 0xff

    and-long v14, v5, v12

    const-wide/16 v16, 0x80

    cmp-long v14, v14, v16

    if-gez v14, :cond_b

    shl-int/lit8 v14, v4, 0x3

    add-int/2addr v14, v8

    iget-object v15, v1, LO/L;->b:[Ljava/lang/Object;

    aget-object v15, v15, v14

    iget-object v9, v1, LO/L;->c:[Ljava/lang/Object;

    aget-object v9, v9, v14

    check-cast v9, LO/M;

    check-cast v15, Le1/n;

    invoke-virtual {v9}, LO/M;->g()Z

    move-result v9

    if-eqz v9, :cond_b

    invoke-virtual {v1, v14}, LO/L;->l(I)Ljava/lang/Object;

    :cond_b
    const/16 v9, 0x8

    shr-long/2addr v5, v9

    add-int/lit8 v8, v8, 0x1

    const/4 v9, 0x7

    goto :goto_a

    :cond_c
    const/16 v9, 0x8

    const-wide/16 v12, 0xff

    const-wide/16 v16, 0x80

    if-ne v7, v9, :cond_e

    goto :goto_b

    :cond_d
    const/16 v9, 0x8

    const-wide/16 v12, 0xff

    const-wide/16 v16, 0x80

    :goto_b
    if-eq v4, v3, :cond_e

    add-int/lit8 v4, v4, 0x1

    goto :goto_9

    :cond_e
    iget-object v1, v0, Lg1/Q;->V:LO/L;

    if-nez v1, :cond_f

    new-instance v1, LO/L;

    invoke-direct {v1}, LO/L;-><init>()V

    iput-object v1, v0, Lg1/Q;->V:LO/L;

    :cond_f
    move-object/from16 v2, p2

    invoke-virtual {v1, v2}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_10

    new-instance v3, LO/M;

    invoke-direct {v3}, LO/M;-><init>()V

    invoke-virtual {v1, v2, v3}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_10
    check-cast v3, LO/M;

    new-instance v1, Lg1/I0;

    move-object/from16 v2, p1

    invoke-direct {v1, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v3, v1}, LO/M;->k(Ljava/lang/Object;)V

    return-void
.end method

.method public abstract Q0(Le1/l;)I
.end method

.method public final T0(Lg1/w0;JJ)V
    .locals 24

    move-object/from16 v7, p0

    iget-object v8, v7, Lg1/Q;->V:LO/L;

    iget-object v0, v7, Lg1/Q;->U:Lg1/A0;

    if-nez v0, :cond_0

    new-instance v0, Lg1/A0;

    invoke-direct {v0}, Lg1/A0;-><init>()V

    iput-object v0, v7, Lg1/Q;->U:Lg1/A0;

    :cond_0
    move-object v9, v0

    invoke-virtual/range {p0 .. p0}, Lg1/Q;->a1()Lg1/I;

    move-result-object v0

    iget-object v0, v0, Lg1/I;->U:Lh1/v;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lh1/v;->getSnapshotObserver()Lg1/u0;

    move-result-object v10

    if-eqz v10, :cond_1

    sget-object v11, Lg1/e;->K:Lg1/e;

    new-instance v12, Lg1/O;

    move-object v0, v12

    move-object/from16 v1, p0

    move-wide/from16 v2, p2

    move-wide/from16 v4, p4

    move-object/from16 v6, p1

    invoke-direct/range {v0 .. v6}, Lg1/O;-><init>(Lg1/Q;JJLg1/w0;)V

    move-object/from16 v0, p1

    invoke-virtual {v10, v0, v11, v12}, Lg1/u0;->a(Lg1/t0;LK4/c;LK4/a;)V

    :cond_1
    invoke-virtual/range {p0 .. p0}, Lg1/Q;->c0()Z

    move-result v0

    iget v1, v9, Lg1/A0;->a:I

    const/4 v3, 0x0

    :goto_0
    iget-object v4, v9, Lg1/A0;->e:Ljava/lang/Object;

    check-cast v4, LO/M;

    iget-object v5, v9, Lg1/A0;->f:Ljava/lang/Object;

    check-cast v5, LO/M;

    if-ge v3, v1, :cond_4

    iget-object v6, v9, Lg1/A0;->d:Ljava/lang/Object;

    check-cast v6, [B

    aget-byte v6, v6, v3

    const/4 v10, 0x3

    if-ne v6, v10, :cond_2

    iget-object v4, v9, Lg1/A0;->b:Ljava/lang/Object;

    check-cast v4, [Le1/n;

    aget-object v4, v4, v3

    invoke-static {v4}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v5, v4}, LO/M;->k(Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    if-eqz v6, :cond_3

    if-eqz v8, :cond_3

    iget-object v5, v9, Lg1/A0;->b:Ljava/lang/Object;

    check-cast v5, [Le1/n;

    aget-object v5, v5, v3

    invoke-static {v5}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v8, v5}, LO/L;->k(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, LO/M;

    if-eqz v5, :cond_3

    invoke-virtual {v4, v5}, LO/M;->j(LO/M;)V

    :cond_3
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    iget v1, v9, Lg1/A0;->a:I

    const/4 v3, 0x0

    const/4 v6, 0x0

    :goto_2
    const/4 v8, 0x2

    if-ge v3, v1, :cond_7

    iget-object v10, v9, Lg1/A0;->d:Ljava/lang/Object;

    check-cast v10, [B

    aget-byte v11, v10, v3

    if-ne v11, v8, :cond_5

    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    :cond_5
    if-lez v6, :cond_6

    sub-int v11, v3, v6

    iget-object v12, v9, Lg1/A0;->b:Ljava/lang/Object;

    check-cast v12, [Le1/n;

    aget-object v13, v12, v3

    aput-object v13, v12, v11

    :cond_6
    :goto_3
    aput-byte v8, v10, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_7
    iget v1, v9, Lg1/A0;->a:I

    sub-int v3, v1, v6

    :goto_4
    const/4 v10, 0x0

    if-ge v3, v1, :cond_8

    iget-object v11, v9, Lg1/A0;->b:Ljava/lang/Object;

    check-cast v11, [Le1/n;

    aput-object v10, v11, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_8
    iget v1, v9, Lg1/A0;->a:I

    sub-int/2addr v1, v6

    iput v1, v9, Lg1/A0;->a:I

    invoke-virtual/range {p0 .. p0}, Lg1/Q;->c1()Lg1/Q;

    move-result-object v1

    iget-object v3, v5, LO/M;->b:[Ljava/lang/Object;

    iget-object v6, v5, LO/M;->a:[J

    array-length v9, v6

    sub-int/2addr v9, v8

    const/4 v15, 0x7

    const-wide v16, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    const/16 v10, 0x8

    if-ltz v9, :cond_11

    const/4 v2, 0x0

    :goto_5
    aget-wide v11, v6, v2

    not-long v13, v11

    shl-long/2addr v13, v15

    and-long/2addr v13, v11

    and-long v13, v13, v16

    cmp-long v13, v13, v16

    if-eqz v13, :cond_10

    sub-int v13, v2, v9

    not-int v13, v13

    ushr-int/lit8 v13, v13, 0x1f

    rsub-int/lit8 v13, v13, 0x8

    const/4 v14, 0x0

    :goto_6
    if-ge v14, v13, :cond_f

    const-wide/16 v18, 0xff

    and-long v20, v11, v18

    const-wide/16 v22, 0x80

    cmp-long v20, v20, v22

    if-gez v20, :cond_e

    shl-int/lit8 v20, v2, 0x3

    add-int v20, v20, v14

    aget-object v20, v3, v20

    move-object/from16 v15, v20

    check-cast v15, Le1/n;

    if-nez v1, :cond_9

    move-object v8, v7

    goto :goto_7

    :cond_9
    move-object v8, v1

    :goto_7
    move-object/from16 v22, v1

    move-object v10, v8

    :goto_8
    iget-object v1, v10, Lg1/Q;->U:Lg1/A0;

    if-eqz v1, :cond_a

    iget-object v1, v1, Lg1/A0;->b:Ljava/lang/Object;

    check-cast v1, [Le1/n;

    invoke-static {v1, v15}, Ly4/k;->p([Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v1

    if-ltz v1, :cond_a

    goto :goto_9

    :cond_a
    invoke-virtual {v10}, Lg1/Q;->c1()Lg1/Q;

    move-result-object v1

    if-nez v1, :cond_d

    :goto_9
    iget-object v1, v10, Lg1/Q;->V:LO/L;

    if-eqz v1, :cond_b

    invoke-virtual {v1, v15}, LO/L;->k(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LO/M;

    goto :goto_a

    :cond_b
    const/4 v1, 0x0

    :goto_a
    if-eqz v1, :cond_c

    invoke-virtual {v8, v1}, Lg1/Q;->g1(LO/M;)V

    :cond_c
    const/16 v1, 0x8

    goto :goto_b

    :cond_d
    move-object v10, v1

    goto :goto_8

    :cond_e
    move-object/from16 v22, v1

    move v1, v10

    :goto_b
    shr-long/2addr v11, v1

    add-int/lit8 v14, v14, 0x1

    move v10, v1

    move-object/from16 v1, v22

    const/4 v8, 0x2

    const/4 v15, 0x7

    goto :goto_6

    :cond_f
    move-object/from16 v22, v1

    move v1, v10

    if-ne v13, v1, :cond_11

    goto :goto_c

    :cond_10
    move-object/from16 v22, v1

    :goto_c
    if-eq v2, v9, :cond_11

    add-int/lit8 v2, v2, 0x1

    move-object/from16 v1, v22

    const/4 v8, 0x2

    const/16 v10, 0x8

    const/4 v15, 0x7

    goto :goto_5

    :cond_11
    invoke-virtual {v5}, LO/M;->b()V

    iget-object v1, v4, LO/M;->b:[Ljava/lang/Object;

    iget-object v2, v4, LO/M;->a:[J

    array-length v3, v2

    const/4 v5, 0x2

    sub-int/2addr v3, v5

    if-ltz v3, :cond_16

    const/4 v5, 0x0

    :goto_d
    aget-wide v8, v2, v5

    not-long v10, v8

    const/4 v6, 0x7

    shl-long/2addr v10, v6

    and-long/2addr v10, v8

    and-long v10, v10, v16

    cmp-long v10, v10, v16

    if-eqz v10, :cond_15

    sub-int v10, v5, v3

    not-int v10, v10

    ushr-int/lit8 v10, v10, 0x1f

    const/16 v11, 0x8

    rsub-int/lit8 v10, v10, 0x8

    const/4 v11, 0x0

    :goto_e
    if-ge v11, v10, :cond_14

    const-wide/16 v12, 0xff

    and-long v14, v8, v12

    const-wide/16 v18, 0x80

    cmp-long v14, v14, v18

    if-gez v14, :cond_13

    shl-int/lit8 v14, v5, 0x3

    add-int/2addr v14, v11

    aget-object v14, v1, v14

    check-cast v14, Lg1/I0;

    invoke-virtual {v14}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lg1/I;

    if-eqz v14, :cond_13

    if-eqz v0, :cond_12

    const/4 v15, 0x0

    invoke-virtual {v14, v15}, Lg1/I;->U(Z)V

    goto :goto_f

    :cond_12
    const/4 v15, 0x0

    invoke-virtual {v14, v15}, Lg1/I;->W(Z)V

    :goto_f
    const/16 v14, 0x8

    goto :goto_10

    :cond_13
    const/4 v15, 0x0

    goto :goto_f

    :goto_10
    shr-long/2addr v8, v14

    add-int/lit8 v11, v11, 0x1

    goto :goto_e

    :cond_14
    const-wide/16 v12, 0xff

    const/16 v14, 0x8

    const/4 v15, 0x0

    const-wide/16 v18, 0x80

    if-ne v10, v14, :cond_16

    goto :goto_11

    :cond_15
    const-wide/16 v12, 0xff

    const/16 v14, 0x8

    const/4 v15, 0x0

    const-wide/16 v18, 0x80

    :goto_11
    if-eq v5, v3, :cond_16

    add-int/lit8 v5, v5, 0x1

    goto :goto_d

    :cond_16
    invoke-virtual {v4}, LO/M;->b()V

    return-void
.end method

.method public final V0(Le1/M;)V
    .locals 14

    iget-object v0, p0, Lg1/Q;->V:LO/L;

    iget-boolean v1, p0, Lg1/Q;->S:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    invoke-interface {p1}, Le1/M;->e()LK4/c;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_5

    if-eqz v0, :cond_b

    iget-object p1, v0, LO/L;->c:[Ljava/lang/Object;

    iget-object v1, v0, LO/L;->a:[J

    array-length v3, v1

    add-int/lit8 v3, v3, -0x2

    if-ltz v3, :cond_4

    move v4, v2

    :goto_0
    aget-wide v5, v1, v4

    not-long v7, v5

    const/4 v9, 0x7

    shl-long/2addr v7, v9

    and-long/2addr v7, v5

    const-wide v9, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v7, v9

    cmp-long v7, v7, v9

    if-eqz v7, :cond_3

    sub-int v7, v4, v3

    not-int v7, v7

    ushr-int/lit8 v7, v7, 0x1f

    const/16 v8, 0x8

    rsub-int/lit8 v7, v7, 0x8

    move v9, v2

    :goto_1
    if-ge v9, v7, :cond_2

    const-wide/16 v10, 0xff

    and-long/2addr v10, v5

    const-wide/16 v12, 0x80

    cmp-long v10, v10, v12

    if-gez v10, :cond_1

    shl-int/lit8 v10, v4, 0x3

    add-int/2addr v10, v9

    aget-object v10, p1, v10

    check-cast v10, LO/M;

    invoke-virtual {p0, v10}, Lg1/Q;->g1(LO/M;)V

    :cond_1
    shr-long/2addr v5, v8

    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_2
    if-ne v7, v8, :cond_4

    :cond_3
    if-eq v4, v3, :cond_4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_4
    invoke-virtual {v0}, LO/L;->a()V

    goto/16 :goto_6

    :cond_5
    iget-object v0, p0, Lg1/Q;->O:LK4/c;

    const/4 v3, 0x1

    if-eq v0, v1, :cond_6

    move v0, v3

    goto :goto_2

    :cond_6
    move v0, v2

    :goto_2
    const-wide/16 v4, 0x0

    if-nez v0, :cond_9

    invoke-virtual {p0}, Lg1/Q;->e1()Lg1/N;

    move-result-object v1

    iget-boolean v1, v1, Lg1/N;->I:Z

    if-eqz v1, :cond_9

    invoke-virtual {p0}, Lg1/Q;->Y0()Le1/v;

    move-result-object v0

    invoke-interface {v0, v4, v5}, Le1/v;->m(J)J

    move-result-wide v4

    invoke-static {v4, v5}, LO3/A;->a(J)J

    move-result-wide v4

    invoke-interface {v0}, Le1/v;->e0()J

    move-result-wide v0

    invoke-virtual {p0}, Lg1/Q;->e1()Lg1/N;

    move-result-object v6

    iget-wide v6, v6, Lg1/N;->J:J

    invoke-static {v4, v5, v6, v7}, LD1/j;->b(JJ)Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-virtual {p0}, Lg1/Q;->e1()Lg1/N;

    move-result-object v6

    iget-wide v6, v6, Lg1/N;->K:J

    invoke-static {v0, v1, v6, v7}, LD1/l;->a(JJ)Z

    move-result v6

    if-nez v6, :cond_8

    :cond_7
    move v2, v3

    :cond_8
    move-wide v3, v4

    move-wide v5, v0

    move v0, v2

    goto :goto_3

    :cond_9
    const-wide v1, 0x7fffffff7fffffffL

    move-wide v5, v4

    move-wide v3, v1

    :goto_3
    if-eqz v0, :cond_b

    iget-object v0, p0, Lg1/Q;->P:Lg1/w0;

    if-eqz v0, :cond_a

    iput-object p1, v0, Lg1/w0;->I:Le1/M;

    :goto_4
    move-object v2, v0

    goto :goto_5

    :cond_a
    new-instance v0, Lg1/w0;

    invoke-direct {v0, p1, p0}, Lg1/w0;-><init>(Le1/M;Lg1/Q;)V

    iput-object v0, p0, Lg1/Q;->P:Lg1/w0;

    goto :goto_4

    :goto_5
    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Lg1/Q;->T0(Lg1/w0;JJ)V

    invoke-interface {p1}, Le1/M;->e()LK4/c;

    move-result-object p1

    iput-object p1, p0, Lg1/Q;->O:LK4/c;

    :cond_b
    :goto_6
    return-void
.end method

.method public abstract W0()Lg1/Q;
.end method

.method public abstract Y0()Le1/v;
.end method

.method public abstract Z0()Z
.end method

.method public final a0(Z)V
    .locals 4

    invoke-virtual {p0}, Lg1/Q;->c1()Lg1/Q;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lg1/Q;->a1()Lg1/I;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    invoke-virtual {p0}, Lg1/Q;->a1()Lg1/I;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iput-boolean p1, p0, Lg1/Q;->Q:Z

    goto :goto_2

    :cond_1
    if-eqz v0, :cond_2

    iget-object v2, v0, Lg1/I;->n0:Lg1/M;

    iget-object v2, v2, Lg1/M;->d:Lg1/E;

    goto :goto_1

    :cond_2
    move-object v2, v1

    :goto_1
    sget-object v3, Lg1/E;->K:Lg1/E;

    if-eq v2, v3, :cond_4

    if-eqz v0, :cond_3

    iget-object v0, v0, Lg1/I;->n0:Lg1/M;

    iget-object v1, v0, Lg1/M;->d:Lg1/E;

    :cond_3
    sget-object v0, Lg1/E;->L:Lg1/E;

    if-ne v1, v0, :cond_5

    :cond_4
    iput-boolean p1, p0, Lg1/Q;->Q:Z

    :cond_5
    :goto_2
    return-void
.end method

.method public abstract a1()Lg1/I;
.end method

.method public abstract b1()Le1/M;
.end method

.method public c0()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public abstract c1()Lg1/Q;
.end method

.method public abstract d1()J
.end method

.method public final e1()Lg1/N;
    .locals 1

    iget-object v0, p0, Lg1/Q;->N:Lg1/N;

    if-nez v0, :cond_0

    new-instance v0, Lg1/N;

    invoke-direct {v0, p0}, Lg1/N;-><init>(Lg1/Q;)V

    iput-object v0, p0, Lg1/Q;->N:Lg1/N;

    :cond_0
    return-object v0
.end method

.method public final g1(LO/M;)V
    .locals 13

    iget-object v0, p1, LO/M;->b:[Ljava/lang/Object;

    iget-object p1, p1, LO/M;->a:[J

    array-length v1, p1

    add-int/lit8 v1, v1, -0x2

    if-ltz v1, :cond_4

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    aget-wide v4, p1, v3

    not-long v6, v4

    const/4 v8, 0x7

    shl-long/2addr v6, v8

    and-long/2addr v6, v4

    const-wide v8, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v6, v8

    cmp-long v6, v6, v8

    if-eqz v6, :cond_3

    sub-int v6, v3, v1

    not-int v6, v6

    ushr-int/lit8 v6, v6, 0x1f

    const/16 v7, 0x8

    rsub-int/lit8 v6, v6, 0x8

    move v8, v2

    :goto_1
    if-ge v8, v6, :cond_2

    const-wide/16 v9, 0xff

    and-long/2addr v9, v4

    const-wide/16 v11, 0x80

    cmp-long v9, v9, v11

    if-gez v9, :cond_1

    shl-int/lit8 v9, v3, 0x3

    add-int/2addr v9, v8

    aget-object v9, v0, v9

    check-cast v9, Lg1/I0;

    invoke-virtual {v9}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lg1/I;

    if-eqz v9, :cond_1

    invoke-virtual {p0}, Lg1/Q;->c0()Z

    move-result v10

    if-eqz v10, :cond_0

    invoke-virtual {v9, v2}, Lg1/I;->U(Z)V

    goto :goto_2

    :cond_0
    invoke-virtual {v9, v2}, Lg1/I;->W(Z)V

    :cond_1
    :goto_2
    shr-long/2addr v4, v7

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_2
    if-ne v6, v7, :cond_4

    :cond_3
    if-eq v3, v1, :cond_4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method public abstract h1()V
.end method

.method public final s0(IILjava/util/Map;LK4/c;LK4/c;)Le1/M;
    .locals 8

    const/high16 v0, -0x1000000

    and-int v1, p1, v0

    if-nez v1, :cond_0

    and-int/2addr v0, p2

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Size("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " x "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ") is out of range. Each dimension must be between 0 and 16777215."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :goto_0
    new-instance v0, Lg1/P;

    move-object v1, v0

    move v2, p1

    move v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object v7, p0

    invoke-direct/range {v1 .. v7}, Lg1/P;-><init>(IILjava/util/Map;LK4/c;LK4/c;Lg1/Q;)V

    return-object v0
.end method
