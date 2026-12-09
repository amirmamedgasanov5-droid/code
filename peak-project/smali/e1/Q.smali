.class public final Le1/Q;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Le1/L;


# instance fields
.field public final a:LY/L;


# direct methods
.method public constructor <init>(LY/L;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le1/Q;->a:LY/L;

    return-void
.end method


# virtual methods
.method public final a(Le1/q;Ljava/util/List;I)I
    .locals 11

    invoke-static {p1}, Lg1/f;->k(Le1/q;)Ljava/util/ArrayList;

    move-result-object p2

    iget-object v0, p0, Le1/Q;->a:LY/L;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x1

    invoke-static {v1, p2}, Ly4/l;->s(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-static {v1}, Ly4/l;->r(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Le1/K;

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    const/4 v3, 0x2

    invoke-static {v3, p2}, Ly4/l;->s(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    if-eqz v3, :cond_1

    invoke-static {v3}, Ly4/l;->r(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Le1/K;

    :cond_1
    const/4 v3, 0x7

    const/4 v4, 0x0

    invoke-static {v4, p3, v3}, LD1/b;->b(III)J

    move-result-wide v5

    iget-object v3, v0, LY/L;->h:LY/J;

    invoke-virtual {v3, v1, v2, v5, v6}, LY/J;->a(Le1/K;Le1/K;J)V

    invoke-static {p2}, Ly4/l;->r(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/List;

    if-nez p2, :cond_2

    sget-object p2, Ly4/s;->I:Ly4/s;

    :cond_2
    iget v1, v0, LY/L;->c:F

    invoke-interface {p1, v1}, LD1/c;->A(F)I

    move-result p1

    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v1

    move v2, v4

    move v3, v2

    move v5, v3

    move v6, v5

    :goto_1
    if-ge v2, v1, :cond_5

    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Le1/K;

    invoke-interface {v7, p3}, Le1/K;->x0(I)I

    move-result v7

    add-int/2addr v7, p1

    add-int/lit8 v8, v2, 0x1

    sub-int v9, v8, v5

    iget v10, v0, LY/L;->f:I

    if-eq v9, v10, :cond_4

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v9

    if-ne v8, v9, :cond_3

    goto :goto_2

    :cond_3
    add-int/2addr v6, v7

    goto :goto_3

    :cond_4
    :goto_2
    add-int/2addr v6, v7

    sub-int/2addr v6, p1

    invoke-static {v3, v6}, Ljava/lang/Math;->max(II)I

    move-result v3

    move v5, v2

    move v6, v4

    :goto_3
    move v2, v8

    goto :goto_1

    :cond_5
    return v3
.end method

.method public final c(Le1/q;Ljava/util/List;I)I
    .locals 42

    move-object/from16 v0, p1

    move/from16 v1, p3

    invoke-static/range {p1 .. p1}, Lg1/f;->k(Le1/q;)Ljava/util/ArrayList;

    move-result-object v2

    move-object/from16 v3, p0

    iget-object v4, v3, Le1/Q;->a:LY/L;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v5, 0x1

    invoke-static {v5, v2}, Ly4/l;->s(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    if-eqz v6, :cond_0

    invoke-static {v6}, Ly4/l;->r(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Le1/K;

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    :goto_0
    const/4 v8, 0x2

    invoke-static {v8, v2}, Ly4/l;->s(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    if-eqz v9, :cond_1

    invoke-static {v9}, Ly4/l;->r(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Le1/K;

    goto :goto_1

    :cond_1
    const/4 v9, 0x0

    :goto_1
    const/4 v10, 0x7

    const/4 v11, 0x0

    invoke-static {v11, v1, v10}, LD1/b;->b(III)J

    move-result-wide v12

    iget-object v10, v4, LY/L;->h:LY/J;

    invoke-virtual {v10, v6, v9, v12, v13}, LY/J;->a(Le1/K;Le1/K;J)V

    invoke-static {v2}, Ly4/l;->r(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    if-nez v2, :cond_2

    sget-object v2, Ly4/s;->I:Ly4/s;

    :cond_2
    iget v6, v4, LY/L;->c:F

    invoke-interface {v0, v6}, LD1/c;->A(F)I

    move-result v6

    iget v9, v4, LY/L;->e:F

    invoke-interface {v0, v9}, LD1/c;->A(F)I

    move-result v0

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v9

    invoke-static {v11, v11}, LO/k;->a(II)J

    move-result-wide v20

    if-eqz v9, :cond_3

    goto/16 :goto_19

    :cond_3
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v9

    new-array v10, v9, [I

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v12

    new-array v15, v12, [I

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v13

    move v14, v11

    :goto_2
    if-ge v14, v13, :cond_4

    invoke-interface {v2, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v7, v16

    check-cast v7, Le1/K;

    invoke-interface {v7, v1}, Le1/K;->m0(I)I

    move-result v8

    aput v8, v10, v14

    invoke-interface {v7, v8}, Le1/K;->z0(I)I

    move-result v7

    aput v7, v15, v14

    add-int/lit8 v14, v14, 0x1

    const/4 v8, 0x2

    goto :goto_2

    :cond_4
    iget v7, v4, LY/L;->g:I

    iget v8, v4, LY/L;->f:I

    const v14, 0x7fffffff

    if-eq v7, v14, :cond_5

    if-eq v8, v14, :cond_5

    mul-int v13, v8, v7

    goto :goto_3

    :cond_5
    move v13, v14

    :goto_3
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v14

    iget-object v4, v4, LY/L;->h:LY/J;

    if-ge v13, v14, :cond_6

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_6
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v14

    if-lt v13, v14, :cond_7

    iget v14, v4, LY/J;->a:I

    :cond_7
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v14

    invoke-static {v13, v14}, Ljava/lang/Math;->min(II)I

    move-result v14

    move v13, v11

    move/from16 v16, v13

    :goto_4
    if-ge v13, v9, :cond_8

    aget v17, v10, v13

    add-int v16, v16, v17

    add-int/lit8 v13, v13, 0x1

    goto :goto_4

    :cond_8
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v13

    sub-int/2addr v13, v5

    mul-int/2addr v13, v6

    add-int v13, v13, v16

    if-eqz v12, :cond_23

    aget v16, v15, v11

    sub-int/2addr v12, v5

    if-gt v5, v12, :cond_b

    move v11, v5

    move/from16 v5, v16

    :goto_5
    aget v3, v15, v11

    if-ge v5, v3, :cond_9

    move v5, v3

    :cond_9
    if-eq v11, v12, :cond_a

    add-int/lit8 v11, v11, 0x1

    goto :goto_5

    :cond_a
    move/from16 v16, v5

    :cond_b
    if-eqz v9, :cond_22

    const/4 v3, 0x0

    aget v5, v10, v3

    const/4 v3, 0x1

    sub-int/2addr v9, v3

    if-gt v3, v9, :cond_d

    const/4 v3, 0x1

    :goto_6
    aget v11, v10, v3

    if-ge v5, v11, :cond_c

    move v5, v11

    :cond_c
    if-eq v3, v9, :cond_d

    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    :cond_d
    move v3, v13

    move/from16 v9, v16

    :goto_7
    if-gt v5, v3, :cond_21

    if-ne v9, v1, :cond_e

    goto/16 :goto_18

    :cond_e
    add-int v9, v5, v3

    const/4 v11, 0x2

    div-int/2addr v9, v11

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_f

    move-object/from16 v41, v2

    move-object/from16 v18, v4

    move/from16 v37, v5

    move/from16 v19, v7

    move/from16 v38, v8

    move-object/from16 v39, v10

    move/from16 v35, v14

    move-object/from16 v36, v15

    :goto_8
    move-wide/from16 v4, v20

    goto/16 :goto_15

    :cond_f
    const v12, 0x7fffffff

    const/4 v13, 0x0

    invoke-static {v13, v9, v13, v12}, LD1/b;->a(IIII)J

    move-result-wide v16

    new-instance v22, LY/C;

    move/from16 v18, v12

    move-object/from16 v12, v22

    move v11, v13

    move v13, v8

    move/from16 v35, v14

    move-object v14, v4

    move-object/from16 v36, v15

    move-wide/from16 v15, v16

    move/from16 v17, v7

    move/from16 v18, v6

    move/from16 v19, v0

    invoke-direct/range {v12 .. v19}, LY/C;-><init>(ILY/J;JIII)V

    invoke-static {v11, v2}, Ly4/l;->s(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Le1/K;

    if-eqz v12, :cond_10

    aget v13, v36, v11

    goto :goto_9

    :cond_10
    move v13, v11

    :goto_9
    if-eqz v12, :cond_11

    aget v14, v10, v11

    goto :goto_a

    :cond_11
    move v14, v11

    :goto_a
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v15

    const/4 v11, 0x1

    if-le v15, v11, :cond_12

    move/from16 v24, v11

    const v15, 0x7fffffff

    goto :goto_b

    :cond_12
    const v15, 0x7fffffff

    const/16 v24, 0x0

    :goto_b
    invoke-static {v9, v15}, LO/k;->a(II)J

    move-result-wide v26

    if-nez v12, :cond_13

    const/16 v28, 0x0

    goto :goto_c

    :cond_13
    invoke-static {v14, v13}, LO/k;->a(II)J

    move-result-wide v11

    new-instance v15, LO/k;

    invoke-direct {v15, v11, v12}, LO/k;-><init>(J)V

    move-object/from16 v28, v15

    :goto_c
    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v25, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v15, 0x0

    move-object/from16 v23, v22

    move/from16 v29, v11

    move/from16 v30, v12

    move/from16 v31, v15

    invoke-virtual/range {v23 .. v33}, LY/C;->b(ZIJLO/k;IIIZZ)LY/B;

    move-result-object v11

    iget-boolean v11, v11, LY/B;->b:Z

    if-eqz v11, :cond_14

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object/from16 v41, v2

    move-object/from16 v18, v4

    move/from16 v37, v5

    move/from16 v19, v7

    move/from16 v38, v8

    move-object/from16 v39, v10

    goto/16 :goto_8

    :cond_14
    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v11

    move-object/from16 v18, v4

    move/from16 v37, v5

    move/from16 v23, v9

    move v4, v13

    move/from16 v19, v14

    move v5, v15

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v17, 0x0

    move v15, v12

    const/4 v12, 0x0

    :goto_d
    if-ge v12, v11, :cond_1c

    sub-int v14, v23, v19

    move/from16 v19, v7

    add-int/lit8 v7, v12, 0x1

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {v7, v2}, Ly4/l;->s(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Le1/K;

    if-eqz v5, :cond_15

    aget v23, v36, v7

    move/from16 v38, v8

    move/from16 v8, v23

    goto :goto_e

    :cond_15
    move/from16 v38, v8

    const/4 v8, 0x0

    :goto_e
    if-eqz v5, :cond_16

    aget v23, v10, v7

    add-int v23, v23, v6

    move-object/from16 v39, v10

    move/from16 v10, v23

    goto :goto_f

    :cond_16
    move-object/from16 v39, v10

    const/4 v10, 0x0

    :goto_f
    add-int/lit8 v12, v12, 0x2

    move/from16 v40, v11

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v11

    if-ge v12, v11, :cond_17

    const/16 v24, 0x1

    goto :goto_10

    :cond_17
    const/16 v24, 0x0

    :goto_10
    sub-int v11, v7, v13

    const v12, 0x7fffffff

    invoke-static {v14, v12}, LO/k;->a(II)J

    move-result-wide v26

    if-nez v5, :cond_18

    move-object/from16 v41, v2

    move/from16 v34, v13

    const/16 v28, 0x0

    goto :goto_11

    :cond_18
    move/from16 v34, v13

    invoke-static {v10, v8}, LO/k;->a(II)J

    move-result-wide v12

    move-object/from16 v41, v2

    new-instance v2, LO/k;

    invoke-direct {v2, v12, v13}, LO/k;-><init>(J)V

    move-object/from16 v28, v2

    :goto_11
    const/16 v32, 0x0

    const/16 v33, 0x0

    move-object/from16 v23, v22

    move/from16 v25, v11

    move/from16 v29, v17

    move/from16 v30, v15

    move/from16 v31, v4

    invoke-virtual/range {v23 .. v33}, LY/C;->b(ZIJLO/k;IIIZZ)LY/B;

    move-result-object v2

    iget-boolean v12, v2, LY/B;->a:Z

    if-eqz v12, :cond_1b

    add-int/2addr v4, v0

    add-int/2addr v15, v4

    if-eqz v5, :cond_19

    const/16 v25, 0x1

    goto :goto_12

    :cond_19
    const/16 v25, 0x0

    :goto_12
    move-object/from16 v23, v22

    move-object/from16 v24, v2

    move/from16 v26, v17

    move/from16 v27, v15

    move/from16 v28, v14

    move/from16 v29, v11

    invoke-virtual/range {v23 .. v29}, LY/C;->a(LY/B;ZIIII)LY/c;

    sub-int/2addr v10, v6

    add-int/lit8 v17, v17, 0x1

    iget-boolean v2, v2, LY/B;->b:Z

    if-eqz v2, :cond_1a

    move v14, v7

    goto :goto_14

    :cond_1a
    move v13, v7

    move/from16 v23, v9

    const/4 v5, 0x0

    goto :goto_13

    :cond_1b
    move v5, v4

    move/from16 v23, v14

    move/from16 v13, v34

    :goto_13
    move v12, v7

    move v14, v12

    move v4, v8

    move/from16 v7, v19

    move/from16 v8, v38

    move/from16 v11, v40

    move-object/from16 v2, v41

    move/from16 v19, v10

    move-object/from16 v10, v39

    goto/16 :goto_d

    :cond_1c
    move-object/from16 v41, v2

    move/from16 v19, v7

    move/from16 v38, v8

    move-object/from16 v39, v10

    :goto_14
    sub-int/2addr v15, v0

    invoke-static {v15, v14}, LO/k;->a(II)J

    move-result-wide v4

    :goto_15
    const/16 v2, 0x20

    shr-long v7, v4, v2

    long-to-int v2, v7

    const-wide v7, 0xffffffffL

    and-long/2addr v4, v7

    long-to-int v4, v4

    move/from16 v5, v35

    if-gt v2, v1, :cond_1f

    if-ge v4, v5, :cond_1d

    goto :goto_17

    :cond_1d
    if-ge v2, v1, :cond_1e

    add-int/lit8 v3, v9, -0x1

    move v14, v5

    move v13, v9

    move-object/from16 v4, v18

    move/from16 v7, v19

    move-object/from16 v15, v36

    move/from16 v5, v37

    move/from16 v8, v38

    move-object/from16 v10, v39

    move v9, v2

    :goto_16
    move-object/from16 v2, v41

    goto/16 :goto_7

    :cond_1e
    move v11, v9

    goto :goto_19

    :cond_1f
    :goto_17
    add-int/lit8 v4, v9, 0x1

    if-le v4, v3, :cond_20

    move v11, v4

    goto :goto_19

    :cond_20
    move v14, v5

    move v13, v9

    move/from16 v7, v19

    move-object/from16 v15, v36

    move/from16 v8, v38

    move-object/from16 v10, v39

    move v9, v2

    move v5, v4

    move-object/from16 v4, v18

    goto :goto_16

    :cond_21
    :goto_18
    move v11, v13

    :goto_19
    return v11

    :cond_22
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    :cond_23
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public final e(Le1/q;Ljava/util/List;I)I
    .locals 8

    invoke-static {p1}, Lg1/f;->k(Le1/q;)Ljava/util/ArrayList;

    move-result-object p2

    iget-object v0, p0, Le1/Q;->a:LY/L;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x1

    invoke-static {v1, p2}, Ly4/l;->s(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-static {v1}, Ly4/l;->r(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Le1/K;

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    const/4 v3, 0x2

    invoke-static {v3, p2}, Ly4/l;->s(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    if-eqz v3, :cond_1

    invoke-static {v3}, Ly4/l;->r(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Le1/K;

    :cond_1
    const/4 v3, 0x0

    const/16 v4, 0xd

    invoke-static {p3, v3, v4}, LD1/b;->b(III)J

    move-result-wide v3

    iget-object v5, v0, LY/L;->h:LY/J;

    invoke-virtual {v5, v1, v2, v3, v4}, LY/J;->a(Le1/K;Le1/K;J)V

    invoke-static {p2}, Ly4/l;->r(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/List;

    if-nez p2, :cond_2

    sget-object p2, Ly4/s;->I:Ly4/s;

    :cond_2
    move-object v1, p2

    iget p2, v0, LY/L;->c:F

    invoke-interface {p1, p2}, LD1/c;->A(F)I

    move-result v3

    iget p2, v0, LY/L;->e:F

    invoke-interface {p1, p2}, LD1/c;->A(F)I

    move-result v4

    iget v6, v0, LY/L;->g:I

    iget v5, v0, LY/L;->f:I

    iget-object v7, v0, LY/L;->h:LY/J;

    move v2, p3

    invoke-static/range {v1 .. v7}, LY/L;->a(Ljava/util/List;IIIIILY/J;)I

    move-result p1

    return p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Le1/Q;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Le1/Q;

    iget-object v1, p0, Le1/Q;->a:LY/L;

    iget-object p1, p1, Le1/Q;->a:LY/L;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    return v2

    :cond_2
    return v0
.end method

.method public final g(Le1/q;Ljava/util/List;I)I
    .locals 8

    invoke-static {p1}, Lg1/f;->k(Le1/q;)Ljava/util/ArrayList;

    move-result-object p2

    iget-object v0, p0, Le1/Q;->a:LY/L;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x1

    invoke-static {v1, p2}, Ly4/l;->s(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-static {v1}, Ly4/l;->r(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Le1/K;

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    const/4 v3, 0x2

    invoke-static {v3, p2}, Ly4/l;->s(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    if-eqz v3, :cond_1

    invoke-static {v3}, Ly4/l;->r(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Le1/K;

    :cond_1
    const/4 v3, 0x0

    const/16 v4, 0xd

    invoke-static {p3, v3, v4}, LD1/b;->b(III)J

    move-result-wide v3

    iget-object v5, v0, LY/L;->h:LY/J;

    invoke-virtual {v5, v1, v2, v3, v4}, LY/J;->a(Le1/K;Le1/K;J)V

    invoke-static {p2}, Ly4/l;->r(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/List;

    if-nez p2, :cond_2

    sget-object p2, Ly4/s;->I:Ly4/s;

    :cond_2
    move-object v1, p2

    iget p2, v0, LY/L;->c:F

    invoke-interface {p1, p2}, LD1/c;->A(F)I

    move-result v3

    iget p2, v0, LY/L;->e:F

    invoke-interface {p1, p2}, LD1/c;->A(F)I

    move-result v4

    iget v6, v0, LY/L;->g:I

    iget v5, v0, LY/L;->f:I

    iget-object v7, v0, LY/L;->h:LY/J;

    move v2, p3

    invoke-static/range {v1 .. v7}, LY/L;->a(Ljava/util/List;IIIIILY/J;)I

    move-result p1

    return p1
.end method

.method public final h(Le1/N;Ljava/util/List;J)Le1/M;
    .locals 63

    move-object/from16 v13, p1

    move-wide/from16 v0, p3

    const/16 v2, 0xd

    const/4 v14, 0x0

    const/4 v15, 0x1

    invoke-static/range {p1 .. p1}, Lg1/f;->k(Le1/q;)Ljava/util/ArrayList;

    move-result-object v3

    move-object/from16 v12, p0

    iget-object v11, v12, Le1/Q;->a:LY/L;

    iget v4, v11, LY/L;->g:I

    sget-object v10, Ly4/t;->I:Ly4/t;

    if-eqz v4, :cond_0

    iget v4, v11, LY/L;->f:I

    if-eqz v4, :cond_0

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    invoke-static/range {p3 .. p4}, LD1/a;->g(J)I

    move-result v4

    iget-object v5, v11, LY/L;->h:LY/J;

    if-nez v4, :cond_1

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_0
    move-object v5, v10

    move-object v3, v13

    goto/16 :goto_1d

    :cond_1
    invoke-static {v3}, Ly4/l;->q(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_2

    new-instance v0, LR/F0;

    invoke-direct {v0, v2}, LR/F0;-><init>(I)V

    invoke-interface {v13, v14, v14, v10, v0}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object v0

    goto/16 :goto_1e

    :cond_2
    invoke-static {v15, v3}, Ly4/l;->s(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    const/16 v16, 0x0

    if-eqz v2, :cond_3

    invoke-static {v2}, Ly4/l;->r(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Le1/K;

    goto :goto_0

    :cond_3
    move-object/from16 v2, v16

    :goto_0
    const/4 v6, 0x2

    invoke-static {v6, v3}, Ly4/l;->s(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    if-eqz v3, :cond_4

    invoke-static {v3}, Ly4/l;->r(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Le1/K;

    goto :goto_1

    :cond_4
    move-object/from16 v3, v16

    :goto_1
    invoke-interface {v4}, Ljava/util/List;->size()I

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v7, LY/W;->I:LY/W;

    invoke-static {v0, v1, v7}, LY/c;->f(JLY/W;)J

    move-result-wide v8

    const/16 v6, 0xa

    invoke-static {v6, v8, v9}, LY/c;->g(IJ)J

    move-result-wide v8

    invoke-static {v8, v9}, LY/c;->n(J)J

    move-result-wide v8

    if-eqz v2, :cond_5

    new-instance v6, LY/I;

    invoke-direct {v6, v5, v11, v14}, LY/I;-><init>(LY/J;LY/L;I)V

    invoke-static {v2, v11, v8, v9, v6}, LY/c;->k(Le1/K;LY/L;JLK4/c;)V

    :cond_5
    if-eqz v3, :cond_6

    new-instance v2, LY/I;

    invoke-direct {v2, v5, v11, v15}, LY/I;-><init>(LY/J;LY/L;I)V

    invoke-static {v3, v11, v8, v9, v2}, LY/c;->k(Le1/K;LY/L;JLK4/c;)V

    :cond_6
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    invoke-static {v0, v1, v7}, LY/c;->f(JLY/W;)J

    move-result-wide v25

    new-instance v9, Lx0/b;

    const/16 v0, 0x10

    new-array v1, v0, [Le1/M;

    invoke-direct {v9, v1}, Lx0/b;-><init>([Ljava/lang/Object;)V

    invoke-static/range {v25 .. v26}, LD1/a;->h(J)I

    move-result v1

    invoke-static/range {v25 .. v26}, LD1/a;->j(J)I

    move-result v3

    invoke-static/range {v25 .. v26}, LD1/a;->g(J)I

    move-result v4

    sget-object v5, LO/n;->a:LO/y;

    new-instance v5, LO/y;

    invoke-direct {v5}, LO/y;-><init>()V

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    iget v6, v11, LY/L;->c:F

    invoke-interface {v13, v6}, LD1/c;->o0(F)F

    move-result v6

    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v6

    double-to-float v6, v6

    float-to-int v7, v6

    iget v6, v11, LY/L;->e:F

    invoke-interface {v13, v6}, LD1/c;->o0(F)F

    move-result v6

    move/from16 p4, v1

    float-to-double v0, v6

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-float v0, v0

    float-to-int v0, v0

    move/from16 v1, p4

    invoke-static {v14, v1, v14, v4}, LD1/b;->a(IIII)J

    move-result-wide v12

    const/16 v6, 0xe

    invoke-static {v6, v12, v13}, LY/c;->g(IJ)J

    move-result-wide v17

    invoke-static/range {v17 .. v18}, LY/c;->n(J)J

    move-result-wide v14

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_7

    :catch_0
    move-object/from16 v6, v16

    goto :goto_2

    :cond_7
    :try_start_0
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Le1/K;
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_2
    const/16 v28, 0x0

    move-object/from16 v29, v10

    if-eqz v6, :cond_9

    invoke-static {v6}, LY/c;->h(Le1/K;)LY/f0;

    move-result-object v17

    invoke-static/range {v17 .. v17}, LY/c;->i(LY/f0;)F

    move-result v17

    cmpg-float v17, v17, v28

    if-nez v17, :cond_8

    invoke-static {v6}, LY/c;->h(Le1/K;)LY/f0;

    invoke-interface {v6, v14, v15}, Le1/K;->q(J)Le1/X;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Le1/X;->F0()I

    move-result v10

    move/from16 v30, v3

    invoke-virtual/range {v17 .. v17}, Le1/X;->C0()I

    move-result v3

    invoke-static {v10, v3}, LO/k;->a(II)J

    move-result-wide v18

    move-object/from16 v31, v9

    :goto_3
    move-wide/from16 v9, v18

    goto :goto_4

    :cond_8
    move/from16 v30, v3

    const v3, 0x7fffffff

    invoke-interface {v6, v3}, Le1/K;->m0(I)I

    move-result v10

    invoke-interface {v6, v10}, Le1/K;->z0(I)I

    move-result v3

    invoke-static {v10, v3}, LO/k;->a(II)J

    move-result-wide v18

    move-object/from16 v31, v9

    move-object/from16 v17, v16

    goto :goto_3

    :goto_4
    new-instance v3, LO/k;

    invoke-direct {v3, v9, v10}, LO/k;-><init>(J)V

    move-object/from16 v9, v17

    goto :goto_5

    :cond_9
    move/from16 v30, v3

    move-object/from16 v31, v9

    move-object/from16 v3, v16

    move-object v9, v3

    :goto_5
    const/16 v10, 0x20

    move-wide/from16 v43, v12

    if-eqz v3, :cond_a

    iget-wide v12, v3, LO/k;->a:J

    shr-long/2addr v12, v10

    long-to-int v12, v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    goto :goto_6

    :cond_a
    move-object/from16 v12, v16

    :goto_6
    const-wide v45, 0xffffffffL

    move-object v13, v11

    if-eqz v3, :cond_b

    iget-wide v10, v3, LO/k;->a:J

    and-long v10, v10, v45

    long-to-int v10, v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    move-object/from16 p3, v6

    :goto_7
    const/16 v11, 0x10

    goto :goto_8

    :cond_b
    move-object/from16 p3, v6

    move-object/from16 v10, v16

    goto :goto_7

    :goto_8
    new-array v6, v11, [I

    new-array v11, v11, [I

    move-object/from16 v17, v13

    new-instance v13, LO/z;

    invoke-direct {v13}, LO/z;-><init>()V

    new-instance v48, LY/C;

    move-object/from16 v50, v6

    move-object/from16 v49, v11

    move-object/from16 v11, v17

    iget v6, v11, LY/L;->f:I

    move-object/from16 v51, v9

    iget-object v9, v11, LY/L;->h:LY/J;

    move-object/from16 v52, v10

    iget v10, v11, LY/L;->g:I

    move-object/from16 v17, v48

    move/from16 v18, v6

    move-object/from16 v19, v9

    move-wide/from16 v20, v25

    move/from16 v22, v10

    move/from16 v23, v7

    move/from16 v24, v0

    invoke-direct/range {v17 .. v24}, LY/C;-><init>(ILY/J;JIII)V

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v33

    invoke-static {v1, v4}, LO/k;->a(II)J

    move-result-wide v35

    const/16 v39, 0x0

    const/16 v40, 0x0

    const/16 v34, 0x0

    const/16 v38, 0x0

    const/16 v41, 0x0

    const/16 v42, 0x0

    move-object/from16 v32, v48

    move-object/from16 v37, v3

    invoke-virtual/range {v32 .. v42}, LY/C;->b(ZIJLO/k;IIIZZ)LY/B;

    move-result-object v6

    iget-boolean v10, v6, LY/B;->b:Z

    if-eqz v10, :cond_d

    if-eqz v3, :cond_c

    const/16 v19, 0x1

    goto :goto_9

    :cond_c
    const/16 v19, 0x0

    :goto_9
    const/16 v21, 0x0

    const/16 v23, 0x0

    const/16 v20, -0x1

    move-object/from16 v17, v48

    move-object/from16 v18, v6

    move/from16 v22, v1

    invoke-virtual/range {v17 .. v23}, LY/C;->a(LY/B;ZIIII)LY/c;

    :cond_d
    move-object/from16 v10, p3

    move/from16 v20, v1

    move-object/from16 v17, v11

    move-object/from16 v18, v12

    move-object/from16 p3, v13

    move/from16 v3, v30

    move-object/from16 v54, v49

    move-object/from16 v30, v50

    move-object/from16 v11, v51

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v50, 0x0

    const/16 v53, 0x0

    move/from16 v49, v0

    move/from16 v51, v4

    const/4 v0, 0x0

    :goto_a
    iget-boolean v6, v6, LY/B;->b:Z

    if-nez v6, :cond_19

    if-eqz v10, :cond_19

    invoke-static/range {v18 .. v18}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-static/range {v52 .. v52}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    move/from16 v55, v13

    invoke-virtual/range {v52 .. v52}, Ljava/lang/Integer;->intValue()I

    move-result v13

    move/from16 v52, v1

    add-int v1, v19, v6

    invoke-static {v12, v13}, Ljava/lang/Math;->max(II)I

    move-result v12

    sub-int v6, v20, v6

    const/4 v13, 0x1

    add-int/lit8 v56, v0, 0x1

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v5, v0, v11}, LO/y;->h(ILjava/lang/Object;)V

    invoke-interface {v10}, Le1/K;->U()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, LY/f0;

    sub-int v24, v56, v21

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_e

    move-object/from16 v10, v16

    goto :goto_c

    :cond_e
    :try_start_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Le1/K;
    :try_end_1
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_b

    :catch_1
    move-object/from16 v0, v16

    :goto_b
    move-object v10, v0

    :goto_c
    if-eqz v10, :cond_10

    invoke-static {v10}, LY/c;->h(Le1/K;)LY/f0;

    move-result-object v0

    invoke-static {v0}, LY/c;->i(LY/f0;)F

    move-result v0

    cmpg-float v0, v0, v28

    if-nez v0, :cond_f

    invoke-static {v10}, LY/c;->h(Le1/K;)LY/f0;

    invoke-interface {v10, v14, v15}, Le1/K;->q(J)Le1/X;

    move-result-object v0

    invoke-virtual {v0}, Le1/X;->F0()I

    move-result v11

    invoke-virtual {v0}, Le1/X;->C0()I

    move-result v13

    invoke-static {v11, v13}, LO/k;->a(II)J

    move-result-wide v18

    move-object v11, v9

    move-object v13, v10

    move-wide/from16 v9, v18

    move-object/from16 v18, v0

    goto :goto_d

    :cond_f
    const v0, 0x7fffffff

    invoke-interface {v10, v0}, Le1/K;->m0(I)I

    move-result v11

    invoke-interface {v10, v11}, Le1/K;->z0(I)I

    move-result v0

    invoke-static {v11, v0}, LO/k;->a(II)J

    move-result-wide v18

    move-object v11, v9

    move-object v13, v10

    move-wide/from16 v9, v18

    move-object/from16 v18, v16

    :goto_d
    new-instance v0, LO/k;

    invoke-direct {v0, v9, v10}, LO/k;-><init>(J)V

    move-object/from16 v9, v18

    goto :goto_e

    :cond_10
    move-object v11, v9

    move-object v13, v10

    move-object/from16 v0, v16

    move-object v9, v0

    :goto_e
    move-object/from16 v57, v9

    if-eqz v0, :cond_11

    iget-wide v9, v0, LO/k;->a:J

    const/16 v47, 0x20

    shr-long v9, v9, v47

    long-to-int v9, v9

    add-int/2addr v9, v7

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    goto :goto_f

    :cond_11
    const/16 v47, 0x20

    move-object/from16 v9, v16

    :goto_f
    move-object/from16 v58, v11

    if-eqz v0, :cond_12

    iget-wide v10, v0, LO/k;->a:J

    and-long v10, v10, v45

    long-to-int v10, v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    goto :goto_10

    :cond_12
    move-object/from16 v10, v16

    :goto_10
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v33

    invoke-static {v6, v4}, LO/k;->a(II)J

    move-result-wide v35

    if-nez v0, :cond_13

    move-object/from16 v59, v2

    move-object/from16 v60, v10

    move-object/from16 v37, v16

    goto :goto_11

    :cond_13
    invoke-static {v9}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v11

    invoke-static {v10}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    move-object/from16 v59, v2

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v2

    move-object/from16 v60, v10

    invoke-static {v11, v2}, LO/k;->a(II)J

    move-result-wide v10

    new-instance v2, LO/k;

    invoke-direct {v2, v10, v11}, LO/k;-><init>(J)V

    move-object/from16 v37, v2

    :goto_11
    const/16 v41, 0x0

    const/16 v42, 0x0

    move-object/from16 v32, v48

    move/from16 v34, v24

    move/from16 v38, v50

    move/from16 v39, v22

    move/from16 v40, v12

    invoke-virtual/range {v32 .. v42}, LY/C;->b(ZIJLO/k;IIIZZ)LY/B;

    move-result-object v2

    iget-boolean v10, v2, LY/B;->a:Z

    if-eqz v10, :cond_18

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    move/from16 v10, v52

    invoke-static {v1, v10}, Ljava/lang/Math;->min(II)I

    move-result v1

    add-int v3, v22, v12

    if-eqz v0, :cond_14

    const/16 v20, 0x1

    goto :goto_12

    :cond_14
    const/16 v20, 0x0

    :goto_12
    move-object/from16 v18, v48

    move-object/from16 v19, v2

    move/from16 v21, v50

    move/from16 v22, v3

    move/from16 v23, v6

    invoke-virtual/range {v18 .. v24}, LY/C;->a(LY/B;ZIIII)LY/c;

    const/4 v0, 0x1

    add-int/lit8 v4, v55, 0x1

    move-object/from16 v11, v54

    array-length v0, v11

    const-string v6, "copyOf(...)"

    if-ge v0, v4, :cond_15

    array-length v0, v11

    mul-int/lit8 v0, v0, 0x3

    const/16 v18, 0x2

    div-int/lit8 v0, v0, 0x2

    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v11, v0}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    invoke-static {v0, v6}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v11, v0

    :cond_15
    aput v12, v11, v55

    const/4 v0, 0x1

    add-int/lit8 v4, v55, 0x1

    sub-int v12, v51, v3

    sub-int v12, v12, v49

    move/from16 v19, v1

    move-object/from16 v18, v13

    move/from16 v13, v53

    add-int/lit8 v1, v13, 0x1

    move-object/from16 v20, v2

    move-object/from16 v0, v30

    array-length v2, v0

    if-ge v2, v1, :cond_16

    array-length v2, v0

    mul-int/lit8 v2, v2, 0x3

    const/16 v23, 0x2

    div-int/lit8 v2, v2, 0x2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    invoke-static {v0, v6}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_13

    :cond_16
    const/16 v23, 0x2

    :goto_13
    aput v56, v0, v13

    const/4 v1, 0x1

    add-int/lit8 v53, v13, 0x1

    if-eqz v9, :cond_17

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v2

    sub-int/2addr v2, v7

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_14

    :cond_17
    move-object/from16 v2, v16

    :goto_14
    add-int/lit8 v50, v50, 0x1

    add-int v22, v3, v49

    move-object/from16 v30, v0

    move v13, v4

    move v6, v10

    move-object/from16 v54, v11

    move v4, v12

    move/from16 v3, v19

    move/from16 v21, v56

    const/4 v12, 0x0

    const/16 v19, 0x0

    goto :goto_15

    :cond_18
    move-object/from16 v20, v2

    move-object/from16 v18, v13

    move-object/from16 v0, v30

    move/from16 v10, v52

    move/from16 v13, v53

    move-object/from16 v11, v54

    const/16 v23, 0x2

    move/from16 v19, v1

    move-object v2, v9

    move/from16 v13, v55

    :goto_15
    move v1, v10

    move-object/from16 v10, v18

    move/from16 v0, v56

    move-object/from16 v11, v57

    move-object/from16 v9, v58

    move-object/from16 v52, v60

    move-object/from16 v18, v2

    move-object/from16 v2, v59

    move-object/from16 v62, v20

    move/from16 v20, v6

    move-object/from16 v6, v62

    goto/16 :goto_a

    :cond_19
    move/from16 v55, v13

    move-object/from16 v0, v30

    move/from16 v13, v53

    move-object/from16 v11, v54

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v14, v1, [Le1/X;

    const/4 v2, 0x0

    :goto_16
    if-ge v2, v1, :cond_1a

    invoke-virtual {v5, v2}, LO/m;->b(I)Ljava/lang/Object;

    move-result-object v4

    aput-object v4, v14, v2

    const/4 v4, 0x1

    add-int/2addr v2, v4

    goto :goto_16

    :cond_1a
    new-array v15, v13, [I

    new-array v12, v13, [I

    move v10, v3

    const/4 v6, 0x0

    const/4 v9, 0x0

    const/16 v18, 0x0

    :goto_17
    if-ge v6, v13, :cond_1e

    aget v19, v0, v6

    if-ltz v6, :cond_1d

    move/from16 v5, v55

    if-ge v6, v5, :cond_1d

    aget v1, v11, v6

    move-object/from16 v4, p3

    invoke-virtual {v4, v6}, LO/z;->b(I)Z

    move-result v2

    if-eqz v2, :cond_1b

    move/from16 v20, v1

    const v3, 0x7fffffff

    goto :goto_18

    :cond_1b
    invoke-static/range {v43 .. v44}, LD1/a;->g(J)I

    move-result v1

    const v3, 0x7fffffff

    if-ne v1, v3, :cond_1c

    move/from16 v20, v3

    goto :goto_18

    :cond_1c
    invoke-static/range {v43 .. v44}, LD1/a;->g(J)I

    move-result v1

    sub-int v1, v1, v18

    move/from16 v20, v1

    :goto_18
    invoke-static/range {v43 .. v44}, LD1/a;->i(J)I

    move-result v2

    invoke-static/range {v43 .. v44}, LD1/a;->h(J)I

    move-result v21

    move-object/from16 v30, v0

    move-object/from16 v0, v17

    move v1, v10

    move/from16 v22, v3

    move/from16 v3, v21

    move-object/from16 v21, v4

    move/from16 v4, v20

    move/from16 v20, v5

    move v5, v7

    move/from16 v23, v6

    move-object/from16 v6, p1

    move/from16 v24, v7

    move-object v7, v8

    move-object/from16 v28, v8

    move-object v8, v14

    move/from16 p2, v13

    move-object/from16 v13, v31

    move-object/from16 v31, v14

    move v14, v10

    move/from16 v10, v19

    move-object/from16 v49, v11

    move-object/from16 v61, v17

    move-object v11, v15

    move-object/from16 v17, v15

    move-wide/from16 v32, v43

    move-object v15, v12

    move/from16 v12, v23

    invoke-static/range {v0 .. v12}, LY/c;->j(LY/e0;IIIIILe1/N;Ljava/util/List;[Le1/X;II[II)Le1/M;

    move-result-object v0

    invoke-interface {v0}, Le1/M;->a()I

    move-result v1

    invoke-interface {v0}, Le1/M;->b()I

    move-result v2

    aput v2, v15, v23

    add-int v18, v18, v2

    invoke-static {v14, v1}, Ljava/lang/Math;->max(II)I

    move-result v10

    invoke-virtual {v13, v0}, Lx0/b;->b(Ljava/lang/Object;)V

    const/4 v0, 0x1

    add-int/lit8 v6, v23, 0x1

    move-object v12, v15

    move-object/from16 v15, v17

    move/from16 v9, v19

    move/from16 v55, v20

    move-object/from16 p3, v21

    move/from16 v7, v24

    move-object/from16 v8, v28

    move-object/from16 v0, v30

    move-object/from16 v14, v31

    move-wide/from16 v43, v32

    move-object/from16 v11, v49

    move-object/from16 v17, v61

    move-object/from16 v31, v13

    move/from16 v13, p2

    goto/16 :goto_17

    :cond_1d
    const-string v0, "Index must be between 0 and size"

    invoke-static {v0}, LP/a;->d(Ljava/lang/String;)V

    throw v16

    :cond_1e
    move v14, v10

    move-object/from16 v61, v17

    move-object/from16 v13, v31

    move-object/from16 v17, v15

    move-object v15, v12

    iget v0, v13, Lx0/b;->K:I

    if-nez v0, :cond_1f

    move-object/from16 v0, v61

    const/4 v14, 0x0

    const/16 v27, 0x0

    goto :goto_19

    :cond_1f
    move/from16 v27, v18

    move-object/from16 v0, v61

    :goto_19
    iget-object v0, v0, LY/L;->b:LY/h;

    invoke-interface {v0}, LY/h;->a()F

    move-result v1

    move-object/from16 v3, p1

    invoke-interface {v3, v1}, LD1/c;->A(F)I

    move-result v1

    iget v2, v13, Lx0/b;->K:I

    const/4 v4, 0x1

    sub-int/2addr v2, v4

    mul-int/2addr v2, v1

    add-int v2, v2, v27

    invoke-static/range {v25 .. v26}, LD1/a;->i(J)I

    move-result v1

    invoke-static/range {v25 .. v26}, LD1/a;->g(J)I

    move-result v4

    if-ge v2, v1, :cond_20

    move v2, v1

    :cond_20
    if-le v2, v4, :cond_21

    :goto_1a
    move-object/from16 v1, v17

    goto :goto_1b

    :cond_21
    move v4, v2

    goto :goto_1a

    :goto_1b
    invoke-interface {v0, v4, v3, v15, v1}, LY/h;->c(ILe1/N;[I[I)V

    invoke-static/range {v25 .. v26}, LD1/a;->j(J)I

    move-result v0

    invoke-static/range {v25 .. v26}, LD1/a;->h(J)I

    move-result v1

    if-ge v14, v0, :cond_22

    move v14, v0

    :cond_22
    if-le v14, v1, :cond_23

    goto :goto_1c

    :cond_23
    move v1, v14

    :goto_1c
    new-instance v0, LE0/e;

    const/16 v2, 0x16

    invoke-direct {v0, v2, v13}, LE0/e;-><init>(ILjava/lang/Object;)V

    move-object/from16 v5, v29

    invoke-interface {v3, v1, v4, v5, v0}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object v0

    goto :goto_1e

    :goto_1d
    new-instance v0, LR/F0;

    invoke-direct {v0, v2}, LR/F0;-><init>(I)V

    const/4 v1, 0x0

    invoke-interface {v3, v1, v1, v5, v0}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object v0

    :goto_1e
    return-object v0
.end method

.method public final hashCode()I
    .locals 1

    iget-object v0, p0, Le1/Q;->a:LY/L;

    invoke-virtual {v0}, LY/L;->hashCode()I

    move-result v0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MultiContentMeasurePolicyImpl(measurePolicy="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Le1/Q;->a:LY/L;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
