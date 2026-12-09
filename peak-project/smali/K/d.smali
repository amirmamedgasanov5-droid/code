.class public final LK/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lf3/b;
.implements Lr1/s;


# instance fields
.field public I:Ljava/lang/Object;

.field public J:Ljava/lang/Object;

.field public K:Ljava/lang/Object;

.field public L:Ljava/lang/Object;

.field public M:Ljava/lang/Object;


# direct methods
.method public constructor <init>(I)V
    .locals 0

    packed-switch p1, :pswitch_data_0

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 100
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LK/d;->I:Ljava/lang/Object;

    .line 101
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, LK/d;->J:Ljava/lang/Object;

    .line 102
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, LK/d;->K:Ljava/lang/Object;

    .line 103
    new-instance p1, Ljava/util/ArrayDeque;

    invoke-direct {p1}, Ljava/util/ArrayDeque;-><init>()V

    iput-object p1, p0, LK/d;->L:Ljava/lang/Object;

    return-void

    .line 104
    :pswitch_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 105
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, LK/d;->I:Ljava/lang/Object;

    const/4 p1, 0x0

    .line 106
    iput-object p1, p0, LK/d;->J:Ljava/lang/Object;

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x7
        :pswitch_0
    .end packed-switch
.end method

.method public constructor <init>(Ljava/util/Map;)V
    .locals 1

    const-string v0, "initialState"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0, p1}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    .line 3
    iput-object v0, p0, LK/d;->I:Ljava/lang/Object;

    .line 4
    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p1, p0, LK/d;->J:Ljava/lang/Object;

    .line 5
    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p1, p0, LK/d;->K:Ljava/lang/Object;

    .line 6
    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p1, p0, LK/d;->L:Ljava/lang/Object;

    .line 7
    new-instance p1, Lb/f;

    const/4 v0, 0x4

    invoke-direct {p1, v0, p0}, Lb/f;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, LK/d;->M:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lr1/g;Lr1/N;Ljava/util/List;LD1/c;Lv1/m;)V
    .locals 36

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 8
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 9
    iput-object v1, v0, LK/d;->J:Ljava/lang/Object;

    move-object/from16 v3, p3

    .line 10
    iput-object v3, v0, LK/d;->K:Ljava/lang/Object;

    .line 11
    sget-object v3, Lx4/e;->I:Lx4/e;

    new-instance v4, Lr1/p;

    const/4 v5, 0x0

    invoke-direct {v4, v0, v5}, Lr1/p;-><init>(LK/d;I)V

    invoke-static {v3, v4}, LP3/f5;->a(Lx4/e;LK4/a;)Lx4/d;

    move-result-object v4

    iput-object v4, v0, LK/d;->I:Ljava/lang/Object;

    .line 12
    new-instance v4, Lr1/p;

    const/4 v6, 0x1

    invoke-direct {v4, v0, v6}, Lr1/p;-><init>(LK/d;I)V

    invoke-static {v3, v4}, LP3/f5;->a(Lx4/e;LK4/a;)Lx4/d;

    move-result-object v3

    iput-object v3, v0, LK/d;->L:Ljava/lang/Object;

    .line 13
    sget-object v3, Lr1/h;->a:Lr1/g;

    .line 14
    iget-object v3, v1, Lr1/g;->L:Ljava/util/ArrayList;

    .line 15
    sget-object v4, Ly4/s;->I:Ly4/s;

    if-eqz v3, :cond_0

    .line 16
    new-instance v7, Lr1/f;

    .line 17
    invoke-direct {v7, v6}, Lr1/f;-><init>(I)V

    .line 18
    invoke-static {v3, v7}, Ly4/l;->I(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v3

    goto :goto_0

    :cond_0
    move-object v3, v4

    .line 19
    :goto_0
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 20
    new-instance v8, Ly4/j;

    invoke-direct {v8}, Ly4/j;-><init>()V

    .line 21
    invoke-interface {v3}, Ljava/util/Collection;->size()I

    move-result v9

    move v10, v5

    move v11, v10

    :goto_1
    iget-object v12, v2, Lr1/N;->b:Lr1/t;

    if-ge v10, v9, :cond_a

    .line 22
    invoke-interface {v3, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    .line 23
    check-cast v13, Lr1/e;

    .line 24
    iget-object v14, v13, Lr1/e;->a:Ljava/lang/Object;

    .line 25
    check-cast v14, Lr1/t;

    invoke-virtual {v12, v14}, Lr1/t;->a(Lr1/t;)Lr1/t;

    move-result-object v14

    .line 26
    iget v15, v13, Lr1/e;->b:I

    iget v13, v13, Lr1/e;->c:I

    if-gt v15, v13, :cond_1

    goto :goto_2

    :cond_1
    const-string v16, "Reversed range is not supported"

    .line 27
    invoke-static/range {v16 .. v16}, Lx1/a;->a(Ljava/lang/String;)V

    :goto_2
    if-ge v11, v15, :cond_4

    .line 28
    invoke-virtual {v8}, Ly4/j;->isEmpty()Z

    move-result v16

    if-nez v16, :cond_4

    .line 29
    invoke-virtual {v8}, Ly4/j;->last()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v5, v16

    check-cast v5, Lr1/e;

    .line 30
    iget v6, v5, Lr1/e;->c:I

    move-object/from16 v17, v3

    .line 31
    iget-object v3, v5, Lr1/e;->a:Ljava/lang/Object;

    if-ge v15, v6, :cond_2

    .line 32
    new-instance v5, Lr1/e;

    invoke-direct {v5, v11, v15, v3}, Lr1/e;-><init>(IILjava/lang/Object;)V

    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v11, v15

    move-object/from16 v3, v17

    :goto_3
    const/4 v5, 0x0

    const/4 v6, 0x1

    goto :goto_2

    :cond_2
    move-object/from16 v18, v4

    .line 33
    new-instance v4, Lr1/e;

    invoke-direct {v4, v11, v6, v3}, Lr1/e;-><init>(IILjava/lang/Object;)V

    invoke-virtual {v7, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 34
    :goto_4
    invoke-virtual {v8}, Ly4/j;->isEmpty()Z

    move-result v3

    iget v11, v5, Lr1/e;->c:I

    if-nez v3, :cond_3

    invoke-virtual {v8}, Ly4/j;->last()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lr1/e;

    .line 35
    iget v3, v3, Lr1/e;->c:I

    if-ne v11, v3, :cond_3

    .line 36
    invoke-virtual {v8}, Ly4/j;->removeLast()Ljava/lang/Object;

    goto :goto_4

    :cond_3
    move-object/from16 v3, v17

    move-object/from16 v4, v18

    goto :goto_3

    :cond_4
    move-object/from16 v17, v3

    move-object/from16 v18, v4

    if-ge v11, v15, :cond_5

    .line 37
    new-instance v3, Lr1/e;

    invoke-direct {v3, v11, v15, v12}, Lr1/e;-><init>(IILjava/lang/Object;)V

    invoke-virtual {v7, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v11, v15

    .line 38
    :cond_5
    invoke-virtual {v8}, Ly4/j;->j()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lr1/e;

    if-eqz v3, :cond_9

    .line 39
    iget v4, v3, Lr1/e;->c:I

    iget-object v5, v3, Lr1/e;->a:Ljava/lang/Object;

    iget v3, v3, Lr1/e;->b:I

    if-ne v3, v15, :cond_6

    if-ne v4, v13, :cond_6

    .line 40
    invoke-virtual {v8}, Ly4/j;->removeLast()Ljava/lang/Object;

    .line 41
    new-instance v3, Lr1/e;

    check-cast v5, Lr1/t;

    invoke-virtual {v5, v14}, Lr1/t;->a(Lr1/t;)Lr1/t;

    move-result-object v4

    invoke-direct {v3, v15, v13, v4}, Lr1/e;-><init>(IILjava/lang/Object;)V

    .line 42
    invoke-virtual {v8, v3}, Ly4/j;->addLast(Ljava/lang/Object;)V

    :goto_5
    const/4 v3, 0x1

    goto :goto_6

    :cond_6
    if-ne v3, v4, :cond_7

    .line 43
    new-instance v6, Lr1/e;

    invoke-direct {v6, v3, v4, v5}, Lr1/e;-><init>(IILjava/lang/Object;)V

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 44
    invoke-virtual {v8}, Ly4/j;->removeLast()Ljava/lang/Object;

    .line 45
    new-instance v3, Lr1/e;

    invoke-direct {v3, v15, v13, v14}, Lr1/e;-><init>(IILjava/lang/Object;)V

    .line 46
    invoke-virtual {v8, v3}, Ly4/j;->addLast(Ljava/lang/Object;)V

    goto :goto_5

    :cond_7
    if-lt v4, v13, :cond_8

    .line 47
    new-instance v3, Lr1/e;

    check-cast v5, Lr1/t;

    invoke-virtual {v5, v14}, Lr1/t;->a(Lr1/t;)Lr1/t;

    move-result-object v4

    invoke-direct {v3, v15, v13, v4}, Lr1/e;-><init>(IILjava/lang/Object;)V

    .line 48
    invoke-virtual {v8, v3}, Ly4/j;->addLast(Ljava/lang/Object;)V

    goto :goto_5

    .line 49
    :cond_8
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v1

    .line 50
    :cond_9
    new-instance v3, Lr1/e;

    invoke-direct {v3, v15, v13, v14}, Lr1/e;-><init>(IILjava/lang/Object;)V

    .line 51
    invoke-virtual {v8, v3}, Ly4/j;->addLast(Ljava/lang/Object;)V

    goto :goto_5

    :goto_6
    add-int/2addr v10, v3

    move v6, v3

    move-object/from16 v3, v17

    move-object/from16 v4, v18

    const/4 v5, 0x0

    goto/16 :goto_1

    :cond_a
    move-object/from16 v18, v4

    .line 52
    :goto_7
    iget-object v3, v1, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-gt v11, v4, :cond_c

    invoke-virtual {v8}, Ly4/j;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_c

    .line 53
    invoke-virtual {v8}, Ly4/j;->last()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lr1/e;

    .line 54
    new-instance v4, Lr1/e;

    .line 55
    iget-object v5, v3, Lr1/e;->a:Ljava/lang/Object;

    .line 56
    iget v3, v3, Lr1/e;->c:I

    invoke-direct {v4, v11, v3, v5}, Lr1/e;-><init>(IILjava/lang/Object;)V

    invoke-virtual {v7, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 57
    :goto_8
    invoke-virtual {v8}, Ly4/j;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_b

    invoke-virtual {v8}, Ly4/j;->last()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lr1/e;

    .line 58
    iget v4, v4, Lr1/e;->c:I

    if-ne v3, v4, :cond_b

    .line 59
    invoke-virtual {v8}, Ly4/j;->removeLast()Ljava/lang/Object;

    goto :goto_8

    :cond_b
    move v11, v3

    goto :goto_7

    .line 60
    :cond_c
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v11, v4, :cond_d

    .line 61
    new-instance v4, Lr1/e;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    invoke-direct {v4, v11, v5, v12}, Lr1/e;-><init>(IILjava/lang/Object;)V

    invoke-virtual {v7, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 62
    :cond_d
    invoke-virtual {v7}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_e

    .line 63
    new-instance v4, Lr1/e;

    const/4 v5, 0x0

    invoke-direct {v4, v5, v5, v12}, Lr1/e;-><init>(IILjava/lang/Object;)V

    invoke-virtual {v7, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_e
    const/4 v5, 0x0

    .line 64
    :goto_9
    new-instance v4, Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v6

    invoke-direct {v4, v6}, Ljava/util/ArrayList;-><init>(I)V

    .line 65
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v6

    move v8, v5

    :goto_a
    if-ge v8, v6, :cond_16

    .line 66
    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    .line 67
    check-cast v9, Lr1/e;

    .line 68
    iget v10, v9, Lr1/e;->b:I

    .line 69
    new-instance v11, Lr1/g;

    .line 70
    iget v13, v9, Lr1/e;->c:I

    if-eq v10, v13, :cond_f

    invoke-virtual {v3, v10, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v14

    const-string v15, "substring(...)"

    invoke-static {v14, v15}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_b

    :cond_f
    const-string v14, ""

    .line 71
    :goto_b
    new-instance v15, Lf0/i0;

    const/4 v5, 0x7

    invoke-direct {v15, v5}, Lf0/i0;-><init>(I)V

    invoke-static {v1, v10, v13, v15}, Lr1/h;->a(Lr1/g;IILK4/c;)Ljava/util/List;

    move-result-object v5

    if-nez v5, :cond_10

    move-object/from16 v5, v18

    .line 72
    :cond_10
    invoke-direct {v11, v14, v5}, Lr1/g;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 73
    iget-object v5, v9, Lr1/e;->a:Ljava/lang/Object;

    check-cast v5, Lr1/t;

    .line 74
    iget v10, v5, Lr1/t;->b:I

    const/high16 v15, -0x80000000

    .line 75
    invoke-static {v10, v15}, LC1/m;->a(II)Z

    move-result v10

    if-nez v10, :cond_11

    move-object/from16 v17, v3

    move-object/from16 v33, v4

    move/from16 v30, v6

    move-object/from16 v31, v7

    move/from16 v32, v8

    move/from16 v35, v13

    move-object/from16 v34, v14

    goto :goto_c

    .line 76
    :cond_11
    iget v10, v12, Lr1/t;->b:I

    .line 77
    new-instance v15, Lr1/t;

    iget v1, v5, Lr1/t;->h:I

    move-object/from16 v17, v3

    iget-object v3, v5, Lr1/t;->i:LC1/s;

    move/from16 v30, v6

    iget v6, v5, Lr1/t;->a:I

    move-object/from16 v31, v7

    move/from16 v32, v8

    iget-wide v7, v5, Lr1/t;->c:J

    move-object/from16 v33, v4

    iget-object v4, v5, Lr1/t;->d:LC1/q;

    move-object/from16 v34, v14

    iget-object v14, v5, Lr1/t;->e:Lr1/v;

    move/from16 v35, v13

    iget-object v13, v5, Lr1/t;->f:LC1/i;

    iget v5, v5, Lr1/t;->g:I

    move-object/from16 v19, v15

    move/from16 v20, v6

    move/from16 v21, v10

    move-wide/from16 v22, v7

    move-object/from16 v24, v4

    move-object/from16 v25, v14

    move-object/from16 v26, v13

    move/from16 v27, v5

    move/from16 v28, v1

    move-object/from16 v29, v3

    invoke-direct/range {v19 .. v29}, Lr1/t;-><init>(IIJLC1/q;Lr1/v;LC1/i;IILC1/s;)V

    move-object v5, v15

    .line 78
    :goto_c
    new-instance v1, Lr1/r;

    .line 79
    new-instance v3, Lr1/N;

    .line 80
    invoke-virtual {v12, v5}, Lr1/t;->a(Lr1/t;)Lr1/t;

    move-result-object v4

    .line 81
    iget-object v5, v2, Lr1/N;->a:Lr1/E;

    invoke-direct {v3, v5, v4}, Lr1/N;-><init>(Lr1/E;Lr1/t;)V

    .line 82
    iget-object v4, v11, Lr1/g;->I:Ljava/util/List;

    if-nez v4, :cond_12

    move-object/from16 v22, v18

    goto :goto_d

    :cond_12
    move-object/from16 v22, v4

    .line 83
    :goto_d
    iget-object v4, v0, LK/d;->K:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    .line 84
    new-instance v5, Ljava/util/ArrayList;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    .line 85
    invoke-interface {v4}, Ljava/util/Collection;->size()I

    move-result v6

    const/4 v7, 0x0

    :goto_e
    iget v8, v9, Lr1/e;->b:I

    if-ge v7, v6, :cond_15

    .line 86
    invoke-interface {v4, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    .line 87
    check-cast v10, Lr1/e;

    .line 88
    iget v11, v10, Lr1/e;->b:I

    .line 89
    iget v13, v10, Lr1/e;->c:I

    move/from16 v14, v35

    invoke-static {v8, v14, v11, v13}, Lr1/h;->b(IIII)Z

    move-result v11

    if-eqz v11, :cond_14

    .line 90
    iget v11, v10, Lr1/e;->b:I

    if-gt v8, v11, :cond_13

    if-gt v13, v14, :cond_13

    goto :goto_f

    .line 91
    :cond_13
    const-string v15, "placeholder can not overlap with paragraph."

    .line 92
    invoke-static {v15}, Lx1/a;->a(Ljava/lang/String;)V

    .line 93
    :goto_f
    new-instance v15, Lr1/e;

    sub-int/2addr v11, v8

    sub-int/2addr v13, v8

    iget-object v8, v10, Lr1/e;->a:Ljava/lang/Object;

    invoke-direct {v15, v11, v13, v8}, Lr1/e;-><init>(IILjava/lang/Object;)V

    .line 94
    invoke-virtual {v5, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_14
    const/4 v8, 0x1

    add-int/2addr v7, v8

    move/from16 v35, v14

    goto :goto_e

    :cond_15
    move/from16 v14, v35

    .line 95
    new-instance v4, Lz1/c;

    move-object/from16 v19, v4

    move-object/from16 v20, v34

    move-object/from16 v21, v3

    move-object/from16 v23, v5

    move-object/from16 v24, p5

    move-object/from16 v25, p4

    invoke-direct/range {v19 .. v25}, Lz1/c;-><init>(Ljava/lang/String;Lr1/N;Ljava/util/List;Ljava/util/List;Lv1/m;LD1/c;)V

    .line 96
    invoke-direct {v1, v4, v8, v14}, Lr1/r;-><init>(Lz1/c;II)V

    move-object/from16 v3, v33

    .line 97
    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x1

    add-int/lit8 v8, v32, 0x1

    move-object/from16 v1, p1

    move-object v4, v3

    move-object/from16 v3, v17

    move/from16 v6, v30

    move-object/from16 v7, v31

    const/4 v5, 0x0

    goto/16 :goto_a

    :cond_16
    move-object v3, v4

    .line 98
    iput-object v3, v0, LK/d;->M:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public a()F
    .locals 1

    iget-object v0, p0, LK/d;->I:Ljava/lang/Object;

    invoke-interface {v0}, Lx4/d;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    return v0
.end method

.method public b()Z
    .locals 5

    iget-object v0, p0, LK/d;->M:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lr1/r;

    iget-object v4, v4, Lr1/r;->a:Lz1/c;

    invoke-virtual {v4}, Lz1/c;->b()Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v2, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return v2
.end method

.method public c()F
    .locals 1

    iget-object v0, p0, LK/d;->L:Ljava/lang/Object;

    invoke-interface {v0}, Lx4/d;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    return v0
.end method

.method public d(I)Ljava/text/Bidi;
    .locals 14

    iget-object v0, p0, LK/d;->L:Ljava/lang/Object;

    check-cast v0, [Z

    aget-boolean v1, v0, p1

    iget-object v2, p0, LK/d;->K:Ljava/lang/Object;

    check-cast v2, Ljava/util/ArrayList;

    if-eqz v1, :cond_0

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/text/Bidi;

    return-object p1

    :cond_0
    iget-object v1, p0, LK/d;->J:Ljava/lang/Object;

    check-cast v1, Ljava/util/ArrayList;

    const/4 v3, 0x0

    if-nez p1, :cond_1

    move v4, v3

    goto :goto_0

    :cond_1
    add-int/lit8 v4, p1, -0x1

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    :goto_0
    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    sub-int v10, v1, v4

    iget-object v5, p0, LK/d;->M:Ljava/lang/Object;

    check-cast v5, [C

    if-eqz v5, :cond_3

    array-length v6, v5

    if-ge v6, v10, :cond_2

    goto :goto_2

    :cond_2
    :goto_1
    move-object v12, v5

    goto :goto_3

    :cond_3
    :goto_2
    new-array v5, v10, [C

    goto :goto_1

    :goto_3
    iget-object v5, p0, LK/d;->I:Ljava/lang/Object;

    check-cast v5, Landroid/text/Layout;

    invoke-virtual {v5}, Landroid/text/Layout;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-static {v6, v4, v1, v12, v3}, Landroid/text/TextUtils;->getChars(Ljava/lang/CharSequence;II[CI)V

    invoke-static {v12, v3, v10}, Ljava/text/Bidi;->requiresBidi([CII)Z

    move-result v1

    const/4 v4, 0x1

    const/4 v13, 0x0

    if-eqz v1, :cond_5

    invoke-virtual {p0, p1}, LK/d;->l(I)I

    move-result v1

    invoke-virtual {v5, v1}, Landroid/text/Layout;->getLineForOffset(I)I

    move-result v1

    invoke-virtual {v5, v1}, Landroid/text/Layout;->getParagraphDirection(I)I

    move-result v1

    const/4 v5, -0x1

    if-ne v1, v5, :cond_4

    move v11, v4

    goto :goto_4

    :cond_4
    move v11, v3

    :goto_4
    new-instance v1, Ljava/text/Bidi;

    const/4 v9, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v5, v1

    move-object v6, v12

    invoke-direct/range {v5 .. v11}, Ljava/text/Bidi;-><init>([CI[BIII)V

    invoke-virtual {v1}, Ljava/text/Bidi;->getRunCount()I

    move-result v3

    if-ne v3, v4, :cond_6

    :cond_5
    move-object v1, v13

    :cond_6
    invoke-virtual {v2, p1, v1}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    aput-boolean v4, v0, p1

    if-eqz v1, :cond_8

    iget-object p1, p0, LK/d;->M:Ljava/lang/Object;

    check-cast p1, [C

    if-ne v12, p1, :cond_7

    move-object v12, v13

    goto :goto_5

    :cond_7
    move-object v12, p1

    :cond_8
    :goto_5
    iput-object v12, p0, LK/d;->M:Ljava/lang/Object;

    return-object v1
.end method

.method public e(LK/b;Ljava/util/List;Ljava/util/List;LX3/b;)V
    .locals 5

    iget-object v0, p0, LK/d;->I:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-interface {p3}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    invoke-static {v1}, LO3/S3;->b(Z)V

    iput-object p4, p0, LK/d;->M:Ljava/lang/Object;

    iget-object p4, p1, LK/b;->I:Ljava/lang/Object;

    monitor-enter p4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iget-object v1, p1, LK/b;->J:Landroidx/lifecycle/u;

    monitor-exit p4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    :try_start_2
    invoke-virtual {p0, v1}, LK/d;->j(Landroidx/lifecycle/u;)LK/c;

    move-result-object p4

    iget-object v3, p0, LK/d;->K:Ljava/lang/Object;

    check-cast v3, Ljava/util/HashMap;

    invoke-virtual {v3, p4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/util/Set;

    iget-object v3, p0, LK/d;->M:Ljava/lang/Object;

    check-cast v3, LX3/b;

    if-eqz v3, :cond_0

    iget v3, v3, LX3/b;->I:I

    const/4 v4, 0x2

    if-eq v3, v4, :cond_3

    :cond_0
    invoke-interface {p4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p4

    :cond_1
    :goto_0
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LK/a;

    iget-object v4, p0, LK/d;->J:Ljava/lang/Object;

    check-cast v4, Ljava/util/HashMap;

    invoke-virtual {v4, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LK/b;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v3, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {v3}, LK/b;->q()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_0

    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Multiple LifecycleCameras with use cases are registered to the same LifecycleOwner."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception p1

    goto :goto_3

    :cond_3
    :try_start_3
    iget-object p4, p1, LK/b;->K:LD/h;

    iget-object p4, p4, LD/h;->R:Ljava/lang/Object;

    monitor-enter p4
    :try_end_3
    .catch LD/e; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    monitor-exit p4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :try_start_5
    iget-object p4, p1, LK/b;->K:LD/h;

    iget-object v3, p4, LD/h;->R:Ljava/lang/Object;

    monitor-enter v3
    :try_end_5
    .catch LD/e; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    iput-object p2, p4, LD/h;->P:Ljava/util/List;

    monitor-exit v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :try_start_7
    invoke-virtual {p1, p3}, LK/b;->p(Ljava/util/List;)V
    :try_end_7
    .catch LD/e; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    :try_start_8
    invoke-interface {v1}, Landroidx/lifecycle/u;->i()Landroidx/lifecycle/w;

    move-result-object p1

    iget-object p1, p1, Landroidx/lifecycle/w;->c:Landroidx/lifecycle/p;

    sget-object p2, Landroidx/lifecycle/p;->L:Landroidx/lifecycle/p;

    invoke-virtual {p1, p2}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result p1

    if-ltz p1, :cond_4

    goto :goto_1

    :cond_4
    const/4 v2, 0x0

    :goto_1
    if-eqz v2, :cond_5

    invoke-virtual {p0, v1}, LK/d;->t(Landroidx/lifecycle/u;)V

    :cond_5
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    return-void

    :catch_0
    move-exception p1

    goto :goto_2

    :catchall_1
    move-exception p1

    :try_start_9
    monitor-exit v3
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    :try_start_a
    throw p1
    :try_end_a
    .catch LD/e; {:try_start_a .. :try_end_a} :catch_0
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    :catchall_2
    move-exception p1

    :try_start_b
    monitor-exit p4
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    :try_start_c
    throw p1
    :try_end_c
    .catch LD/e; {:try_start_c .. :try_end_c} :catch_0
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    :goto_2
    :try_start_d
    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    :catchall_3
    move-exception p1

    :try_start_e
    monitor-exit p4
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_3

    :try_start_f
    throw p1

    :goto_3
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_0

    throw p1
.end method

.method public f()Lz/Z;
    .locals 7

    new-instance v0, Landroid/graphics/SurfaceTexture;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    iget-object v1, p0, LK/d;->L:Ljava/lang/Object;

    check-cast v1, Landroid/util/Size;

    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v2

    invoke-virtual {v1}, Landroid/util/Size;->getHeight()I

    move-result v3

    invoke-virtual {v0, v2, v3}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    new-instance v2, Landroid/view/Surface;

    invoke-direct {v2, v0}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iget-object v3, p0, LK/d;->K:Ljava/lang/Object;

    check-cast v3, Lq/h0;

    invoke-static {v3, v1}, Lz/W;->c(Lz/g0;Landroid/util/Size;)Lz/W;

    move-result-object v1

    const/4 v3, 0x1

    iget-object v4, v1, Lz/V;->b:Lz/w;

    iput v3, v4, Lz/w;->c:I

    new-instance v3, Lx/S;

    invoke-direct {v3, v2}, Lx/S;-><init>(Landroid/view/Surface;)V

    iput-object v3, p0, LK/d;->I:Ljava/lang/Object;

    iget-object v3, v3, Lz/D;->e:LI1/l;

    invoke-static {v3}, LC/h;->d(LW3/a;)LW3/a;

    move-result-object v3

    new-instance v5, Lk/t;

    const/16 v6, 0x9

    invoke-direct {v5, v2, v6, v0}, Lk/t;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object v0

    new-instance v2, LC/g;

    const/4 v6, 0x0

    invoke-direct {v2, v3, v6, v5}, LC/g;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-interface {v3, v2, v0}, LW3/a;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    iget-object v0, p0, LK/d;->I:Ljava/lang/Object;

    check-cast v0, Lx/S;

    sget-object v2, Lx/s;->d:Lx/s;

    invoke-static {v0}, Lz/e;->a(Lz/D;)LI0/a;

    move-result-object v3

    iput-object v2, v3, LI0/a;->L:Ljava/lang/Object;

    invoke-virtual {v3}, LI0/a;->d()Lz/e;

    move-result-object v2

    iget-object v3, v1, Lz/V;->a:Ljava/util/LinkedHashSet;

    invoke-interface {v3, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object v2, v4, Lz/w;->a:Ljava/util/HashSet;

    invoke-virtual {v2, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    new-instance v0, Lq/g0;

    invoke-direct {v0, p0}, Lq/g0;-><init>(LK/d;)V

    iget-object v2, v1, Lz/V;->e:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v1}, Lz/W;->b()Lz/Z;

    move-result-object v0

    return-object v0
.end method

.method public g()I
    .locals 3

    invoke-static {}, LE3/h;->a()V

    iget-object v0, p0, LK/d;->K:Ljava/lang/Object;

    check-cast v0, Lx/L;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, "The ImageReader is not initialized."

    invoke-static {v1, v0}, LO3/S3;->e(Ljava/lang/String;Z)V

    iget-object v0, p0, LK/d;->K:Ljava/lang/Object;

    check-cast v0, Lx/L;

    iget-object v1, v0, Lx/L;->I:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v2, v0, Lx/L;->L:Lz/I;

    invoke-interface {v2}, Lz/I;->e()I

    move-result v2

    iget v0, v0, Lx/L;->J:I

    sub-int/2addr v2, v0

    monitor-exit v1

    return v2

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public get()Ljava/lang/Object;
    .locals 7

    iget-object v0, p0, LK/d;->I:Ljava/lang/Object;

    check-cast v0, Lw4/a;

    invoke-interface {v0}, Lw4/a;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Ljava/util/concurrent/Executor;

    iget-object v0, p0, LK/d;->J:Ljava/lang/Object;

    check-cast v0, Lw4/a;

    invoke-interface {v0}, Lw4/a;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Le3/f;

    iget-object v0, p0, LK/d;->K:Ljava/lang/Object;

    check-cast v0, LB/d;

    invoke-virtual {v0}, LB/d;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Li3/d;

    iget-object v0, p0, LK/d;->L:Ljava/lang/Object;

    check-cast v0, Lw4/a;

    invoke-interface {v0}, Lw4/a;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lj3/c;

    iget-object v0, p0, LK/d;->M:Ljava/lang/Object;

    check-cast v0, Lw4/a;

    invoke-interface {v0}, Lw4/a;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lk3/c;

    new-instance v0, Lh3/a;

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lh3/a;-><init>(Ljava/util/concurrent/Executor;Le3/f;Li3/d;Lj3/c;Lk3/c;)V

    return-object v0
.end method

.method public h(IZ)F
    .locals 2

    iget-object v0, p0, LK/d;->I:Ljava/lang/Object;

    check-cast v0, Landroid/text/Layout;

    invoke-virtual {v0, p1}, Landroid/text/Layout;->getLineForOffset(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/text/Layout;->getLineEnd(I)I

    move-result v1

    if-le p1, v1, :cond_0

    move p1, v1

    :cond_0
    if-eqz p2, :cond_1

    invoke-virtual {v0, p1}, Landroid/text/Layout;->getPrimaryHorizontal(I)F

    move-result p1

    goto :goto_0

    :cond_1
    invoke-virtual {v0, p1}, Landroid/text/Layout;->getSecondaryHorizontal(I)F

    move-result p1

    :goto_0
    return p1
.end method

.method public i(IZZ)F
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p3

    if-nez v2, :cond_0

    invoke-virtual/range {p0 .. p2}, LK/d;->h(IZ)F

    move-result v1

    return v1

    :cond_0
    iget-object v3, v0, LK/d;->I:Ljava/lang/Object;

    check-cast v3, Landroid/text/Layout;

    invoke-static {v3, v1, v2}, Ls1/g;->d(Landroid/text/Layout;IZ)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/text/Layout;->getLineStart(I)I

    move-result v5

    invoke-virtual {v3, v4}, Landroid/text/Layout;->getLineEnd(I)I

    move-result v6

    if-eq v1, v5, :cond_1

    if-eq v1, v6, :cond_1

    invoke-virtual/range {p0 .. p2}, LK/d;->h(IZ)F

    move-result v1

    return v1

    :cond_1
    if-eqz v1, :cond_22

    invoke-virtual {v3}, Landroid/text/Layout;->getText()Ljava/lang/CharSequence;

    move-result-object v7

    invoke-interface {v7}, Ljava/lang/CharSequence;->length()I

    move-result v7

    if-ne v1, v7, :cond_2

    goto/16 :goto_11

    :cond_2
    invoke-virtual {v0, v1, v2}, LK/d;->k(IZ)I

    move-result v2

    invoke-virtual {v0, v2}, LK/d;->l(I)I

    move-result v7

    invoke-virtual {v3, v7}, Landroid/text/Layout;->getLineForOffset(I)I

    move-result v7

    invoke-virtual {v3, v7}, Landroid/text/Layout;->getParagraphDirection(I)I

    move-result v7

    const/4 v9, -0x1

    const/4 v10, 0x1

    if-ne v7, v9, :cond_3

    move v7, v10

    goto :goto_0

    :cond_3
    const/4 v7, 0x0

    :goto_0
    invoke-virtual {v0, v6, v5}, LK/d;->n(II)I

    move-result v6

    invoke-virtual {v0, v2}, LK/d;->l(I)I

    move-result v11

    sub-int v12, v5, v11

    sub-int v11, v6, v11

    invoke-virtual {v0, v2}, LK/d;->d(I)Ljava/text/Bidi;

    move-result-object v2

    if-eqz v2, :cond_4

    invoke-virtual {v2, v12, v11}, Ljava/text/Bidi;->createLineBidi(II)Ljava/text/Bidi;

    move-result-object v2

    goto :goto_1

    :cond_4
    const/4 v2, 0x0

    :goto_1
    if-eqz v2, :cond_5

    invoke-virtual {v2}, Ljava/text/Bidi;->getRunCount()I

    move-result v11

    if-ne v11, v10, :cond_6

    :cond_5
    const/4 v13, 0x0

    goto/16 :goto_d

    :cond_6
    invoke-virtual {v2}, Ljava/text/Bidi;->getRunCount()I

    move-result v11

    new-array v12, v11, [Ls1/d;

    const/4 v13, 0x0

    :goto_2
    if-ge v13, v11, :cond_8

    new-instance v14, Ls1/d;

    invoke-virtual {v2, v13}, Ljava/text/Bidi;->getRunStart(I)I

    move-result v15

    add-int/2addr v15, v5

    invoke-virtual {v2, v13}, Ljava/text/Bidi;->getRunLimit(I)I

    move-result v16

    add-int v9, v16, v5

    invoke-virtual {v2, v13}, Ljava/text/Bidi;->getRunLevel(I)I

    move-result v16

    rem-int/lit8 v8, v16, 0x2

    if-ne v8, v10, :cond_7

    move v8, v10

    goto :goto_3

    :cond_7
    const/4 v8, 0x0

    :goto_3
    invoke-direct {v14, v15, v9, v8}, Ls1/d;-><init>(IIZ)V

    aput-object v14, v12, v13

    add-int/lit8 v13, v13, 0x1

    const/4 v9, -0x1

    goto :goto_2

    :cond_8
    invoke-virtual {v2}, Ljava/text/Bidi;->getRunCount()I

    move-result v8

    new-array v9, v8, [B

    const/4 v13, 0x0

    :goto_4
    if-ge v13, v8, :cond_9

    invoke-virtual {v2, v13}, Ljava/text/Bidi;->getRunLevel(I)I

    move-result v14

    int-to-byte v14, v14

    aput-byte v14, v9, v13

    add-int/lit8 v13, v13, 0x1

    goto :goto_4

    :cond_9
    const/4 v13, 0x0

    invoke-static {v9, v13, v12, v13, v11}, Ljava/text/Bidi;->reorderVisually([BI[Ljava/lang/Object;II)V

    if-ne v1, v5, :cond_12

    move v2, v13

    :goto_5
    if-ge v2, v11, :cond_b

    aget-object v5, v12, v2

    iget v5, v5, Ls1/d;->a:I

    if-ne v5, v1, :cond_a

    move v9, v2

    goto :goto_6

    :cond_a
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_b
    const/4 v9, -0x1

    :goto_6
    aget-object v1, v12, v9

    if-nez p2, :cond_d

    iget-boolean v1, v1, Ls1/d;->c:Z

    if-ne v7, v1, :cond_c

    goto :goto_7

    :cond_c
    move v8, v7

    goto :goto_8

    :cond_d
    :goto_7
    if-nez v7, :cond_e

    move v8, v10

    goto :goto_8

    :cond_e
    move v8, v13

    :goto_8
    if-nez v9, :cond_f

    if-eqz v8, :cond_f

    invoke-virtual {v3, v4}, Landroid/text/Layout;->getLineLeft(I)F

    move-result v1

    return v1

    :cond_f
    sub-int/2addr v11, v10

    if-ne v9, v11, :cond_10

    if-nez v8, :cond_10

    invoke-virtual {v3, v4}, Landroid/text/Layout;->getLineRight(I)F

    move-result v1

    return v1

    :cond_10
    if-eqz v8, :cond_11

    sub-int/2addr v9, v10

    aget-object v1, v12, v9

    iget v1, v1, Ls1/d;->a:I

    invoke-virtual {v3, v1}, Landroid/text/Layout;->getPrimaryHorizontal(I)F

    move-result v1

    return v1

    :cond_11
    add-int/2addr v9, v10

    aget-object v1, v12, v9

    iget v1, v1, Ls1/d;->a:I

    invoke-virtual {v3, v1}, Landroid/text/Layout;->getPrimaryHorizontal(I)F

    move-result v1

    return v1

    :cond_12
    if-le v1, v6, :cond_13

    invoke-virtual {v0, v1, v5}, LK/d;->n(II)I

    move-result v1

    :cond_13
    move v2, v13

    :goto_9
    if-ge v2, v11, :cond_15

    aget-object v5, v12, v2

    iget v5, v5, Ls1/d;->b:I

    if-ne v5, v1, :cond_14

    move v9, v2

    goto :goto_a

    :cond_14
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_15
    const/4 v9, -0x1

    :goto_a
    aget-object v1, v12, v9

    if-nez p2, :cond_18

    iget-boolean v1, v1, Ls1/d;->c:Z

    if-ne v7, v1, :cond_16

    goto :goto_b

    :cond_16
    if-nez v7, :cond_17

    move v8, v10

    goto :goto_c

    :cond_17
    move v8, v13

    goto :goto_c

    :cond_18
    :goto_b
    move v8, v7

    :goto_c
    if-nez v9, :cond_19

    if-eqz v8, :cond_19

    invoke-virtual {v3, v4}, Landroid/text/Layout;->getLineLeft(I)F

    move-result v1

    return v1

    :cond_19
    sub-int/2addr v11, v10

    if-ne v9, v11, :cond_1a

    if-nez v8, :cond_1a

    invoke-virtual {v3, v4}, Landroid/text/Layout;->getLineRight(I)F

    move-result v1

    return v1

    :cond_1a
    if-eqz v8, :cond_1b

    sub-int/2addr v9, v10

    aget-object v1, v12, v9

    iget v1, v1, Ls1/d;->b:I

    invoke-virtual {v3, v1}, Landroid/text/Layout;->getPrimaryHorizontal(I)F

    move-result v1

    return v1

    :cond_1b
    add-int/2addr v9, v10

    aget-object v1, v12, v9

    iget v1, v1, Ls1/d;->b:I

    invoke-virtual {v3, v1}, Landroid/text/Layout;->getPrimaryHorizontal(I)F

    move-result v1

    return v1

    :goto_d
    invoke-virtual {v3, v5}, Landroid/text/Layout;->isRtlCharAt(I)Z

    move-result v2

    if-nez p2, :cond_1c

    if-ne v7, v2, :cond_1e

    :cond_1c
    if-nez v7, :cond_1d

    move v7, v10

    goto :goto_e

    :cond_1d
    move v7, v13

    :cond_1e
    :goto_e
    if-ne v1, v5, :cond_1f

    move v8, v7

    goto :goto_f

    :cond_1f
    if-nez v7, :cond_20

    move v8, v10

    goto :goto_f

    :cond_20
    move v8, v13

    :goto_f
    if-eqz v8, :cond_21

    invoke-virtual {v3, v4}, Landroid/text/Layout;->getLineLeft(I)F

    move-result v1

    goto :goto_10

    :cond_21
    invoke-virtual {v3, v4}, Landroid/text/Layout;->getLineRight(I)F

    move-result v1

    :goto_10
    return v1

    :cond_22
    :goto_11
    invoke-virtual/range {p0 .. p2}, LK/d;->h(IZ)F

    move-result v1

    return v1
.end method

.method public j(Landroidx/lifecycle/u;)LK/c;
    .locals 4

    iget-object v0, p0, LK/d;->I:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, LK/d;->K:Ljava/lang/Object;

    check-cast v1, Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LK/c;

    iget-object v3, v2, LK/c;->J:Landroidx/lifecycle/u;

    invoke-virtual {p1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    monitor-exit v0

    return-object v2

    :catchall_0
    move-exception p1

    goto :goto_0

    :cond_1
    monitor-exit v0

    const/4 p1, 0x0

    return-object p1

    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public k(IZ)I
    .locals 6

    iget-object v0, p0, LK/d;->J:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const-string v3, "<this>"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    const-string v4, ")."

    if-ltz v2, :cond_6

    if-gt v2, v3, :cond_5

    add-int/lit8 v2, v2, -0x1

    const/4 v3, 0x0

    :goto_0
    if-gt v3, v2, :cond_1

    add-int v4, v3, v2

    ushr-int/lit8 v4, v4, 0x1

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Comparable;

    invoke-static {v5, v1}, LO3/l;->b(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result v5

    if-gez v5, :cond_0

    add-int/lit8 v3, v4, 0x1

    goto :goto_0

    :cond_0
    if-lez v5, :cond_2

    add-int/lit8 v2, v4, -0x1

    goto :goto_0

    :cond_1
    add-int/lit8 v3, v3, 0x1

    neg-int v4, v3

    :cond_2
    if-gez v4, :cond_3

    add-int/lit8 v4, v4, 0x1

    neg-int v1, v4

    goto :goto_1

    :cond_3
    add-int/lit8 v1, v4, 0x1

    :goto_1
    if-eqz p2, :cond_4

    if-lez v1, :cond_4

    add-int/lit8 p2, v1, -0x1

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    if-ne p1, v0, :cond_4

    return p2

    :cond_4
    return v1

    :cond_5
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "toIndex ("

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ") is greater than size ("

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "fromIndex (0) is greater than toIndex ("

    invoke-static {p2, v2, v4}, Lq/q;->b(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public l(I)I
    .locals 1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, LK/d;->J:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    :goto_0
    return p1
.end method

.method public m(Landroidx/lifecycle/u;)Z
    .locals 4

    iget-object v0, p0, LK/d;->I:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-virtual {p0, p1}, LK/d;->j(Landroidx/lifecycle/u;)LK/c;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_0

    monitor-exit v0

    return v1

    :catchall_0
    move-exception p1

    goto :goto_0

    :cond_0
    iget-object v2, p0, LK/d;->K:Ljava/lang/Object;

    check-cast v2, Ljava/util/HashMap;

    invoke-virtual {v2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LK/a;

    iget-object v3, p0, LK/d;->J:Ljava/lang/Object;

    check-cast v3, Ljava/util/HashMap;

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LK/b;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2}, LK/b;->q()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    monitor-exit v0

    const/4 p1, 0x1

    return p1

    :cond_2
    monitor-exit v0

    return v1

    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public n(II)I
    .locals 2

    :goto_0
    if-le p1, p2, :cond_2

    iget-object v0, p0, LK/d;->I:Ljava/lang/Object;

    check-cast v0, Landroid/text/Layout;

    invoke-virtual {v0}, Landroid/text/Layout;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    add-int/lit8 v1, p1, -0x1

    invoke-interface {v0, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    const/16 v1, 0x20

    if-eq v0, v1, :cond_1

    const/16 v1, 0xa

    if-eq v0, v1, :cond_1

    const/16 v1, 0x1680

    if-eq v0, v1, :cond_1

    const/16 v1, 0x2000

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->h(II)I

    move-result v1

    if-ltz v1, :cond_0

    const/16 v1, 0x200a

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->h(II)I

    move-result v1

    if-gtz v1, :cond_0

    const/16 v1, 0x2007

    if-ne v0, v1, :cond_1

    :cond_0
    const/16 v1, 0x205f

    if-eq v0, v1, :cond_1

    const/16 v1, 0x3000

    if-ne v0, v1, :cond_2

    :cond_1
    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    :cond_2
    return p1
.end method

.method public o(Lx/B;)V
    .locals 6

    invoke-static {}, LE3/h;->a()V

    iget-object v0, p0, LK/d;->J:Ljava/lang/Object;

    check-cast v0, Ly/j;

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Discarding ImageProxy which was inadvertently acquired: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CaptureNode"

    invoke-static {v1, v0}, LP3/c5;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p1}, Ljava/lang/AutoCloseable;->close()V

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Lx/B;->j()Lx/A;

    move-result-object v0

    invoke-interface {v0}, Lx/A;->b()Lz/d0;

    move-result-object v0

    iget-object v1, p0, LK/d;->J:Ljava/lang/Object;

    check-cast v1, Ly/j;

    iget-object v1, v1, Ly/j;->f:Ljava/lang/String;

    iget-object v0, v0, Lz/d0;->a:Landroid/util/ArrayMap;

    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object v2, p0, LK/d;->I:Ljava/lang/Object;

    check-cast v2, Ljava/util/HashSet;

    invoke-virtual {v2, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Received an unexpected stage id"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v3}, LO3/S3;->e(Ljava/lang/String;Z)V

    invoke-virtual {v2, v0}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, LK/d;->L:Ljava/lang/Object;

    check-cast v0, Ly/b;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, v0, Ly/b;->a:LH/l;

    invoke-virtual {v0, p1}, LH/l;->a(Ljava/lang/Object;)V

    invoke-virtual {v2}, Ljava/util/HashSet;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, LK/d;->J:Ljava/lang/Object;

    check-cast p1, Ly/j;

    const/4 v0, 0x0

    iput-object v0, p0, LK/d;->J:Ljava/lang/Object;

    iget-object p1, p1, Ly/j;->e:Ly/l;

    invoke-static {}, LE3/h;->a()V

    iget-boolean v1, p1, Ly/l;->g:Z

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    iget-object p1, p1, Ly/l;->e:LI1/i;

    invoke-virtual {p1, v0}, LI1/i;->a(Ljava/lang/Object;)Z

    :cond_2
    :goto_0
    return-void
.end method

.method public p(Ly/j;)V
    .locals 4

    invoke-static {}, LE3/h;->a()V

    invoke-virtual {p0}, LK/d;->g()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-lez v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    const-string v3, "Too many acquire images. Close image to be able to process next."

    invoke-static {v3, v0}, LO3/S3;->e(Ljava/lang/String;Z)V

    iget-object v0, p0, LK/d;->J:Ljava/lang/Object;

    check-cast v0, Ly/j;

    iget-object v3, p0, LK/d;->I:Ljava/lang/Object;

    check-cast v3, Ljava/util/HashSet;

    if-eqz v0, :cond_1

    invoke-virtual {v3}, Ljava/util/HashSet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    move v1, v2

    :cond_2
    const-string v0, "The previous request is not complete"

    invoke-static {v0, v1}, LO3/S3;->e(Ljava/lang/String;Z)V

    iput-object p1, p0, LK/d;->J:Ljava/lang/Object;

    iget-object v0, p1, Ly/j;->g:Ljava/util/ArrayList;

    invoke-interface {v3, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    iget-object v0, p0, LK/d;->L:Ljava/lang/Object;

    check-cast v0, Ly/b;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, v0, Ly/b;->b:LH/l;

    invoke-virtual {v0, p1}, LH/l;->a(Ljava/lang/Object;)V

    new-instance v0, Ly/h;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1, p1}, Ly/h;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object v1

    new-instance v2, LC/g;

    iget-object p1, p1, Ly/j;->h:LI1/l;

    const/4 v3, 0x0

    invoke-direct {v2, p1, v3, v0}, LC/g;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {p1, v2, v1}, LI1/l;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    return-void
.end method

.method public q(LK/b;)V
    .locals 6

    iget-object v0, p0, LK/d;->I:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p1, LK/b;->I:Ljava/lang/Object;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iget-object v2, p1, LK/b;->J:Landroidx/lifecycle/u;

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    iget-object v1, p1, LK/b;->K:LD/h;

    iget-object v1, v1, LD/h;->L:LD/f;

    new-instance v3, LK/a;

    invoke-direct {v3, v2, v1}, LK/a;-><init>(Landroidx/lifecycle/u;LD/f;)V

    invoke-virtual {p0, v2}, LK/d;->j(Landroidx/lifecycle/u;)LK/c;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v4, p0, LK/d;->K:Ljava/lang/Object;

    check-cast v4, Ljava/util/HashMap;

    invoke-virtual {v4, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Set;

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_0
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    :goto_0
    invoke-interface {v4, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object v5, p0, LK/d;->J:Ljava/lang/Object;

    check-cast v5, Ljava/util/HashMap;

    invoke-virtual {v5, v3, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-nez v1, :cond_1

    new-instance p1, LK/c;

    invoke-direct {p1, v2, p0}, LK/c;-><init>(Landroidx/lifecycle/u;LK/d;)V

    iget-object v1, p0, LK/d;->K:Ljava/lang/Object;

    check-cast v1, Ljava/util/HashMap;

    invoke-virtual {v1, p1, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v2}, Landroidx/lifecycle/u;->i()Landroidx/lifecycle/w;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroidx/lifecycle/w;->a(Landroidx/lifecycle/t;)V

    :cond_1
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    return-void

    :catchall_1
    move-exception p1

    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    throw p1

    :goto_1
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p1
.end method

.method public r(Lx/z;)V
    .locals 5

    invoke-static {}, LE3/h;->a()V

    iget-object v0, p0, LK/d;->J:Ljava/lang/Object;

    check-cast v0, Ly/j;

    if-eqz v0, :cond_3

    iget-object v0, v0, Ly/j;->e:Ly/l;

    invoke-static {}, LE3/h;->a()V

    iget-boolean v1, v0, Ly/l;->g:Z

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    iget-object v1, v0, Ly/l;->a:Ly/f;

    invoke-static {}, LE3/h;->a()V

    iget v2, v1, Ly/f;->a:I

    if-lez v2, :cond_1

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    iput v2, v1, Ly/f;->a:I

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    if-nez v3, :cond_2

    invoke-static {}, LE3/h;->a()V

    new-instance v2, LH/e;

    const/16 v4, 0x1d

    invoke-direct {v2, v1, v4, p1}, LH/e;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iget-object v4, v1, Ly/f;->b:Ljava/util/concurrent/Executor;

    invoke-interface {v4, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    :cond_2
    invoke-virtual {v0}, Ly/l;->a()V

    iget-object v2, v0, Ly/l;->e:LI1/i;

    invoke-virtual {v2, p1}, LI1/i;->b(Ljava/lang/Throwable;)Z

    if-eqz v3, :cond_3

    iget-object p1, v0, Ly/l;->b:Ly/o;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, LE3/h;->a()V

    const-string v0, "TakePictureManager"

    const-string v2, "Add a new request for retrying."

    invoke-static {v0, v2}, LP3/c5;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p1, Ly/o;->I:Ljava/util/ArrayDeque;

    invoke-virtual {v0, v1}, Ljava/util/ArrayDeque;->addFirst(Ljava/lang/Object;)V

    invoke-virtual {p1}, Ly/o;->b()V

    :cond_3
    :goto_1
    return-void
.end method

.method public s(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 1

    const-string v0, "key"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, LK/d;->I:Ljava/lang/Object;

    check-cast v0, Ljava/util/LinkedHashMap;

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, LK/d;->K:Ljava/lang/Object;

    check-cast v0, Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LX4/z;

    if-eqz v0, :cond_0

    check-cast v0, LX4/P;

    invoke-virtual {v0, p1}, LX4/P;->i(Ljava/lang/Object;)V

    :cond_0
    iget-object v0, p0, LK/d;->L:Ljava/lang/Object;

    check-cast v0, Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, LX4/z;

    if-eqz p2, :cond_1

    check-cast p2, LX4/P;

    invoke-virtual {p2, p1}, LX4/P;->i(Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method public t(Landroidx/lifecycle/u;)V
    .locals 3

    iget-object v0, p0, LK/d;->I:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-virtual {p0, p1}, LK/d;->m(Landroidx/lifecycle/u;)Z

    move-result v1

    if-nez v1, :cond_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_0
    iget-object v1, p0, LK/d;->L:Ljava/lang/Object;

    check-cast v1, Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, LK/d;->L:Ljava/lang/Object;

    check-cast v1, Ljava/util/ArrayDeque;

    invoke-virtual {v1, p1}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    iget-object v1, p0, LK/d;->M:Ljava/lang/Object;

    check-cast v1, LX3/b;

    if-eqz v1, :cond_2

    iget v1, v1, LX3/b;->I:I

    const/4 v2, 0x2

    if-eq v1, v2, :cond_3

    :cond_2
    iget-object v1, p0, LK/d;->L:Ljava/lang/Object;

    check-cast v1, Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/lifecycle/u;

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {p0, v1}, LK/d;->v(Landroidx/lifecycle/u;)V

    iget-object v1, p0, LK/d;->L:Ljava/lang/Object;

    check-cast v1, Ljava/util/ArrayDeque;

    invoke-virtual {v1, p1}, Ljava/util/ArrayDeque;->remove(Ljava/lang/Object;)Z

    iget-object v1, p0, LK/d;->L:Ljava/lang/Object;

    check-cast v1, Ljava/util/ArrayDeque;

    invoke-virtual {v1, p1}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    :cond_3
    :goto_0
    invoke-virtual {p0, p1}, LK/d;->w(Landroidx/lifecycle/u;)V

    monitor-exit v0

    return-void

    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public u(Landroidx/lifecycle/u;)V
    .locals 2

    iget-object v0, p0, LK/d;->I:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, LK/d;->L:Ljava/lang/Object;

    check-cast v1, Ljava/util/ArrayDeque;

    invoke-virtual {v1, p1}, Ljava/util/ArrayDeque;->remove(Ljava/lang/Object;)Z

    invoke-virtual {p0, p1}, LK/d;->v(Landroidx/lifecycle/u;)V

    iget-object p1, p0, LK/d;->L:Ljava/lang/Object;

    check-cast p1, Ljava/util/ArrayDeque;

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, LK/d;->L:Ljava/lang/Object;

    check-cast p1, Ljava/util/ArrayDeque;

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/lifecycle/u;

    invoke-virtual {p0, p1}, LK/d;->w(Landroidx/lifecycle/u;)V

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_0
    :goto_0
    monitor-exit v0

    return-void

    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public v(Landroidx/lifecycle/u;)V
    .locals 3

    iget-object v0, p0, LK/d;->I:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-virtual {p0, p1}, LK/d;->j(Landroidx/lifecycle/u;)LK/c;

    move-result-object p1

    if-nez p1, :cond_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_0
    iget-object v1, p0, LK/d;->K:Ljava/lang/Object;

    check-cast v1, Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LK/a;

    iget-object v2, p0, LK/d;->J:Ljava/lang/Object;

    check-cast v2, Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LK/b;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, LK/b;->r()V

    goto :goto_0

    :cond_1
    monitor-exit v0

    return-void

    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public w(Landroidx/lifecycle/u;)V
    .locals 3

    iget-object v0, p0, LK/d;->I:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-virtual {p0, p1}, LK/d;->j(Landroidx/lifecycle/u;)LK/c;

    move-result-object p1

    iget-object v1, p0, LK/d;->K:Ljava/lang/Object;

    check-cast v1, Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LK/a;

    iget-object v2, p0, LK/d;->J:Ljava/lang/Object;

    check-cast v2, Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LK/b;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, LK/b;->q()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {v1}, LK/b;->s()V

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_1
    monitor-exit v0

    return-void

    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
