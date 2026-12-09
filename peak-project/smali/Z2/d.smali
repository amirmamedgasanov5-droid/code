.class public final synthetic LZ2/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(LK4/c;ILa0/n;)V
    .locals 0

    .line 1
    const/4 p2, 0x1

    iput p2, p0, LZ2/d;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LZ2/d;->J:Ljava/lang/Object;

    iput-object p3, p0, LZ2/d;->K:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    .line 2
    iput p2, p0, LZ2/d;->I:I

    iput-object p1, p0, LZ2/d;->J:Ljava/lang/Object;

    iput-object p3, p0, LZ2/d;->K:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final a(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    iget-object v0, p0, LZ2/d;->J:Ljava/lang/Object;

    check-cast v0, Lk/t;

    iget-object v1, p0, LZ2/d;->K:Ljava/lang/Object;

    check-cast v1, Lv1/I;

    check-cast p1, Lv1/L;

    iget-object v2, v0, Lk/t;->J:Ljava/lang/Object;

    check-cast v2, Lj4/a;

    monitor-enter v2

    :try_start_0
    invoke-interface {p1}, Lv1/L;->a()Z

    move-result v3

    if-eqz v3, :cond_0

    iget-object v0, v0, Lk/t;->K:Ljava/lang/Object;

    check-cast v0, LO/u;

    invoke-virtual {v0, v1, p1}, LO/u;->b(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lv1/L;

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_0
    iget-object p1, v0, Lk/t;->K:Ljava/lang/Object;

    check-cast p1, LO/u;

    invoke-virtual {p1, v1}, LO/u;->c(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lv1/L;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    monitor-exit v2

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :goto_1
    monitor-exit v2

    throw p1
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 18

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    iget v2, v1, LZ2/d;->I:I

    packed-switch v2, :pswitch_data_0

    check-cast v0, Lw1/g;

    iget-object v2, v1, LZ2/d;->J:Ljava/lang/Object;

    check-cast v2, Lw1/g;

    if-ne v2, v0, :cond_0

    const-string v2, " > "

    goto :goto_0

    :cond_0
    const-string v2, "   "

    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v1, LZ2/d;->K:Ljava/lang/Object;

    check-cast v2, Lk/t;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v2, v0, Lw1/a;

    const/16 v4, 0x29

    const-string v5, ", newCursorPosition="

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v6, "CommitTextCommand(text.length="

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    check-cast v0, Lw1/a;

    iget-object v6, v0, Lw1/a;->a:Lr1/g;

    iget-object v6, v6, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v0, Lw1/a;->b:I

    :goto_1
    invoke-static {v2, v0, v4}, LA/f;->n(Ljava/lang/StringBuilder;IC)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_2

    :cond_1
    instance-of v2, v0, Lw1/s;

    if-eqz v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v6, "SetComposingTextCommand(text.length="

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    check-cast v0, Lw1/s;

    iget-object v6, v0, Lw1/s;->a:Lr1/g;

    iget-object v6, v6, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v0, Lw1/s;->b:I

    goto :goto_1

    :cond_2
    instance-of v2, v0, Lw1/r;

    if-eqz v2, :cond_3

    check-cast v0, Lw1/r;

    invoke-virtual {v0}, Lw1/r;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_3
    instance-of v2, v0, Lw1/e;

    if-eqz v2, :cond_4

    check-cast v0, Lw1/e;

    invoke-virtual {v0}, Lw1/e;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_4
    instance-of v2, v0, Lw1/f;

    if-eqz v2, :cond_5

    check-cast v0, Lw1/f;

    invoke-virtual {v0}, Lw1/f;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_5
    instance-of v2, v0, Lw1/t;

    if-eqz v2, :cond_6

    check-cast v0, Lw1/t;

    invoke-virtual {v0}, Lw1/t;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_6
    instance-of v2, v0, Lw1/i;

    if-eqz v2, :cond_7

    check-cast v0, Lw1/i;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "FinishComposingTextCommand()"

    goto :goto_2

    :cond_7
    instance-of v2, v0, Lw1/d;

    if-eqz v2, :cond_8

    check-cast v0, Lw1/d;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "DeleteAllCommand()"

    goto :goto_2

    :cond_8
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/v;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v0

    invoke-virtual {v0}, Lkotlin/jvm/internal/e;->b()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_9

    const-string v0, "{anonymous EditCommand}"

    :cond_9
    const-string v2, "Unknown EditCommand: "

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_2
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_0
    invoke-direct/range {p0 .. p1}, LZ2/d;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :pswitch_1
    iget-object v2, v1, LZ2/d;->J:Ljava/lang/Object;

    check-cast v2, Lv1/o;

    iget-object v3, v1, LZ2/d;->K:Ljava/lang/Object;

    check-cast v3, Lv1/I;

    move-object v9, v0

    check-cast v9, LK4/c;

    iget-object v11, v2, Lv1/o;->d:Lv1/t;

    iget-object v10, v2, Lv1/o;->a:LC3/b;

    iget-object v4, v2, Lv1/o;->f:Lf0/a;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v3, Lv1/I;->a:Lv1/n;

    instance-of v5, v0, Lv1/q;

    if-nez v5, :cond_a

    const/4 v0, 0x0

    :goto_3
    const/4 v7, 0x0

    goto/16 :goto_24

    :cond_a
    check-cast v0, Lv1/q;

    iget-object v0, v0, Lv1/q;->L:Ljava/util/List;

    iget-object v5, v3, Lv1/I;->b:Lv1/y;

    iget v6, v3, Lv1/I;->c:I

    new-instance v7, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v8

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v8

    const/4 v15, 0x0

    :goto_4
    if-ge v15, v8, :cond_c

    invoke-interface {v0, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    move-object v13, v12

    check-cast v13, Lv1/F;

    iget-object v14, v13, Lv1/F;->b:Lv1/y;

    invoke-static {v14, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_b

    iget v13, v13, Lv1/F;->c:I

    invoke-static {v13, v6}, Lv1/u;->a(II)Z

    move-result v13

    if-eqz v13, :cond_b

    invoke-virtual {v7, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_b
    add-int/lit8 v15, v15, 0x1

    goto :goto_4

    :cond_c
    invoke-virtual {v7}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_d

    goto/16 :goto_16

    :cond_d
    new-instance v7, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v8

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v8

    const/4 v12, 0x0

    :goto_5
    if-ge v12, v8, :cond_f

    invoke-interface {v0, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    move-object v14, v13

    check-cast v14, Lv1/F;

    iget v14, v14, Lv1/F;->c:I

    invoke-static {v14, v6}, Lv1/u;->a(II)Z

    move-result v14

    if-eqz v14, :cond_e

    invoke-virtual {v7, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_e
    add-int/lit8 v12, v12, 0x1

    goto :goto_5

    :cond_f
    invoke-virtual {v7}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_10

    goto :goto_6

    :cond_10
    move-object v0, v7

    :goto_6
    sget-object v6, Lv1/y;->J:Lv1/y;

    invoke-virtual {v5, v6}, Lv1/y;->a(Lv1/y;)I

    move-result v6

    iget v7, v5, Lv1/y;->I:I

    if-gez v6, :cond_1a

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v5

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v12, 0x0

    :goto_7
    if-ge v6, v5, :cond_16

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lv1/F;

    iget-object v13, v13, Lv1/F;->b:Lv1/y;

    iget v14, v13, Lv1/y;->I:I

    invoke-static {v14, v7}, Lkotlin/jvm/internal/k;->h(II)I

    move-result v14

    iget v15, v13, Lv1/y;->I:I

    if-gez v14, :cond_12

    if-eqz v8, :cond_11

    iget v14, v8, Lv1/y;->I:I

    invoke-static {v15, v14}, Lkotlin/jvm/internal/k;->h(II)I

    move-result v14

    if-lez v14, :cond_14

    :cond_11
    move-object v8, v13

    goto :goto_8

    :cond_12
    invoke-static {v15, v7}, Lkotlin/jvm/internal/k;->h(II)I

    move-result v14

    if-lez v14, :cond_15

    if-eqz v12, :cond_13

    iget v14, v12, Lv1/y;->I:I

    invoke-static {v15, v14}, Lkotlin/jvm/internal/k;->h(II)I

    move-result v14

    if-gez v14, :cond_14

    :cond_13
    move-object v12, v13

    :cond_14
    :goto_8
    add-int/lit8 v6, v6, 0x1

    goto :goto_7

    :cond_15
    move-object v8, v13

    move-object v12, v8

    :cond_16
    if-nez v8, :cond_17

    move-object v8, v12

    :cond_17
    new-instance v5, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v6

    const/4 v7, 0x0

    :goto_9
    if-ge v7, v6, :cond_19

    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    move-object v13, v12

    check-cast v13, Lv1/F;

    iget-object v13, v13, Lv1/F;->b:Lv1/y;

    invoke-static {v13, v8}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_18

    invoke-virtual {v5, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_18
    add-int/lit8 v7, v7, 0x1

    goto :goto_9

    :cond_19
    move-object v7, v5

    goto/16 :goto_16

    :cond_1a
    sget-object v6, Lv1/y;->K:Lv1/y;

    invoke-virtual {v5, v6}, Lv1/y;->a(Lv1/y;)I

    move-result v5

    if-lez v5, :cond_23

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v5

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v12, 0x0

    :goto_a
    if-ge v6, v5, :cond_20

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lv1/F;

    iget-object v13, v13, Lv1/F;->b:Lv1/y;

    iget v14, v13, Lv1/y;->I:I

    invoke-static {v14, v7}, Lkotlin/jvm/internal/k;->h(II)I

    move-result v14

    iget v15, v13, Lv1/y;->I:I

    if-gez v14, :cond_1c

    if-eqz v8, :cond_1b

    iget v14, v8, Lv1/y;->I:I

    invoke-static {v15, v14}, Lkotlin/jvm/internal/k;->h(II)I

    move-result v14

    if-lez v14, :cond_1e

    :cond_1b
    move-object v8, v13

    goto :goto_b

    :cond_1c
    invoke-static {v15, v7}, Lkotlin/jvm/internal/k;->h(II)I

    move-result v14

    if-lez v14, :cond_1f

    if-eqz v12, :cond_1d

    iget v14, v12, Lv1/y;->I:I

    invoke-static {v15, v14}, Lkotlin/jvm/internal/k;->h(II)I

    move-result v14

    if-gez v14, :cond_1e

    :cond_1d
    move-object v12, v13

    :cond_1e
    :goto_b
    add-int/lit8 v6, v6, 0x1

    goto :goto_a

    :cond_1f
    move-object v8, v13

    move-object v12, v8

    :cond_20
    if-nez v12, :cond_21

    goto :goto_c

    :cond_21
    move-object v8, v12

    :goto_c
    new-instance v5, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v6

    const/4 v7, 0x0

    :goto_d
    if-ge v7, v6, :cond_19

    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    move-object v13, v12

    check-cast v13, Lv1/F;

    iget-object v13, v13, Lv1/F;->b:Lv1/y;

    invoke-static {v13, v8}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_22

    invoke-virtual {v5, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_22
    add-int/lit8 v7, v7, 0x1

    goto :goto_d

    :cond_23
    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v5

    const/4 v8, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_e
    if-ge v8, v5, :cond_2a

    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lv1/F;

    iget-object v14, v14, Lv1/F;->b:Lv1/y;

    iget v15, v14, Lv1/y;->I:I

    move/from16 v17, v5

    iget v5, v6, Lv1/y;->I:I

    invoke-static {v15, v5}, Lkotlin/jvm/internal/k;->h(II)I

    move-result v5

    if-lez v5, :cond_24

    goto :goto_f

    :cond_24
    iget v5, v14, Lv1/y;->I:I

    invoke-static {v5, v7}, Lkotlin/jvm/internal/k;->h(II)I

    move-result v5

    iget v15, v14, Lv1/y;->I:I

    if-gez v5, :cond_26

    if-eqz v12, :cond_25

    iget v5, v12, Lv1/y;->I:I

    invoke-static {v15, v5}, Lkotlin/jvm/internal/k;->h(II)I

    move-result v5

    if-lez v5, :cond_28

    :cond_25
    move-object v12, v14

    goto :goto_f

    :cond_26
    invoke-static {v15, v7}, Lkotlin/jvm/internal/k;->h(II)I

    move-result v5

    if-lez v5, :cond_29

    if-eqz v13, :cond_27

    iget v5, v13, Lv1/y;->I:I

    invoke-static {v15, v5}, Lkotlin/jvm/internal/k;->h(II)I

    move-result v5

    if-gez v5, :cond_28

    :cond_27
    move-object v13, v14

    :cond_28
    :goto_f
    add-int/lit8 v8, v8, 0x1

    move/from16 v5, v17

    goto :goto_e

    :cond_29
    move-object v12, v14

    move-object v13, v12

    :cond_2a
    if-nez v13, :cond_2b

    goto :goto_10

    :cond_2b
    move-object v12, v13

    :goto_10
    new-instance v5, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v6

    const/4 v8, 0x0

    :goto_11
    if-ge v8, v6, :cond_2d

    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    move-object v14, v13

    check-cast v14, Lv1/F;

    iget-object v14, v14, Lv1/F;->b:Lv1/y;

    invoke-static {v14, v12}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_2c

    invoke-virtual {v5, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2c
    add-int/lit8 v8, v8, 0x1

    goto :goto_11

    :cond_2d
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_19

    sget-object v5, Lv1/y;->K:Lv1/y;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v6

    const/4 v8, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_12
    if-ge v8, v6, :cond_35

    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lv1/F;

    iget-object v14, v14, Lv1/F;->b:Lv1/y;

    if-eqz v5, :cond_2e

    iget v15, v14, Lv1/y;->I:I

    move/from16 v17, v6

    iget v6, v5, Lv1/y;->I:I

    invoke-static {v15, v6}, Lkotlin/jvm/internal/k;->h(II)I

    move-result v6

    if-gez v6, :cond_2f

    goto :goto_13

    :cond_2e
    move/from16 v17, v6

    :cond_2f
    iget v6, v14, Lv1/y;->I:I

    invoke-static {v6, v7}, Lkotlin/jvm/internal/k;->h(II)I

    move-result v6

    iget v15, v14, Lv1/y;->I:I

    if-gez v6, :cond_31

    if-eqz v12, :cond_30

    iget v6, v12, Lv1/y;->I:I

    invoke-static {v15, v6}, Lkotlin/jvm/internal/k;->h(II)I

    move-result v6

    if-lez v6, :cond_33

    :cond_30
    move-object v12, v14

    goto :goto_13

    :cond_31
    invoke-static {v15, v7}, Lkotlin/jvm/internal/k;->h(II)I

    move-result v6

    if-lez v6, :cond_34

    if-eqz v13, :cond_32

    iget v6, v13, Lv1/y;->I:I

    invoke-static {v15, v6}, Lkotlin/jvm/internal/k;->h(II)I

    move-result v6

    if-gez v6, :cond_33

    :cond_32
    move-object v13, v14

    :cond_33
    :goto_13
    add-int/lit8 v8, v8, 0x1

    move/from16 v6, v17

    goto :goto_12

    :cond_34
    move-object v12, v14

    move-object v13, v12

    :cond_35
    if-nez v13, :cond_36

    goto :goto_14

    :cond_36
    move-object v12, v13

    :goto_14
    new-instance v5, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v6

    const/4 v7, 0x0

    :goto_15
    if-ge v7, v6, :cond_19

    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    move-object v13, v8

    check-cast v13, Lv1/F;

    iget-object v13, v13, Lv1/F;->b:Lv1/y;

    invoke-static {v13, v12}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_37

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_37
    add-int/lit8 v7, v7, 0x1

    goto :goto_15

    :goto_16
    iget-object v5, v11, Lv1/t;->a:LB/d;

    invoke-interface {v7}, Ljava/util/Collection;->size()I

    move-result v6

    const/4 v8, 0x0

    const/4 v12, 0x0

    :goto_17
    if-ge v8, v6, :cond_46

    invoke-interface {v7, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Lv1/F;

    iget v0, v13, Lv1/F;->e:I

    const/4 v14, 0x0

    invoke-static {v0, v14}, LP3/P4;->a(II)Z

    move-result v15

    if-eqz v15, :cond_3b

    iget-object v0, v5, LB/d;->L:Ljava/lang/Object;

    move-object v6, v0

    check-cast v6, Lj4/a;

    monitor-enter v6

    :try_start_0
    new-instance v0, Lv1/i;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v0, v13}, Lv1/i;-><init>(Lv1/F;)V

    iget-object v7, v5, LB/d;->J:Ljava/lang/Object;

    check-cast v7, LO/u;

    invoke-virtual {v7, v0}, LO/u;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lv1/h;

    if-nez v7, :cond_38

    iget-object v7, v5, LB/d;->K:Ljava/lang/Object;

    check-cast v7, LO/L;

    invoke-virtual {v7, v0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lv1/h;

    goto :goto_18

    :catchall_0
    move-exception v0

    goto :goto_1b

    :cond_38
    :goto_18
    if-eqz v7, :cond_39

    iget-object v0, v7, Lv1/h;->a:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v6

    goto :goto_1a

    :cond_39
    monitor-exit v6

    :try_start_1
    invoke-virtual {v10, v13}, LC3/b;->b(Lv1/F;)Landroid/graphics/Typeface;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_19

    :catch_0
    invoke-virtual {v4, v3}, Lf0/a;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_19
    invoke-static {v5, v13, v10, v0}, LB/d;->y(LB/d;Lv1/F;LC3/b;Ljava/lang/Object;)V

    :goto_1a
    if-nez v0, :cond_3a

    invoke-virtual {v4, v3}, Lf0/a;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :cond_3a
    iget v4, v3, Lv1/I;->d:I

    iget-object v5, v3, Lv1/I;->b:Lv1/y;

    iget v6, v3, Lv1/I;->c:I

    invoke-static {v4, v0, v13, v5, v6}, LP3/Q4;->a(ILjava/lang/Object;Lv1/F;Lv1/y;I)Ljava/lang/Object;

    move-result-object v0

    new-instance v4, Lx4/f;

    invoke-direct {v4, v12, v0}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_23

    :goto_1b
    monitor-exit v6

    throw v0

    :cond_3b
    const/4 v15, 0x1

    invoke-static {v0, v15}, LP3/P4;->a(II)Z

    move-result v16

    if-eqz v16, :cond_3f

    iget-object v0, v5, LB/d;->L:Ljava/lang/Object;

    move-object v15, v0

    check-cast v15, Lj4/a;

    monitor-enter v15

    :try_start_2
    new-instance v0, Lv1/i;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v0, v13}, Lv1/i;-><init>(Lv1/F;)V

    iget-object v14, v5, LB/d;->J:Ljava/lang/Object;

    check-cast v14, LO/u;

    invoke-virtual {v14, v0}, LO/u;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lv1/h;

    if-nez v14, :cond_3c

    iget-object v14, v5, LB/d;->K:Ljava/lang/Object;

    check-cast v14, LO/L;

    invoke-virtual {v14, v0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Lv1/h;

    goto :goto_1c

    :catchall_1
    move-exception v0

    goto :goto_1f

    :cond_3c
    :goto_1c
    if-eqz v14, :cond_3d

    iget-object v0, v14, Lv1/h;->a:Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    monitor-exit v15

    goto :goto_1e

    :cond_3d
    monitor-exit v15

    :try_start_3
    invoke-virtual {v10, v13}, LC3/b;->b(Lv1/F;)Landroid/graphics/Typeface;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_1d

    :catchall_2
    move-exception v0

    move-object v14, v0

    invoke-static {v14}, LP3/g5;->a(Ljava/lang/Throwable;)Lx4/h;

    move-result-object v0

    :goto_1d
    instance-of v14, v0, Lx4/h;

    if-eqz v14, :cond_3e

    const/4 v0, 0x0

    :cond_3e
    invoke-static {v5, v13, v10, v0}, LB/d;->y(LB/d;Lv1/F;LC3/b;Ljava/lang/Object;)V

    :goto_1e
    if-eqz v0, :cond_43

    iget v4, v3, Lv1/I;->d:I

    iget-object v5, v3, Lv1/I;->b:Lv1/y;

    iget v6, v3, Lv1/I;->c:I

    invoke-static {v4, v0, v13, v5, v6}, LP3/Q4;->a(ILjava/lang/Object;Lv1/F;Lv1/y;I)Ljava/lang/Object;

    move-result-object v0

    new-instance v4, Lx4/f;

    invoke-direct {v4, v12, v0}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_23

    :goto_1f
    monitor-exit v15

    throw v0

    :cond_3f
    const/4 v14, 0x2

    invoke-static {v0, v14}, LP3/P4;->a(II)Z

    move-result v0

    if-eqz v0, :cond_45

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lv1/i;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v0, v13}, Lv1/i;-><init>(Lv1/F;)V

    iget-object v14, v5, LB/d;->L:Ljava/lang/Object;

    check-cast v14, Lj4/a;

    monitor-enter v14

    :try_start_4
    iget-object v15, v5, LB/d;->J:Ljava/lang/Object;

    check-cast v15, LO/u;

    invoke-virtual {v15, v0}, LO/u;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lv1/h;

    if-nez v15, :cond_40

    iget-object v15, v5, LB/d;->K:Ljava/lang/Object;

    check-cast v15, LO/L;

    invoke-virtual {v15, v0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v15, v0

    check-cast v15, Lv1/h;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_20

    :catchall_3
    move-exception v0

    goto :goto_22

    :cond_40
    :goto_20
    monitor-exit v14

    if-nez v15, :cond_42

    if-nez v12, :cond_41

    filled-new-array {v13}, [Lv1/F;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->f([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v12

    goto :goto_21

    :cond_41
    invoke-interface {v12, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_21

    :cond_42
    iget-object v0, v15, Lv1/h;->a:Ljava/lang/Object;

    if-nez v0, :cond_44

    :cond_43
    :goto_21
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_17

    :cond_44
    iget v4, v3, Lv1/I;->d:I

    iget-object v5, v3, Lv1/I;->b:Lv1/y;

    iget v6, v3, Lv1/I;->c:I

    invoke-static {v4, v0, v13, v5, v6}, LP3/Q4;->a(ILjava/lang/Object;Lv1/F;Lv1/y;I)Ljava/lang/Object;

    move-result-object v0

    new-instance v4, Lx4/f;

    invoke-direct {v4, v12, v0}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_23

    :goto_22
    monitor-exit v14

    throw v0

    :cond_45
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unknown font type "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_46
    invoke-virtual {v4, v3}, Lf0/a;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    new-instance v4, Lx4/f;

    invoke-direct {v4, v12, v0}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_23
    iget-object v0, v4, Lx4/f;->I:Ljava/lang/Object;

    move-object v5, v0

    check-cast v5, Ljava/util/List;

    iget-object v6, v4, Lx4/f;->J:Ljava/lang/Object;

    if-nez v5, :cond_47

    new-instance v0, Lv1/K;

    const/4 v4, 0x1

    invoke-direct {v0, v6, v4}, Lv1/K;-><init>(Ljava/lang/Object;Z)V

    goto/16 :goto_3

    :cond_47
    new-instance v0, Lv1/g;

    iget-object v8, v11, Lv1/t;->a:LB/d;

    move-object v4, v0

    move-object v7, v3

    invoke-direct/range {v4 .. v10}, Lv1/g;-><init>(Ljava/util/List;Ljava/lang/Object;Lv1/I;LB/d;LK4/c;LC3/b;)V

    iget-object v4, v11, Lv1/t;->b:LZ4/d;

    sget-object v5, LU4/x;->L:LU4/x;

    new-instance v6, Lv1/r;

    const/4 v7, 0x0

    invoke-direct {v6, v0, v7}, Lv1/r;-><init>(Lv1/g;LB4/d;)V

    const/4 v8, 0x1

    invoke-static {v4, v7, v5, v6, v8}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    new-instance v4, Lv1/J;

    invoke-direct {v4, v0}, Lv1/J;-><init>(Lv1/g;)V

    move-object v0, v4

    :goto_24
    if-nez v0, :cond_4c

    iget-object v0, v2, Lv1/o;->e:Lq/p;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, v3, Lv1/I;->a:Lv1/n;

    iget-object v0, v0, Lq/p;->I:Ljava/lang/Object;

    check-cast v0, Lv1/E;

    iget v4, v3, Lv1/I;->c:I

    iget-object v3, v3, Lv1/I;->b:Lv1/y;

    if-eqz v2, :cond_4a

    instance-of v5, v2, Lv1/k;

    if-eqz v5, :cond_48

    goto :goto_25

    :cond_48
    instance-of v5, v2, Lv1/A;

    if-eqz v5, :cond_49

    check-cast v2, Lv1/A;

    invoke-interface {v0, v2, v3, v4}, Lv1/E;->i(Lv1/A;Lv1/y;I)Landroid/graphics/Typeface;

    move-result-object v0

    goto :goto_26

    :cond_49
    move-object v12, v7

    goto :goto_27

    :cond_4a
    :goto_25
    invoke-interface {v0, v4, v3}, Lv1/E;->a(ILv1/y;)Landroid/graphics/Typeface;

    move-result-object v0

    :goto_26
    new-instance v12, Lv1/K;

    const/4 v2, 0x1

    invoke-direct {v12, v0, v2}, Lv1/K;-><init>(Ljava/lang/Object;Z)V

    :goto_27
    if-eqz v12, :cond_4b

    move-object v0, v12

    goto :goto_28

    :cond_4b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Could not load font"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4c
    :goto_28
    return-object v0

    :pswitch_2
    iget-object v2, v1, LZ2/d;->J:Ljava/lang/Object;

    check-cast v2, Lv0/v0;

    iget-object v3, v1, LZ2/d;->K:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Throwable;

    check-cast v0, Ljava/lang/Throwable;

    iget-object v4, v2, Lv0/v0;->b:Ljava/lang/Object;

    monitor-enter v4

    const/4 v5, 0x0

    if-eqz v3, :cond_4e

    if-eqz v0, :cond_4f

    :try_start_5
    instance-of v6, v0, Ljava/util/concurrent/CancellationException;

    if-nez v6, :cond_4d

    goto :goto_29

    :cond_4d
    move-object v0, v5

    :goto_29
    if-eqz v0, :cond_4f

    invoke-static {v3, v0}, LP3/e5;->a(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    goto :goto_2a

    :catchall_4
    move-exception v0

    goto :goto_2b

    :cond_4e
    move-object v3, v5

    :cond_4f
    :goto_2a
    iput-object v3, v2, Lv0/v0;->d:Ljava/lang/Throwable;

    iget-object v0, v2, Lv0/v0;->t:LX4/P;

    sget-object v2, Lv0/q0;->I:Lv0/q0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0, v5, v2}, LX4/P;->j(Ljava/lang/Object;Ljava/lang/Object;)Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    monitor-exit v4

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :goto_2b
    monitor-exit v4

    throw v0

    :pswitch_3
    iget-object v2, v1, LZ2/d;->J:Ljava/lang/Object;

    check-cast v2, Lv0/x;

    invoke-virtual {v2, v0}, Lv0/x;->A(Ljava/lang/Object;)V

    iget-object v2, v1, LZ2/d;->K:Ljava/lang/Object;

    check-cast v2, LO/M;

    if-eqz v2, :cond_50

    invoke-virtual {v2, v0}, LO/M;->a(Ljava/lang/Object;)Z

    :cond_50
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_4
    check-cast v0, LQ0/d;

    const-string v2, "$this$recordLayer"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v1, LZ2/d;->J:Ljava/lang/Object;

    check-cast v0, Ls4/d;

    iget-object v0, v0, Ls4/d;->W:Ls4/b;

    iget-object v0, v0, Ls4/b;->b:LK4/c;

    iget-object v2, v1, LZ2/d;->K:Ljava/lang/Object;

    check-cast v2, Lg1/K;

    invoke-interface {v0, v2}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_5
    iget-object v2, v1, LZ2/d;->K:Ljava/lang/Object;

    check-cast v2, LK4/c;

    check-cast v0, LQ0/d;

    const-string v3, "$this$record"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0}, LQ0/d;->B0()LB/d;

    move-result-object v3

    invoke-virtual {v3}, LB/d;->m()LD1/c;

    move-result-object v3

    invoke-interface {v0}, LQ0/d;->B0()LB/d;

    move-result-object v4

    invoke-virtual {v4}, LB/d;->r()LD1/m;

    move-result-object v4

    invoke-interface {v0}, LQ0/d;->B0()LB/d;

    move-result-object v5

    invoke-virtual {v5}, LB/d;->j()LO0/s;

    move-result-object v5

    invoke-interface {v0}, LQ0/d;->B0()LB/d;

    move-result-object v6

    invoke-virtual {v6}, LB/d;->s()J

    move-result-wide v6

    invoke-interface {v0}, LQ0/d;->B0()LB/d;

    move-result-object v0

    iget-object v0, v0, LB/d;->K:Ljava/lang/Object;

    check-cast v0, LR0/c;

    iget-object v8, v1, LZ2/d;->J:Ljava/lang/Object;

    check-cast v8, LQ0/d;

    invoke-interface {v8}, LQ0/d;->B0()LB/d;

    move-result-object v9

    invoke-virtual {v9}, LB/d;->m()LD1/c;

    move-result-object v9

    invoke-interface {v8}, LQ0/d;->B0()LB/d;

    move-result-object v10

    invoke-virtual {v10}, LB/d;->r()LD1/m;

    move-result-object v10

    invoke-interface {v8}, LQ0/d;->B0()LB/d;

    move-result-object v11

    invoke-virtual {v11}, LB/d;->j()LO0/s;

    move-result-object v11

    invoke-interface {v8}, LQ0/d;->B0()LB/d;

    move-result-object v12

    invoke-virtual {v12}, LB/d;->s()J

    move-result-wide v12

    invoke-interface {v8}, LQ0/d;->B0()LB/d;

    move-result-object v14

    iget-object v14, v14, LB/d;->K:Ljava/lang/Object;

    check-cast v14, LR0/c;

    invoke-interface {v8}, LQ0/d;->B0()LB/d;

    move-result-object v15

    invoke-virtual {v15, v3}, LB/d;->D(LD1/c;)V

    invoke-virtual {v15, v4}, LB/d;->F(LD1/m;)V

    invoke-virtual {v15, v5}, LB/d;->C(LO0/s;)V

    invoke-virtual {v15, v6, v7}, LB/d;->G(J)V

    iput-object v0, v15, LB/d;->K:Ljava/lang/Object;

    invoke-interface {v5}, LO0/s;->g()V

    :try_start_6
    invoke-interface {v2, v8}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    invoke-interface {v5}, LO0/s;->b()V

    invoke-interface {v8}, LQ0/d;->B0()LB/d;

    move-result-object v0

    invoke-virtual {v0, v9}, LB/d;->D(LD1/c;)V

    invoke-virtual {v0, v10}, LB/d;->F(LD1/m;)V

    invoke-virtual {v0, v11}, LB/d;->C(LO0/s;)V

    invoke-virtual {v0, v12, v13}, LB/d;->G(J)V

    iput-object v14, v0, LB/d;->K:Ljava/lang/Object;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :catchall_5
    move-exception v0

    move-object v2, v0

    invoke-interface {v5}, LO0/s;->b()V

    invoke-interface {v8}, LQ0/d;->B0()LB/d;

    move-result-object v0

    invoke-virtual {v0, v9}, LB/d;->D(LD1/c;)V

    invoke-virtual {v0, v10}, LB/d;->F(LD1/m;)V

    invoke-virtual {v0, v11}, LB/d;->C(LO0/s;)V

    invoke-virtual {v0, v12, v13}, LB/d;->G(J)V

    iput-object v14, v0, LB/d;->K:Ljava/lang/Object;

    throw v2

    :pswitch_6
    move-object v3, v0

    check-cast v3, Le1/W;

    const-string v0, "$this$layout"

    invoke-static {v3, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v1, LZ2/d;->K:Ljava/lang/Object;

    check-cast v0, Lr4/f;

    iget-object v7, v0, Lr4/f;->h0:Lr4/c;

    iget-object v0, v1, LZ2/d;->J:Ljava/lang/Object;

    move-object v4, v0

    check-cast v4, Le1/X;

    const-wide/16 v5, 0x0

    const/4 v8, 0x2

    invoke-static/range {v3 .. v8}, Le1/W;->N(Le1/W;Le1/X;JLr4/c;I)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_7
    check-cast v0, LS4/f;

    iget-object v2, v1, LZ2/d;->J:Ljava/lang/Object;

    check-cast v2, Lkotlin/jvm/internal/s;

    iget v3, v2, Lkotlin/jvm/internal/s;->I:I

    const/4 v4, -0x1

    if-ne v3, v4, :cond_51

    iget-object v3, v0, LS4/f;->a:Ljava/util/regex/Matcher;

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->start()I

    move-result v4

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->end()I

    move-result v3

    invoke-static {v4, v3}, LO3/y3;->j(II)LP4/e;

    move-result-object v3

    iget v3, v3, LP4/c;->I:I

    iput v3, v2, Lkotlin/jvm/internal/s;->I:I

    :cond_51
    iget-object v0, v0, LS4/f;->a:Ljava/util/regex/Matcher;

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->start()I

    move-result v2

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->end()I

    move-result v0

    invoke-static {v2, v0}, LO3/y3;->j(II)LP4/e;

    move-result-object v0

    iget v0, v0, LP4/c;->J:I

    add-int/lit8 v0, v0, 0x1

    iget-object v2, v1, LZ2/d;->K:Ljava/lang/Object;

    check-cast v2, Lkotlin/jvm/internal/s;

    iput v0, v2, Lkotlin/jvm/internal/s;->I:I

    const-string v0, ""

    return-object v0

    :pswitch_8
    check-cast v0, Lv0/H;

    new-instance v0, LR/K;

    iget-object v2, v1, LZ2/d;->J:Ljava/lang/Object;

    check-cast v2, Lv0/Y;

    iget-object v3, v1, LZ2/d;->K:Ljava/lang/Object;

    check-cast v3, LW/i;

    const/16 v4, 0x8

    invoke-direct {v0, v2, v4, v3}, LR/K;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    return-object v0

    :pswitch_9
    check-cast v0, Ljava/util/Map;

    new-instance v2, Lb0/W;

    iget-object v3, v1, LZ2/d;->J:Ljava/lang/Object;

    check-cast v3, LE0/k;

    iget-object v4, v1, LZ2/d;->K:Ljava/lang/Object;

    check-cast v4, LE0/i;

    invoke-direct {v2, v3, v0, v4}, Lb0/W;-><init>(LE0/k;Ljava/util/Map;LE0/i;)V

    return-object v2

    :pswitch_a
    check-cast v0, Lv0/H;

    iget-object v0, v1, LZ2/d;->J:Ljava/lang/Object;

    check-cast v0, Lb0/W;

    iget-object v2, v0, Lb0/W;->K:LO/M;

    iget-object v3, v1, LZ2/d;->K:Ljava/lang/Object;

    invoke-virtual {v2, v3}, LO/M;->i(Ljava/lang/Object;)V

    new-instance v2, LR/K;

    const/4 v4, 0x7

    invoke-direct {v2, v0, v4, v3}, LR/K;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    return-object v2

    :pswitch_b
    check-cast v0, Lb0/Y;

    iget-object v2, v1, LZ2/d;->J:Ljava/lang/Object;

    check-cast v2, LK4/c;

    if-eqz v2, :cond_56

    iget-object v3, v0, Lb0/Y;->e:Le1/f0;

    const/4 v4, 0x0

    if-eqz v3, :cond_52

    invoke-interface {v3}, Le1/f0;->e()I

    move-result v3

    goto :goto_2c

    :cond_52
    move v3, v4

    :goto_2c
    if-ge v4, v3, :cond_55

    iget-object v5, v1, LZ2/d;->K:Ljava/lang/Object;

    check-cast v5, La0/n;

    iget-object v5, v5, La0/n;->p:LV/v0;

    sget-object v6, LV/v0;->I:LV/v0;

    if-ne v5, v6, :cond_53

    iget-object v5, v0, Lb0/Y;->e:Le1/f0;

    if-eqz v5, :cond_54

    invoke-interface {v5, v4}, Le1/f0;->c(I)J

    goto :goto_2d

    :cond_53
    iget-object v5, v0, Lb0/Y;->e:Le1/f0;

    if-eqz v5, :cond_54

    invoke-interface {v5, v4}, Le1/f0;->c(I)J

    :cond_54
    :goto_2d
    add-int/lit8 v4, v4, 0x1

    goto :goto_2c

    :cond_55
    new-instance v0, LN3/v;

    const/4 v3, 0x5

    invoke-direct {v0, v3}, LN3/v;-><init>(I)V

    invoke-interface {v2, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_56
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_c
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iget-object v2, v1, LZ2/d;->K:Ljava/lang/Object;

    check-cast v2, Lx2/C;

    if-eqz v0, :cond_57

    iget-object v0, v1, LZ2/d;->J:Ljava/lang/Object;

    check-cast v0, LJ2/g;

    invoke-virtual {v0}, LJ2/g;->d()V

    new-instance v0, LY2/d;

    const/16 v3, 0xf

    invoke-direct {v0, v3}, LY2/d;-><init>(I)V

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Lx2/g;->e(LK4/c;)Lx2/F;

    move-result-object v0

    const/4 v3, 0x4

    const-string v4, "auth/register"

    invoke-static {v2, v4, v0, v3}, Lx2/C;->m(Lx2/C;Ljava/lang/String;Lx2/F;I)V

    goto :goto_2e

    :cond_57
    iget-object v0, v2, Lx2/C;->a:Landroid/content/Context;

    const-string v2, "can\'t sign out: workouts are not saved to your account yet. check the internet and try again"

    invoke-static {v2}, LK2/c;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-static {v0, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :goto_2e
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
