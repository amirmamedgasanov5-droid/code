.class public final Landroidx/compose/foundation/lazy/layout/b;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LO/L;

.field public b:LF0/A;

.field public c:I

.field public final d:LO/M;

.field public final e:Ljava/util/ArrayList;

.field public final f:Ljava/util/ArrayList;

.field public final g:Ljava/util/ArrayList;

.field public final h:Ljava/util/ArrayList;

.field public final i:Ljava/util/ArrayList;

.field public j:Lb0/A;

.field public final k:LH0/q;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, LO/T;->a:[J

    new-instance v0, LO/L;

    invoke-direct {v0}, LO/L;-><init>()V

    iput-object v0, p0, Landroidx/compose/foundation/lazy/layout/b;->a:LO/L;

    sget-object v0, LO/U;->a:LO/M;

    new-instance v0, LO/M;

    invoke-direct {v0}, LO/M;-><init>()V

    iput-object v0, p0, Landroidx/compose/foundation/lazy/layout/b;->d:LO/M;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/compose/foundation/lazy/layout/b;->e:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/compose/foundation/lazy/layout/b;->f:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/compose/foundation/lazy/layout/b;->g:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/compose/foundation/lazy/layout/b;->h:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/compose/foundation/lazy/layout/b;->i:Ljava/util/ArrayList;

    new-instance v0, Landroidx/compose/foundation/lazy/layout/LazyLayoutItemAnimator$DisplayingDisappearingItemsElement;

    invoke-direct {v0, p0}, Landroidx/compose/foundation/lazy/layout/LazyLayoutItemAnimator$DisplayingDisappearingItemsElement;-><init>(Landroidx/compose/foundation/lazy/layout/b;)V

    iput-object v0, p0, Landroidx/compose/foundation/lazy/layout/b;->k:LH0/q;

    return-void
.end method

.method public static b(La0/o;ILb0/B;)V
    .locals 10

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, La0/o;->b(I)J

    move-result-wide v1

    iget-boolean v3, p0, La0/o;->c:Z

    if-eqz v3, :cond_0

    const/4 v3, 0x1

    invoke-static {v0, p1, v3, v1, v2}, LD1/j;->a(IIIJ)J

    move-result-wide v3

    goto :goto_0

    :cond_0
    const/4 v3, 0x2

    invoke-static {p1, v0, v3, v1, v2}, LD1/j;->a(IIIJ)J

    move-result-wide v3

    :goto_0
    iget-object p1, p2, Lb0/B;->a:[Lb0/y;

    array-length p2, p1

    move v5, v0

    :goto_1
    if-ge v0, p2, :cond_2

    aget-object v6, p1, v0

    add-int/lit8 v7, v5, 0x1

    if-eqz v6, :cond_1

    invoke-virtual {p0, v5}, La0/o;->b(I)J

    move-result-wide v8

    invoke-static {v8, v9, v1, v2}, LD1/j;->c(JJ)J

    move-result-wide v8

    invoke-static {v3, v4, v8, v9}, LD1/j;->d(JJ)J

    move-result-wide v8

    iput-wide v8, v6, Lb0/y;->l:J

    :cond_1
    add-int/lit8 v0, v0, 0x1

    move v5, v7

    goto :goto_1

    :cond_2
    return-void
.end method

.method public static g([ILa0/o;)I
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    aget v1, p0, v0

    iget p1, p1, La0/o;->r:I

    add-int/2addr v1, p1

    aput v1, p0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method


# virtual methods
.method public final a()J
    .locals 13

    iget-object v0, p0, Landroidx/compose/foundation/lazy/layout/b;->i:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v1, :cond_1

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lb0/y;

    iget-object v6, v5, Lb0/y;->n:LR0/c;

    if-eqz v6, :cond_0

    const/16 v7, 0x20

    shr-long v8, v2, v7

    long-to-int v8, v8

    iget-wide v9, v5, Lb0/y;->l:J

    shr-long/2addr v9, v7

    long-to-int v9, v9

    iget-wide v10, v6, LR0/c;->u:J

    shr-long/2addr v10, v7

    long-to-int v10, v10

    add-int/2addr v9, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->max(II)I

    move-result v8

    const-wide v9, 0xffffffffL

    and-long/2addr v2, v9

    long-to-int v2, v2

    iget-wide v11, v5, Lb0/y;->l:J

    and-long/2addr v11, v9

    long-to-int v3, v11

    iget-wide v5, v6, LR0/c;->u:J

    and-long/2addr v5, v9

    long-to-int v5, v5

    add-int/2addr v3, v5

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-long v5, v8

    shl-long/2addr v5, v7

    int-to-long v2, v2

    and-long/2addr v2, v9

    or-long/2addr v2, v5

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    return-wide v2
.end method

.method public final c(IIILjava/util/ArrayList;LF0/A;La0/k;ZZZIILU4/w;LO0/z;)V
    .locals 45

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    iget-object v6, v0, Landroidx/compose/foundation/lazy/layout/b;->b:LF0/A;

    iput-object v5, v0, Landroidx/compose/foundation/lazy/layout/b;->b:LF0/A;

    invoke-virtual/range {p4 .. p4}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v8, 0x0

    move v9, v8

    :goto_0
    iget-object v10, v0, Landroidx/compose/foundation/lazy/layout/b;->a:LO/L;

    if-ge v9, v7, :cond_3

    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, La0/o;

    iget-object v13, v12, La0/o;->b:Ljava/util/List;

    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v13

    move v14, v8

    :goto_1
    if-ge v14, v13, :cond_2

    iget-object v15, v12, La0/o;->b:Ljava/util/List;

    invoke-interface {v15, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Le1/X;

    invoke-virtual {v15}, Le1/X;->U()Ljava/lang/Object;

    move-result-object v15

    instance-of v11, v15, Lb0/j;

    if-eqz v11, :cond_0

    move-object v11, v15

    check-cast v11, Lb0/j;

    goto :goto_2

    :cond_0
    const/4 v11, 0x0

    :goto_2
    if-eqz v11, :cond_1

    goto :goto_3

    :cond_1
    add-int/lit8 v14, v14, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    :cond_3
    invoke-virtual {v10}, LO/L;->i()Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-virtual/range {p0 .. p0}, Landroidx/compose/foundation/lazy/layout/b;->d()V

    return-void

    :cond_4
    :goto_3
    iget v7, v0, Landroidx/compose/foundation/lazy/layout/b;->c:I

    invoke-static/range {p4 .. p4}, Ly4/l;->r(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, La0/o;

    if-eqz v9, :cond_5

    iget v9, v9, La0/o;->a:I

    goto :goto_4

    :cond_5
    move v9, v8

    :goto_4
    iput v9, v0, Landroidx/compose/foundation/lazy/layout/b;->c:I

    const/16 v9, 0x20

    const-wide v11, 0xffffffffL

    if-eqz p7, :cond_6

    int-to-long v13, v8

    shl-long/2addr v13, v9

    int-to-long v8, v1

    and-long/2addr v8, v11

    or-long/2addr v8, v13

    goto :goto_5

    :cond_6
    int-to-long v8, v1

    const/16 v1, 0x20

    shl-long/2addr v8, v1

    const/4 v1, 0x0

    int-to-long v13, v1

    and-long/2addr v13, v11

    or-long/2addr v8, v13

    :goto_5
    if-nez p8, :cond_8

    if-nez p9, :cond_7

    goto :goto_6

    :cond_7
    const/4 v13, 0x0

    goto :goto_7

    :cond_8
    :goto_6
    const/4 v13, 0x1

    :goto_7
    iget-object v14, v10, LO/L;->b:[Ljava/lang/Object;

    iget-object v15, v10, LO/L;->a:[J

    array-length v1, v15

    add-int/lit8 v1, v1, -0x2

    const-wide/16 v17, 0x80

    const-wide/16 v19, 0xff

    const/16 v21, 0x7

    iget-object v11, v0, Landroidx/compose/foundation/lazy/layout/b;->d:LO/M;

    const-wide v24, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    if-ltz v1, :cond_c

    const/4 v12, 0x0

    :goto_8
    aget-wide v2, v15, v12

    move-wide/from16 v26, v8

    not-long v8, v2

    shl-long v8, v8, v21

    and-long/2addr v8, v2

    and-long v8, v8, v24

    cmp-long v8, v8, v24

    if-eqz v8, :cond_b

    sub-int v8, v12, v1

    not-int v8, v8

    ushr-int/lit8 v8, v8, 0x1f

    const/16 v9, 0x8

    rsub-int/lit8 v8, v8, 0x8

    const/4 v9, 0x0

    :goto_9
    if-ge v9, v8, :cond_a

    and-long v28, v2, v19

    cmp-long v28, v28, v17

    if-gez v28, :cond_9

    shl-int/lit8 v28, v12, 0x3

    add-int v28, v28, v9

    move-object/from16 v29, v15

    aget-object v15, v14, v28

    invoke-virtual {v11, v15}, LO/M;->a(Ljava/lang/Object;)Z

    :goto_a
    const/16 v15, 0x8

    goto :goto_b

    :cond_9
    move-object/from16 v29, v15

    goto :goto_a

    :goto_b
    shr-long/2addr v2, v15

    add-int/lit8 v9, v9, 0x1

    move-object/from16 v15, v29

    goto :goto_9

    :cond_a
    move-object/from16 v29, v15

    const/16 v15, 0x8

    if-ne v8, v15, :cond_d

    goto :goto_c

    :cond_b
    move-object/from16 v29, v15

    :goto_c
    if-eq v12, v1, :cond_d

    add-int/lit8 v12, v12, 0x1

    move-wide/from16 v8, v26

    move-object/from16 v15, v29

    goto :goto_8

    :cond_c
    move-wide/from16 v26, v8

    :cond_d
    invoke-virtual/range {p4 .. p4}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_d
    iget-object v3, v0, Landroidx/compose/foundation/lazy/layout/b;->i:Ljava/util/ArrayList;

    iget-object v8, v0, Landroidx/compose/foundation/lazy/layout/b;->f:Ljava/util/ArrayList;

    iget-object v9, v0, Landroidx/compose/foundation/lazy/layout/b;->e:Ljava/util/ArrayList;

    if-ge v2, v1, :cond_20

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, La0/o;

    iget-object v15, v14, La0/o;->l:Ljava/lang/Object;

    invoke-virtual {v11, v15}, LO/M;->l(Ljava/lang/Object;)Z

    iget-object v15, v14, La0/o;->b:Ljava/util/List;

    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v15

    const/4 v12, 0x0

    :goto_e
    if-ge v12, v15, :cond_10

    move/from16 v34, v1

    iget-object v1, v14, La0/o;->b:Ljava/util/List;

    invoke-interface {v1, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Le1/X;

    invoke-virtual {v1}, Le1/X;->U()Ljava/lang/Object;

    move-result-object v1

    move/from16 v28, v15

    instance-of v15, v1, Lb0/j;

    if-eqz v15, :cond_e

    check-cast v1, Lb0/j;

    goto :goto_f

    :cond_e
    const/4 v1, 0x0

    :goto_f
    if-eqz v1, :cond_f

    const/4 v15, 0x1

    goto :goto_10

    :cond_f
    add-int/lit8 v12, v12, 0x1

    move/from16 v15, v28

    move/from16 v1, v34

    goto :goto_e

    :cond_10
    move/from16 v34, v1

    const/4 v15, 0x0

    :goto_10
    if-eqz v15, :cond_1f

    iget-object v1, v14, La0/o;->l:Ljava/lang/Object;

    invoke-virtual {v10, v1}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lb0/B;

    if-eqz v6, :cond_11

    invoke-virtual {v6, v1}, LF0/A;->e(Ljava/lang/Object;)I

    move-result v15

    const/4 v4, -0x1

    goto :goto_11

    :cond_11
    const/4 v4, -0x1

    const/4 v15, -0x1

    :goto_11
    if-ne v15, v4, :cond_12

    if-eqz v6, :cond_12

    const/4 v4, 0x1

    goto :goto_12

    :cond_12
    const/4 v4, 0x0

    :goto_12
    if-nez v12, :cond_18

    new-instance v3, Lb0/B;

    invoke-direct {v3, v0}, Lb0/B;-><init>(Landroidx/compose/foundation/lazy/layout/b;)V

    move-object/from16 v28, v3

    move-object/from16 v29, v14

    move-object/from16 v30, p12

    move-object/from16 v31, p13

    move/from16 v32, p10

    move/from16 v33, p11

    invoke-static/range {v28 .. v33}, Lb0/B;->b(Lb0/B;La0/o;LU4/w;LO0/z;II)V

    invoke-virtual {v10, v1, v3}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    iget v1, v14, La0/o;->a:I

    if-eq v1, v15, :cond_15

    const/4 v1, -0x1

    if-eq v15, v1, :cond_15

    if-ge v15, v7, :cond_13

    invoke-virtual {v9, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_13

    :cond_13
    invoke-virtual {v8, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_14
    :goto_13
    move/from16 v28, v7

    move-object/from16 v30, v10

    move-object/from16 v31, v11

    move-wide/from16 v10, v26

    goto/16 :goto_1b

    :cond_15
    const/4 v1, 0x0

    invoke-virtual {v14, v1}, La0/o;->b(I)J

    move-result-wide v8

    iget-boolean v1, v14, La0/o;->c:Z

    if-eqz v1, :cond_16

    const-wide v22, 0xffffffffL

    and-long v8, v8, v22

    :goto_14
    long-to-int v1, v8

    goto :goto_15

    :cond_16
    const/16 v1, 0x20

    shr-long/2addr v8, v1

    goto :goto_14

    :goto_15
    invoke-static {v14, v1, v3}, Landroidx/compose/foundation/lazy/layout/b;->b(La0/o;ILb0/B;)V

    if-eqz v4, :cond_14

    iget-object v1, v3, Lb0/B;->a:[Lb0/y;

    array-length v3, v1

    const/4 v4, 0x0

    :goto_16
    if-ge v4, v3, :cond_14

    aget-object v8, v1, v4

    if-eqz v8, :cond_17

    invoke-virtual {v8}, Lb0/y;->a()V

    :cond_17
    add-int/lit8 v4, v4, 0x1

    goto :goto_16

    :cond_18
    if-eqz v13, :cond_14

    move-object/from16 v28, v12

    move-object/from16 v29, v14

    move-object/from16 v30, p12

    move-object/from16 v31, p13

    move/from16 v32, p10

    move/from16 v33, p11

    invoke-static/range {v28 .. v33}, Lb0/B;->b(Lb0/B;La0/o;LU4/w;LO0/z;II)V

    iget-object v1, v12, Lb0/B;->a:[Lb0/y;

    array-length v8, v1

    const/4 v9, 0x0

    :goto_17
    if-ge v9, v8, :cond_1b

    aget-object v15, v1, v9

    move/from16 v28, v7

    move/from16 v29, v8

    if-eqz v15, :cond_1a

    iget-wide v7, v15, Lb0/y;->l:J

    move-object/from16 v30, v10

    move-object/from16 v31, v11

    sget-wide v10, Lb0/y;->s:J

    invoke-static {v7, v8, v10, v11}, LD1/j;->b(JJ)Z

    move-result v7

    if-nez v7, :cond_19

    iget-wide v7, v15, Lb0/y;->l:J

    move-wide/from16 v10, v26

    invoke-static {v7, v8, v10, v11}, LD1/j;->d(JJ)J

    move-result-wide v7

    iput-wide v7, v15, Lb0/y;->l:J

    goto :goto_19

    :cond_19
    :goto_18
    move-wide/from16 v10, v26

    goto :goto_19

    :cond_1a
    move-object/from16 v30, v10

    move-object/from16 v31, v11

    goto :goto_18

    :goto_19
    add-int/lit8 v9, v9, 0x1

    move-wide/from16 v26, v10

    move/from16 v7, v28

    move/from16 v8, v29

    move-object/from16 v10, v30

    move-object/from16 v11, v31

    goto :goto_17

    :cond_1b
    move/from16 v28, v7

    move-object/from16 v30, v10

    move-object/from16 v31, v11

    move-wide/from16 v10, v26

    if-eqz v4, :cond_1e

    iget-object v1, v12, Lb0/B;->a:[Lb0/y;

    array-length v4, v1

    const/4 v15, 0x0

    :goto_1a
    if-ge v15, v4, :cond_1e

    aget-object v7, v1, v15

    if-eqz v7, :cond_1d

    invoke-virtual {v7}, Lb0/y;->b()Z

    move-result v8

    if-eqz v8, :cond_1c

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    iget-object v8, v0, Landroidx/compose/foundation/lazy/layout/b;->j:Lb0/A;

    if-eqz v8, :cond_1c

    invoke-static {v8}, Lg1/f;->m(Lg1/p;)V

    :cond_1c
    invoke-virtual {v7}, Lb0/y;->a()V

    :cond_1d
    add-int/lit8 v15, v15, 0x1

    goto :goto_1a

    :cond_1e
    const/4 v1, 0x0

    invoke-virtual {v0, v14, v1}, Landroidx/compose/foundation/lazy/layout/b;->f(La0/o;Z)V

    goto :goto_1b

    :cond_1f
    move/from16 v28, v7

    move-object/from16 v30, v10

    move-object/from16 v31, v11

    move-wide/from16 v10, v26

    iget-object v1, v14, La0/o;->l:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Landroidx/compose/foundation/lazy/layout/b;->e(Ljava/lang/Object;)V

    :goto_1b
    add-int/lit8 v2, v2, 0x1

    move-object/from16 v4, p4

    move-wide/from16 v26, v10

    move/from16 v7, v28

    move-object/from16 v10, v30

    move-object/from16 v11, v31

    move/from16 v1, v34

    goto/16 :goto_d

    :cond_20
    move-object/from16 v30, v10

    move-object/from16 v31, v11

    const/4 v1, 0x1

    new-array v2, v1, [I

    if-eqz v13, :cond_27

    if-eqz v6, :cond_27

    invoke-virtual {v9}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_23

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-le v4, v1, :cond_21

    new-instance v1, Lb0/C;

    const/4 v4, 0x2

    invoke-direct {v1, v6, v4}, Lb0/C;-><init>(LF0/A;I)V

    invoke-static {v9, v1}, Ly4/p;->l(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_21
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v4, 0x0

    :goto_1c
    if-ge v4, v1, :cond_22

    invoke-virtual {v9, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, La0/o;

    invoke-static {v2, v7}, Landroidx/compose/foundation/lazy/layout/b;->g([ILa0/o;)I

    move-result v10

    sub-int v10, p10, v10

    iget-object v11, v7, La0/o;->l:Ljava/lang/Object;

    move-object/from16 v12, v30

    invoke-virtual {v12, v11}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    invoke-static {v11}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    check-cast v11, Lb0/B;

    invoke-static {v7, v10, v11}, Landroidx/compose/foundation/lazy/layout/b;->b(La0/o;ILb0/B;)V

    const/4 v10, 0x0

    invoke-virtual {v0, v7, v10}, Landroidx/compose/foundation/lazy/layout/b;->f(La0/o;Z)V

    add-int/lit8 v4, v4, 0x1

    move-object/from16 v30, v12

    goto :goto_1c

    :cond_22
    move-object/from16 v12, v30

    const/4 v4, 0x1

    const/4 v10, 0x0

    invoke-static {v2, v10, v4, v10}, Ljava/util/Arrays;->fill([IIII)V

    goto :goto_1d

    :cond_23
    move v4, v1

    move-object/from16 v12, v30

    :goto_1d
    invoke-virtual {v8}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_26

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-le v1, v4, :cond_24

    new-instance v1, Lb0/C;

    const/4 v4, 0x0

    invoke-direct {v1, v6, v4}, Lb0/C;-><init>(LF0/A;I)V

    invoke-static {v8, v1}, Ly4/p;->l(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_24
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v4, 0x0

    :goto_1e
    if-ge v4, v1, :cond_25

    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, La0/o;

    invoke-static {v2, v7}, Landroidx/compose/foundation/lazy/layout/b;->g([ILa0/o;)I

    move-result v10

    add-int v10, v10, p11

    iget v11, v7, La0/o;->r:I

    sub-int/2addr v10, v11

    iget-object v11, v7, La0/o;->l:Ljava/lang/Object;

    invoke-virtual {v12, v11}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    invoke-static {v11}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    check-cast v11, Lb0/B;

    invoke-static {v7, v10, v11}, Landroidx/compose/foundation/lazy/layout/b;->b(La0/o;ILb0/B;)V

    const/4 v10, 0x0

    invoke-virtual {v0, v7, v10}, Landroidx/compose/foundation/lazy/layout/b;->f(La0/o;Z)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_1e

    :cond_25
    const/4 v4, 0x1

    const/4 v10, 0x0

    invoke-static {v2, v10, v4, v10}, Ljava/util/Arrays;->fill([IIII)V

    :cond_26
    :goto_1f
    move-object/from16 v1, v31

    goto :goto_20

    :cond_27
    move-object/from16 v12, v30

    goto :goto_1f

    :goto_20
    iget-object v4, v1, LO/M;->b:[Ljava/lang/Object;

    iget-object v7, v1, LO/M;->a:[J

    array-length v10, v7

    add-int/lit8 v10, v10, -0x2

    iget-object v11, v0, Landroidx/compose/foundation/lazy/layout/b;->h:Ljava/util/ArrayList;

    iget-object v14, v0, Landroidx/compose/foundation/lazy/layout/b;->g:Ljava/util/ArrayList;

    if-ltz v10, :cond_3d

    move-object/from16 v26, v8

    move-object/from16 v27, v9

    const/4 v15, 0x0

    :goto_21
    aget-wide v8, v7, v15

    move-object/from16 v31, v1

    move-object/from16 v28, v2

    not-long v1, v8

    shl-long v1, v1, v21

    and-long/2addr v1, v8

    and-long v1, v1, v24

    cmp-long v1, v1, v24

    if-eqz v1, :cond_3c

    sub-int v1, v15, v10

    not-int v1, v1

    ushr-int/lit8 v1, v1, 0x1f

    const/16 v2, 0x8

    rsub-int/lit8 v1, v1, 0x8

    const/4 v2, 0x0

    :goto_22
    if-ge v2, v1, :cond_3b

    and-long v29, v8, v19

    cmp-long v29, v29, v17

    if-gez v29, :cond_3a

    shl-int/lit8 v29, v15, 0x3

    add-int v29, v29, v2

    move-object/from16 v30, v7

    aget-object v7, v4, v29

    invoke-virtual {v12, v7}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v29

    move-object/from16 v32, v4

    move-object/from16 v4, v29

    check-cast v4, Lb0/B;

    if-nez v4, :cond_28

    move/from16 v43, v1

    move-object/from16 v44, v3

    goto/16 :goto_2d

    :cond_28
    move/from16 v29, v13

    invoke-virtual {v5, v7}, LF0/A;->e(Ljava/lang/Object;)I

    move-result v13

    move-object/from16 v33, v12

    iget v12, v4, Lb0/B;->e:I

    const/4 v5, 0x1

    invoke-static {v5, v12}, Ljava/lang/Math;->min(II)I

    move-result v12

    iput v12, v4, Lb0/B;->e:I

    rsub-int/lit8 v5, v12, 0x1

    iget v12, v4, Lb0/B;->d:I

    invoke-static {v5, v12}, Ljava/lang/Math;->min(II)I

    move-result v5

    iput v5, v4, Lb0/B;->d:I

    const/4 v5, -0x1

    if-ne v13, v5, :cond_34

    iget-object v12, v4, Lb0/B;->a:[Lb0/y;

    array-length v13, v12

    const/4 v5, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    :goto_23
    if-ge v5, v13, :cond_32

    move/from16 v36, v13

    aget-object v13, v12, v5

    add-int/lit8 v37, v35, 0x1

    if-eqz v13, :cond_31

    invoke-virtual {v13}, Lb0/y;->b()Z

    move-result v38

    if-eqz v38, :cond_29

    move/from16 v43, v1

    move/from16 v41, v10

    move-object/from16 v38, v12

    move/from16 v42, v15

    goto/16 :goto_26

    :cond_29
    move-object/from16 v38, v12

    iget-object v12, v13, Lb0/y;->k:Lv0/g0;

    invoke-virtual {v12}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Boolean;

    invoke-virtual {v12}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v12

    if-eqz v12, :cond_2b

    invoke-virtual {v13}, Lb0/y;->c()V

    iget-object v12, v4, Lb0/B;->a:[Lb0/y;

    const/16 v16, 0x0

    aput-object v16, v12, v35

    invoke-virtual {v3, v13}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    iget-object v12, v0, Landroidx/compose/foundation/lazy/layout/b;->j:Lb0/A;

    if-eqz v12, :cond_2a

    invoke-static {v12}, Lg1/f;->m(Lg1/p;)V

    :cond_2a
    move/from16 v43, v1

    move/from16 v41, v10

    goto :goto_27

    :cond_2b
    iget-object v12, v13, Lb0/y;->n:LR0/c;

    if-eqz v12, :cond_2e

    move/from16 v41, v10

    iget-object v10, v13, Lb0/y;->f:LR/z;

    invoke-virtual {v13}, Lb0/y;->b()Z

    move-result v39

    if-nez v39, :cond_2c

    if-nez v10, :cond_2d

    :cond_2c
    move/from16 v43, v1

    goto :goto_24

    :cond_2d
    move/from16 v42, v15

    const/4 v15, 0x1

    invoke-virtual {v13, v15}, Lb0/y;->e(Z)V

    new-instance v15, Lb0/r;

    move/from16 v43, v1

    const/4 v1, 0x0

    invoke-direct {v15, v13, v10, v12, v1}, Lb0/r;-><init>(Lb0/y;LR/z;LR0/c;LB4/d;)V

    iget-object v10, v13, Lb0/y;->a:LU4/w;

    const/4 v12, 0x3

    invoke-static {v10, v1, v1, v15, v12}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    goto :goto_25

    :cond_2e
    move/from16 v43, v1

    move/from16 v41, v10

    :goto_24
    move/from16 v42, v15

    :goto_25
    invoke-virtual {v13}, Lb0/y;->b()Z

    move-result v1

    if-eqz v1, :cond_30

    invoke-virtual {v3, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v1, v0, Landroidx/compose/foundation/lazy/layout/b;->j:Lb0/A;

    if-eqz v1, :cond_2f

    invoke-static {v1}, Lg1/f;->m(Lg1/p;)V

    :cond_2f
    :goto_26
    const/4 v10, 0x0

    const/16 v34, 0x1

    goto :goto_28

    :cond_30
    invoke-virtual {v13}, Lb0/y;->c()V

    iget-object v1, v4, Lb0/B;->a:[Lb0/y;

    const/4 v10, 0x0

    aput-object v10, v1, v35

    goto :goto_28

    :cond_31
    move/from16 v43, v1

    move/from16 v41, v10

    move-object/from16 v38, v12

    :goto_27
    move/from16 v42, v15

    const/4 v10, 0x0

    :goto_28
    add-int/lit8 v5, v5, 0x1

    move/from16 v13, v36

    move/from16 v35, v37

    move-object/from16 v12, v38

    move/from16 v10, v41

    move/from16 v15, v42

    move/from16 v1, v43

    goto/16 :goto_23

    :cond_32
    move/from16 v43, v1

    move/from16 v41, v10

    move/from16 v42, v15

    const/4 v10, 0x0

    if-nez v34, :cond_33

    invoke-virtual {v0, v7}, Landroidx/compose/foundation/lazy/layout/b;->e(Ljava/lang/Object;)V

    :cond_33
    move-object/from16 v44, v3

    move-object v1, v11

    goto/16 :goto_2c

    :cond_34
    move/from16 v43, v1

    move/from16 v41, v10

    move/from16 v42, v15

    const/4 v10, 0x0

    iget-object v1, v4, Lb0/B;->b:LD1/a;

    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    move-object v5, v11

    iget-wide v10, v1, LD1/a;->a:J

    move-object/from16 v1, p6

    invoke-virtual {v1, v13, v10, v11}, La0/k;->a(IJ)La0/o;

    move-result-object v10

    const/4 v11, 0x1

    iput-boolean v11, v10, La0/o;->t:Z

    iget-object v11, v4, Lb0/B;->a:[Lb0/y;

    array-length v12, v11

    const/4 v15, 0x0

    :goto_29
    if-ge v15, v12, :cond_37

    aget-object v1, v11, v15

    if-eqz v1, :cond_35

    iget-object v1, v1, Lb0/y;->h:Lv0/g0;

    invoke-virtual {v1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    move-object/from16 v44, v3

    const/4 v3, 0x1

    if-ne v1, v3, :cond_36

    goto :goto_2a

    :cond_35
    move-object/from16 v44, v3

    :cond_36
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v1, p6

    move-object/from16 v3, v44

    goto :goto_29

    :cond_37
    move-object/from16 v44, v3

    if-eqz v6, :cond_38

    invoke-virtual {v6, v7}, LF0/A;->e(Ljava/lang/Object;)I

    move-result v1

    if-ne v13, v1, :cond_38

    invoke-virtual {v0, v7}, Landroidx/compose/foundation/lazy/layout/b;->e(Ljava/lang/Object;)V

    goto :goto_2b

    :cond_38
    :goto_2a
    iget v1, v4, Lb0/B;->c:I

    move-object/from16 v34, v4

    move-object/from16 v35, v10

    move-object/from16 v36, p12

    move-object/from16 v37, p13

    move/from16 v38, p10

    move/from16 v39, p11

    move/from16 v40, v1

    invoke-virtual/range {v34 .. v40}, Lb0/B;->a(La0/o;LU4/w;LO0/z;III)V

    iget v1, v0, Landroidx/compose/foundation/lazy/layout/b;->c:I

    if-ge v13, v1, :cond_39

    invoke-virtual {v14, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_2b
    move-object v1, v5

    goto :goto_2c

    :cond_39
    move-object v1, v5

    invoke-virtual {v1, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_2c
    const/16 v3, 0x8

    goto :goto_2e

    :cond_3a
    move/from16 v43, v1

    move-object/from16 v44, v3

    move-object/from16 v32, v4

    move-object/from16 v30, v7

    :goto_2d
    move/from16 v41, v10

    move-object v1, v11

    move-object/from16 v33, v12

    move/from16 v29, v13

    move/from16 v42, v15

    goto :goto_2c

    :goto_2e
    shr-long/2addr v8, v3

    add-int/lit8 v2, v2, 0x1

    move-object/from16 v5, p5

    move-object v11, v1

    move/from16 v13, v29

    move-object/from16 v7, v30

    move-object/from16 v4, v32

    move-object/from16 v12, v33

    move/from16 v10, v41

    move/from16 v15, v42

    move/from16 v1, v43

    move-object/from16 v3, v44

    goto/16 :goto_22

    :cond_3b
    move-object/from16 v44, v3

    move-object/from16 v32, v4

    move-object/from16 v30, v7

    move/from16 v41, v10

    move-object/from16 v33, v12

    move/from16 v29, v13

    move/from16 v42, v15

    const/16 v3, 0x8

    move v12, v1

    move-object v1, v11

    if-ne v12, v3, :cond_3e

    move/from16 v10, v41

    move/from16 v15, v42

    goto :goto_2f

    :cond_3c
    move-object/from16 v44, v3

    move-object/from16 v32, v4

    move-object/from16 v30, v7

    move-object v1, v11

    move-object/from16 v33, v12

    move/from16 v29, v13

    const/16 v3, 0x8

    :goto_2f
    if-eq v15, v10, :cond_3e

    add-int/lit8 v15, v15, 0x1

    move-object/from16 v5, p5

    move-object v11, v1

    move-object/from16 v2, v28

    move/from16 v13, v29

    move-object/from16 v7, v30

    move-object/from16 v1, v31

    move-object/from16 v4, v32

    move-object/from16 v12, v33

    move-object/from16 v3, v44

    goto/16 :goto_21

    :cond_3d
    move-object/from16 v31, v1

    move-object/from16 v28, v2

    move-object/from16 v26, v8

    move-object/from16 v27, v9

    move-object v1, v11

    move-object/from16 v33, v12

    move/from16 v29, v13

    :cond_3e
    invoke-virtual {v14}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_44

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x1

    if-le v2, v3, :cond_3f

    new-instance v2, Lb0/C;

    const/4 v3, 0x3

    move-object/from16 v4, p5

    invoke-direct {v2, v4, v3}, Lb0/C;-><init>(LF0/A;I)V

    invoke-static {v14, v2}, Ly4/p;->l(Ljava/util/List;Ljava/util/Comparator;)V

    goto :goto_30

    :cond_3f
    move-object/from16 v4, p5

    :goto_30
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_31
    if-ge v3, v2, :cond_43

    invoke-virtual {v14, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, La0/o;

    iget-object v6, v5, La0/o;->l:Ljava/lang/Object;

    move-object/from16 v7, v33

    invoke-virtual {v7, v6}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    check-cast v6, Lb0/B;

    move-object/from16 v8, v28

    invoke-static {v8, v5}, Landroidx/compose/foundation/lazy/layout/b;->g([ILa0/o;)I

    move-result v9

    if-eqz p8, :cond_41

    invoke-static/range {p4 .. p4}, Ly4/l;->q(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, La0/o;

    const/4 v10, 0x0

    invoke-virtual {v6, v10}, La0/o;->b(I)J

    move-result-wide v11

    iget-boolean v6, v6, La0/o;->c:Z

    if-eqz v6, :cond_40

    const-wide v17, 0xffffffffL

    and-long v10, v11, v17

    :goto_32
    long-to-int v6, v10

    goto :goto_33

    :cond_40
    const/16 v6, 0x20

    shr-long v10, v11, v6

    goto :goto_32

    :cond_41
    iget v6, v6, Lb0/B;->f:I

    :goto_33
    sub-int/2addr v6, v9

    move/from16 v9, p2

    move/from16 v10, p3

    invoke-virtual {v5, v6, v9, v10}, La0/o;->d(III)V

    const/4 v6, 0x1

    if-eqz v29, :cond_42

    invoke-virtual {v0, v5, v6}, Landroidx/compose/foundation/lazy/layout/b;->f(La0/o;Z)V

    :cond_42
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v33, v7

    move-object/from16 v28, v8

    goto :goto_31

    :cond_43
    move/from16 v9, p2

    move/from16 v10, p3

    move-object/from16 v8, v28

    move-object/from16 v7, v33

    const/4 v3, 0x0

    const/4 v6, 0x1

    invoke-static {v8, v3, v6, v3}, Ljava/util/Arrays;->fill([IIII)V

    goto :goto_34

    :cond_44
    move/from16 v9, p2

    move/from16 v10, p3

    move-object/from16 v4, p5

    move-object/from16 v8, v28

    move-object/from16 v7, v33

    const/4 v6, 0x1

    :goto_34
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_49

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-le v2, v6, :cond_45

    new-instance v2, Lb0/C;

    const/4 v3, 0x1

    invoke-direct {v2, v4, v3}, Lb0/C;-><init>(LF0/A;I)V

    invoke-static {v1, v2}, Ly4/p;->l(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_45
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_35
    if-ge v3, v2, :cond_49

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La0/o;

    iget-object v5, v4, La0/o;->l:Ljava/lang/Object;

    invoke-virtual {v7, v5}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    check-cast v5, Lb0/B;

    invoke-static {v8, v4}, Landroidx/compose/foundation/lazy/layout/b;->g([ILa0/o;)I

    move-result v6

    if-eqz p8, :cond_47

    invoke-static/range {p4 .. p4}, Ly4/l;->x(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, La0/o;

    const/4 v11, 0x0

    invoke-virtual {v5, v11}, La0/o;->b(I)J

    move-result-wide v12

    iget-boolean v11, v5, La0/o;->c:Z

    if-eqz v11, :cond_46

    const-wide v17, 0xffffffffL

    and-long v11, v12, v17

    long-to-int v11, v11

    move v12, v11

    const/16 v11, 0x20

    goto :goto_36

    :cond_46
    const/16 v11, 0x20

    const-wide v17, 0xffffffffL

    shr-long/2addr v12, v11

    long-to-int v12, v12

    :goto_36
    iget v5, v5, La0/o;->r:I

    add-int/2addr v12, v5

    goto :goto_37

    :cond_47
    const/16 v11, 0x20

    const-wide v17, 0xffffffffL

    iget v12, v5, Lb0/B;->g:I

    :goto_37
    iget v5, v4, La0/o;->r:I

    sub-int/2addr v12, v5

    add-int/2addr v12, v6

    invoke-virtual {v4, v12, v9, v10}, La0/o;->d(III)V

    const/4 v5, 0x1

    if-eqz v29, :cond_48

    invoke-virtual {v0, v4, v5}, Landroidx/compose/foundation/lazy/layout/b;->f(La0/o;Z)V

    :cond_48
    add-int/lit8 v3, v3, 0x1

    goto :goto_35

    :cond_49
    invoke-static {v14}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    move-object/from16 v2, p4

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v14}, Ljava/util/ArrayList;->addAll(ILjava/util/Collection;)Z

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual/range {v27 .. v27}, Ljava/util/ArrayList;->clear()V

    invoke-virtual/range {v26 .. v26}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {v14}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    invoke-virtual/range {v31 .. v31}, LO/M;->b()V

    return-void
.end method

.method public final d()V
    .locals 15

    iget-object v0, p0, Landroidx/compose/foundation/lazy/layout/b;->a:LO/L;

    invoke-virtual {v0}, LO/L;->j()Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, v0, LO/L;->c:[Ljava/lang/Object;

    iget-object v2, v0, LO/L;->a:[J

    array-length v3, v2

    add-int/lit8 v3, v3, -0x2

    if-ltz v3, :cond_4

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    aget-wide v6, v2, v5

    not-long v8, v6

    const/4 v10, 0x7

    shl-long/2addr v8, v10

    and-long/2addr v8, v6

    const-wide v10, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v8, v10

    cmp-long v8, v8, v10

    if-eqz v8, :cond_3

    sub-int v8, v5, v3

    not-int v8, v8

    ushr-int/lit8 v8, v8, 0x1f

    const/16 v9, 0x8

    rsub-int/lit8 v8, v8, 0x8

    move v10, v4

    :goto_1
    if-ge v10, v8, :cond_2

    const-wide/16 v11, 0xff

    and-long/2addr v11, v6

    const-wide/16 v13, 0x80

    cmp-long v11, v11, v13

    if-gez v11, :cond_1

    shl-int/lit8 v11, v5, 0x3

    add-int/2addr v11, v10

    aget-object v11, v1, v11

    check-cast v11, Lb0/B;

    iget-object v11, v11, Lb0/B;->a:[Lb0/y;

    array-length v12, v11

    move v13, v4

    :goto_2
    if-ge v13, v12, :cond_1

    aget-object v14, v11, v13

    if-eqz v14, :cond_0

    invoke-virtual {v14}, Lb0/y;->c()V

    :cond_0
    add-int/lit8 v13, v13, 0x1

    goto :goto_2

    :cond_1
    shr-long/2addr v6, v9

    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :cond_2
    if-ne v8, v9, :cond_4

    :cond_3
    if-eq v5, v3, :cond_4

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_4
    invoke-virtual {v0}, LO/L;->a()V

    :cond_5
    return-void
.end method

.method public final e(Ljava/lang/Object;)V
    .locals 3

    iget-object v0, p0, Landroidx/compose/foundation/lazy/layout/b;->a:LO/L;

    invoke-virtual {v0, p1}, LO/L;->k(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lb0/B;

    if-eqz p1, :cond_1

    iget-object p1, p1, Lb0/B;->a:[Lb0/y;

    if-eqz p1, :cond_1

    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Lb0/y;->c()V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public final f(La0/o;Z)V
    .locals 17

    move-object/from16 v0, p1

    iget-object v1, v0, La0/o;->l:Ljava/lang/Object;

    move-object/from16 v2, p0

    iget-object v3, v2, Landroidx/compose/foundation/lazy/layout/b;->a:LO/L;

    invoke-virtual {v3, v1}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    check-cast v1, Lb0/B;

    iget-object v1, v1, Lb0/B;->a:[Lb0/y;

    array-length v3, v1

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v4, v3, :cond_3

    aget-object v12, v1, v4

    add-int/lit8 v13, v5, 0x1

    if-eqz v12, :cond_2

    invoke-virtual {v0, v5}, La0/o;->b(I)J

    move-result-wide v14

    iget-wide v5, v12, Lb0/y;->l:J

    sget-wide v7, Lb0/y;->s:J

    invoke-static {v5, v6, v7, v8}, LD1/j;->b(JJ)Z

    move-result v7

    if-nez v7, :cond_1

    invoke-static {v5, v6, v14, v15}, LD1/j;->b(JJ)Z

    move-result v7

    if-nez v7, :cond_1

    invoke-static {v14, v15, v5, v6}, LD1/j;->c(JJ)J

    move-result-wide v5

    iget-object v8, v12, Lb0/y;->e:LR/z;

    if-nez v8, :cond_0

    goto :goto_1

    :cond_0
    iget-object v7, v12, Lb0/y;->q:Lv0/g0;

    invoke-virtual {v7}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, LD1/j;

    iget-wide v9, v7, LD1/j;->a:J

    invoke-static {v9, v10, v5, v6}, LD1/j;->c(JJ)J

    move-result-wide v9

    invoke-virtual {v12, v9, v10}, Lb0/y;->g(J)V

    const/4 v5, 0x1

    invoke-virtual {v12, v5}, Lb0/y;->f(Z)V

    move/from16 v5, p2

    iput-boolean v5, v12, Lb0/y;->g:Z

    new-instance v11, Lb0/t;

    const/16 v16, 0x0

    move-object v6, v11

    move-object v7, v12

    move-object v0, v11

    move-object/from16 v11, v16

    invoke-direct/range {v6 .. v11}, Lb0/t;-><init>(Lb0/y;LR/z;JLB4/d;)V

    iget-object v6, v12, Lb0/y;->a:LU4/w;

    const/4 v7, 0x3

    const/4 v8, 0x0

    invoke-static {v6, v8, v8, v0, v7}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    goto :goto_2

    :cond_1
    :goto_1
    move/from16 v5, p2

    :goto_2
    iput-wide v14, v12, Lb0/y;->l:J

    goto :goto_3

    :cond_2
    move/from16 v5, p2

    :goto_3
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v0, p1

    move v5, v13

    goto :goto_0

    :cond_3
    return-void
.end method
