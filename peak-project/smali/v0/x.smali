.class public final Lv0/x;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv0/t;


# instance fields
.field public final I:Lv0/u;

.field public final J:Lg1/H0;

.field public final K:Ljava/util/concurrent/atomic/AtomicReference;

.field public final L:Ljava/lang/Object;

.field public final M:LO/O;

.field public final N:Lv0/C0;

.field public final O:LO/L;

.field public final P:LO/M;

.field public final Q:LO/M;

.field public final R:LO/L;

.field public final S:Lw0/a;

.field public final T:Lw0/a;

.field public final U:LO/L;

.field public V:LO/L;

.field public W:Z

.field public X:LD/c;

.field public Y:Lv0/i0;

.field public Z:Lv0/x;

.field public a0:I

.field public final b0:LV/H0;

.field public final c0:LD0/n;

.field public final d0:Lv0/r;

.field public e0:I


# direct methods
.method public constructor <init>(Lv0/u;Lg1/H0;)V
    .locals 10

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv0/x;->I:Lv0/u;

    iput-object p2, p0, Lv0/x;->J:Lg1/H0;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lv0/x;->K:Ljava/util/concurrent/atomic/AtomicReference;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lv0/x;->L:Ljava/lang/Object;

    new-instance v0, LO/M;

    invoke-direct {v0}, LO/M;-><init>()V

    new-instance v5, LO/O;

    invoke-direct {v5, v0}, LO/O;-><init>(LO/M;)V

    iput-object v5, p0, Lv0/x;->M:LO/O;

    new-instance v4, Lv0/C0;

    invoke-direct {v4}, Lv0/C0;-><init>()V

    invoke-virtual {p1}, Lv0/u;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, LO/y;

    invoke-direct {v0}, LO/y;-><init>()V

    iput-object v0, v4, Lv0/C0;->S:LO/y;

    :cond_0
    invoke-virtual {p1}, Lv0/u;->f()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {v4}, Lv0/C0;->c()V

    :cond_1
    iput-object v4, p0, Lv0/x;->N:Lv0/C0;

    invoke-static {}, LP3/d5;->b()LO/L;

    move-result-object v0

    iput-object v0, p0, Lv0/x;->O:LO/L;

    new-instance v0, LO/M;

    invoke-direct {v0}, LO/M;-><init>()V

    iput-object v0, p0, Lv0/x;->P:LO/M;

    new-instance v0, LO/M;

    invoke-direct {v0}, LO/M;-><init>()V

    iput-object v0, p0, Lv0/x;->Q:LO/M;

    invoke-static {}, LP3/d5;->b()LO/L;

    move-result-object v0

    iput-object v0, p0, Lv0/x;->R:LO/L;

    new-instance v6, Lw0/a;

    invoke-direct {v6}, Lw0/a;-><init>()V

    iput-object v6, p0, Lv0/x;->S:Lw0/a;

    new-instance v7, Lw0/a;

    invoke-direct {v7}, Lw0/a;-><init>()V

    iput-object v7, p0, Lv0/x;->T:Lw0/a;

    invoke-static {}, LP3/d5;->b()LO/L;

    move-result-object v0

    iput-object v0, p0, Lv0/x;->U:LO/L;

    invoke-static {}, LP3/d5;->b()LO/L;

    move-result-object v0

    iput-object v0, p0, Lv0/x;->V:LO/L;

    new-instance v8, LV/H0;

    invoke-direct {v8, p1}, LV/H0;-><init>(Lv0/u;)V

    iput-object v8, p0, Lv0/x;->b0:LV/H0;

    new-instance v0, LD0/n;

    invoke-direct {v0}, LD0/n;-><init>()V

    iput-object v0, p0, Lv0/x;->c0:LD0/n;

    new-instance v0, Lv0/r;

    move-object v1, v0

    move-object v2, p2

    move-object v3, p1

    move-object v9, p0

    invoke-direct/range {v1 .. v9}, Lv0/r;-><init>(Lg1/H0;Lv0/u;Lv0/C0;LO/O;Lw0/a;Lw0/a;LV/H0;Lv0/x;)V

    invoke-virtual {p1, v0}, Lv0/u;->o(Lv0/r;)V

    iput-object v0, p0, Lv0/x;->d0:Lv0/r;

    instance-of p1, p1, Lv0/v0;

    sget p1, Lv0/i;->a:I

    return-void
.end method


# virtual methods
.method public final A(Ljava/lang/Object;)V
    .locals 14

    iget-object v0, p0, Lv0/x;->L:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-virtual {p0, p1}, Lv0/x;->v(Ljava/lang/Object;)V

    iget-object v1, p0, Lv0/x;->R:LO/L;

    invoke-virtual {v1, p1}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_4

    instance-of v1, p1, LO/M;

    if-eqz v1, :cond_3

    check-cast p1, LO/M;

    iget-object v1, p1, LO/M;->b:[Ljava/lang/Object;

    iget-object p1, p1, LO/M;->a:[J

    array-length v2, p1

    add-int/lit8 v2, v2, -0x2

    if-ltz v2, :cond_4

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    aget-wide v5, p1, v4

    not-long v7, v5

    const/4 v9, 0x7

    shl-long/2addr v7, v9

    and-long/2addr v7, v5

    const-wide v9, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v7, v9

    cmp-long v7, v7, v9

    if-eqz v7, :cond_2

    sub-int v7, v4, v2

    not-int v7, v7

    ushr-int/lit8 v7, v7, 0x1f

    const/16 v8, 0x8

    rsub-int/lit8 v7, v7, 0x8

    move v9, v3

    :goto_1
    if-ge v9, v7, :cond_1

    const-wide/16 v10, 0xff

    and-long/2addr v10, v5

    const-wide/16 v12, 0x80

    cmp-long v10, v10, v12

    if-gez v10, :cond_0

    shl-int/lit8 v10, v4, 0x3

    add-int/2addr v10, v9

    aget-object v10, v1, v10

    check-cast v10, Lv0/E;

    invoke-virtual {p0, v10}, Lv0/x;->v(Ljava/lang/Object;)V

    goto :goto_2

    :catchall_0
    move-exception p1

    goto :goto_3

    :cond_0
    :goto_2
    shr-long/2addr v5, v8

    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_1
    if-ne v7, v8, :cond_4

    :cond_2
    if-eq v4, v2, :cond_4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_3
    check-cast p1, Lv0/E;

    invoke-virtual {p0, p1}, Lv0/x;->v(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_4
    monitor-exit v0

    return-void

    :goto_3
    monitor-exit v0

    throw p1
.end method

.method public final B(LK4/e;)V
    .locals 3

    invoke-virtual {p0}, Lv0/x;->i()Z

    move-result v0

    invoke-virtual {p0}, Lv0/x;->q()V

    iget-object v1, p0, Lv0/x;->I:Lv0/u;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lv0/x;->d0:Lv0/r;

    const/16 v2, 0x64

    iput v2, v0, Lv0/r;->z:I

    const/4 v2, 0x1

    iput-boolean v2, v0, Lv0/r;->y:Z

    invoke-virtual {v1, p0, p1}, Lv0/u;->a(Lv0/x;LK4/e;)V

    invoke-virtual {v0}, Lv0/r;->u()V

    goto :goto_0

    :cond_0
    invoke-virtual {v1, p0, p1}, Lv0/u;->a(Lv0/x;LK4/e;)V

    :goto_0
    return-void
.end method

.method public final a()V
    .locals 3

    iget-object v0, p0, Lv0/x;->K:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    iget-object v0, p0, Lv0/x;->S:Lw0/a;

    iget-object v0, v0, Lw0/a;->a:Lw0/L;

    invoke-virtual {v0}, Lw0/L;->a()V

    iget-object v0, p0, Lv0/x;->T:Lw0/a;

    iget-object v0, v0, Lw0/a;->a:Lw0/L;

    invoke-virtual {v0}, Lw0/L;->a()V

    iget-object v0, p0, Lv0/x;->M:LO/O;

    iget-object v1, v0, LO/O;->I:LO/M;

    invoke-virtual {v1}, LO/M;->g()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lv0/x;->c0:LD0/n;

    iget-object v2, p0, Lv0/x;->d0:Lv0/r;

    invoke-virtual {v2}, Lv0/r;->B()LG0/d;

    move-result-object v2

    :try_start_0
    invoke-virtual {v1, v0, v2}, LD0/n;->g(Ljava/util/Set;LG0/d;)V

    invoke-virtual {v1}, LD0/n;->b()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v1}, LD0/n;->a()V

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-virtual {v1}, LD0/n;->a()V

    throw v0

    :cond_0
    :goto_0
    return-void
.end method

.method public final b(Ljava/lang/Object;Z)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lv0/x;->O:LO/L;

    invoke-virtual {v2, v1}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_7

    instance-of v3, v2, LO/M;

    sget-object v4, Lv0/O;->I:Lv0/O;

    iget-object v5, v0, Lv0/x;->P:LO/M;

    iget-object v6, v0, Lv0/x;->Q:LO/M;

    iget-object v7, v0, Lv0/x;->U:LO/L;

    if-eqz v3, :cond_5

    check-cast v2, LO/M;

    iget-object v3, v2, LO/M;->b:[Ljava/lang/Object;

    iget-object v2, v2, LO/M;->a:[J

    array-length v8, v2

    add-int/lit8 v8, v8, -0x2

    if-ltz v8, :cond_7

    const/4 v10, 0x0

    :goto_0
    aget-wide v11, v2, v10

    not-long v13, v11

    const/4 v15, 0x7

    shl-long/2addr v13, v15

    and-long/2addr v13, v11

    const-wide v15, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v13, v15

    cmp-long v13, v13, v15

    if-eqz v13, :cond_4

    sub-int v13, v10, v8

    not-int v13, v13

    ushr-int/lit8 v13, v13, 0x1f

    const/16 v14, 0x8

    rsub-int/lit8 v13, v13, 0x8

    const/4 v15, 0x0

    :goto_1
    if-ge v15, v13, :cond_3

    const-wide/16 v16, 0xff

    and-long v16, v11, v16

    const-wide/16 v18, 0x80

    cmp-long v16, v16, v18

    if-gez v16, :cond_2

    shl-int/lit8 v16, v10, 0x3

    add-int v16, v16, v15

    aget-object v16, v3, v16

    move-object/from16 v9, v16

    check-cast v9, Lv0/p0;

    invoke-static {v7, v1, v9}, LP3/d5;->c(LO/L;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v16

    if-nez v16, :cond_1

    invoke-virtual {v9, v1}, Lv0/p0;->c(Ljava/lang/Object;)Lv0/O;

    move-result-object v14

    if-eq v14, v4, :cond_1

    iget-object v14, v9, Lv0/p0;->g:LO/L;

    if-eqz v14, :cond_0

    if-nez p2, :cond_0

    invoke-virtual {v6, v9}, LO/M;->a(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_0
    invoke-virtual {v5, v9}, LO/M;->a(Ljava/lang/Object;)Z

    :cond_1
    :goto_2
    const/16 v9, 0x8

    goto :goto_3

    :cond_2
    move v9, v14

    :goto_3
    shr-long/2addr v11, v9

    add-int/lit8 v15, v15, 0x1

    move v14, v9

    goto :goto_1

    :cond_3
    move v9, v14

    if-ne v13, v9, :cond_7

    :cond_4
    if-eq v10, v8, :cond_7

    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    :cond_5
    check-cast v2, Lv0/p0;

    invoke-static {v7, v1, v2}, LP3/d5;->c(LO/L;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    invoke-virtual {v2, v1}, Lv0/p0;->c(Ljava/lang/Object;)Lv0/O;

    move-result-object v1

    if-eq v1, v4, :cond_7

    iget-object v1, v2, Lv0/p0;->g:LO/L;

    if-eqz v1, :cond_6

    if-nez p2, :cond_6

    invoke-virtual {v6, v2}, LO/M;->a(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_6
    invoke-virtual {v5, v2}, LO/M;->a(Ljava/lang/Object;)Z

    :cond_7
    :goto_4
    return-void
.end method

.method public final c(Ljava/util/Set;Z)V
    .locals 32

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    instance-of v3, v1, Lx0/e;

    iget-object v4, v0, Lv0/x;->R:LO/L;

    const/4 v10, 0x7

    const-wide v11, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    const/16 v14, 0x8

    if-eqz v3, :cond_a

    check-cast v1, Lx0/e;

    iget-object v1, v1, Lx0/e;->I:LO/M;

    iget-object v3, v1, LO/M;->b:[Ljava/lang/Object;

    iget-object v1, v1, LO/M;->a:[J

    array-length v15, v1

    add-int/lit8 v15, v15, -0x2

    if-ltz v15, :cond_11

    const/4 v13, 0x0

    :goto_0
    aget-wide v5, v1, v13

    not-long v8, v5

    shl-long v7, v8, v10

    and-long/2addr v7, v5

    and-long/2addr v7, v11

    cmp-long v7, v7, v11

    if-eqz v7, :cond_9

    sub-int v7, v13, v15

    not-int v7, v7

    ushr-int/lit8 v7, v7, 0x1f

    rsub-int/lit8 v7, v7, 0x8

    const/4 v8, 0x0

    :goto_1
    if-ge v8, v7, :cond_8

    const-wide/16 v19, 0xff

    and-long v21, v5, v19

    const-wide/16 v17, 0x80

    cmp-long v9, v21, v17

    if-gez v9, :cond_7

    shl-int/lit8 v9, v13, 0x3

    add-int/2addr v9, v8

    aget-object v9, v3, v9

    instance-of v14, v9, Lv0/p0;

    if-eqz v14, :cond_1

    check-cast v9, Lv0/p0;

    const/4 v14, 0x0

    invoke-virtual {v9, v14}, Lv0/p0;->c(Ljava/lang/Object;)Lv0/O;

    :cond_0
    move-object/from16 p1, v3

    move-object/from16 v24, v4

    move/from16 v25, v7

    move/from16 v26, v8

    goto/16 :goto_4

    :cond_1
    invoke-virtual {v0, v9, v2}, Lv0/x;->b(Ljava/lang/Object;Z)V

    invoke-virtual {v4, v9}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    if-eqz v9, :cond_0

    instance-of v14, v9, LO/M;

    if-eqz v14, :cond_5

    check-cast v9, LO/M;

    iget-object v14, v9, LO/M;->b:[Ljava/lang/Object;

    iget-object v9, v9, LO/M;->a:[J

    array-length v11, v9

    add-int/lit8 v11, v11, -0x2

    if-ltz v11, :cond_0

    move-object/from16 p1, v3

    move-object/from16 v24, v4

    const/4 v12, 0x0

    :goto_2
    aget-wide v3, v9, v12

    move/from16 v25, v7

    move/from16 v26, v8

    not-long v7, v3

    shl-long/2addr v7, v10

    and-long/2addr v7, v3

    const-wide v22, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long v7, v7, v22

    cmp-long v7, v7, v22

    if-eqz v7, :cond_4

    sub-int v7, v12, v11

    not-int v7, v7

    ushr-int/lit8 v7, v7, 0x1f

    const/16 v8, 0x8

    rsub-int/lit8 v7, v7, 0x8

    const/4 v8, 0x0

    :goto_3
    if-ge v8, v7, :cond_3

    const-wide/16 v19, 0xff

    and-long v27, v3, v19

    const-wide/16 v17, 0x80

    cmp-long v27, v27, v17

    if-gez v27, :cond_2

    shl-int/lit8 v27, v12, 0x3

    add-int v27, v27, v8

    aget-object v27, v14, v27

    move-object/from16 v10, v27

    check-cast v10, Lv0/E;

    invoke-virtual {v0, v10, v2}, Lv0/x;->b(Ljava/lang/Object;Z)V

    :cond_2
    const/16 v10, 0x8

    shr-long/2addr v3, v10

    add-int/lit8 v8, v8, 0x1

    const/4 v10, 0x7

    goto :goto_3

    :cond_3
    const/16 v10, 0x8

    if-ne v7, v10, :cond_6

    :cond_4
    if-eq v12, v11, :cond_6

    add-int/lit8 v12, v12, 0x1

    move/from16 v7, v25

    move/from16 v8, v26

    const/4 v10, 0x7

    goto :goto_2

    :cond_5
    move-object/from16 p1, v3

    move-object/from16 v24, v4

    move/from16 v25, v7

    move/from16 v26, v8

    check-cast v9, Lv0/E;

    invoke-virtual {v0, v9, v2}, Lv0/x;->b(Ljava/lang/Object;Z)V

    :cond_6
    :goto_4
    const/16 v3, 0x8

    goto :goto_5

    :cond_7
    move-object/from16 p1, v3

    move-object/from16 v24, v4

    move/from16 v25, v7

    move/from16 v26, v8

    move v3, v14

    :goto_5
    shr-long/2addr v5, v3

    add-int/lit8 v8, v26, 0x1

    move v14, v3

    move-object/from16 v4, v24

    move/from16 v7, v25

    const/4 v10, 0x7

    const-wide v11, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    move-object/from16 v3, p1

    goto/16 :goto_1

    :cond_8
    move-object/from16 p1, v3

    move-object/from16 v24, v4

    move v3, v14

    move v14, v7

    if-ne v14, v3, :cond_11

    goto :goto_6

    :cond_9
    move-object/from16 p1, v3

    move-object/from16 v24, v4

    :goto_6
    if-eq v13, v15, :cond_11

    add-int/lit8 v13, v13, 0x1

    move-object/from16 v3, p1

    move-object/from16 v4, v24

    const/4 v10, 0x7

    const-wide v11, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    const/16 v14, 0x8

    goto/16 :goto_0

    :cond_a
    move-object/from16 v24, v4

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_11

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    instance-of v4, v3, Lv0/p0;

    if-eqz v4, :cond_b

    check-cast v3, Lv0/p0;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lv0/p0;->c(Ljava/lang/Object;)Lv0/O;

    move-object/from16 v5, v24

    goto :goto_a

    :cond_b
    const/4 v4, 0x0

    invoke-virtual {v0, v3, v2}, Lv0/x;->b(Ljava/lang/Object;Z)V

    move-object/from16 v5, v24

    invoke-virtual {v5, v3}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_10

    instance-of v6, v3, LO/M;

    if-eqz v6, :cond_f

    check-cast v3, LO/M;

    iget-object v6, v3, LO/M;->b:[Ljava/lang/Object;

    iget-object v3, v3, LO/M;->a:[J

    array-length v7, v3

    add-int/lit8 v7, v7, -0x2

    if-ltz v7, :cond_10

    const/4 v8, 0x0

    :goto_8
    aget-wide v9, v3, v8

    not-long v11, v9

    const/4 v13, 0x7

    shl-long/2addr v11, v13

    and-long/2addr v11, v9

    const-wide v13, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v11, v13

    cmp-long v11, v11, v13

    if-eqz v11, :cond_e

    sub-int v11, v8, v7

    not-int v11, v11

    ushr-int/lit8 v11, v11, 0x1f

    const/16 v12, 0x8

    rsub-int/lit8 v14, v11, 0x8

    const/4 v11, 0x0

    :goto_9
    if-ge v11, v14, :cond_d

    const-wide/16 v12, 0xff

    and-long v24, v9, v12

    const-wide/16 v12, 0x80

    cmp-long v15, v24, v12

    if-gez v15, :cond_c

    shl-int/lit8 v12, v8, 0x3

    add-int/2addr v12, v11

    aget-object v12, v6, v12

    check-cast v12, Lv0/E;

    invoke-virtual {v0, v12, v2}, Lv0/x;->b(Ljava/lang/Object;Z)V

    :cond_c
    const/16 v12, 0x8

    shr-long/2addr v9, v12

    add-int/lit8 v11, v11, 0x1

    goto :goto_9

    :cond_d
    const/16 v12, 0x8

    if-ne v14, v12, :cond_10

    :cond_e
    if-eq v8, v7, :cond_10

    add-int/lit8 v8, v8, 0x1

    goto :goto_8

    :cond_f
    check-cast v3, Lv0/E;

    invoke-virtual {v0, v3, v2}, Lv0/x;->b(Ljava/lang/Object;Z)V

    :cond_10
    :goto_a
    move-object/from16 v24, v5

    goto :goto_7

    :cond_11
    const-string v3, "null cannot be cast to non-null type Scope of androidx.compose.runtime.collection.ScopeMap"

    const-string v4, "null cannot be cast to non-null type androidx.collection.MutableScatterSet<Scope of androidx.compose.runtime.collection.ScopeMap>"

    iget-object v5, v0, Lv0/x;->O:LO/L;

    iget-object v6, v0, Lv0/x;->P:LO/M;

    if-eqz v2, :cond_21

    iget-object v2, v0, Lv0/x;->Q:LO/M;

    invoke-virtual {v2}, LO/M;->h()Z

    move-result v7

    if-eqz v7, :cond_21

    iget-object v7, v5, LO/L;->a:[J

    array-length v8, v7

    add-int/lit8 v8, v8, -0x2

    if-ltz v8, :cond_20

    const/4 v9, 0x0

    :goto_b
    aget-wide v10, v7, v9

    not-long v12, v10

    const/4 v14, 0x7

    shl-long/2addr v12, v14

    and-long/2addr v12, v10

    const-wide v14, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v12, v14

    cmp-long v12, v12, v14

    if-eqz v12, :cond_1f

    sub-int v12, v9, v8

    not-int v12, v12

    ushr-int/lit8 v12, v12, 0x1f

    const/16 v13, 0x8

    rsub-int/lit8 v14, v12, 0x8

    const/4 v12, 0x0

    :goto_c
    if-ge v12, v14, :cond_1e

    const-wide/16 v19, 0xff

    and-long v24, v10, v19

    const-wide/16 v16, 0x80

    cmp-long v13, v24, v16

    if-gez v13, :cond_1d

    shl-int/lit8 v13, v9, 0x3

    add-int/2addr v13, v12

    iget-object v15, v5, LO/L;->b:[Ljava/lang/Object;

    aget-object v15, v15, v13

    iget-object v15, v5, LO/L;->c:[Ljava/lang/Object;

    aget-object v15, v15, v13

    instance-of v1, v15, LO/M;

    if-eqz v1, :cond_19

    invoke-static {v15, v4}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v15, LO/M;

    iget-object v1, v15, LO/M;->b:[Ljava/lang/Object;

    iget-object v0, v15, LO/M;->a:[J

    move-object/from16 v16, v7

    array-length v7, v0

    add-int/lit8 v7, v7, -0x2

    move-object/from16 v24, v4

    move/from16 p2, v8

    move/from16 v25, v9

    if-ltz v7, :cond_17

    const/4 v4, 0x0

    :goto_d
    aget-wide v8, v0, v4

    move-wide/from16 v26, v10

    not-long v10, v8

    const/16 v28, 0x7

    shl-long v10, v10, v28

    and-long/2addr v10, v8

    const-wide v22, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long v10, v10, v22

    cmp-long v10, v10, v22

    if-eqz v10, :cond_16

    sub-int v10, v4, v7

    not-int v10, v10

    ushr-int/lit8 v10, v10, 0x1f

    const/16 v11, 0x8

    rsub-int/lit8 v10, v10, 0x8

    const/4 v11, 0x0

    :goto_e
    if-ge v11, v10, :cond_15

    const-wide/16 v19, 0xff

    and-long v29, v8, v19

    const-wide/16 v17, 0x80

    cmp-long v29, v29, v17

    if-gez v29, :cond_14

    shl-int/lit8 v29, v4, 0x3

    move-object/from16 v30, v0

    add-int v0, v29, v11

    aget-object v29, v1, v0

    move-object/from16 v31, v1

    move-object/from16 v1, v29

    check-cast v1, Lv0/p0;

    invoke-virtual {v2, v1}, LO/M;->c(Ljava/lang/Object;)Z

    move-result v29

    if-nez v29, :cond_12

    invoke-virtual {v6, v1}, LO/M;->c(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    :cond_12
    invoke-virtual {v15, v0}, LO/M;->m(I)V

    :cond_13
    :goto_f
    const/16 v0, 0x8

    goto :goto_10

    :cond_14
    move-object/from16 v30, v0

    move-object/from16 v31, v1

    goto :goto_f

    :goto_10
    shr-long/2addr v8, v0

    add-int/lit8 v11, v11, 0x1

    move-object/from16 v0, v30

    move-object/from16 v1, v31

    goto :goto_e

    :cond_15
    move-object/from16 v30, v0

    move-object/from16 v31, v1

    const/16 v0, 0x8

    if-ne v10, v0, :cond_18

    goto :goto_11

    :cond_16
    move-object/from16 v30, v0

    move-object/from16 v31, v1

    :goto_11
    if-eq v4, v7, :cond_18

    add-int/lit8 v4, v4, 0x1

    move-wide/from16 v10, v26

    move-object/from16 v0, v30

    move-object/from16 v1, v31

    goto :goto_d

    :cond_17
    move-wide/from16 v26, v10

    :cond_18
    invoke-virtual {v15}, LO/M;->g()Z

    move-result v0

    goto :goto_13

    :cond_19
    move-object/from16 v24, v4

    move-object/from16 v16, v7

    move/from16 p2, v8

    move/from16 v25, v9

    move-wide/from16 v26, v10

    invoke-static {v15, v3}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v15, Lv0/p0;

    invoke-virtual {v2, v15}, LO/M;->c(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1b

    invoke-virtual {v6, v15}, LO/M;->c(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    goto :goto_12

    :cond_1a
    const/4 v0, 0x0

    goto :goto_13

    :cond_1b
    :goto_12
    const/4 v0, 0x1

    :goto_13
    if-eqz v0, :cond_1c

    invoke-virtual {v5, v13}, LO/L;->l(I)Ljava/lang/Object;

    :cond_1c
    :goto_14
    const/16 v0, 0x8

    goto :goto_15

    :cond_1d
    move-object/from16 v24, v4

    move-object/from16 v16, v7

    move/from16 p2, v8

    move/from16 v25, v9

    move-wide/from16 v26, v10

    goto :goto_14

    :goto_15
    shr-long v10, v26, v0

    add-int/lit8 v12, v12, 0x1

    move-object/from16 v0, p0

    move/from16 v8, p2

    move-object/from16 v7, v16

    move-object/from16 v4, v24

    move/from16 v9, v25

    goto/16 :goto_c

    :cond_1e
    move-object/from16 v24, v4

    move-object/from16 v16, v7

    move/from16 p2, v8

    move/from16 v25, v9

    const/16 v0, 0x8

    if-ne v14, v0, :cond_20

    move/from16 v8, p2

    move/from16 v0, v25

    goto :goto_16

    :cond_1f
    move-object/from16 v24, v4

    move-object/from16 v16, v7

    move v0, v9

    :goto_16
    if-eq v0, v8, :cond_20

    add-int/lit8 v9, v0, 0x1

    move-object/from16 v0, p0

    move-object/from16 v7, v16

    move-object/from16 v4, v24

    goto/16 :goto_b

    :cond_20
    invoke-virtual {v2}, LO/M;->b()V

    invoke-virtual/range {p0 .. p0}, Lv0/x;->h()V

    goto/16 :goto_24

    :cond_21
    move-object/from16 v24, v4

    invoke-virtual {v6}, LO/M;->h()Z

    move-result v0

    if-eqz v0, :cond_30

    iget-object v0, v5, LO/L;->a:[J

    array-length v1, v0

    add-int/lit8 v1, v1, -0x2

    if-ltz v1, :cond_2f

    const/4 v2, 0x0

    :goto_17
    aget-wide v7, v0, v2

    not-long v9, v7

    const/4 v4, 0x7

    shl-long/2addr v9, v4

    and-long/2addr v9, v7

    const-wide v11, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v9, v11

    cmp-long v4, v9, v11

    if-eqz v4, :cond_2e

    sub-int v4, v2, v1

    not-int v4, v4

    ushr-int/lit8 v4, v4, 0x1f

    const/16 v9, 0x8

    rsub-int/lit8 v14, v4, 0x8

    const/4 v4, 0x0

    :goto_18
    if-ge v4, v14, :cond_2d

    const-wide/16 v9, 0xff

    and-long v11, v7, v9

    const-wide/16 v9, 0x80

    cmp-long v11, v11, v9

    if-gez v11, :cond_22

    const/4 v9, 0x1

    goto :goto_19

    :cond_22
    const/4 v9, 0x0

    :goto_19
    if-eqz v9, :cond_2c

    shl-int/lit8 v9, v2, 0x3

    add-int/2addr v9, v4

    iget-object v10, v5, LO/L;->b:[Ljava/lang/Object;

    aget-object v10, v10, v9

    iget-object v10, v5, LO/L;->c:[Ljava/lang/Object;

    aget-object v10, v10, v9

    instance-of v11, v10, LO/M;

    if-eqz v11, :cond_2a

    move-object/from16 v11, v24

    invoke-static {v10, v11}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v10, LO/M;

    iget-object v12, v10, LO/M;->b:[Ljava/lang/Object;

    iget-object v13, v10, LO/M;->a:[J

    array-length v15, v13

    add-int/lit8 v15, v15, -0x2

    move-object/from16 v16, v0

    move/from16 p2, v1

    move/from16 v24, v2

    if-ltz v15, :cond_28

    const/4 v0, 0x0

    :goto_1a
    aget-wide v1, v13, v0

    move-object/from16 v26, v13

    move/from16 v25, v14

    not-long v13, v1

    const/16 v27, 0x7

    shl-long v13, v13, v27

    and-long/2addr v13, v1

    const-wide v22, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long v13, v13, v22

    cmp-long v13, v13, v22

    if-eqz v13, :cond_27

    sub-int v13, v0, v15

    not-int v13, v13

    ushr-int/lit8 v13, v13, 0x1f

    const/16 v14, 0x8

    rsub-int/lit8 v13, v13, 0x8

    const/4 v14, 0x0

    :goto_1b
    if-ge v14, v13, :cond_26

    const-wide/16 v19, 0xff

    and-long v28, v1, v19

    const-wide/16 v17, 0x80

    cmp-long v28, v28, v17

    if-gez v28, :cond_23

    const/16 v28, 0x1

    goto :goto_1c

    :cond_23
    const/16 v28, 0x0

    :goto_1c
    if-eqz v28, :cond_25

    shl-int/lit8 v28, v0, 0x3

    move-object/from16 v29, v11

    add-int v11, v28, v14

    aget-object v28, v12, v11

    move-object/from16 v30, v12

    move-object/from16 v12, v28

    check-cast v12, Lv0/p0;

    invoke-virtual {v6, v12}, LO/M;->c(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_24

    invoke-virtual {v10, v11}, LO/M;->m(I)V

    :cond_24
    :goto_1d
    const/16 v11, 0x8

    goto :goto_1e

    :cond_25
    move-object/from16 v29, v11

    move-object/from16 v30, v12

    goto :goto_1d

    :goto_1e
    shr-long/2addr v1, v11

    add-int/lit8 v14, v14, 0x1

    move-object/from16 v11, v29

    move-object/from16 v12, v30

    goto :goto_1b

    :cond_26
    move-object/from16 v29, v11

    move-object/from16 v30, v12

    const/16 v11, 0x8

    const-wide/16 v17, 0x80

    const-wide/16 v19, 0xff

    if-ne v13, v11, :cond_29

    goto :goto_1f

    :cond_27
    move-object/from16 v29, v11

    move-object/from16 v30, v12

    const-wide/16 v17, 0x80

    const-wide/16 v19, 0xff

    :goto_1f
    if-eq v0, v15, :cond_29

    add-int/lit8 v0, v0, 0x1

    move/from16 v14, v25

    move-object/from16 v13, v26

    move-object/from16 v11, v29

    move-object/from16 v12, v30

    goto :goto_1a

    :cond_28
    move-object/from16 v29, v11

    move/from16 v25, v14

    const-wide/16 v17, 0x80

    const-wide/16 v19, 0xff

    const-wide v22, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    const/16 v27, 0x7

    :cond_29
    invoke-virtual {v10}, LO/M;->g()Z

    move-result v0

    goto :goto_20

    :cond_2a
    move-object/from16 v16, v0

    move/from16 p2, v1

    move/from16 v25, v14

    move-object/from16 v29, v24

    const-wide/16 v17, 0x80

    const-wide/16 v19, 0xff

    const-wide v22, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    const/16 v27, 0x7

    move/from16 v24, v2

    invoke-static {v10, v3}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v10, Lv0/p0;

    invoke-virtual {v6, v10}, LO/M;->c(Ljava/lang/Object;)Z

    move-result v0

    :goto_20
    if-eqz v0, :cond_2b

    invoke-virtual {v5, v9}, LO/L;->l(I)Ljava/lang/Object;

    :cond_2b
    :goto_21
    const/16 v0, 0x8

    goto :goto_22

    :cond_2c
    move-object/from16 v16, v0

    move/from16 p2, v1

    move/from16 v25, v14

    move-object/from16 v29, v24

    const-wide/16 v17, 0x80

    const-wide/16 v19, 0xff

    const-wide v22, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    const/16 v27, 0x7

    move/from16 v24, v2

    goto :goto_21

    :goto_22
    shr-long/2addr v7, v0

    add-int/lit8 v4, v4, 0x1

    move/from16 v1, p2

    move-object/from16 v0, v16

    move/from16 v2, v24

    move/from16 v14, v25

    move-object/from16 v24, v29

    goto/16 :goto_18

    :cond_2d
    move-object/from16 v16, v0

    move/from16 p2, v1

    move-object/from16 v29, v24

    const/16 v0, 0x8

    const-wide/16 v17, 0x80

    const-wide/16 v19, 0xff

    const-wide v22, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    const/16 v27, 0x7

    move/from16 v24, v2

    if-ne v14, v0, :cond_2f

    move/from16 v1, p2

    move/from16 v2, v24

    goto :goto_23

    :cond_2e
    move-object/from16 v16, v0

    move-object/from16 v29, v24

    const/16 v0, 0x8

    const-wide/16 v17, 0x80

    const-wide/16 v19, 0xff

    const-wide v22, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    const/16 v27, 0x7

    :goto_23
    if-eq v2, v1, :cond_2f

    add-int/lit8 v2, v2, 0x1

    move-object/from16 v0, v16

    move-object/from16 v24, v29

    goto/16 :goto_17

    :cond_2f
    invoke-virtual/range {p0 .. p0}, Lv0/x;->h()V

    invoke-virtual {v6}, LO/M;->b()V

    :cond_30
    :goto_24
    return-void
.end method

.method public final d()V
    .locals 5

    iget-object v0, p0, Lv0/x;->L:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lv0/x;->S:Lw0/a;

    invoke-virtual {p0, v1}, Lv0/x;->e(Lw0/a;)V

    invoke-virtual {p0}, Lv0/x;->o()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    :try_start_1
    iget-object v2, p0, Lv0/x;->M:LO/O;

    iget-object v2, v2, LO/O;->I:LO/M;

    invoke-virtual {v2}, LO/M;->g()Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v2, p0, Lv0/x;->c0:LD0/n;

    iget-object v3, p0, Lv0/x;->M:LO/O;

    iget-object v4, p0, Lv0/x;->d0:Lv0/r;

    invoke-virtual {v4}, Lv0/r;->B()LG0/d;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-virtual {v2, v3, v4}, LD0/n;->g(Ljava/util/Set;LG0/d;)V

    invoke-virtual {v2}, LD0/n;->b()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :try_start_3
    invoke-virtual {v2}, LD0/n;->a()V

    goto :goto_0

    :catchall_1
    move-exception v1

    goto :goto_1

    :catchall_2
    move-exception v1

    invoke-virtual {v2}, LD0/n;->a()V

    throw v1

    :cond_0
    :goto_0
    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :goto_1
    :try_start_4
    invoke-virtual {p0}, Lv0/x;->a()V

    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    :catchall_3
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public final e(Lw0/a;)V
    .locals 32

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    iget-object v2, v1, Lv0/x;->T:Lw0/a;

    iget-object v3, v1, Lv0/x;->d0:Lv0/r;

    invoke-virtual {v3}, Lv0/r;->B()LG0/d;

    move-result-object v4

    iget-object v5, v1, Lv0/x;->c0:LD0/n;

    iget-object v6, v1, Lv0/x;->M:LO/O;

    invoke-virtual {v5, v6, v4}, LD0/n;->g(Ljava/util/Set;LG0/d;)V

    :try_start_0
    iget-object v4, v0, Lw0/a;->a:Lw0/L;

    invoke-virtual {v4}, Lw0/L;->c()Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_8

    if-eqz v4, :cond_1

    :try_start_1
    iget-object v0, v2, Lw0/a;->a:Lw0/L;

    invoke-virtual {v0}, Lw0/L;->c()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, v1, Lv0/x;->Y:Lv0/i0;

    if-nez v0, :cond_0

    invoke-virtual {v5}, LD0/n;->b()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :cond_0
    :goto_0
    invoke-virtual {v5}, LD0/n;->a()V

    return-void

    :goto_1
    invoke-virtual {v5}, LD0/n;->a()V

    throw v0

    :cond_1
    :try_start_2
    const-string v4, "Compose:applyChanges"

    invoke-static {v4}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_8

    :try_start_3
    iget-object v4, v1, Lv0/x;->Y:Lv0/i0;

    if-eqz v4, :cond_2

    iget-object v6, v4, Lv0/i0;->k:Lv0/w0;

    if-eqz v6, :cond_2

    goto :goto_3

    :goto_2
    move-object/from16 v27, v5

    move-object/from16 v31, v2

    move-object v2, v1

    move-object/from16 v1, v31

    goto/16 :goto_16

    :cond_2
    iget-object v6, v1, Lv0/x;->J:Lg1/H0;

    :goto_3
    if-eqz v4, :cond_3

    iget-object v4, v4, Lv0/i0;->j:LD0/n;

    if-nez v4, :cond_4

    :cond_3
    move-object v4, v5

    :cond_4
    iget-object v7, v1, Lv0/x;->N:Lv0/C0;

    invoke-virtual {v7}, Lv0/C0;->g()Lv0/F0;

    move-result-object v7
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_9

    const/4 v8, 0x0

    :try_start_4
    invoke-virtual {v3}, Lv0/r;->B()LG0/d;

    move-result-object v3

    invoke-virtual {v0, v6, v7, v4, v3}, Lw0/a;->a(Lv0/c;Lv0/F0;LD0/n;Lw0/K;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_a

    const/4 v0, 0x1

    :try_start_5
    invoke-virtual {v7, v0}, Lv0/F0;->e(Z)V

    invoke-interface {v6}, Lv0/c;->j()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_9

    :try_start_6
    invoke-static {}, Landroid/os/Trace;->endSection()V

    invoke-virtual {v5}, LD0/n;->c()V

    invoke-virtual {v5}, LD0/n;->d()V

    iget-boolean v3, v1, Lv0/x;->W:Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_8

    if-eqz v3, :cond_13

    :try_start_7
    const-string v3, "Compose:unobserve"

    invoke-static {v3}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    :try_start_8
    iput-boolean v8, v1, Lv0/x;->W:Z

    iget-object v3, v1, Lv0/x;->O:LO/L;

    iget-object v4, v3, LO/L;->a:[J

    array-length v6, v4

    add-int/lit8 v6, v6, -0x2

    if-ltz v6, :cond_11

    move v7, v8

    :goto_4
    aget-wide v9, v4, v7

    not-long v11, v9

    const/4 v13, 0x7

    shl-long/2addr v11, v13

    and-long/2addr v11, v9

    const-wide v14, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v11, v14

    cmp-long v11, v11, v14

    if-eqz v11, :cond_10

    sub-int v11, v7, v6

    not-int v11, v11

    ushr-int/lit8 v11, v11, 0x1f

    const/16 v12, 0x8

    rsub-int/lit8 v11, v11, 0x8

    move v0, v8

    :goto_5
    if-ge v0, v11, :cond_f

    const-wide/16 v16, 0xff

    and-long v18, v9, v16

    const-wide/16 v20, 0x80

    cmp-long v18, v18, v20

    if-gez v18, :cond_e

    shl-int/lit8 v18, v7, 0x3

    add-int v8, v18, v0

    iget-object v12, v3, LO/L;->b:[Ljava/lang/Object;

    aget-object v12, v12, v8

    iget-object v12, v3, LO/L;->c:[Ljava/lang/Object;

    aget-object v12, v12, v8

    instance-of v14, v12, LO/M;

    if-eqz v14, :cond_b

    const-string v14, "null cannot be cast to non-null type androidx.collection.MutableScatterSet<Scope of androidx.compose.runtime.collection.ScopeMap>"

    invoke-static {v12, v14}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v12, LO/M;

    iget-object v14, v12, LO/M;->b:[Ljava/lang/Object;

    iget-object v15, v12, LO/M;->a:[J

    array-length v13, v15
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    add-int/lit8 v13, v13, -0x2

    move-object/from16 v26, v2

    move-object/from16 v25, v4

    if-ltz v13, :cond_9

    const/4 v4, 0x0

    :goto_6
    :try_start_9
    aget-wide v1, v15, v4
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    move-object/from16 v27, v5

    move/from16 v28, v6

    not-long v5, v1

    const/16 v24, 0x7

    shl-long v5, v5, v24

    and-long/2addr v5, v1

    const-wide v22, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long v5, v5, v22

    cmp-long v5, v5, v22

    if-eqz v5, :cond_8

    sub-int v5, v4, v13

    not-int v5, v5

    ushr-int/lit8 v5, v5, 0x1f

    const/16 v6, 0x8

    rsub-int/lit8 v5, v5, 0x8

    const/4 v6, 0x0

    :goto_7
    if-ge v6, v5, :cond_7

    and-long v29, v1, v16

    cmp-long v29, v29, v20

    if-gez v29, :cond_6

    shl-int/lit8 v29, v4, 0x3

    move-object/from16 v30, v15

    add-int v15, v29, v6

    :try_start_a
    aget-object v29, v14, v15

    check-cast v29, Lv0/p0;

    invoke-virtual/range {v29 .. v29}, Lv0/p0;->b()Z

    move-result v29

    if-nez v29, :cond_5

    invoke-virtual {v12, v15}, LO/M;->m(I)V

    goto :goto_8

    :catchall_1
    move-exception v0

    goto/16 :goto_10

    :cond_5
    :goto_8
    const/16 v15, 0x8

    goto :goto_9

    :cond_6
    move-object/from16 v30, v15

    goto :goto_8

    :goto_9
    shr-long/2addr v1, v15

    add-int/lit8 v6, v6, 0x1

    move-object/from16 v15, v30

    goto :goto_7

    :cond_7
    move-object/from16 v30, v15

    const/16 v15, 0x8

    if-ne v5, v15, :cond_a

    goto :goto_a

    :cond_8
    move-object/from16 v30, v15

    :goto_a
    if-eq v4, v13, :cond_a

    add-int/lit8 v4, v4, 0x1

    move-object/from16 v5, v27

    move/from16 v6, v28

    move-object/from16 v15, v30

    goto :goto_6

    :catchall_2
    move-exception v0

    :goto_b
    move-object/from16 v27, v5

    goto/16 :goto_10

    :cond_9
    move-object/from16 v27, v5

    move/from16 v28, v6

    const-wide v22, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    const/16 v24, 0x7

    :cond_a
    invoke-virtual {v12}, LO/M;->g()Z

    move-result v1

    goto :goto_c

    :catchall_3
    move-exception v0

    move-object/from16 v26, v2

    goto :goto_b

    :cond_b
    move-object/from16 v26, v2

    move-object/from16 v25, v4

    move-object/from16 v27, v5

    move/from16 v28, v6

    move/from16 v24, v13

    const-wide v22, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    const-string v1, "null cannot be cast to non-null type Scope of androidx.compose.runtime.collection.ScopeMap"

    invoke-static {v12, v1}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v12, Lv0/p0;

    invoke-virtual {v12}, Lv0/p0;->b()Z

    move-result v1

    if-nez v1, :cond_c

    const/4 v1, 0x1

    goto :goto_c

    :cond_c
    const/4 v1, 0x0

    :goto_c
    if-eqz v1, :cond_d

    invoke-virtual {v3, v8}, LO/L;->l(I)Ljava/lang/Object;

    :cond_d
    const/16 v1, 0x8

    goto :goto_d

    :cond_e
    move-object/from16 v26, v2

    move-object/from16 v25, v4

    move-object/from16 v27, v5

    move/from16 v28, v6

    move/from16 v24, v13

    move-wide/from16 v22, v14

    move v1, v12

    :goto_d
    shr-long/2addr v9, v1

    add-int/lit8 v0, v0, 0x1

    move v12, v1

    move-wide/from16 v14, v22

    move/from16 v13, v24

    move-object/from16 v4, v25

    move-object/from16 v2, v26

    move-object/from16 v5, v27

    move/from16 v6, v28

    const/4 v8, 0x0

    move-object/from16 v1, p0

    goto/16 :goto_5

    :cond_f
    move-object/from16 v26, v2

    move-object/from16 v25, v4

    move-object/from16 v27, v5

    move/from16 v28, v6

    move v1, v12

    if-ne v11, v1, :cond_12

    move/from16 v6, v28

    goto :goto_e

    :cond_10
    move-object/from16 v26, v2

    move-object/from16 v25, v4

    move-object/from16 v27, v5

    :goto_e
    if-eq v7, v6, :cond_12

    add-int/lit8 v7, v7, 0x1

    move-object/from16 v1, p0

    move-object/from16 v4, v25

    move-object/from16 v2, v26

    move-object/from16 v5, v27

    const/4 v0, 0x1

    const/4 v8, 0x0

    goto/16 :goto_4

    :cond_11
    move-object/from16 v26, v2

    move-object/from16 v27, v5

    :cond_12
    invoke-virtual/range {p0 .. p0}, Lv0/x;->h()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    :try_start_b
    invoke-static {}, Landroid/os/Trace;->endSection()V

    move-object/from16 v1, v26

    goto :goto_11

    :goto_f
    move-object/from16 v2, p0

    move-object/from16 v1, v26

    goto :goto_17

    :goto_10
    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    :catchall_4
    move-exception v0

    goto :goto_f

    :catchall_5
    move-exception v0

    move-object/from16 v26, v2

    move-object/from16 v27, v5

    goto :goto_f

    :cond_13
    move-object/from16 v27, v5

    move-object v1, v2

    :goto_11
    :try_start_c
    iget-object v0, v1, Lw0/a;->a:Lw0/L;

    invoke-virtual {v0}, Lw0/L;->c()Z

    move-result v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_7

    if-eqz v0, :cond_14

    move-object/from16 v2, p0

    :try_start_d
    iget-object v0, v2, Lv0/x;->Y:Lv0/i0;

    if-nez v0, :cond_15

    invoke-virtual/range {v27 .. v27}, LD0/n;->b()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    goto :goto_12

    :catchall_6
    move-exception v0

    goto :goto_13

    :cond_14
    move-object/from16 v2, p0

    :cond_15
    :goto_12
    invoke-virtual/range {v27 .. v27}, LD0/n;->a()V

    return-void

    :catchall_7
    move-exception v0

    move-object/from16 v2, p0

    :goto_13
    invoke-virtual/range {v27 .. v27}, LD0/n;->a()V

    throw v0

    :catchall_8
    move-exception v0

    move-object/from16 v27, v5

    move-object/from16 v31, v2

    move-object v2, v1

    move-object/from16 v1, v31

    goto :goto_17

    :catchall_9
    move-exception v0

    goto/16 :goto_2

    :goto_14
    const/4 v3, 0x0

    goto :goto_15

    :catchall_a
    move-exception v0

    move-object/from16 v27, v5

    move-object/from16 v31, v2

    move-object v2, v1

    move-object/from16 v1, v31

    goto :goto_14

    :goto_15
    :try_start_e
    invoke-virtual {v7, v3}, Lv0/F0;->e(Z)V

    throw v0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_b

    :catchall_b
    move-exception v0

    :goto_16
    :try_start_f
    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_c

    :catchall_c
    move-exception v0

    :goto_17
    :try_start_10
    iget-object v1, v1, Lw0/a;->a:Lw0/L;

    invoke-virtual {v1}, Lw0/L;->c()Z

    move-result v1

    if-eqz v1, :cond_16

    iget-object v1, v2, Lv0/x;->Y:Lv0/i0;

    if-nez v1, :cond_16

    invoke-virtual/range {v27 .. v27}, LD0/n;->b()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_d

    goto :goto_18

    :catchall_d
    move-exception v0

    goto :goto_19

    :cond_16
    :goto_18
    invoke-virtual/range {v27 .. v27}, LD0/n;->a()V

    throw v0

    :goto_19
    invoke-virtual/range {v27 .. v27}, LD0/n;->a()V

    throw v0
.end method

.method public final f()V
    .locals 5

    iget-object v0, p0, Lv0/x;->L:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lv0/x;->T:Lw0/a;

    iget-object v1, v1, Lw0/a;->a:Lw0/L;

    invoke-virtual {v1}, Lw0/L;->d()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lv0/x;->T:Lw0/a;

    invoke-virtual {p0, v1}, Lv0/x;->e(Lw0/a;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    :cond_0
    :goto_0
    monitor-exit v0

    return-void

    :goto_1
    :try_start_1
    iget-object v2, p0, Lv0/x;->M:LO/O;

    iget-object v2, v2, LO/O;->I:LO/M;

    invoke-virtual {v2}, LO/M;->g()Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, p0, Lv0/x;->c0:LD0/n;

    iget-object v3, p0, Lv0/x;->M:LO/O;

    iget-object v4, p0, Lv0/x;->d0:Lv0/r;

    invoke-virtual {v4}, Lv0/r;->B()LG0/d;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-virtual {v2, v3, v4}, LD0/n;->g(Ljava/util/Set;LG0/d;)V

    invoke-virtual {v2}, LD0/n;->b()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :try_start_3
    invoke-virtual {v2}, LD0/n;->a()V

    goto :goto_2

    :catchall_1
    move-exception v1

    goto :goto_3

    :catchall_2
    move-exception v1

    invoke-virtual {v2}, LD0/n;->a()V

    throw v1

    :cond_1
    :goto_2
    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :goto_3
    :try_start_4
    invoke-virtual {p0}, Lv0/x;->a()V

    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    :catchall_3
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public final g()V
    .locals 5

    iget-object v0, p0, Lv0/x;->L:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lv0/x;->d0:Lv0/r;

    const/4 v2, 0x0

    iput-object v2, v1, Lv0/r;->v:LO/y;

    iget-object v1, p0, Lv0/x;->M:LO/O;

    iget-object v1, v1, LO/O;->I:LO/M;

    invoke-virtual {v1}, LO/M;->g()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lv0/x;->c0:LD0/n;

    iget-object v2, p0, Lv0/x;->M:LO/O;

    iget-object v3, p0, Lv0/x;->d0:Lv0/r;

    invoke-virtual {v3}, Lv0/r;->B()LG0/d;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-virtual {v1, v2, v3}, LD0/n;->g(Ljava/util/Set;LG0/d;)V

    invoke-virtual {v1}, LD0/n;->b()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-virtual {v1}, LD0/n;->a()V

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    :catchall_1
    move-exception v2

    invoke-virtual {v1}, LD0/n;->a()V

    throw v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_0
    :goto_0
    monitor-exit v0

    return-void

    :goto_1
    :try_start_3
    iget-object v2, p0, Lv0/x;->M:LO/O;

    iget-object v2, v2, LO/O;->I:LO/M;

    invoke-virtual {v2}, LO/M;->g()Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, p0, Lv0/x;->c0:LD0/n;

    iget-object v3, p0, Lv0/x;->M:LO/O;

    iget-object v4, p0, Lv0/x;->d0:Lv0/r;

    invoke-virtual {v4}, Lv0/r;->B()LG0/d;

    move-result-object v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    invoke-virtual {v2, v3, v4}, LD0/n;->g(Ljava/util/Set;LG0/d;)V

    invoke-virtual {v2}, LD0/n;->b()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    :try_start_5
    invoke-virtual {v2}, LD0/n;->a()V

    goto :goto_2

    :catchall_2
    move-exception v1

    goto :goto_3

    :catchall_3
    move-exception v1

    invoke-virtual {v2}, LD0/n;->a()V

    throw v1

    :cond_1
    :goto_2
    throw v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :goto_3
    :try_start_6
    invoke-virtual {p0}, Lv0/x;->a()V

    throw v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    :catchall_4
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public final h()V
    .locals 31

    move-object/from16 v0, p0

    iget-object v1, v0, Lv0/x;->R:LO/L;

    iget-object v2, v1, LO/L;->a:[J

    array-length v3, v2

    add-int/lit8 v3, v3, -0x2

    const/4 v8, 0x7

    const-wide v9, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    const/16 v12, 0x8

    if-ltz v3, :cond_c

    const/4 v14, 0x0

    :goto_0
    aget-wide v4, v2, v14

    not-long v6, v4

    shl-long/2addr v6, v8

    and-long/2addr v6, v4

    and-long/2addr v6, v9

    cmp-long v6, v6, v9

    if-eqz v6, :cond_b

    sub-int v6, v14, v3

    not-int v6, v6

    ushr-int/lit8 v6, v6, 0x1f

    rsub-int/lit8 v6, v6, 0x8

    const/4 v7, 0x0

    :goto_1
    if-ge v7, v6, :cond_a

    const-wide/16 v17, 0xff

    and-long v19, v4, v17

    const-wide/16 v15, 0x80

    cmp-long v19, v19, v15

    if-gez v19, :cond_9

    shl-int/lit8 v19, v14, 0x3

    add-int v11, v19, v7

    iget-object v13, v1, LO/L;->b:[Ljava/lang/Object;

    aget-object v13, v13, v11

    iget-object v13, v1, LO/L;->c:[Ljava/lang/Object;

    aget-object v13, v13, v11

    instance-of v15, v13, LO/M;

    iget-object v12, v0, Lv0/x;->O:LO/L;

    if-eqz v15, :cond_6

    const-string v15, "null cannot be cast to non-null type androidx.collection.MutableScatterSet<Scope of androidx.compose.runtime.collection.ScopeMap>"

    invoke-static {v13, v15}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v13, LO/M;

    iget-object v15, v13, LO/M;->b:[Ljava/lang/Object;

    iget-object v9, v13, LO/M;->a:[J

    array-length v10, v9

    add-int/lit8 v10, v10, -0x2

    move-object/from16 v26, v2

    move/from16 v27, v3

    if-ltz v10, :cond_4

    const/4 v8, 0x0

    :goto_2
    aget-wide v2, v9, v8

    move/from16 v28, v14

    move-object/from16 v16, v15

    not-long v14, v2

    const/16 v25, 0x7

    shl-long v14, v14, v25

    and-long/2addr v14, v2

    const-wide v23, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long v14, v14, v23

    cmp-long v14, v14, v23

    if-eqz v14, :cond_3

    sub-int v14, v8, v10

    not-int v14, v14

    ushr-int/lit8 v14, v14, 0x1f

    const/16 v15, 0x8

    rsub-int/lit8 v14, v14, 0x8

    const/4 v15, 0x0

    :goto_3
    if-ge v15, v14, :cond_2

    const-wide/16 v17, 0xff

    and-long v29, v2, v17

    const-wide/16 v21, 0x80

    cmp-long v29, v29, v21

    move/from16 v22, v15

    move-object/from16 v21, v16

    if-gez v29, :cond_1

    shl-int/lit8 v29, v8, 0x3

    add-int v15, v29, v22

    aget-object v16, v21, v15

    move-object/from16 v29, v9

    move-object/from16 v9, v16

    check-cast v9, Lv0/E;

    invoke-virtual {v12, v9}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_0

    invoke-virtual {v13, v15}, LO/M;->m(I)V

    :cond_0
    :goto_4
    const/16 v9, 0x8

    goto :goto_5

    :cond_1
    move-object/from16 v29, v9

    goto :goto_4

    :goto_5
    shr-long/2addr v2, v9

    add-int/lit8 v15, v22, 0x1

    move-object/from16 v16, v21

    move-object/from16 v9, v29

    goto :goto_3

    :cond_2
    move-object/from16 v29, v9

    move-object/from16 v21, v16

    const/16 v9, 0x8

    if-ne v14, v9, :cond_5

    goto :goto_6

    :cond_3
    move-object/from16 v29, v9

    move-object/from16 v21, v16

    :goto_6
    if-eq v8, v10, :cond_5

    add-int/lit8 v8, v8, 0x1

    move-object/from16 v15, v21

    move/from16 v14, v28

    move-object/from16 v9, v29

    goto :goto_2

    :cond_4
    move/from16 v28, v14

    :cond_5
    invoke-virtual {v13}, LO/M;->g()Z

    move-result v2

    goto :goto_7

    :cond_6
    move-object/from16 v26, v2

    move/from16 v27, v3

    move/from16 v28, v14

    const-string v2, "null cannot be cast to non-null type Scope of androidx.compose.runtime.collection.ScopeMap"

    invoke-static {v13, v2}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v13, Lv0/E;

    invoke-virtual {v12, v13}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7

    const/4 v2, 0x1

    goto :goto_7

    :cond_7
    const/4 v2, 0x0

    :goto_7
    if-eqz v2, :cond_8

    invoke-virtual {v1, v11}, LO/L;->l(I)Ljava/lang/Object;

    :cond_8
    const/16 v2, 0x8

    goto :goto_8

    :cond_9
    move-object/from16 v26, v2

    move/from16 v27, v3

    move/from16 v28, v14

    move v2, v12

    :goto_8
    shr-long/2addr v4, v2

    add-int/lit8 v7, v7, 0x1

    move v12, v2

    move-object/from16 v2, v26

    move/from16 v3, v27

    move/from16 v14, v28

    const/4 v8, 0x7

    const-wide v9, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    goto/16 :goto_1

    :cond_a
    move-object/from16 v26, v2

    move/from16 v27, v3

    move v2, v12

    move/from16 v28, v14

    if-ne v6, v2, :cond_c

    move/from16 v3, v27

    move/from16 v13, v28

    goto :goto_9

    :cond_b
    move-object/from16 v26, v2

    move v13, v14

    :goto_9
    if-eq v13, v3, :cond_c

    add-int/lit8 v14, v13, 0x1

    move-object/from16 v2, v26

    const/4 v8, 0x7

    const-wide v9, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    const/16 v12, 0x8

    goto/16 :goto_0

    :cond_c
    iget-object v1, v0, Lv0/x;->Q:LO/M;

    invoke-virtual {v1}, LO/M;->h()Z

    move-result v2

    if-eqz v2, :cond_12

    iget-object v2, v1, LO/M;->b:[Ljava/lang/Object;

    iget-object v3, v1, LO/M;->a:[J

    array-length v4, v3

    add-int/lit8 v4, v4, -0x2

    if-ltz v4, :cond_12

    const/4 v5, 0x0

    :goto_a
    aget-wide v6, v3, v5

    not-long v8, v6

    const/4 v10, 0x7

    shl-long/2addr v8, v10

    and-long/2addr v8, v6

    const-wide v11, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v8, v11

    cmp-long v8, v8, v11

    if-eqz v8, :cond_11

    sub-int v8, v5, v4

    not-int v8, v8

    ushr-int/lit8 v8, v8, 0x1f

    const/16 v9, 0x8

    rsub-int/lit8 v8, v8, 0x8

    const/4 v9, 0x0

    :goto_b
    if-ge v9, v8, :cond_10

    const-wide/16 v13, 0xff

    and-long v15, v6, v13

    const-wide/16 v17, 0x80

    cmp-long v15, v15, v17

    if-gez v15, :cond_d

    const/4 v15, 0x1

    goto :goto_c

    :cond_d
    const/4 v15, 0x0

    :goto_c
    if-eqz v15, :cond_f

    shl-int/lit8 v15, v5, 0x3

    add-int/2addr v15, v9

    aget-object v16, v2, v15

    move-object/from16 v10, v16

    check-cast v10, Lv0/p0;

    iget-object v10, v10, Lv0/p0;->g:LO/L;

    if-eqz v10, :cond_e

    const/4 v10, 0x1

    goto :goto_d

    :cond_e
    const/4 v10, 0x0

    :goto_d
    if-nez v10, :cond_f

    invoke-virtual {v1, v15}, LO/M;->m(I)V

    :cond_f
    const/16 v10, 0x8

    shr-long/2addr v6, v10

    add-int/lit8 v9, v9, 0x1

    const/4 v10, 0x7

    goto :goto_b

    :cond_10
    const/16 v10, 0x8

    const-wide/16 v13, 0xff

    const-wide/16 v17, 0x80

    if-ne v8, v10, :cond_12

    goto :goto_e

    :cond_11
    const/16 v10, 0x8

    const-wide/16 v13, 0xff

    const-wide/16 v17, 0x80

    :goto_e
    if-eq v5, v4, :cond_12

    add-int/lit8 v5, v5, 0x1

    goto :goto_a

    :cond_12
    return-void
.end method

.method public final i()Z
    .locals 4

    iget-object v0, p0, Lv0/x;->L:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget v1, p0, Lv0/x;->e0:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_0

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    if-eqz v3, :cond_1

    iput v2, p0, Lv0/x;->e0:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    goto :goto_2

    :cond_1
    :goto_1
    monitor-exit v0

    return v3

    :goto_2
    monitor-exit v0

    throw v1
.end method

.method public final j(LK4/e;)V
    .locals 5

    :try_start_0
    iget-object v0, p0, Lv0/x;->L:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-virtual {p0}, Lv0/x;->n()V

    iget-object v1, p0, Lv0/x;->V:LO/L;

    invoke-static {}, LP3/d5;->b()LO/L;

    move-result-object v2

    iput-object v2, p0, Lv0/x;->V:LO/L;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    :try_start_2
    iget-object v2, p0, Lv0/x;->d0:Lv0/r;

    iget-object v3, p0, Lv0/x;->X:LD/c;

    iget-object v4, v2, Lv0/r;->e:Lw0/a;

    iget-object v4, v4, Lw0/a;->a:Lw0/L;

    invoke-virtual {v4}, Lw0/L;->c()Z

    move-result v4

    if-nez v4, :cond_0

    const-string v4, "Expected applyChanges() to have been called"

    invoke-static {v4}, Lv0/s;->c(Ljava/lang/String;)V

    :cond_0
    iput-object v3, v2, Lv0/r;->P:LD/c;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    const/4 v3, 0x0

    :try_start_3
    invoke-virtual {v2, v1, p1}, Lv0/r;->n(LO/L;LK4/e;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    iput-object v3, v2, Lv0/r;->P:LD/c;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    goto :goto_0

    :catchall_1
    move-exception p1

    :try_start_6
    iput-object v3, v2, Lv0/r;->P:LD/c;

    throw p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception p1

    :try_start_7
    iput-object v1, p0, Lv0/x;->V:LO/L;

    throw p1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    :catchall_3
    move-exception p1

    :try_start_8
    monitor-exit v0

    throw p1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    :goto_0
    :try_start_9
    iget-object v0, p0, Lv0/x;->M:LO/O;

    iget-object v0, v0, LO/O;->I:LO/M;

    invoke-virtual {v0}, LO/M;->g()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lv0/x;->c0:LD0/n;

    iget-object v1, p0, Lv0/x;->M:LO/O;

    iget-object v2, p0, Lv0/x;->d0:Lv0/r;

    invoke-virtual {v2}, Lv0/r;->B()LG0/d;

    move-result-object v2
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    :try_start_a
    invoke-virtual {v0, v1, v2}, LD0/n;->g(Ljava/util/Set;LG0/d;)V

    invoke-virtual {v0}, LD0/n;->b()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    :try_start_b
    invoke-virtual {v0}, LD0/n;->a()V

    goto :goto_1

    :catchall_4
    move-exception p1

    goto :goto_2

    :catchall_5
    move-exception p1

    invoke-virtual {v0}, LD0/n;->a()V

    throw p1

    :cond_1
    :goto_1
    throw p1
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    :goto_2
    invoke-virtual {p0}, Lv0/x;->a()V

    throw p1
.end method

.method public final k(ZLK4/e;)Lv0/i0;
    .locals 10

    iget-object v0, p0, Lv0/x;->Y:Lv0/i0;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "A pausable composition is in progress"

    invoke-static {v0}, Lv0/m0;->b(Ljava/lang/String;)V

    :goto_0
    iget-object v9, p0, Lv0/x;->L:Ljava/lang/Object;

    new-instance v0, Lv0/i0;

    iget-object v8, p0, Lv0/x;->J:Lg1/H0;

    iget-object v3, p0, Lv0/x;->I:Lv0/u;

    iget-object v4, p0, Lv0/x;->d0:Lv0/r;

    iget-object v5, p0, Lv0/x;->M:LO/O;

    move-object v1, v0

    move-object v2, p0

    move-object v6, p2

    move v7, p1

    invoke-direct/range {v1 .. v9}, Lv0/i0;-><init>(Lv0/x;Lv0/u;Lv0/r;LO/O;LK4/e;ZLg1/H0;Ljava/lang/Object;)V

    iput-object v0, p0, Lv0/x;->Y:Lv0/i0;

    return-object v0
.end method

.method public final l()V
    .locals 9

    iget-object v0, p0, Lv0/x;->L:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lv0/x;->Y:Lv0/i0;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "Deactivate is not supported while pausable composition is in progress"

    invoke-static {v1}, Lv0/m0;->b(Ljava/lang/String;)V

    :goto_0
    iget-object v1, p0, Lv0/x;->N:Lv0/C0;

    iget v1, v1, Lv0/C0;->J:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-lez v1, :cond_1

    move v1, v3

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    if-nez v1, :cond_2

    iget-object v4, p0, Lv0/x;->M:LO/O;

    iget-object v4, v4, LO/O;->I:LO/M;

    invoke-virtual {v4}, LO/M;->g()Z

    move-result v4

    if-nez v4, :cond_4

    goto :goto_2

    :catchall_0
    move-exception v1

    goto/16 :goto_6

    :cond_2
    :goto_2
    const-string v4, "Compose:deactivate"

    invoke-static {v4}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iget-object v4, p0, Lv0/x;->c0:LD0/n;

    iget-object v5, p0, Lv0/x;->M:LO/O;

    iget-object v6, p0, Lv0/x;->d0:Lv0/r;

    invoke-virtual {v6}, Lv0/r;->B()LG0/d;

    move-result-object v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    :try_start_2
    invoke-virtual {v4, v5, v6}, LD0/n;->g(Ljava/util/Set;LG0/d;)V

    if-eqz v1, :cond_3

    iget-object v1, p0, Lv0/x;->N:Lv0/C0;

    invoke-virtual {v1}, Lv0/C0;->g()Lv0/F0;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :try_start_3
    iget-object v5, p0, Lv0/x;->c0:LD0/n;

    iget v6, v1, Lv0/F0;->t:I

    new-instance v7, LX2/f;

    const/4 v8, 0x4

    invoke-direct {v7, v5, v8, v1}, LX2/f;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v1, v6, v7}, Lv0/F0;->n(ILK4/e;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    invoke-virtual {v1, v3}, Lv0/F0;->e(Z)V

    iget-object v1, p0, Lv0/x;->J:Lg1/H0;

    invoke-virtual {v1}, Lg1/H0;->j()V

    invoke-virtual {v4}, LD0/n;->c()V

    goto :goto_3

    :catchall_1
    move-exception v1

    goto :goto_4

    :catchall_2
    move-exception v3

    invoke-virtual {v1, v2}, Lv0/F0;->e(Z)V

    throw v3

    :cond_3
    :goto_3
    invoke-virtual {v4}, LD0/n;->b()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :try_start_5
    invoke-virtual {v4}, LD0/n;->a()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    :try_start_6
    invoke-static {}, Landroid/os/Trace;->endSection()V

    :cond_4
    iget-object v1, p0, Lv0/x;->O:LO/L;

    invoke-virtual {v1}, LO/L;->a()V

    iget-object v1, p0, Lv0/x;->R:LO/L;

    invoke-virtual {v1}, LO/L;->a()V

    iget-object v1, p0, Lv0/x;->V:LO/L;

    invoke-virtual {v1}, LO/L;->a()V

    iget-object v1, p0, Lv0/x;->S:Lw0/a;

    iget-object v1, v1, Lw0/a;->a:Lw0/L;

    invoke-virtual {v1}, Lw0/L;->a()V

    iget-object v1, p0, Lv0/x;->T:Lw0/a;

    iget-object v1, v1, Lw0/a;->a:Lw0/L;

    invoke-virtual {v1}, Lw0/L;->a()V

    iget-object v1, p0, Lv0/x;->d0:Lv0/r;

    iget-object v2, v1, Lv0/r;->E:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    iget-object v2, v1, Lv0/r;->s:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    iget-object v2, v1, Lv0/r;->e:Lw0/a;

    iget-object v2, v2, Lw0/a;->a:Lw0/L;

    invoke-virtual {v2}, Lw0/L;->a()V

    const/4 v2, 0x0

    iput-object v2, v1, Lv0/r;->v:LO/y;

    iput v3, p0, Lv0/x;->e0:I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    monitor-exit v0

    return-void

    :catchall_3
    move-exception v1

    goto :goto_5

    :goto_4
    :try_start_7
    invoke-virtual {v4}, LD0/n;->a()V

    throw v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    :goto_5
    :try_start_8
    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    :goto_6
    monitor-exit v0

    throw v1
.end method

.method public final m()V
    .locals 9

    iget-object v0, p0, Lv0/x;->L:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lv0/x;->d0:Lv0/r;

    iget-boolean v1, v1, Lv0/r;->F:Z

    if-eqz v1, :cond_0

    const-string v1, "Composition is disposed while composing. If dispose is triggered by a call in @Composable function, consider wrapping it with SideEffect block."

    invoke-static {v1}, Lv0/m0;->b(Ljava/lang/String;)V

    goto :goto_0

    :catchall_0
    move-exception v1

    goto/16 :goto_5

    :cond_0
    :goto_0
    iget v1, p0, Lv0/x;->e0:I

    const/4 v2, 0x3

    if-eq v1, v2, :cond_6

    iput v2, p0, Lv0/x;->e0:I

    sget v1, Lv0/i;->a:I

    iget-object v1, p0, Lv0/x;->d0:Lv0/r;

    iget-object v1, v1, Lv0/r;->L:Lw0/a;

    if-eqz v1, :cond_1

    invoke-virtual {p0, v1}, Lv0/x;->e(Lw0/a;)V

    :cond_1
    iget-object v1, p0, Lv0/x;->N:Lv0/C0;

    iget v1, v1, Lv0/C0;->J:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-lez v1, :cond_2

    move v1, v3

    goto :goto_1

    :cond_2
    move v1, v2

    :goto_1
    if-nez v1, :cond_3

    iget-object v4, p0, Lv0/x;->M:LO/O;

    iget-object v4, v4, LO/O;->I:LO/M;

    invoke-virtual {v4}, LO/M;->g()Z

    move-result v4

    if-nez v4, :cond_5

    :cond_3
    iget-object v4, p0, Lv0/x;->c0:LD0/n;

    iget-object v5, p0, Lv0/x;->M:LO/O;

    iget-object v6, p0, Lv0/x;->d0:Lv0/r;

    invoke-virtual {v6}, Lv0/r;->B()LG0/d;

    move-result-object v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-virtual {v4, v5, v6}, LD0/n;->g(Ljava/util/Set;LG0/d;)V

    if-eqz v1, :cond_4

    iget-object v1, p0, Lv0/x;->N:Lv0/C0;

    invoke-virtual {v1}, Lv0/C0;->g()Lv0/F0;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    iget-object v5, p0, Lv0/x;->c0:LD0/n;

    iget v6, v1, Lv0/F0;->t:I

    new-instance v7, LE0/a;

    const/16 v8, 0xb

    invoke-direct {v7, v8, v5}, LE0/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v1, v6, v7}, Lv0/F0;->n(ILK4/e;)V

    invoke-virtual {v1}, Lv0/F0;->G()Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :try_start_3
    invoke-virtual {v1, v3}, Lv0/F0;->e(Z)V

    iget-object v1, p0, Lv0/x;->J:Lg1/H0;

    invoke-virtual {v1}, Lg1/H0;->b()V

    iget-object v1, p0, Lv0/x;->J:Lg1/H0;

    invoke-virtual {v1}, Lg1/H0;->j()V

    invoke-virtual {v4}, LD0/n;->c()V

    goto :goto_2

    :catchall_1
    move-exception v1

    goto :goto_3

    :catchall_2
    move-exception v3

    invoke-virtual {v1, v2}, Lv0/F0;->e(Z)V

    throw v3

    :cond_4
    :goto_2
    invoke-virtual {v4}, LD0/n;->b()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    invoke-virtual {v4}, LD0/n;->a()V

    :cond_5
    iget-object v1, p0, Lv0/x;->d0:Lv0/r;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v2, "Compose:Composer.dispose"

    invoke-static {v2}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    iget-object v2, v1, Lv0/r;->b:Lv0/u;

    invoke-virtual {v2, v1}, Lv0/u;->s(Lv0/r;)V

    iget-object v2, v1, Lv0/r;->E:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    iget-object v2, v1, Lv0/r;->s:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    iget-object v2, v1, Lv0/r;->e:Lw0/a;

    iget-object v2, v2, Lw0/a;->a:Lw0/L;

    invoke-virtual {v2}, Lw0/L;->a()V

    const/4 v2, 0x0

    iput-object v2, v1, Lv0/r;->v:LO/y;

    iget-object v1, v1, Lv0/r;->a:Lg1/H0;

    invoke-virtual {v1}, Lg1/H0;->b()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    :try_start_6
    invoke-static {}, Landroid/os/Trace;->endSection()V

    goto :goto_4

    :catchall_3
    move-exception v1

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v1

    :goto_3
    invoke-virtual {v4}, LD0/n;->a()V

    throw v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    :cond_6
    :goto_4
    monitor-exit v0

    iget-object v0, p0, Lv0/x;->I:Lv0/u;

    invoke-virtual {v0, p0}, Lv0/u;->t(Lv0/x;)V

    return-void

    :goto_5
    monitor-exit v0

    throw v1
.end method

.method public final n()V
    .locals 5

    iget-object v0, p0, Lv0/x;->K:Ljava/util/concurrent/atomic/AtomicReference;

    sget-object v1, Lv0/b;->a:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_3

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    instance-of v1, v2, Ljava/util/Set;

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    check-cast v2, Ljava/util/Set;

    invoke-virtual {p0, v2, v3}, Lv0/x;->c(Ljava/util/Set;Z)V

    goto :goto_1

    :cond_0
    instance-of v1, v2, [Ljava/lang/Object;

    if-eqz v1, :cond_1

    check-cast v2, [Ljava/util/Set;

    array-length v0, v2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_3

    aget-object v4, v2, v1

    invoke-virtual {p0, v4, v3}, Lv0/x;->c(Ljava/util/Set;Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "corrupt pendingModifications drain: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lv0/s;->d(Ljava/lang/String;)Ljava/lang/Void;

    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :cond_2
    const-string v0, "pending composition has not been applied"

    invoke-static {v0}, Lv0/s;->d(Ljava/lang/String;)Ljava/lang/Void;

    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :cond_3
    :goto_1
    return-void
.end method

.method public final o()V
    .locals 5

    iget-object v0, p0, Lv0/x;->K:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lv0/b;->a:Ljava/lang/Object;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    instance-of v2, v1, Ljava/util/Set;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    check-cast v1, Ljava/util/Set;

    invoke-virtual {p0, v1, v3}, Lv0/x;->c(Ljava/util/Set;Z)V

    goto :goto_1

    :cond_0
    instance-of v2, v1, [Ljava/lang/Object;

    if-eqz v2, :cond_1

    check-cast v1, [Ljava/util/Set;

    array-length v0, v1

    move v2, v3

    :goto_0
    if-ge v2, v0, :cond_3

    aget-object v4, v1, v2

    invoke-virtual {p0, v4, v3}, Lv0/x;->c(Ljava/util/Set;Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    if-nez v1, :cond_2

    const-string v0, "calling recordModificationsOf and applyChanges concurrently is not supported"

    invoke-static {v0}, Lv0/s;->d(Ljava/lang/String;)Ljava/lang/Void;

    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "corrupt pendingModifications drain: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lv0/s;->d(Ljava/lang/String;)Ljava/lang/Void;

    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :cond_3
    :goto_1
    return-void
.end method

.method public final p()V
    .locals 5

    iget-object v0, p0, Lv0/x;->K:Ljava/util/concurrent/atomic/AtomicReference;

    sget-object v1, Ly4/u;->I:Ly4/u;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lv0/b;->a:Ljava/lang/Object;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    instance-of v2, v1, Ljava/util/Set;

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    check-cast v1, Ljava/util/Set;

    invoke-virtual {p0, v1, v3}, Lv0/x;->c(Ljava/util/Set;Z)V

    goto :goto_1

    :cond_1
    instance-of v2, v1, [Ljava/lang/Object;

    if-eqz v2, :cond_2

    check-cast v1, [Ljava/util/Set;

    array-length v0, v1

    move v2, v3

    :goto_0
    if-ge v2, v0, :cond_3

    aget-object v4, v1, v2

    invoke-virtual {p0, v4, v3}, Lv0/x;->c(Ljava/util/Set;Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "corrupt pendingModifications drain: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lv0/s;->d(Ljava/lang/String;)Ljava/lang/Void;

    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :cond_3
    :goto_1
    return-void
.end method

.method public final q()V
    .locals 2

    iget v0, p0, Lv0/x;->e0:I

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const-string v0, ""

    goto :goto_0

    :cond_1
    const-string v0, "The composition is disposed"

    goto :goto_0

    :cond_2
    const-string v0, "A previous pausable composition for this composition was cancelled. This composition must be disposed."

    goto :goto_0

    :cond_3
    const-string v0, "The composition should be activated before setting content."

    :goto_0
    invoke-static {v0}, Lv0/m0;->b(Ljava/lang/String;)V

    :goto_1
    iget-object v0, p0, Lv0/x;->Y:Lv0/i0;

    if-nez v0, :cond_4

    goto :goto_2

    :cond_4
    const-string v0, "A pausable composition is in progress"

    invoke-static {v0}, Lv0/m0;->b(Ljava/lang/String;)V

    :goto_2
    return-void
.end method

.method public final r(Ljava/util/ArrayList;)V
    .locals 5

    iget-object v0, p0, Lv0/x;->d0:Lv0/r;

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lx4/f;

    iget-object v3, v3, Lx4/f;->I:Ljava/lang/Object;

    check-cast v3, Lv0/X;

    const/4 v4, 0x0

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v4, p0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    const-string v1, "Check failed"

    invoke-static {v1}, Lv0/s;->c(Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-virtual {v0, p1}, Lv0/r;->E(Ljava/util/ArrayList;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v0}, Lv0/r;->i()V

    return-void

    :catchall_0
    move-exception p1

    invoke-virtual {v0}, Lv0/r;->a()V

    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception p1

    iget-object v1, p0, Lv0/x;->M:LO/O;

    :try_start_3
    iget-object v2, v1, LO/O;->I:LO/M;

    invoke-virtual {v2}, LO/M;->g()Z

    move-result v2

    if-nez v2, :cond_2

    iget-object v2, p0, Lv0/x;->c0:LD0/n;

    invoke-virtual {v0}, Lv0/r;->B()LG0/d;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    invoke-virtual {v2, v1, v0}, LD0/n;->g(Ljava/util/Set;LG0/d;)V

    invoke-virtual {v2}, LD0/n;->b()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    :try_start_5
    invoke-virtual {v2}, LD0/n;->a()V

    goto :goto_2

    :catchall_2
    move-exception p1

    goto :goto_3

    :catchall_3
    move-exception p1

    invoke-virtual {v2}, LD0/n;->a()V

    throw p1

    :cond_2
    :goto_2
    throw p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :goto_3
    invoke-virtual {p0}, Lv0/x;->a()V

    throw p1
.end method

.method public final s(Lv0/p0;Ljava/lang/Object;)Lv0/O;
    .locals 2

    iget v0, p1, Lv0/p0;->b:I

    and-int/lit8 v1, v0, 0x2

    if-eqz v1, :cond_0

    or-int/lit8 v0, v0, 0x4

    iput v0, p1, Lv0/p0;->b:I

    :cond_0
    iget-object v0, p1, Lv0/p0;->c:Lv0/a;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lv0/a;->a()Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lv0/x;->N:Lv0/C0;

    invoke-virtual {v1, v0}, Lv0/C0;->h(Lv0/a;)Z

    move-result v1

    if-nez v1, :cond_3

    iget-object v0, p0, Lv0/x;->L:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lv0/x;->Z:Lv0/x;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    if-eqz v1, :cond_2

    iget-object v0, v1, Lv0/x;->d0:Lv0/r;

    iget-boolean v1, v0, Lv0/r;->F:Z

    if-eqz v1, :cond_2

    invoke-virtual {v0, p1, p2}, Lv0/r;->f0(Lv0/p0;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    sget-object p1, Lv0/O;->L:Lv0/O;

    return-object p1

    :cond_2
    sget-object p1, Lv0/O;->I:Lv0/O;

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit v0

    throw p1

    :cond_3
    iget-object v1, p1, Lv0/p0;->d:LK4/e;

    if-eqz v1, :cond_5

    invoke-virtual {p0, p1, v0, p2}, Lv0/x;->u(Lv0/p0;Lv0/a;Ljava/lang/Object;)Lv0/O;

    move-result-object p1

    sget-object p2, Lv0/O;->I:Lv0/O;

    if-eq p1, p2, :cond_4

    iget-object p2, p0, Lv0/x;->b0:LV/H0;

    invoke-virtual {p2}, LV/H0;->b()V

    :cond_4
    return-object p1

    :cond_5
    sget-object p1, Lv0/O;->I:Lv0/O;

    return-object p1

    :cond_6
    :goto_0
    sget-object p1, Lv0/O;->I:Lv0/O;

    return-object p1
.end method

.method public final t()V
    .locals 7

    iget-object v0, p0, Lv0/x;->L:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lv0/x;->N:Lv0/C0;

    iget-object v1, v1, Lv0/C0;->K:[Ljava/lang/Object;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    instance-of v5, v4, Lv0/p0;

    const/4 v6, 0x0

    if-eqz v5, :cond_0

    check-cast v4, Lv0/p0;

    goto :goto_1

    :catchall_0
    move-exception v1

    goto :goto_2

    :cond_0
    move-object v4, v6

    :goto_1
    if-eqz v4, :cond_1

    iget-object v5, v4, Lv0/p0;->a:Lv0/x;

    if-eqz v5, :cond_1

    invoke-virtual {v5, v4, v6}, Lv0/x;->s(Lv0/p0;Ljava/lang/Object;)Lv0/O;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    monitor-exit v0

    return-void

    :goto_2
    monitor-exit v0

    throw v1
.end method

.method public final u(Lv0/p0;Lv0/a;Ljava/lang/Object;)Lv0/O;
    .locals 20

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    iget-object v4, v1, Lv0/x;->L:Ljava/lang/Object;

    monitor-enter v4

    :try_start_0
    iget-object v5, v1, Lv0/x;->Z:Lv0/x;

    const/4 v6, 0x0

    if-eqz v5, :cond_3

    iget-object v7, v1, Lv0/x;->N:Lv0/C0;

    iget v8, v1, Lv0/x;->a0:I

    iget-boolean v9, v7, Lv0/C0;->O:Z

    if-eqz v9, :cond_0

    const-string v9, "Writer is active"

    invoke-static {v9}, Lv0/s;->c(Ljava/lang/String;)V

    :cond_0
    if-ltz v8, :cond_1

    iget v9, v7, Lv0/C0;->J:I

    if-ge v8, v9, :cond_1

    goto :goto_0

    :cond_1
    const-string v9, "Invalid group index"

    invoke-static {v9}, Lv0/s;->c(Ljava/lang/String;)V

    :goto_0
    invoke-virtual {v7, v2}, Lv0/C0;->h(Lv0/a;)Z

    move-result v9

    if-eqz v9, :cond_2

    iget-object v7, v7, Lv0/C0;->I:[I

    mul-int/lit8 v9, v8, 0x5

    add-int/lit8 v9, v9, 0x3

    aget v7, v7, v9

    add-int/2addr v7, v8

    iget v9, v2, Lv0/a;->a:I

    if-gt v8, v9, :cond_2

    if-ge v9, v7, :cond_2

    goto :goto_1

    :cond_2
    move-object v5, v6

    :goto_1
    move-object v6, v5

    goto :goto_2

    :catchall_0
    move-exception v0

    goto/16 :goto_9

    :cond_3
    :goto_2
    if-nez v6, :cond_e

    iget-object v5, v1, Lv0/x;->d0:Lv0/r;

    iget-boolean v7, v5, Lv0/r;->F:Z

    if-eqz v7, :cond_4

    invoke-virtual {v5, v0, v3}, Lv0/r;->f0(Lv0/p0;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    const/4 v5, 0x1

    goto :goto_3

    :cond_4
    const/4 v5, 0x0

    :goto_3
    if-eqz v5, :cond_5

    sget-object v0, Lv0/O;->L:Lv0/O;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v4

    return-object v0

    :cond_5
    if-nez v3, :cond_6

    :try_start_1
    iget-object v5, v1, Lv0/x;->V:LO/L;

    sget-object v7, Lv0/U;->M:Lv0/U;

    invoke-virtual {v5, v0, v7}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_7

    :cond_6
    instance-of v5, v3, Lv0/E;

    if-nez v5, :cond_7

    iget-object v5, v1, Lv0/x;->V:LO/L;

    sget-object v7, Lv0/U;->M:Lv0/U;

    invoke-virtual {v5, v0, v7}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_7

    :cond_7
    iget-object v5, v1, Lv0/x;->V:LO/L;

    invoke-virtual {v5, v0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_d

    instance-of v7, v5, LO/M;

    if-eqz v7, :cond_c

    check-cast v5, LO/M;

    iget-object v7, v5, LO/M;->b:[Ljava/lang/Object;

    iget-object v5, v5, LO/M;->a:[J

    array-length v9, v5

    add-int/lit8 v9, v9, -0x2

    if-ltz v9, :cond_d

    const/4 v10, 0x0

    :goto_4
    aget-wide v11, v5, v10

    not-long v13, v11

    const/4 v15, 0x7

    shl-long/2addr v13, v15

    and-long/2addr v13, v11

    const-wide v15, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v13, v15

    cmp-long v13, v13, v15

    if-eqz v13, :cond_b

    sub-int v13, v10, v9

    not-int v13, v13

    ushr-int/lit8 v13, v13, 0x1f

    const/16 v14, 0x8

    rsub-int/lit8 v13, v13, 0x8

    const/4 v15, 0x0

    :goto_5
    if-ge v15, v13, :cond_a

    const-wide/16 v16, 0xff

    and-long v16, v11, v16

    const-wide/16 v18, 0x80

    cmp-long v16, v16, v18

    if-gez v16, :cond_9

    shl-int/lit8 v16, v10, 0x3

    add-int v16, v16, v15

    aget-object v8, v7, v16

    sget-object v14, Lv0/U;->M:Lv0/U;

    if-ne v8, v14, :cond_8

    goto :goto_7

    :cond_8
    const/16 v8, 0x8

    goto :goto_6

    :cond_9
    move v8, v14

    :goto_6
    shr-long/2addr v11, v8

    add-int/lit8 v15, v15, 0x1

    move v14, v8

    goto :goto_5

    :cond_a
    move v8, v14

    if-ne v13, v8, :cond_d

    :cond_b
    if-eq v10, v9, :cond_d

    add-int/lit8 v10, v10, 0x1

    goto :goto_4

    :cond_c
    sget-object v7, Lv0/U;->M:Lv0/U;

    if-ne v5, v7, :cond_d

    goto :goto_7

    :cond_d
    iget-object v5, v1, Lv0/x;->V:LO/L;

    invoke-static {v5, v0, v3}, LP3/d5;->a(LO/L;Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_e
    :goto_7
    monitor-exit v4

    if-eqz v6, :cond_f

    invoke-virtual {v6, v0, v2, v3}, Lv0/x;->u(Lv0/p0;Lv0/a;Ljava/lang/Object;)Lv0/O;

    move-result-object v0

    return-object v0

    :cond_f
    iget-object v0, v1, Lv0/x;->I:Lv0/u;

    invoke-virtual {v0, v1}, Lv0/u;->k(Lv0/x;)V

    iget-object v0, v1, Lv0/x;->d0:Lv0/r;

    iget-boolean v0, v0, Lv0/r;->F:Z

    if-eqz v0, :cond_10

    sget-object v0, Lv0/O;->K:Lv0/O;

    goto :goto_8

    :cond_10
    sget-object v0, Lv0/O;->J:Lv0/O;

    :goto_8
    return-object v0

    :goto_9
    monitor-exit v4

    throw v0
.end method

.method public final v(Ljava/lang/Object;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lv0/x;->O:LO/L;

    invoke-virtual {v2, v1}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_4

    instance-of v3, v2, LO/M;

    iget-object v4, v0, Lv0/x;->U:LO/L;

    if-eqz v3, :cond_3

    check-cast v2, LO/M;

    iget-object v3, v2, LO/M;->b:[Ljava/lang/Object;

    iget-object v2, v2, LO/M;->a:[J

    array-length v5, v2

    add-int/lit8 v5, v5, -0x2

    if-ltz v5, :cond_4

    const/4 v6, 0x0

    move v7, v6

    :goto_0
    aget-wide v8, v2, v7

    not-long v10, v8

    const/4 v12, 0x7

    shl-long/2addr v10, v12

    and-long/2addr v10, v8

    const-wide v12, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v10, v12

    cmp-long v10, v10, v12

    if-eqz v10, :cond_2

    sub-int v10, v7, v5

    not-int v10, v10

    ushr-int/lit8 v10, v10, 0x1f

    const/16 v11, 0x8

    rsub-int/lit8 v10, v10, 0x8

    move v12, v6

    :goto_1
    if-ge v12, v10, :cond_1

    const-wide/16 v13, 0xff

    and-long/2addr v13, v8

    const-wide/16 v15, 0x80

    cmp-long v13, v13, v15

    if-gez v13, :cond_0

    shl-int/lit8 v13, v7, 0x3

    add-int/2addr v13, v12

    aget-object v13, v3, v13

    check-cast v13, Lv0/p0;

    invoke-virtual {v13, v1}, Lv0/p0;->c(Ljava/lang/Object;)Lv0/O;

    move-result-object v14

    sget-object v15, Lv0/O;->L:Lv0/O;

    if-ne v14, v15, :cond_0

    invoke-static {v4, v1, v13}, LP3/d5;->a(LO/L;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_0
    shr-long/2addr v8, v11

    add-int/lit8 v12, v12, 0x1

    goto :goto_1

    :cond_1
    if-ne v10, v11, :cond_4

    :cond_2
    if-eq v7, v5, :cond_4

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_3
    check-cast v2, Lv0/p0;

    invoke-virtual {v2, v1}, Lv0/p0;->c(Ljava/lang/Object;)Lv0/O;

    move-result-object v3

    sget-object v5, Lv0/O;->L:Lv0/O;

    if-ne v3, v5, :cond_4

    invoke-static {v4, v1, v2}, LP3/d5;->a(LO/L;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_4
    return-void
.end method

.method public final w(Ljava/util/Set;)Z
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    instance-of v2, v1, Lx0/e;

    iget-object v3, v0, Lv0/x;->R:LO/L;

    iget-object v4, v0, Lv0/x;->O:LO/L;

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v2, :cond_4

    check-cast v1, Lx0/e;

    iget-object v1, v1, Lx0/e;->I:LO/M;

    iget-object v2, v1, LO/M;->b:[Ljava/lang/Object;

    iget-object v1, v1, LO/M;->a:[J

    array-length v7, v1

    add-int/lit8 v7, v7, -0x2

    if-ltz v7, :cond_7

    move v8, v5

    :goto_0
    aget-wide v9, v1, v8

    not-long v11, v9

    const/4 v13, 0x7

    shl-long/2addr v11, v13

    and-long/2addr v11, v9

    const-wide v13, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v11, v13

    cmp-long v11, v11, v13

    if-eqz v11, :cond_3

    sub-int v11, v8, v7

    not-int v11, v11

    ushr-int/lit8 v11, v11, 0x1f

    const/16 v12, 0x8

    rsub-int/lit8 v11, v11, 0x8

    move v13, v5

    :goto_1
    if-ge v13, v11, :cond_2

    const-wide/16 v14, 0xff

    and-long/2addr v14, v9

    const-wide/16 v16, 0x80

    cmp-long v14, v14, v16

    if-gez v14, :cond_1

    shl-int/lit8 v14, v8, 0x3

    add-int/2addr v14, v13

    aget-object v14, v2, v14

    invoke-virtual {v4, v14}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_0

    invoke-virtual {v3, v14}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_1

    :cond_0
    return v6

    :cond_1
    shr-long/2addr v9, v12

    add-int/lit8 v13, v13, 0x1

    goto :goto_1

    :cond_2
    if-ne v11, v12, :cond_7

    :cond_3
    if-eq v8, v7, :cond_7

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_4
    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v4, v2}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_6

    invoke-virtual {v3, v2}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    :cond_6
    return v6

    :cond_7
    return v5
.end method

.method public final x()Z
    .locals 7

    iget-object v0, p0, Lv0/x;->L:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lv0/x;->Y:Lv0/i0;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    iget-object v3, v1, Lv0/i0;->h:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v3

    sget-object v4, Lv0/j0;->M:Lv0/j0;

    if-ne v3, v4, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Lv0/i0;->e()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return v2

    :catchall_0
    move-exception v1

    goto/16 :goto_6

    :cond_1
    :goto_0
    :try_start_1
    invoke-virtual {p0}, Lv0/x;->n()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    iget-object v1, p0, Lv0/x;->V:LO/L;

    invoke-static {}, LP3/d5;->b()LO/L;

    move-result-object v3

    iput-object v3, p0, Lv0/x;->V:LO/L;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    :try_start_3
    iget-object v3, p0, Lv0/x;->d0:Lv0/r;

    iget-object v4, p0, Lv0/x;->X:LD/c;

    iget-object v5, v3, Lv0/r;->e:Lw0/a;

    iget-object v5, v5, Lw0/a;->a:Lw0/L;

    invoke-virtual {v5}, Lw0/L;->c()Z

    move-result v6

    if-nez v6, :cond_2

    const-string v6, "Expected applyChanges() to have been called"

    invoke-static {v6}, Lv0/s;->c(Ljava/lang/String;)V

    :cond_2
    iget v6, v1, LO/L;->e:I

    if-gtz v6, :cond_3

    iget-object v6, v3, Lv0/r;->s:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_3

    goto :goto_1

    :cond_3
    iput-object v4, v3, Lv0/r;->P:LD/c;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    const/4 v2, 0x0

    :try_start_4
    invoke-virtual {v3, v1, v2}, Lv0/r;->n(LO/L;LK4/e;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :try_start_5
    iput-object v2, v3, Lv0/r;->P:LD/c;

    invoke-virtual {v5}, Lw0/L;->d()Z

    move-result v2

    :goto_1
    if-nez v2, :cond_4

    invoke-virtual {p0}, Lv0/x;->o()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v2

    goto :goto_3

    :cond_4
    :goto_2
    monitor-exit v0

    return v2

    :catchall_2
    move-exception v4

    :try_start_6
    iput-object v2, v3, Lv0/r;->P:LD/c;

    throw v4
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :goto_3
    :try_start_7
    iput-object v1, p0, Lv0/x;->V:LO/L;

    throw v2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    :catchall_3
    move-exception v1

    :try_start_8
    iget-object v2, p0, Lv0/x;->M:LO/O;

    iget-object v2, v2, LO/O;->I:LO/M;

    invoke-virtual {v2}, LO/M;->g()Z

    move-result v2

    if-nez v2, :cond_5

    iget-object v2, p0, Lv0/x;->c0:LD0/n;

    iget-object v3, p0, Lv0/x;->M:LO/O;

    iget-object v4, p0, Lv0/x;->d0:Lv0/r;

    invoke-virtual {v4}, Lv0/r;->B()LG0/d;

    move-result-object v4
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    :try_start_9
    invoke-virtual {v2, v3, v4}, LD0/n;->g(Ljava/util/Set;LG0/d;)V

    invoke-virtual {v2}, LD0/n;->b()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    :try_start_a
    invoke-virtual {v2}, LD0/n;->a()V

    goto :goto_4

    :catchall_4
    move-exception v1

    goto :goto_5

    :catchall_5
    move-exception v1

    invoke-virtual {v2}, LD0/n;->a()V

    throw v1

    :cond_5
    :goto_4
    throw v1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    :goto_5
    :try_start_b
    invoke-virtual {p0}, Lv0/x;->a()V

    throw v1
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    :goto_6
    monitor-exit v0

    throw v1
.end method

.method public final y(Lx0/e;)V
    .locals 4

    :goto_0
    iget-object v0, p0, Lv0/x;->K:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_3

    sget-object v1, Lv0/b;->a:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    instance-of v1, v0, Ljava/util/Set;

    if-eqz v1, :cond_1

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/util/Set;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const/4 v2, 0x1

    aput-object p1, v1, v2

    goto :goto_2

    :cond_1
    instance-of v1, v0, [Ljava/lang/Object;

    if-eqz v1, :cond_2

    move-object v1, v0

    check-cast v1, [Ljava/util/Set;

    array-length v2, v1

    add-int/lit8 v3, v2, 0x1

    invoke-static {v1, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    aput-object p1, v1, v2

    goto :goto_2

    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "corrupt pendingModifications: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lv0/x;->K:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    :goto_1
    move-object v1, p1

    :goto_2
    iget-object v2, p0, Lv0/x;->K:Ljava/util/concurrent/atomic/AtomicReference;

    :cond_4
    invoke-virtual {v2, v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    if-nez v0, :cond_5

    iget-object p1, p0, Lv0/x;->L:Ljava/lang/Object;

    monitor-enter p1

    :try_start_0
    invoke-virtual {p0}, Lv0/x;->o()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p1

    goto :goto_3

    :catchall_0
    move-exception v0

    monitor-exit p1

    throw v0

    :cond_5
    :goto_3
    return-void

    :cond_6
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v3

    if-eq v3, v0, :cond_4

    goto :goto_0
.end method

.method public final z(Ljava/lang/Object;)V
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lv0/x;->d0:Lv0/r;

    iget v3, v2, Lv0/r;->A:I

    if-lez v3, :cond_0

    goto/16 :goto_7

    :cond_0
    invoke-virtual {v2}, Lv0/r;->z()Lv0/p0;

    move-result-object v2

    if-eqz v2, :cond_c

    iget v3, v2, Lv0/p0;->b:I

    const/4 v4, 0x1

    or-int/2addr v3, v4

    iput v3, v2, Lv0/p0;->b:I

    and-int/lit8 v3, v3, 0x20

    if-eqz v3, :cond_2

    :cond_1
    const/4 v3, 0x0

    goto :goto_1

    :cond_2
    iget-object v3, v2, Lv0/p0;->f:LO/D;

    if-nez v3, :cond_3

    new-instance v3, LO/D;

    invoke-direct {v3}, LO/D;-><init>()V

    iput-object v3, v2, Lv0/p0;->f:LO/D;

    :cond_3
    iget v6, v2, Lv0/p0;->e:I

    invoke-virtual {v3, v1}, LO/D;->c(Ljava/lang/Object;)I

    move-result v7

    if-gez v7, :cond_4

    not-int v7, v7

    const/4 v8, -0x1

    goto :goto_0

    :cond_4
    iget-object v8, v3, LO/D;->c:[I

    aget v8, v8, v7

    :goto_0
    iget-object v9, v3, LO/D;->b:[Ljava/lang/Object;

    aput-object v1, v9, v7

    iget-object v3, v3, LO/D;->c:[I

    aput v6, v3, v7

    iget v3, v2, Lv0/p0;->e:I

    if-ne v8, v3, :cond_1

    move v3, v4

    :goto_1
    iget-object v6, v0, Lv0/x;->b0:LV/H0;

    invoke-virtual {v6}, LV/H0;->b()V

    if-nez v3, :cond_c

    instance-of v3, v1, LF0/E;

    if-eqz v3, :cond_5

    move-object v3, v1

    check-cast v3, LF0/E;

    invoke-virtual {v3, v4}, LF0/E;->g(I)V

    :cond_5
    iget-object v3, v0, Lv0/x;->O:LO/L;

    invoke-static {v3, v1, v2}, LP3/d5;->a(LO/L;Ljava/lang/Object;Ljava/lang/Object;)V

    instance-of v3, v1, Lv0/E;

    if-eqz v3, :cond_c

    move-object v3, v1

    check-cast v3, Lv0/E;

    invoke-virtual {v3}, Lv0/E;->i()Lv0/D;

    move-result-object v6

    iget-object v7, v0, Lv0/x;->R:LO/L;

    invoke-static {v7, v1}, LP3/d5;->d(LO/L;Ljava/lang/Object;)V

    iget-object v8, v6, Lv0/D;->e:LO/D;

    iget-object v9, v8, LO/D;->b:[Ljava/lang/Object;

    iget-object v8, v8, LO/D;->a:[J

    array-length v10, v8

    add-int/lit8 v10, v10, -0x2

    if-ltz v10, :cond_a

    const/4 v11, 0x0

    :goto_2
    aget-wide v12, v8, v11

    not-long v14, v12

    const/16 v16, 0x7

    shl-long v14, v14, v16

    and-long/2addr v14, v12

    const-wide v16, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long v14, v14, v16

    cmp-long v14, v14, v16

    if-eqz v14, :cond_9

    sub-int v14, v11, v10

    not-int v14, v14

    ushr-int/lit8 v14, v14, 0x1f

    const/16 v15, 0x8

    rsub-int/lit8 v14, v14, 0x8

    const/4 v5, 0x0

    :goto_3
    if-ge v5, v14, :cond_8

    const-wide/16 v17, 0xff

    and-long v17, v12, v17

    const-wide/16 v19, 0x80

    cmp-long v17, v17, v19

    if-gez v17, :cond_7

    shl-int/lit8 v17, v11, 0x3

    add-int v17, v17, v5

    aget-object v17, v9, v17

    move-object/from16 v15, v17

    check-cast v15, LF0/D;

    instance-of v4, v15, LF0/E;

    if-eqz v4, :cond_6

    move-object v4, v15

    check-cast v4, LF0/E;

    const/4 v0, 0x1

    invoke-virtual {v4, v0}, LF0/E;->g(I)V

    goto :goto_4

    :cond_6
    const/4 v0, 0x1

    :goto_4
    invoke-static {v7, v15, v1}, LP3/d5;->a(LO/L;Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v4, 0x8

    goto :goto_5

    :cond_7
    move v0, v4

    move v4, v15

    :goto_5
    shr-long/2addr v12, v4

    add-int/lit8 v5, v5, 0x1

    move v15, v4

    move v4, v0

    move-object/from16 v0, p0

    goto :goto_3

    :cond_8
    move v0, v4

    move v4, v15

    if-ne v14, v4, :cond_a

    goto :goto_6

    :cond_9
    move v0, v4

    :goto_6
    if-eq v11, v10, :cond_a

    add-int/lit8 v11, v11, 0x1

    move v4, v0

    move-object/from16 v0, p0

    goto :goto_2

    :cond_a
    iget-object v0, v6, Lv0/D;->f:Ljava/lang/Object;

    iget-object v1, v2, Lv0/p0;->g:LO/L;

    if-nez v1, :cond_b

    new-instance v1, LO/L;

    invoke-direct {v1}, LO/L;-><init>()V

    iput-object v1, v2, Lv0/p0;->g:LO/L;

    :cond_b
    invoke-virtual {v1, v3, v0}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_c
    :goto_7
    return-void
.end method
