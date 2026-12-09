.class public final synthetic LE0/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, LE0/a;->I:I

    iput-object p2, p0, LE0/a;->J:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 54

    move-object/from16 v1, p0

    move-object/from16 v0, p2

    const/16 v10, 0x8

    const-wide v11, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    const/4 v13, 0x7

    const/4 v15, 0x4

    const/4 v3, 0x2

    const/4 v2, 0x3

    iget v5, v1, LE0/a;->I:I

    packed-switch v5, :pswitch_data_0

    move-object/from16 v5, p1

    check-cast v5, Ljava/util/Set;

    check-cast v0, LF0/h;

    instance-of v0, v5, Lx0/e;

    if-eqz v0, :cond_3

    move-object v0, v5

    check-cast v0, Lx0/e;

    iget-object v0, v0, Lx0/e;->I:LO/M;

    iget-object v4, v0, LO/M;->b:[Ljava/lang/Object;

    iget-object v0, v0, LO/M;->a:[J

    array-length v14, v0

    sub-int/2addr v14, v3

    if-ltz v14, :cond_7

    const/4 v3, 0x0

    :goto_0
    aget-wide v6, v0, v3

    not-long v8, v6

    shl-long/2addr v8, v13

    and-long/2addr v8, v6

    and-long/2addr v8, v11

    cmp-long v8, v8, v11

    if-eqz v8, :cond_2

    sub-int v8, v3, v14

    not-int v8, v8

    ushr-int/lit8 v8, v8, 0x1f

    rsub-int/lit8 v8, v8, 0x8

    const/4 v9, 0x0

    :goto_1
    if-ge v9, v8, :cond_1

    const-wide/16 v16, 0xff

    and-long v18, v6, v16

    const-wide/16 v16, 0x80

    cmp-long v18, v18, v16

    if-gez v18, :cond_0

    shl-int/lit8 v16, v3, 0x3

    add-int v16, v16, v9

    aget-object v2, v4, v16

    instance-of v11, v2, LF0/E;

    if-eqz v11, :cond_6

    check-cast v2, LF0/E;

    invoke-virtual {v2, v15}, LF0/E;->f(I)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_3

    :cond_0
    shr-long/2addr v6, v10

    const/4 v2, 0x1

    add-int/2addr v9, v2

    const/4 v2, 0x3

    const-wide v11, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    goto :goto_1

    :cond_1
    const/4 v2, 0x1

    if-ne v8, v10, :cond_7

    goto :goto_2

    :cond_2
    const/4 v2, 0x1

    :goto_2
    if-eq v3, v14, :cond_7

    add-int/2addr v3, v2

    const/4 v2, 0x3

    const-wide v11, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    goto :goto_0

    :cond_3
    move-object v0, v5

    check-cast v0, Ljava/lang/Iterable;

    instance-of v2, v0, Ljava/util/Collection;

    if-eqz v2, :cond_4

    move-object v2, v0

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_4

    :cond_4
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, LF0/E;

    if-eqz v3, :cond_6

    check-cast v2, LF0/E;

    invoke-virtual {v2, v15}, LF0/E;->f(I)Z

    move-result v2

    if-eqz v2, :cond_5

    :cond_6
    :goto_3
    iget-object v0, v1, LE0/a;->J:Ljava/lang/Object;

    check-cast v0, LW4/c;

    invoke-interface {v0, v5}, LW4/q;->e(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7
    :goto_4
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_0
    iget-object v2, v1, LE0/a;->J:Ljava/lang/Object;

    check-cast v2, Lv0/v0;

    move-object/from16 v4, p1

    check-cast v4, Ljava/util/Set;

    check-cast v0, LF0/h;

    iget-object v5, v2, Lv0/v0;->b:Ljava/lang/Object;

    monitor-enter v5

    :try_start_0
    iget-object v0, v2, Lv0/v0;->t:LX4/P;

    invoke-virtual {v0}, LX4/P;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lv0/q0;

    sget-object v6, Lv0/q0;->M:Lv0/q0;

    invoke-virtual {v0, v6}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v0

    if-ltz v0, :cond_f

    iget-object v0, v2, Lv0/v0;->g:LO/M;

    instance-of v6, v4, Lx0/e;

    if-eqz v6, :cond_c

    check-cast v4, Lx0/e;

    iget-object v4, v4, Lx0/e;->I:LO/M;

    iget-object v6, v4, LO/M;->b:[Ljava/lang/Object;

    iget-object v4, v4, LO/M;->a:[J

    array-length v7, v4

    sub-int/2addr v7, v3

    if-ltz v7, :cond_e

    const/4 v3, 0x0

    :goto_5
    aget-wide v8, v4, v3

    not-long v11, v8

    shl-long/2addr v11, v13

    and-long/2addr v11, v8

    const-wide v14, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v11, v14

    cmp-long v11, v11, v14

    if-eqz v11, :cond_b

    sub-int v11, v3, v7

    not-int v11, v11

    ushr-int/lit8 v11, v11, 0x1f

    rsub-int/lit8 v11, v11, 0x8

    const/4 v12, 0x0

    :goto_6
    if-ge v12, v11, :cond_a

    const-wide/16 v16, 0xff

    and-long v18, v8, v16

    const-wide/16 v20, 0x80

    cmp-long v18, v18, v20

    if-gez v18, :cond_9

    const/16 v18, 0x3

    shl-int/lit8 v19, v3, 0x3

    add-int v19, v19, v12

    aget-object v13, v6, v19

    instance-of v14, v13, LF0/E;

    if-eqz v14, :cond_8

    move-object v14, v13

    check-cast v14, LF0/E;

    const/4 v15, 0x1

    invoke-virtual {v14, v15}, LF0/E;->f(I)Z

    move-result v14

    if-nez v14, :cond_8

    goto :goto_7

    :catchall_0
    move-exception v0

    goto :goto_b

    :cond_8
    invoke-virtual {v0, v13}, LO/M;->a(Ljava/lang/Object;)Z

    :cond_9
    :goto_7
    shr-long/2addr v8, v10

    const/4 v13, 0x1

    add-int/2addr v12, v13

    const/4 v13, 0x7

    const-wide v14, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    goto :goto_6

    :cond_a
    const/4 v13, 0x1

    const-wide/16 v16, 0xff

    const-wide/16 v20, 0x80

    if-ne v11, v10, :cond_e

    goto :goto_8

    :cond_b
    const/4 v13, 0x1

    const-wide/16 v16, 0xff

    const-wide/16 v20, 0x80

    :goto_8
    if-eq v3, v7, :cond_e

    add-int/2addr v3, v13

    const/4 v13, 0x7

    goto :goto_5

    :cond_c
    check-cast v4, Ljava/lang/Iterable;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_9
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    instance-of v6, v4, LF0/E;

    if-eqz v6, :cond_d

    move-object v6, v4

    check-cast v6, LF0/E;

    const/4 v7, 0x1

    invoke-virtual {v6, v7}, LF0/E;->f(I)Z

    move-result v6

    if-nez v6, :cond_d

    goto :goto_9

    :cond_d
    invoke-virtual {v0, v4}, LO/M;->a(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_e
    invoke-virtual {v2}, Lv0/v0;->w()LU4/f;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_a

    :cond_f
    const/4 v2, 0x0

    :goto_a
    monitor-exit v5

    if-eqz v2, :cond_10

    sget-object v0, Lx4/n;->a:Lx4/n;

    check-cast v2, LU4/g;

    invoke-virtual {v2, v0}, LU4/g;->y(Ljava/lang/Object;)V

    :cond_10
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :goto_b
    monitor-exit v5

    throw v0

    :pswitch_1
    move-object/from16 v2, p1

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v2, v0, Lv0/j;

    iget-object v3, v1, LE0/a;->J:Ljava/lang/Object;

    check-cast v3, LD0/n;

    if-eqz v2, :cond_12

    move-object v2, v0

    check-cast v2, Lv0/j;

    iget-object v4, v3, LD0/n;->h:Ljava/lang/Object;

    check-cast v4, LO/M;

    if-nez v4, :cond_11

    sget-object v4, LO/U;->a:LO/M;

    new-instance v4, LO/M;

    invoke-direct {v4}, LO/M;-><init>()V

    iput-object v4, v3, LD0/n;->h:Ljava/lang/Object;

    :cond_11
    invoke-virtual {v4, v2}, LO/M;->k(Ljava/lang/Object;)V

    iget-object v4, v3, LD0/n;->e:Ljava/util/RandomAccess;

    check-cast v4, Lx0/b;

    invoke-virtual {v4, v2}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_12
    instance-of v2, v0, Lv0/y0;

    if-eqz v2, :cond_13

    move-object v2, v0

    check-cast v2, Lv0/y0;

    invoke-virtual {v3, v2}, LD0/n;->e(Lv0/y0;)V

    :cond_13
    instance-of v2, v0, Lv0/p0;

    if-eqz v2, :cond_14

    check-cast v0, Lv0/p0;

    invoke-virtual {v0}, Lv0/p0;->d()V

    :cond_14
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_2
    move-object/from16 v2, p1

    check-cast v2, Landroid/graphics/RectF;

    check-cast v0, Landroid/graphics/RectF;

    invoke-static {v2}, LO0/q;->M(Landroid/graphics/RectF;)LN0/c;

    move-result-object v2

    invoke-static {v0}, LO0/q;->M(Landroid/graphics/RectF;)LN0/c;

    move-result-object v0

    iget-object v3, v1, LE0/a;->J:Ljava/lang/Object;

    check-cast v3, LD/c;

    iget v3, v3, LD/c;->I:I

    packed-switch v3, :pswitch_data_1

    invoke-virtual {v2}, LN0/c;->b()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, LN0/c;->a(J)Z

    move-result v0

    goto :goto_c

    :pswitch_3
    invoke-virtual {v2, v0}, LN0/c;->g(LN0/c;)Z

    move-result v0

    :goto_c
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_4
    move-object/from16 v2, p1

    check-cast v2, La1/r;

    check-cast v0, LN0/b;

    iget-wide v2, v0, LN0/b;->a:J

    iget-object v0, v1, LE0/a;->J:Ljava/lang/Object;

    check-cast v0, Lf0/d0;

    invoke-interface {v0, v2, v3}, Lf0/d0;->d(J)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_5
    move-object/from16 v2, p1

    check-cast v2, LD1/l;

    move-object v8, v0

    check-cast v8, LD1/m;

    iget-wide v6, v2, LD1/l;->a:J

    const-wide/16 v4, 0x0

    iget-object v0, v1, LE0/a;->J:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, LH0/d;

    invoke-interface/range {v3 .. v8}, LH0/d;->a(JJLD1/m;)J

    move-result-wide v2

    new-instance v0, LD1/j;

    invoke-direct {v0, v2, v3}, LD1/j;-><init>(J)V

    return-object v0

    :pswitch_6
    move-object/from16 v2, p1

    check-cast v2, LD1/l;

    check-cast v0, LD1/m;

    iget-wide v2, v2, LD1/l;->a:J

    const/16 v4, 0x20

    shr-long/2addr v2, v4

    long-to-int v2, v2

    iget-object v3, v1, LE0/a;->J:Ljava/lang/Object;

    check-cast v3, LH0/f;

    const/4 v5, 0x0

    invoke-virtual {v3, v5, v2, v0}, LH0/f;->a(IILD1/m;)I

    move-result v0

    int-to-long v2, v0

    shl-long/2addr v2, v4

    int-to-long v4, v5

    const-wide v6, 0xffffffffL

    and-long/2addr v4, v6

    or-long/2addr v2, v4

    new-instance v0, LD1/j;

    invoke-direct {v0, v2, v3}, LD1/j;-><init>(J)V

    return-object v0

    :pswitch_7
    move-object/from16 v2, p1

    check-cast v2, Lv0/r;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v4, 0x3

    and-int/2addr v4, v0

    if-eq v4, v3, :cond_15

    const/4 v3, 0x1

    const/4 v4, 0x1

    goto :goto_d

    :cond_15
    const/4 v3, 0x1

    const/4 v4, 0x0

    :goto_d
    and-int/2addr v0, v3

    invoke-virtual {v2, v0, v4}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_1a

    sget-object v0, LJ2/e;->a:LJ2/e;

    invoke-static {}, LJ2/e;->d()Z

    move-result v0

    xor-int/lit8 v10, v0, 0x1

    iget-object v0, v1, LE0/a;->J:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    invoke-virtual {v2, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {v2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    sget-object v15, Lv0/n;->a:Lv0/U;

    if-nez v3, :cond_16

    if-ne v4, v15, :cond_17

    :cond_16
    new-instance v4, LN2/o;

    const/4 v3, 0x5

    invoke-direct {v4, v0, v3}, LN2/o;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v2, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_17
    move-object v11, v4

    check-cast v11, LK4/a;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-string v4, "kg"

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/16 v13, 0xc06

    const/16 v14, 0x36

    move-object v12, v2

    invoke-static/range {v4 .. v14}, LV2/g0;->b(Ljava/lang/String;Ljava/lang/String;ZZZZZLK4/a;Lv0/r;II)V

    invoke-static {}, LJ2/e;->d()Z

    move-result v10

    invoke-virtual {v2, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {v2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v3, :cond_18

    if-ne v4, v15, :cond_19

    :cond_18
    new-instance v4, LN2/o;

    const/4 v3, 0x6

    invoke-direct {v4, v0, v3}, LN2/o;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v2, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_19
    move-object v11, v4

    check-cast v11, LK4/a;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-string v4, "lb"

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/16 v13, 0xc06

    const/16 v14, 0x36

    move-object v12, v2

    invoke-static/range {v4 .. v14}, LV2/g0;->b(Ljava/lang/String;Ljava/lang/String;ZZZZZLK4/a;Lv0/r;II)V

    goto :goto_e

    :cond_1a
    invoke-virtual {v2}, Lv0/r;->U()V

    :goto_e
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_8
    move-object/from16 v2, p1

    check-cast v2, Lv0/r;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v4, 0x3

    and-int/lit8 v5, v0, 0x3

    if-eq v5, v3, :cond_1b

    const/4 v4, 0x1

    :goto_f
    const/4 v5, 0x1

    goto :goto_10

    :cond_1b
    const/4 v4, 0x0

    goto :goto_f

    :goto_10
    and-int/2addr v0, v5

    invoke-virtual {v2, v0, v4}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_30

    sget-object v0, LH0/n;->a:LH0/n;

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-static {v0, v13}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v4

    const/16 v5, 0x18

    int-to-float v14, v5

    invoke-static {v14}, Le0/g;->b(F)Le0/f;

    move-result-object v5

    invoke-static {v4, v5}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v4

    sget-wide v5, LV2/O;->a:J

    sget-object v7, LO0/q;->a:LO0/L;

    invoke-static {v4, v5, v6, v7}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v4

    const/4 v5, 0x5

    int-to-float v5, v5

    const/4 v6, 0x1

    const/4 v7, 0x0

    invoke-static {v7, v5, v6, v4}, Landroidx/compose/foundation/layout/b;->j(FFILH0/q;)LH0/q;

    move-result-object v4

    sget-object v5, LY/i;->c:LY/d;

    sget-object v12, LH0/c;->U:LH0/f;

    const/4 v6, 0x0

    invoke-static {v5, v12, v2, v6}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v5

    iget-wide v6, v2, Lv0/r;->T:J

    invoke-static {v6, v7}, Ljava/lang/Long;->hashCode(J)I

    move-result v6

    invoke-virtual {v2}, Lv0/r;->l()Lv0/l0;

    move-result-object v7

    invoke-static {v4, v2}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v4

    sget-object v8, Lg1/k;->f:Lg1/j;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v8, Lg1/j;->b:Lg1/i;

    invoke-virtual {v2}, Lv0/r;->d0()V

    iget-boolean v9, v2, Lv0/r;->S:Z

    if-eqz v9, :cond_1c

    invoke-virtual {v2, v8}, Lv0/r;->k(LK4/a;)V

    goto :goto_11

    :cond_1c
    invoke-virtual {v2}, Lv0/r;->n0()V

    :goto_11
    sget-object v8, Lg1/j;->f:Lg1/h;

    invoke-static {v8, v5, v2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v5, Lg1/j;->e:Lg1/h;

    invoke-static {v5, v7, v2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v5, Lg1/j;->g:Lg1/h;

    iget-boolean v7, v2, Lv0/r;->S:Z

    if-nez v7, :cond_1d

    invoke-virtual {v2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v7, v8}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1e

    :cond_1d
    invoke-static {v6, v2, v6, v5}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_1e
    sget-object v5, Lg1/j;->d:Lg1/h;

    invoke-static {v5, v4, v2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const v4, -0x3055e43f    # -5.707891E9f

    invoke-virtual {v2, v4}, Lv0/r;->Z(I)V

    sget-object v4, LV2/O;->b:Ljava/util/List;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v21

    const/4 v4, 0x0

    :goto_12
    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2f

    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    const/4 v6, 0x1

    add-int/lit8 v22, v4, 0x1

    if-ltz v4, :cond_2e

    move-object v11, v5

    check-cast v11, LV2/U0;

    iget-object v5, v1, LE0/a;->J:Ljava/lang/Object;

    check-cast v5, Lv0/d0;

    invoke-virtual {v5}, Lv0/d0;->h()I

    move-result v6

    if-ne v6, v4, :cond_1f

    const/4 v10, 0x1

    goto :goto_13

    :cond_1f
    const/4 v10, 0x0

    :goto_13
    if-eqz v10, :cond_20

    const/high16 v6, 0x42b40000    # 90.0f

    goto :goto_14

    :cond_20
    const/4 v6, 0x0

    :goto_14
    const v7, 0x3f4ccccd    # 0.8f

    const/high16 v8, 0x43be0000    # 380.0f

    const/4 v9, 0x0

    invoke-static {v7, v8, v9, v15}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v7

    const/16 v8, 0xc30

    const-string v9, "howChev"

    invoke-static {v6, v7, v9, v2, v8}, LR/g;->b(FLR/z;Ljava/lang/String;Lv0/r;I)Lv0/T0;

    move-result-object v6

    sget-object v7, LY/i;->c:LY/d;

    const/4 v8, 0x0

    invoke-static {v7, v12, v2, v8}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v7

    iget-wide v8, v2, Lv0/r;->T:J

    invoke-static {v8, v9}, Ljava/lang/Long;->hashCode(J)I

    move-result v8

    invoke-virtual {v2}, Lv0/r;->l()Lv0/l0;

    move-result-object v9

    invoke-static {v0, v2}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v15

    sget-object v24, Lg1/k;->f:Lg1/j;

    invoke-virtual/range {v24 .. v24}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lg1/j;->b:Lg1/i;

    invoke-virtual {v2}, Lv0/r;->d0()V

    iget-boolean v13, v2, Lv0/r;->S:Z

    if-eqz v13, :cond_21

    invoke-virtual {v2, v3}, Lv0/r;->k(LK4/a;)V

    goto :goto_15

    :cond_21
    invoke-virtual {v2}, Lv0/r;->n0()V

    :goto_15
    sget-object v13, Lg1/j;->f:Lg1/h;

    invoke-static {v13, v7, v2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v7, Lg1/j;->e:Lg1/h;

    invoke-static {v7, v9, v2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v9, Lg1/j;->g:Lg1/h;

    move-object/from16 p2, v12

    iget-boolean v12, v2, Lv0/r;->S:Z

    if-nez v12, :cond_22

    invoke-virtual {v2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v12

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v12, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_23

    :cond_22
    invoke-static {v8, v2, v8, v9}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_23
    sget-object v1, Lg1/j;->d:Lg1/h;

    invoke-static {v1, v15, v2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-static {v0, v8}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v12

    const/16 v8, 0x37

    int-to-float v8, v8

    invoke-static {v12, v8}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v8

    sget-object v12, LL2/g;->J:LL2/g;

    invoke-virtual {v2, v10}, Lv0/r;->g(Z)Z

    move-result v15

    invoke-virtual {v2, v4}, Lv0/r;->d(I)Z

    move-result v25

    or-int v15, v15, v25

    move-object/from16 v25, v6

    invoke-virtual {v2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    move-object/from16 v52, v0

    sget-object v0, Lv0/n;->a:Lv0/U;

    if-nez v15, :cond_24

    if-ne v6, v0, :cond_25

    :cond_24
    new-instance v6, LS2/d;

    invoke-direct {v6, v10, v4, v5}, LS2/d;-><init>(ZILv0/d0;)V

    invoke-virtual {v2, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_25
    check-cast v6, LK4/a;

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-static {v8, v5, v12, v6, v4}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v6

    const/16 v4, 0x14

    int-to-float v5, v4

    const/4 v4, 0x2

    const/4 v8, 0x0

    invoke-static {v5, v8, v4, v6}, Landroidx/compose/foundation/layout/b;->j(FFILH0/q;)LH0/q;

    move-result-object v5

    sget-object v4, LH0/c;->S:LH0/g;

    sget-object v6, LY/i;->a:LY/b;

    const/16 v8, 0x30

    invoke-static {v6, v4, v2, v8}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v4

    move/from16 v53, v14

    iget-wide v14, v2, Lv0/r;->T:J

    invoke-static {v14, v15}, Ljava/lang/Long;->hashCode(J)I

    move-result v6

    invoke-virtual {v2}, Lv0/r;->l()Lv0/l0;

    move-result-object v8

    invoke-static {v5, v2}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v5

    invoke-virtual {v2}, Lv0/r;->d0()V

    iget-boolean v12, v2, Lv0/r;->S:Z

    if-eqz v12, :cond_26

    invoke-virtual {v2, v3}, Lv0/r;->k(LK4/a;)V

    goto :goto_16

    :cond_26
    invoke-virtual {v2}, Lv0/r;->n0()V

    :goto_16
    invoke-static {v13, v4, v2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v7, v8, v2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v3, v2, Lv0/r;->S:Z

    if-nez v3, :cond_27

    invoke-virtual {v2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v3, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_28

    :cond_27
    invoke-static {v6, v2, v6, v9}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_28
    invoke-static {v1, v5, v2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-object v1, v11, LV2/U0;->a:Ljava/lang/String;

    sget-object v47, LO2/b;->f:Lr1/N;

    if-eqz v10, :cond_29

    sget-wide v3, LO2/a;->i:J

    :goto_17
    move-wide/from16 v29, v3

    goto :goto_18

    :cond_29
    sget-wide v3, LO2/a;->j:J

    goto :goto_17

    :goto_18
    const/16 v46, 0x0

    const/16 v49, 0x0

    const/16 v28, 0x0

    const-wide/16 v31, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const-wide/16 v36, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const-wide/16 v40, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x0

    const/16 v45, 0x0

    const/16 v50, 0x0

    const v51, 0xfffa

    move-object/from16 v27, v1

    move-object/from16 v48, v2

    invoke-static/range {v27 .. v51}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/high16 v1, 0x3f800000    # 1.0f

    float-to-double v3, v1

    const-wide/16 v5, 0x0

    cmpl-double v3, v3, v5

    if-lez v3, :cond_2a

    goto :goto_19

    :cond_2a
    const-string v3, "invalid weight; must be greater than zero"

    invoke-static {v3}, LZ/a;->a(Ljava/lang/String;)V

    :goto_19
    new-instance v3, Landroidx/compose/foundation/layout/LayoutWeightElement;

    const v4, 0x7f7fffff    # Float.MAX_VALUE

    invoke-static {v1, v4}, LO3/y3;->b(FF)F

    move-result v4

    const/4 v1, 0x1

    invoke-direct {v3, v4, v1}, Landroidx/compose/foundation/layout/LayoutWeightElement;-><init>(FZ)V

    invoke-static {v3, v2}, LY/c;->d(LH0/q;Lv0/r;)V

    const v1, 0x7f070074

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, LP3/V;->a(ILv0/r;I)LT0/b;

    move-result-object v4

    if-eqz v10, :cond_2b

    sget-wide v5, LO2/a;->i:J

    :goto_1a
    move-wide v7, v5

    move-object/from16 v1, v52

    move/from16 v3, v53

    goto :goto_1b

    :cond_2b
    sget-wide v5, LO2/a;->j:J

    goto :goto_1a

    :goto_1b
    invoke-static {v1, v3}, Landroidx/compose/foundation/layout/c;->l(LH0/q;F)LH0/q;

    move-result-object v5

    move-object/from16 v6, v25

    invoke-virtual {v2, v6}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v9

    invoke-virtual {v2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v12

    if-nez v9, :cond_2c

    if-ne v12, v0, :cond_2d

    :cond_2c
    new-instance v12, LM2/M;

    const/4 v0, 0x3

    invoke-direct {v12, v6, v0}, LM2/M;-><init>(Lv0/T0;I)V

    invoke-virtual {v2, v12}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2d
    check-cast v12, LK4/c;

    invoke-static {v5, v12}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v6

    const/16 v0, 0x30

    const/4 v12, 0x0

    const/4 v5, 0x0

    move-object v9, v2

    move v13, v10

    move v10, v0

    move-object v0, v11

    move v11, v12

    invoke-static/range {v4 .. v11}, LO3/Q2;->a(LT0/b;Ljava/lang/String;LH0/q;JLv0/r;II)V

    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Lv0/r;->p(Z)V

    const v4, 0x3f59999a    # 0.85f

    const/high16 v5, 0x43a00000    # 320.0f

    const/4 v6, 0x0

    const/4 v7, 0x4

    invoke-static {v4, v5, v6, v7}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v4

    const/16 v5, 0xe

    invoke-static {v4, v5}, LQ/K;->b(LR/i0;I)LQ/P;

    move-result-object v4

    const/16 v8, 0xdc

    const/4 v9, 0x0

    const/4 v10, 0x6

    invoke-static {v8, v9, v6, v10}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v8

    const/4 v11, 0x2

    invoke-static {v8, v11}, LQ/K;->c(LR/D0;I)LQ/P;

    move-result-object v8

    invoke-virtual {v4, v8}, LQ/P;->a(LQ/P;)LQ/P;

    move-result-object v8

    const/high16 v4, 0x43d20000    # 420.0f

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-static {v14, v4, v6, v7}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v4

    invoke-static {v4, v5}, LQ/K;->h(LR/i0;I)LQ/Q;

    move-result-object v4

    const/16 v5, 0x78

    invoke-static {v5, v9, v6, v10}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v5

    invoke-static {v5, v11}, LQ/K;->d(LR/D0;I)LQ/Q;

    move-result-object v5

    invoke-virtual {v4, v5}, LQ/Q;->a(LQ/Q;)LQ/Q;

    move-result-object v7

    new-instance v4, LL2/r;

    invoke-direct {v4, v11, v0}, LL2/r;-><init>(ILjava/lang/Object;)V

    const v0, 0x3b02e8db

    invoke-static {v0, v4, v2}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v9

    const/4 v5, 0x0

    const/4 v0, 0x0

    const v11, 0x186c06

    const/16 v12, 0x12

    move v4, v13

    move-object v6, v8

    move-object v8, v0

    move-object v10, v2

    move-object/from16 v0, p2

    invoke-static/range {v4 .. v12}, Landroidx/compose/animation/b;->d(ZLH0/q;LQ/P;LQ/Q;Ljava/lang/String;LD0/g;Lv0/r;II)V

    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Lv0/r;->p(Z)V

    move-object v12, v0

    move-object v0, v1

    move v13, v14

    move/from16 v4, v22

    const/4 v15, 0x4

    move-object/from16 v1, p0

    move v14, v3

    const/4 v3, 0x2

    goto/16 :goto_12

    :cond_2e
    invoke-static {}, LP3/v5;->j()V

    const/4 v0, 0x0

    throw v0

    :cond_2f
    const/4 v0, 0x0

    const/4 v4, 0x1

    invoke-virtual {v2, v0}, Lv0/r;->p(Z)V

    invoke-virtual {v2, v4}, Lv0/r;->p(Z)V

    goto :goto_1c

    :cond_30
    invoke-virtual {v2}, Lv0/r;->U()V

    :goto_1c
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_9
    move-object/from16 v1, p1

    check-cast v1, Lv0/r;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v2, 0x3

    and-int/lit8 v3, v0, 0x3

    const/4 v2, 0x2

    if-eq v3, v2, :cond_31

    const/4 v2, 0x1

    :goto_1d
    const/4 v3, 0x1

    goto :goto_1e

    :cond_31
    const/4 v2, 0x0

    goto :goto_1d

    :goto_1e
    and-int/2addr v0, v3

    invoke-virtual {v1, v0, v2}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_3b

    const/16 v0, 0x16

    int-to-float v0, v0

    invoke-static {v0}, LY/i;->g(F)LY/g;

    move-result-object v0

    sget-object v8, LH0/n;->a:LH0/n;

    sget-object v9, LH0/c;->U:LH0/f;

    const/4 v2, 0x6

    invoke-static {v0, v9, v1, v2}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v0

    iget-wide v2, v1, Lv0/r;->T:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    invoke-virtual {v1}, Lv0/r;->l()Lv0/l0;

    move-result-object v3

    invoke-static {v8, v1}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v4

    sget-object v5, Lg1/k;->f:Lg1/j;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v5, Lg1/j;->b:Lg1/i;

    invoke-virtual {v1}, Lv0/r;->d0()V

    iget-boolean v6, v1, Lv0/r;->S:Z

    if-eqz v6, :cond_32

    invoke-virtual {v1, v5}, Lv0/r;->k(LK4/a;)V

    goto :goto_1f

    :cond_32
    invoke-virtual {v1}, Lv0/r;->n0()V

    :goto_1f
    sget-object v5, Lg1/j;->f:Lg1/h;

    invoke-static {v5, v0, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v0, Lg1/j;->e:Lg1/h;

    invoke-static {v0, v3, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v0, Lg1/j;->g:Lg1/h;

    iget-boolean v3, v1, Lv0/r;->S:Z

    if-nez v3, :cond_33

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v3, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_34

    :cond_33
    invoke-static {v2, v1, v2, v0}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_34
    sget-object v0, Lg1/j;->d:Lg1/h;

    invoke-static {v0, v4, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const v0, -0x790850bb

    invoke-virtual {v1, v0}, Lv0/r;->Z(I)V

    sget-object v0, LV2/O;->c:Ljava/util/List;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_20
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/16 v3, 0xd

    if-eqz v2, :cond_38

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v10, v2

    check-cast v10, LV2/G;

    sget-object v2, LY/i;->c:LY/d;

    const/4 v4, 0x0

    invoke-static {v2, v9, v1, v4}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v2

    iget-wide v4, v1, Lv0/r;->T:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v4

    invoke-virtual {v1}, Lv0/r;->l()Lv0/l0;

    move-result-object v5

    invoke-static {v8, v1}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v6

    sget-object v7, Lg1/k;->f:Lg1/j;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v7, Lg1/j;->b:Lg1/i;

    invoke-virtual {v1}, Lv0/r;->d0()V

    iget-boolean v11, v1, Lv0/r;->S:Z

    if-eqz v11, :cond_35

    invoke-virtual {v1, v7}, Lv0/r;->k(LK4/a;)V

    goto :goto_21

    :cond_35
    invoke-virtual {v1}, Lv0/r;->n0()V

    :goto_21
    sget-object v7, Lg1/j;->f:Lg1/h;

    invoke-static {v7, v2, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v2, Lg1/j;->e:Lg1/h;

    invoke-static {v2, v5, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v2, Lg1/j;->g:Lg1/h;

    iget-boolean v5, v1, Lv0/r;->S:Z

    if-nez v5, :cond_36

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v5, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_37

    :cond_36
    invoke-static {v4, v1, v4, v2}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_37
    sget-object v2, Lg1/j;->d:Lg1/h;

    invoke-static {v2, v6, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-object v2, v10, LV2/G;->a:Ljava/lang/String;

    sget-object v47, LO2/b;->f:Lr1/N;

    sget-wide v29, LO2/a;->i:J

    const/16 v46, 0x0

    const/16 v49, 0x0

    const/16 v28, 0x0

    const-wide/16 v31, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const-wide/16 v36, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const-wide/16 v40, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x0

    const/16 v45, 0x0

    const/16 v50, 0x0

    const v51, 0xfffa

    move-object/from16 v27, v2

    move-object/from16 v48, v1

    invoke-static/range {v27 .. v51}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-static {v3}, LO3/D;->b(I)J

    move-result-wide v31

    const/16 v11, 0x14

    invoke-static {v11}, LO3/D;->b(I)J

    move-result-wide v40

    sget-wide v29, LO2/a;->j:J

    const/4 v12, 0x6

    int-to-float v4, v12

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/16 v7, 0xd

    move-object v2, v8

    invoke-static/range {v2 .. v7}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v28

    iget-object v2, v10, LV2/G;->b:Ljava/lang/String;

    move-object/from16 v27, v2

    const/16 v47, 0x0

    const/16 v49, 0xc30

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const-wide/16 v36, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x0

    const/16 v50, 0x6

    const v51, 0x1fbf0

    move-object/from16 v48, v1

    invoke-static/range {v27 .. v51}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lv0/r;->p(Z)V

    goto/16 :goto_20

    :cond_38
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lv0/r;->p(Z)V

    invoke-static {v3}, LO3/D;->b(I)J

    move-result-wide v2

    sget-wide v24, LO2/a;->j:J

    move-object/from16 v4, p0

    iget-object v0, v4, LE0/a;->J:Ljava/lang/Object;

    check-cast v0, LK4/a;

    invoke-virtual {v1, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v5, :cond_39

    sget-object v5, Lv0/n;->a:Lv0/U;

    if-ne v6, v5, :cond_3a

    :cond_39
    new-instance v6, LM2/f;

    const/16 v5, 0x9

    invoke-direct {v6, v0, v5}, LM2/f;-><init>(LK4/a;I)V

    invoke-virtual {v1, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3a
    check-cast v6, LK4/a;

    const/4 v0, 0x0

    const/4 v5, 0x3

    const/4 v7, 0x0

    invoke-static {v8, v0, v7, v6, v5}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v0

    const/16 v5, 0xe

    int-to-float v5, v5

    const/4 v6, 0x1

    const/4 v7, 0x0

    invoke-static {v7, v5, v6, v0}, Landroidx/compose/foundation/layout/b;->j(FFILH0/q;)LH0/q;

    move-result-object v23

    const/16 v42, 0x0

    const/16 v44, 0xc06

    const-string v22, "delete account"

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const-wide/16 v31, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const-wide/16 v35, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x0

    const/16 v45, 0x0

    const v46, 0x1fff0

    move-wide/from16 v26, v2

    move-object/from16 v43, v1

    invoke-static/range {v22 .. v46}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Lv0/r;->p(Z)V

    goto :goto_22

    :cond_3b
    move-object/from16 v4, p0

    invoke-virtual {v1}, Lv0/r;->U()V

    :goto_22
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_a
    move-object v4, v1

    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    iget-object v2, v4, LE0/a;->J:Ljava/lang/Object;

    check-cast v2, LV/P0;

    invoke-virtual {v2}, LH0/p;->Y0()LU4/w;

    move-result-object v3

    new-instance v5, LV/N0;

    const/4 v6, 0x0

    invoke-direct {v5, v2, v1, v0, v6}, LV/N0;-><init>(LV/P0;FFLB4/d;)V

    const/4 v1, 0x3

    invoke-static {v3, v6, v6, v5, v1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v0

    :pswitch_b
    move-object v4, v1

    move v1, v2

    move-object/from16 v2, p1

    check-cast v2, Lv0/r;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    and-int/2addr v1, v0

    const/4 v3, 0x2

    if-eq v1, v3, :cond_3c

    const/4 v1, 0x1

    :goto_23
    const/4 v3, 0x1

    goto :goto_24

    :cond_3c
    const/4 v1, 0x0

    goto :goto_23

    :goto_24
    and-int/2addr v0, v3

    invoke-virtual {v2, v0, v1}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_3f

    iget-object v0, v4, LE0/a;->J:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v6, 0x0

    :goto_25
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_40

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v12, v6, 0x1

    if-ltz v6, :cond_3e

    move-object v7, v1

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    sget-object v3, Lv0/n;->a:Lv0/U;

    if-ne v1, v3, :cond_3d

    new-instance v1, LE0/g;

    const/16 v3, 0xc

    invoke-direct {v1, v3}, LE0/g;-><init>(I)V

    invoke-virtual {v2, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3d
    move-object v9, v1

    check-cast v9, LK4/c;

    const/16 v11, 0x6c00

    const/4 v8, 0x1

    move v5, v6

    move-object v10, v2

    invoke-static/range {v5 .. v11}, LM2/I;->b(IILjava/lang/String;ZLK4/c;Lv0/r;I)V

    move v6, v12

    const/4 v3, 0x1

    goto :goto_25

    :cond_3e
    invoke-static {}, LP3/v5;->j()V

    const/4 v1, 0x0

    throw v1

    :cond_3f
    invoke-virtual {v2}, Lv0/r;->U()V

    :cond_40
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_c
    move-object v4, v1

    move-object/from16 v1, p1

    check-cast v1, Ljava/util/Set;

    check-cast v0, LF0/h;

    :goto_26
    iget-object v0, v4, LE0/a;->J:Ljava/lang/Object;

    check-cast v0, LF0/z;

    iget-object v2, v0, LF0/z;->b:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_41

    move-object v5, v1

    check-cast v5, Ljava/util/Collection;

    move-object v6, v5

    const/4 v5, 0x2

    const/4 v7, 0x0

    goto :goto_27

    :cond_41
    instance-of v5, v3, Ljava/util/Set;

    if-eqz v5, :cond_42

    const/4 v5, 0x2

    new-array v6, v5, [Ljava/util/Set;

    const/4 v7, 0x0

    aput-object v3, v6, v7

    const/4 v8, 0x1

    aput-object v1, v6, v8

    invoke-static {v6}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    goto :goto_27

    :cond_42
    const/4 v5, 0x2

    const/4 v7, 0x0

    instance-of v6, v3, Ljava/util/List;

    if-eqz v6, :cond_46

    move-object v6, v3

    check-cast v6, Ljava/util/Collection;

    invoke-static {v1}, LP3/v5;->d(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    invoke-static {v6, v8}, Ly4/l;->E(Ljava/util/Collection;Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v6

    :cond_43
    :goto_27
    invoke-virtual {v2, v3, v6}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_45

    invoke-virtual {v0}, LF0/z;->c()Z

    move-result v1

    if-eqz v1, :cond_44

    new-instance v1, LA2/e;

    const/4 v8, 0x4

    invoke-direct {v1, v8, v0}, LA2/e;-><init>(ILjava/lang/Object;)V

    iget-object v0, v0, LF0/z;->a:LK4/c;

    invoke-interface {v0, v1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_44
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :cond_45
    const/4 v8, 0x4

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v9

    if-eq v9, v3, :cond_43

    goto :goto_26

    :cond_46
    const-string v0, "Unexpected notification"

    invoke-static {v0}, Lv0/s;->d(Ljava/lang/String;)Ljava/lang/Void;

    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :pswitch_d
    move-object v4, v1

    const/4 v1, 0x0

    const/4 v7, 0x0

    move-object/from16 v2, p1

    check-cast v2, LE0/c;

    iget-object v3, v4, LE0/a;->J:Ljava/lang/Object;

    check-cast v3, LK4/e;

    invoke-interface {v3, v2, v0}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v3

    :goto_28
    if-ge v7, v3, :cond_49

    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_48

    iget-object v6, v2, LE0/c;->J:LE0/k;

    if-eqz v6, :cond_48

    invoke-interface {v6, v5}, LE0/k;->e(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_47

    goto :goto_29

    :cond_47
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "item at index "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " can\'t be saved: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_48
    :goto_29
    const/4 v5, 0x1

    add-int/2addr v7, v5

    goto :goto_28

    :cond_49
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4a

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    goto :goto_2a

    :cond_4a
    move-object v2, v1

    :goto_2a
    return-object v2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x17
        :pswitch_3
    .end packed-switch
.end method
