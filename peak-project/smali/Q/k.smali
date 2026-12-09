.class public final LQ/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Le1/L;


# instance fields
.field public final a:LQ/q;


# direct methods
.method public constructor <init>(LQ/q;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LQ/k;->a:LQ/q;

    return-void
.end method


# virtual methods
.method public final a(Le1/q;Ljava/util/List;I)I
    .locals 5

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_1

    :cond_0
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Le1/K;

    invoke-interface {p1, p3}, Le1/K;->x0(I)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, LP3/v5;->c(Ljava/util/List;)I

    move-result v1

    const/4 v2, 0x1

    if-gt v2, v1, :cond_2

    :goto_0
    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Le1/K;

    invoke-interface {v3, p3}, Le1/K;->x0(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/Integer;->compareTo(Ljava/lang/Object;)I

    move-result v4

    if-lez v4, :cond_1

    move-object p1, v3

    :cond_1
    if-eq v2, v1, :cond_2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :cond_3
    return v0
.end method

.method public final c(Le1/q;Ljava/util/List;I)I
    .locals 5

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_1

    :cond_0
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Le1/K;

    invoke-interface {p1, p3}, Le1/K;->m0(I)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, LP3/v5;->c(Ljava/util/List;)I

    move-result v1

    const/4 v2, 0x1

    if-gt v2, v1, :cond_2

    :goto_0
    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Le1/K;

    invoke-interface {v3, p3}, Le1/K;->m0(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/Integer;->compareTo(Ljava/lang/Object;)I

    move-result v4

    if-lez v4, :cond_1

    move-object p1, v3

    :cond_1
    if-eq v2, v1, :cond_2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :cond_3
    return v0
.end method

.method public final e(Le1/q;Ljava/util/List;I)I
    .locals 5

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_1

    :cond_0
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Le1/K;

    invoke-interface {p1, p3}, Le1/K;->z0(I)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, LP3/v5;->c(Ljava/util/List;)I

    move-result v1

    const/4 v2, 0x1

    if-gt v2, v1, :cond_2

    :goto_0
    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Le1/K;

    invoke-interface {v3, p3}, Le1/K;->z0(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/Integer;->compareTo(Ljava/lang/Object;)I

    move-result v4

    if-lez v4, :cond_1

    move-object p1, v3

    :cond_1
    if-eq v2, v1, :cond_2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :cond_3
    return v0
.end method

.method public final g(Le1/q;Ljava/util/List;I)I
    .locals 5

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_1

    :cond_0
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Le1/K;

    invoke-interface {p1, p3}, Le1/K;->y(I)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, LP3/v5;->c(Ljava/util/List;)I

    move-result v1

    const/4 v2, 0x1

    if-gt v2, v1, :cond_2

    :goto_0
    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Le1/K;

    invoke-interface {v3, p3}, Le1/K;->y(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/Integer;->compareTo(Ljava/lang/Object;)I

    move-result v4

    if-lez v4, :cond_1

    move-object p1, v3

    :cond_1
    if-eq v2, v1, :cond_2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :cond_3
    return v0
.end method

.method public final h(Le1/N;Ljava/util/List;J)Le1/M;
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-wide/from16 v2, p3

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v4

    new-array v5, v4, [Le1/X;

    invoke-interface/range {p2 .. p2}, Ljava/util/Collection;->size()I

    move-result v6

    const-wide/16 v7, 0x0

    const/4 v10, 0x0

    :goto_0
    const/4 v11, 0x1

    const/16 v14, 0x20

    if-ge v10, v6, :cond_2

    invoke-interface {v1, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v15, v16

    check-cast v15, Le1/K;

    invoke-interface {v15}, Le1/K;->U()Ljava/lang/Object;

    move-result-object v9

    instance-of v12, v9, LQ/m;

    if-eqz v12, :cond_0

    check-cast v9, LQ/m;

    goto :goto_1

    :cond_0
    const/4 v9, 0x0

    :goto_1
    if-eqz v9, :cond_1

    iget-object v9, v9, LQ/m;->a:Lv0/g0;

    invoke-virtual {v9}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    if-ne v9, v11, :cond_1

    invoke-interface {v15, v2, v3}, Le1/K;->q(J)Le1/X;

    move-result-object v7

    iget v8, v7, Le1/X;->I:I

    iget v9, v7, Le1/X;->J:I

    int-to-long v11, v8

    shl-long/2addr v11, v14

    int-to-long v8, v9

    const-wide v13, 0xffffffffL

    and-long/2addr v8, v13

    or-long/2addr v8, v11

    aput-object v7, v5, v10

    move-wide v7, v8

    :cond_1
    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    :cond_2
    invoke-interface/range {p2 .. p2}, Ljava/util/Collection;->size()I

    move-result v6

    const/4 v9, 0x0

    :goto_2
    if-ge v9, v6, :cond_4

    invoke-interface {v1, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Le1/K;

    aget-object v12, v5, v9

    if-nez v12, :cond_3

    invoke-interface {v10, v2, v3}, Le1/K;->q(J)Le1/X;

    move-result-object v10

    aput-object v10, v5, v9

    :cond_3
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    :cond_4
    invoke-interface/range {p1 .. p1}, Le1/q;->c0()Z

    move-result v1

    if-eqz v1, :cond_5

    shr-long v1, v7, v14

    long-to-int v1, v1

    goto :goto_7

    :cond_5
    if-nez v4, :cond_6

    const/4 v2, 0x0

    goto :goto_6

    :cond_6
    const/4 v1, 0x0

    aget-object v2, v5, v1

    add-int/lit8 v1, v4, -0x1

    if-nez v1, :cond_7

    goto :goto_6

    :cond_7
    if-eqz v2, :cond_8

    iget v3, v2, Le1/X;->I:I

    goto :goto_3

    :cond_8
    const/4 v3, 0x0

    :goto_3
    if-gt v11, v1, :cond_b

    move v6, v11

    :goto_4
    aget-object v9, v5, v6

    if-eqz v9, :cond_9

    iget v10, v9, Le1/X;->I:I

    goto :goto_5

    :cond_9
    const/4 v10, 0x0

    :goto_5
    if-ge v3, v10, :cond_a

    move-object v2, v9

    move v3, v10

    :cond_a
    if-eq v6, v1, :cond_b

    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    :cond_b
    :goto_6
    if-eqz v2, :cond_c

    iget v1, v2, Le1/X;->I:I

    goto :goto_7

    :cond_c
    const/4 v1, 0x0

    :goto_7
    invoke-interface/range {p1 .. p1}, Le1/q;->c0()Z

    move-result v2

    if-eqz v2, :cond_d

    const-wide v2, 0xffffffffL

    and-long v6, v7, v2

    long-to-int v9, v6

    goto :goto_c

    :cond_d
    if-nez v4, :cond_e

    const/4 v2, 0x0

    const/4 v15, 0x0

    goto :goto_b

    :cond_e
    const/4 v2, 0x0

    aget-object v15, v5, v2

    sub-int/2addr v4, v11

    if-nez v4, :cond_f

    goto :goto_b

    :cond_f
    if-eqz v15, :cond_10

    iget v3, v15, Le1/X;->J:I

    goto :goto_8

    :cond_10
    move v3, v2

    :goto_8
    if-gt v11, v4, :cond_13

    :goto_9
    aget-object v6, v5, v11

    if-eqz v6, :cond_11

    iget v7, v6, Le1/X;->J:I

    goto :goto_a

    :cond_11
    move v7, v2

    :goto_a
    if-ge v3, v7, :cond_12

    move-object v15, v6

    move v3, v7

    :cond_12
    if-eq v11, v4, :cond_13

    add-int/lit8 v11, v11, 0x1

    goto :goto_9

    :cond_13
    :goto_b
    if-eqz v15, :cond_14

    iget v9, v15, Le1/X;->J:I

    goto :goto_c

    :cond_14
    move v9, v2

    :goto_c
    invoke-interface/range {p1 .. p1}, Le1/q;->c0()Z

    move-result v2

    if-nez v2, :cond_15

    int-to-long v2, v1

    shl-long/2addr v2, v14

    int-to-long v6, v9

    const-wide v10, 0xffffffffL

    and-long/2addr v6, v10

    or-long/2addr v2, v6

    iget-object v4, v0, LQ/k;->a:LQ/q;

    new-instance v6, LD1/l;

    invoke-direct {v6, v2, v3}, LD1/l;-><init>(J)V

    iget-object v2, v4, LQ/q;->c:Lv0/g0;

    invoke-virtual {v2, v6}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    :cond_15
    new-instance v2, LQ/j;

    invoke-direct {v2, v5, v0, v1, v9}, LQ/j;-><init>([Le1/X;LQ/k;II)V

    sget-object v3, Ly4/t;->I:Ly4/t;

    move-object/from16 v4, p1

    invoke-interface {v4, v1, v9, v3, v2}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object v1

    return-object v1
.end method
