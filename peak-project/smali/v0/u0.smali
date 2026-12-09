.class public final synthetic Lv0/u0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:Lv0/v0;

.field public final synthetic J:LO/M;

.field public final synthetic K:LO/M;

.field public final synthetic L:Ljava/util/List;

.field public final synthetic M:Ljava/util/List;

.field public final synthetic N:LO/M;

.field public final synthetic O:Ljava/util/List;

.field public final synthetic P:LO/M;

.field public final synthetic Q:Ljava/util/Set;


# direct methods
.method public synthetic constructor <init>(Lv0/v0;LO/M;LO/M;Ljava/util/List;Ljava/util/List;LO/M;Ljava/util/List;LO/M;Ljava/util/Set;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv0/u0;->I:Lv0/v0;

    iput-object p2, p0, Lv0/u0;->J:LO/M;

    iput-object p3, p0, Lv0/u0;->K:LO/M;

    iput-object p4, p0, Lv0/u0;->L:Ljava/util/List;

    iput-object p5, p0, Lv0/u0;->M:Ljava/util/List;

    iput-object p6, p0, Lv0/u0;->N:LO/M;

    iput-object p7, p0, Lv0/u0;->O:Ljava/util/List;

    iput-object p8, p0, Lv0/u0;->P:LO/M;

    iput-object p9, p0, Lv0/u0;->Q:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 32

    move-object/from16 v1, p0

    iget-object v2, v1, Lv0/u0;->I:Lv0/v0;

    iget-object v8, v1, Lv0/u0;->J:LO/M;

    iget-object v9, v1, Lv0/u0;->K:LO/M;

    iget-object v10, v1, Lv0/u0;->L:Ljava/util/List;

    iget-object v4, v1, Lv0/u0;->M:Ljava/util/List;

    iget-object v11, v1, Lv0/u0;->N:LO/M;

    iget-object v12, v1, Lv0/u0;->O:Ljava/util/List;

    iget-object v13, v1, Lv0/u0;->P:LO/M;

    iget-object v0, v1, Lv0/u0;->Q:Ljava/util/Set;

    move-object/from16 v3, p1

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    iget-object v3, v2, Lv0/v0;->b:Ljava/lang/Object;

    monitor-enter v3

    :try_start_0
    invoke-virtual {v2}, Lv0/v0;->x()Z

    move-result v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_15

    monitor-exit v3

    const/4 v14, 0x1

    if-eqz v7, :cond_2

    const-string v7, "Recomposer:animation"

    invoke-static {v7}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    :try_start_1
    iget-object v7, v2, Lv0/v0;->a:Lv0/f;

    invoke-virtual {v7, v5, v6}, Lv0/f;->a(J)V

    sget-object v5, LF0/q;->c:Ljava/lang/Object;

    monitor-enter v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    sget-object v6, LF0/q;->j:LF0/c;

    iget-object v6, v6, LF0/d;->h:LO/M;

    if-eqz v6, :cond_0

    invoke-virtual {v6}, LO/M;->h()Z

    move-result v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-ne v6, v14, :cond_0

    move v6, v14

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :goto_0
    :try_start_3
    monitor-exit v5

    if-eqz v6, :cond_1

    invoke-static {}, LF0/q;->a()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :cond_1
    invoke-static {}, Landroid/os/Trace;->endSection()V

    goto :goto_2

    :goto_1
    :try_start_4
    monitor-exit v5

    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0

    :cond_2
    :goto_2
    const-string v5, "Recomposer:recompose"

    invoke-static {v5}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    :try_start_5
    invoke-virtual {v2}, Lv0/v0;->G()Z

    iget-object v5, v2, Lv0/v0;->b:Ljava/lang/Object;

    monitor-enter v5
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    :try_start_6
    iget-object v6, v2, Lv0/v0;->h:Lx0/b;

    iget-object v7, v6, Lx0/b;->I:[Ljava/lang/Object;

    iget v6, v6, Lx0/b;->K:I

    const/4 v15, 0x0

    :goto_3
    if-ge v15, v6, :cond_3

    aget-object v16, v7, v15

    move-object/from16 v3, v16

    check-cast v3, Lv0/x;

    invoke-interface {v10, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    add-int/lit8 v15, v15, 0x1

    goto :goto_3

    :catchall_2
    move-exception v0

    goto/16 :goto_29

    :cond_3
    iget-object v3, v2, Lv0/v0;->h:Lx0/b;

    invoke-virtual {v3}, Lx0/b;->h()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :try_start_7
    monitor-exit v5

    invoke-virtual {v8}, LO/M;->b()V

    invoke-virtual {v9}, LO/M;->b()V

    :cond_4
    :goto_4
    invoke-interface {v10}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    const/4 v5, 0x2

    if-eqz v3, :cond_5

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_6

    :cond_5
    move-object/from16 v25, v4

    const/4 v7, 0x0

    goto/16 :goto_1d

    :cond_6
    invoke-static {}, LF0/q;->k()LF0/h;

    move-result-object v0

    instance-of v3, v0, LF0/d;

    const/4 v6, 0x0

    if-eqz v3, :cond_7

    new-instance v3, LF0/I;

    move-object/from16 v16, v0

    check-cast v16, LF0/d;

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x1

    const/16 v20, 0x0

    move-object v15, v3

    invoke-direct/range {v15 .. v20}, LF0/I;-><init>(LF0/d;LK4/c;LK4/c;ZZ)V

    :goto_5
    move-object v14, v3

    goto :goto_6

    :catchall_3
    move-exception v0

    goto/16 :goto_2a

    :cond_7
    new-instance v3, LF0/J;

    const/4 v7, 0x0

    invoke-direct {v3, v0, v6, v14, v7}, LF0/J;-><init>(LF0/h;LK4/c;ZZ)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_5

    :goto_6
    :try_start_8
    invoke-virtual {v14}, LF0/h;->j()LF0/h;

    move-result-object v15
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    :try_start_9
    invoke-interface {v12}, Ljava/util/Collection;->isEmpty()Z

    move-result v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    const/4 v3, 0x6

    if-nez v0, :cond_a

    :try_start_a
    invoke-interface {v12}, Ljava/util/Collection;->size()I

    move-result v0

    const/4 v7, 0x0

    :goto_7
    if-ge v7, v0, :cond_8

    invoke-interface {v12, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v6, v16

    check-cast v6, Lv0/x;

    invoke-virtual {v13, v6}, LO/M;->a(Ljava/lang/Object;)Z

    add-int/lit8 v7, v7, 0x1

    const/4 v6, 0x0

    goto :goto_7

    :catchall_4
    move-exception v0

    const/4 v5, 0x0

    goto :goto_9

    :cond_8
    invoke-interface {v12}, Ljava/util/Collection;->size()I

    move-result v0

    const/4 v6, 0x0

    :goto_8
    if-ge v6, v0, :cond_9

    invoke-interface {v12, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lv0/x;

    invoke-virtual {v7}, Lv0/x;->d()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    add-int/lit8 v6, v6, 0x1

    goto :goto_8

    :cond_9
    :try_start_b
    invoke-interface {v12}, Ljava/util/List;->clear()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    goto :goto_b

    :catchall_5
    move-exception v0

    move-object/from16 v26, v14

    move-object/from16 v27, v15

    goto/16 :goto_1b

    :goto_9
    :try_start_c
    invoke-static {v2, v0, v5, v3}, Lv0/v0;->F(Lv0/v0;Ljava/lang/Throwable;ZI)V

    move-object v3, v10

    move-object v5, v12

    move-object v6, v11

    move-object v7, v13

    invoke-static/range {v2 .. v9}, LV2/l1;->j(Lv0/v0;Ljava/util/List;Ljava/util/List;Ljava/util/List;LO/M;LO/M;LO/M;LO/M;)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_7

    :try_start_d
    invoke-interface {v12}, Ljava/util/List;->clear()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    :try_start_e
    invoke-static {v15}, LF0/h;->q(LF0/h;)V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    :try_start_f
    invoke-virtual {v14}, LF0/h;->c()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_3

    :goto_a
    invoke-static {}, Landroid/os/Trace;->endSection()V

    goto/16 :goto_28

    :catchall_6
    move-exception v0

    move-object/from16 v26, v14

    goto/16 :goto_1c

    :catchall_7
    move-exception v0

    :try_start_10
    invoke-interface {v12}, Ljava/util/List;->clear()V

    throw v0

    :cond_a
    :goto_b
    invoke-virtual {v11}, LO/M;->h()Z

    move-result v0
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_5

    const-wide/16 v18, 0xff

    const/16 v16, 0x7

    const-wide v20, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    if-eqz v0, :cond_10

    :try_start_11
    invoke-virtual {v13, v11}, LO/M;->j(LO/M;)V

    iget-object v0, v11, LO/M;->b:[Ljava/lang/Object;

    iget-object v6, v11, LO/M;->a:[J

    array-length v7, v6
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_b

    sub-int/2addr v7, v5

    move-object/from16 v25, v4

    if-ltz v7, :cond_e

    const/4 v5, 0x0

    :goto_c
    :try_start_12
    aget-wide v3, v6, v5
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_9

    move-object/from16 v26, v14

    move-object/from16 v27, v15

    not-long v14, v3

    shl-long v14, v14, v16

    and-long/2addr v14, v3

    and-long v14, v14, v20

    cmp-long v14, v14, v20

    if-eqz v14, :cond_d

    sub-int v14, v5, v7

    not-int v14, v14

    ushr-int/lit8 v14, v14, 0x1f

    const/16 v15, 0x8

    rsub-int/lit8 v14, v14, 0x8

    move-wide/from16 v28, v3

    const/4 v3, 0x0

    :goto_d
    if-ge v3, v14, :cond_c

    and-long v30, v28, v18

    const-wide/16 v22, 0x80

    cmp-long v4, v30, v22

    if-gez v4, :cond_b

    shl-int/lit8 v4, v5, 0x3

    add-int/2addr v4, v3

    :try_start_13
    aget-object v4, v0, v4

    check-cast v4, Lv0/x;

    invoke-virtual {v4}, Lv0/x;->f()V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_8

    :cond_b
    const/16 v4, 0x8

    goto :goto_f

    :goto_e
    const/4 v3, 0x0

    const/4 v4, 0x6

    goto :goto_11

    :catchall_8
    move-exception v0

    goto :goto_e

    :goto_f
    shr-long v28, v28, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_d

    :cond_c
    const/16 v4, 0x8

    if-ne v14, v4, :cond_f

    :cond_d
    if-eq v5, v7, :cond_f

    add-int/lit8 v5, v5, 0x1

    move-object/from16 v14, v26

    move-object/from16 v15, v27

    goto :goto_c

    :catchall_9
    move-exception v0

    :goto_10
    move-object/from16 v26, v14

    move-object/from16 v27, v15

    goto :goto_e

    :cond_e
    move-object/from16 v26, v14

    move-object/from16 v27, v15

    :cond_f
    :try_start_14
    invoke-virtual {v11}, LO/M;->b()V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_a

    goto :goto_13

    :catchall_a
    move-exception v0

    goto/16 :goto_1b

    :catchall_b
    move-exception v0

    move-object/from16 v25, v4

    goto :goto_10

    :goto_11
    :try_start_15
    invoke-static {v2, v0, v3, v4}, Lv0/v0;->F(Lv0/v0;Ljava/lang/Throwable;ZI)V

    move-object v3, v10

    move-object/from16 v4, v25

    move-object v5, v12

    move-object v6, v11

    move-object v7, v13

    invoke-static/range {v2 .. v9}, LV2/l1;->j(Lv0/v0;Ljava/util/List;Ljava/util/List;Ljava/util/List;LO/M;LO/M;LO/M;LO/M;)V
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_d

    :try_start_16
    invoke-virtual {v11}, LO/M;->b()V
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_a

    :try_start_17
    invoke-static/range {v27 .. v27}, LF0/h;->q(LF0/h;)V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_c

    :goto_12
    :try_start_18
    invoke-virtual/range {v26 .. v26}, LF0/h;->c()V
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_3

    goto/16 :goto_a

    :catchall_c
    move-exception v0

    goto/16 :goto_1c

    :catchall_d
    move-exception v0

    :try_start_19
    invoke-virtual {v11}, LO/M;->b()V

    throw v0

    :cond_10
    move-object/from16 v25, v4

    move-object/from16 v26, v14

    move-object/from16 v27, v15

    :goto_13
    invoke-virtual {v13}, LO/M;->h()Z

    move-result v0
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_a

    if-eqz v0, :cond_15

    :try_start_1a
    iget-object v0, v13, LO/M;->b:[Ljava/lang/Object;

    iget-object v3, v13, LO/M;->a:[J

    array-length v4, v3

    const/4 v5, 0x2

    sub-int/2addr v4, v5

    if-ltz v4, :cond_14

    const/4 v7, 0x0

    :goto_14
    aget-wide v5, v3, v7

    not-long v14, v5

    shl-long v14, v14, v16

    and-long/2addr v14, v5

    and-long v14, v14, v20

    cmp-long v14, v14, v20

    if-eqz v14, :cond_13

    sub-int v14, v7, v4

    not-int v14, v14

    ushr-int/lit8 v14, v14, 0x1f

    const/16 v15, 0x8

    rsub-int/lit8 v14, v14, 0x8

    const/4 v15, 0x0

    :goto_15
    if-ge v15, v14, :cond_12

    and-long v28, v5, v18

    const-wide/16 v22, 0x80

    cmp-long v24, v28, v22

    if-gez v24, :cond_11

    shl-int/lit8 v24, v7, 0x3

    add-int v24, v24, v15

    aget-object v24, v0, v24

    check-cast v24, Lv0/x;

    invoke-virtual/range {v24 .. v24}, Lv0/x;->g()V
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_e

    :cond_11
    move-object/from16 v24, v0

    const/16 v0, 0x8

    goto :goto_17

    :goto_16
    const/4 v3, 0x6

    const/4 v7, 0x0

    goto :goto_19

    :catchall_e
    move-exception v0

    goto :goto_16

    :goto_17
    shr-long/2addr v5, v0

    add-int/lit8 v15, v15, 0x1

    move-object/from16 v0, v24

    goto :goto_15

    :cond_12
    move-object/from16 v24, v0

    const/16 v0, 0x8

    const-wide/16 v22, 0x80

    if-ne v14, v0, :cond_14

    goto :goto_18

    :cond_13
    move-object/from16 v24, v0

    const/16 v0, 0x8

    const-wide/16 v22, 0x80

    :goto_18
    if-eq v7, v4, :cond_14

    add-int/lit8 v7, v7, 0x1

    move-object/from16 v0, v24

    goto :goto_14

    :cond_14
    :try_start_1b
    invoke-virtual {v13}, LO/M;->b()V
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_a

    goto :goto_1a

    :goto_19
    :try_start_1c
    invoke-static {v2, v0, v7, v3}, Lv0/v0;->F(Lv0/v0;Ljava/lang/Throwable;ZI)V

    move-object v3, v10

    move-object/from16 v4, v25

    move-object v5, v12

    move-object v6, v11

    move-object v7, v13

    invoke-static/range {v2 .. v9}, LV2/l1;->j(Lv0/v0;Ljava/util/List;Ljava/util/List;Ljava/util/List;LO/M;LO/M;LO/M;LO/M;)V
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_f

    :try_start_1d
    invoke-virtual {v13}, LO/M;->b()V
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_a

    :try_start_1e
    invoke-static/range {v27 .. v27}, LF0/h;->q(LF0/h;)V
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_c

    goto/16 :goto_12

    :catchall_f
    move-exception v0

    :try_start_1f
    invoke-virtual {v13}, LO/M;->b()V

    throw v0
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_a

    :cond_15
    :goto_1a
    :try_start_20
    invoke-static/range {v27 .. v27}, LF0/h;->q(LF0/h;)V
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_c

    :try_start_21
    invoke-virtual/range {v26 .. v26}, LF0/h;->c()V

    iget-object v3, v2, Lv0/v0;->b:Ljava/lang/Object;

    monitor-enter v3
    :try_end_21
    .catchall {:try_start_21 .. :try_end_21} :catchall_3

    :try_start_22
    invoke-virtual {v2}, Lv0/v0;->w()LU4/f;
    :try_end_22
    .catchall {:try_start_22 .. :try_end_22} :catchall_10

    :try_start_23
    monitor-exit v3

    invoke-static {}, LF0/q;->k()LF0/h;

    move-result-object v0

    invoke-virtual {v0}, LF0/h;->m()V

    invoke-virtual {v9}, LO/M;->b()V

    invoke-virtual {v8}, LO/M;->b()V

    const/4 v0, 0x0

    iput-object v0, v2, Lv0/v0;->p:Ljava/util/LinkedHashSet;

    goto/16 :goto_a

    :catchall_10
    move-exception v0

    move-object v2, v0

    monitor-exit v3

    throw v2
    :try_end_23
    .catchall {:try_start_23 .. :try_end_23} :catchall_3

    :goto_1b
    :try_start_24
    invoke-static/range {v27 .. v27}, LF0/h;->q(LF0/h;)V

    throw v0
    :try_end_24
    .catchall {:try_start_24 .. :try_end_24} :catchall_c

    :goto_1c
    :try_start_25
    invoke-virtual/range {v26 .. v26}, LF0/h;->c()V

    throw v0
    :try_end_25
    .catchall {:try_start_25 .. :try_end_25} :catchall_3

    :goto_1d
    :try_start_26
    invoke-interface {v10}, Ljava/util/Collection;->size()I

    move-result v3

    move v4, v7

    :goto_1e
    if-ge v4, v3, :cond_17

    invoke-interface {v10, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lv0/x;

    invoke-virtual {v2, v5, v8}, Lv0/v0;->D(Lv0/x;LO/M;)Lv0/x;

    move-result-object v6

    if-eqz v6, :cond_16

    invoke-interface {v12, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1f

    :catchall_11
    move-exception v0

    move-object/from16 v4, v25

    const/4 v3, 0x2

    goto/16 :goto_27

    :cond_16
    :goto_1f
    invoke-virtual {v9, v5}, LO/M;->a(Ljava/lang/Object;)Z
    :try_end_26
    .catchall {:try_start_26 .. :try_end_26} :catchall_11

    add-int/lit8 v4, v4, 0x1

    goto :goto_1e

    :cond_17
    :try_start_27
    invoke-interface {v10}, Ljava/util/List;->clear()V

    invoke-virtual {v8}, LO/M;->h()Z

    move-result v3

    if-nez v3, :cond_18

    iget-object v3, v2, Lv0/v0;->h:Lx0/b;

    iget v3, v3, Lx0/b;->K:I

    if-eqz v3, :cond_1e

    :cond_18
    iget-object v3, v2, Lv0/v0;->b:Ljava/lang/Object;

    monitor-enter v3
    :try_end_27
    .catchall {:try_start_27 .. :try_end_27} :catchall_3

    :try_start_28
    invoke-virtual {v2}, Lv0/v0;->z()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->size()I

    move-result v5

    move v6, v7

    :goto_20
    if-ge v6, v5, :cond_1a

    invoke-interface {v4, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lv0/x;

    invoke-virtual {v9, v15}, LO/M;->c(Ljava/lang/Object;)Z

    move-result v16

    if-nez v16, :cond_19

    invoke-virtual {v15, v0}, Lv0/x;->w(Ljava/util/Set;)Z

    move-result v16

    if-eqz v16, :cond_19

    invoke-interface {v10, v15}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_21

    :catchall_12
    move-exception v0

    goto/16 :goto_26

    :cond_19
    :goto_21
    add-int/lit8 v6, v6, 0x1

    goto :goto_20

    :cond_1a
    iget-object v4, v2, Lv0/v0;->h:Lx0/b;

    iget v5, v4, Lx0/b;->K:I

    move v6, v7

    move v15, v6

    :goto_22
    if-ge v6, v5, :cond_1d

    iget-object v7, v4, Lx0/b;->I:[Ljava/lang/Object;

    aget-object v7, v7, v6

    check-cast v7, Lv0/x;

    invoke-virtual {v9, v7}, LO/M;->c(Ljava/lang/Object;)Z

    move-result v16

    if-nez v16, :cond_1b

    invoke-interface {v10, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v16

    if-nez v16, :cond_1b

    invoke-interface {v10, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    add-int/lit8 v15, v15, 0x1

    goto :goto_23

    :cond_1b
    if-lez v15, :cond_1c

    iget-object v7, v4, Lx0/b;->I:[Ljava/lang/Object;

    sub-int v16, v6, v15

    aget-object v17, v7, v6

    aput-object v17, v7, v16

    :cond_1c
    :goto_23
    add-int/lit8 v6, v6, 0x1

    const/4 v7, 0x0

    goto :goto_22

    :cond_1d
    iget-object v6, v4, Lx0/b;->I:[Ljava/lang/Object;

    sub-int v7, v5, v15

    invoke-static {v6, v7, v5}, Ly4/k;->l([Ljava/lang/Object;II)V

    iput v7, v4, Lx0/b;->K:I
    :try_end_28
    .catchall {:try_start_28 .. :try_end_28} :catchall_12

    :try_start_29
    monitor-exit v3

    :cond_1e
    invoke-interface {v10}, Ljava/util/List;->isEmpty()Z

    move-result v3
    :try_end_29
    .catchall {:try_start_29 .. :try_end_29} :catchall_3

    if-eqz v3, :cond_20

    move-object/from16 v4, v25

    :try_start_2a
    invoke-static {v4, v2}, LV2/l1;->k(Ljava/util/List;Lv0/v0;)V

    :goto_24
    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_4

    invoke-virtual {v2, v4, v8}, Lv0/v0;->C(Ljava/util/List;LO/M;)Ljava/util/List;

    move-result-object v3

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_25
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v11, v5}, LO/M;->k(Ljava/lang/Object;)V

    goto :goto_25

    :cond_1f
    invoke-static {v4, v2}, LV2/l1;->k(Ljava/util/List;Lv0/v0;)V
    :try_end_2a
    .catchall {:try_start_2a .. :try_end_2a} :catchall_13

    goto :goto_24

    :catchall_13
    move-exception v0

    const/4 v3, 0x2

    :try_start_2b
    invoke-static {v2, v0, v14, v3}, Lv0/v0;->F(Lv0/v0;Ljava/lang/Throwable;ZI)V

    move-object v3, v10

    move-object v5, v12

    move-object v6, v11

    move-object v7, v13

    invoke-static/range {v2 .. v9}, LV2/l1;->j(Lv0/v0;Ljava/util/List;Ljava/util/List;Ljava/util/List;LO/M;LO/M;LO/M;LO/M;)V

    goto/16 :goto_a

    :cond_20
    move-object/from16 v4, v25

    goto/16 :goto_4

    :goto_26
    monitor-exit v3

    throw v0
    :try_end_2b
    .catchall {:try_start_2b .. :try_end_2b} :catchall_3

    :goto_27
    :try_start_2c
    invoke-static {v2, v0, v14, v3}, Lv0/v0;->F(Lv0/v0;Ljava/lang/Throwable;ZI)V

    move-object v3, v10

    move-object v5, v12

    move-object v6, v11

    move-object v7, v13

    invoke-static/range {v2 .. v9}, LV2/l1;->j(Lv0/v0;Ljava/util/List;Ljava/util/List;Ljava/util/List;LO/M;LO/M;LO/M;LO/M;)V
    :try_end_2c
    .catchall {:try_start_2c .. :try_end_2c} :catchall_14

    :try_start_2d
    invoke-interface {v10}, Ljava/util/List;->clear()V
    :try_end_2d
    .catchall {:try_start_2d .. :try_end_2d} :catchall_3

    goto/16 :goto_a

    :goto_28
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :catchall_14
    move-exception v0

    :try_start_2e
    invoke-interface {v10}, Ljava/util/List;->clear()V

    throw v0

    :goto_29
    monitor-exit v5

    throw v0
    :try_end_2e
    .catchall {:try_start_2e .. :try_end_2e} :catchall_3

    :goto_2a
    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0

    :catchall_15
    move-exception v0

    move-object v2, v0

    monitor-exit v3

    throw v2
.end method
