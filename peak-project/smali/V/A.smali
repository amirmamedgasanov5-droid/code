.class public final LV/A;
.super LD4/i;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public K:La1/j;

.field public L:I

.field public M:I

.field public synthetic N:Ljava/lang/Object;

.field public final synthetic O:Lkotlin/jvm/internal/q;

.field public final synthetic P:Lkotlin/jvm/internal/u;

.field public final synthetic Q:Lkotlin/jvm/internal/u;


# direct methods
.method public constructor <init>(Lkotlin/jvm/internal/q;Lkotlin/jvm/internal/u;Lkotlin/jvm/internal/u;LB4/d;)V
    .locals 0

    iput-object p1, p0, LV/A;->O:Lkotlin/jvm/internal/q;

    iput-object p2, p0, LV/A;->P:Lkotlin/jvm/internal/u;

    iput-object p3, p0, LV/A;->Q:Lkotlin/jvm/internal/u;

    invoke-direct {p0, p4}, LD4/i;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 4

    new-instance v0, LV/A;

    iget-object v1, p0, LV/A;->P:Lkotlin/jvm/internal/u;

    iget-object v2, p0, LV/A;->Q:Lkotlin/jvm/internal/u;

    iget-object v3, p0, LV/A;->O:Lkotlin/jvm/internal/q;

    invoke-direct {v0, v3, v1, v2, p1}, LV/A;-><init>(Lkotlin/jvm/internal/q;Lkotlin/jvm/internal/u;Lkotlin/jvm/internal/u;LB4/d;)V

    iput-object p2, v0, LV/A;->N:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 18

    move-object/from16 v0, p0

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LV/A;->M:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x0

    if-eqz v2, :cond_2

    if-eq v2, v3, :cond_1

    if-ne v2, v5, :cond_0

    iget v2, v0, LV/A;->L:I

    iget-object v7, v0, LV/A;->K:La1/j;

    iget-object v8, v0, LV/A;->N:Ljava/lang/Object;

    check-cast v8, La1/F;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v4, p1

    goto/16 :goto_7

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    iget v2, v0, LV/A;->L:I

    iget-object v7, v0, LV/A;->N:Ljava/lang/Object;

    check-cast v7, La1/F;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v8, p1

    goto :goto_1

    :cond_2
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object v2, v0, LV/A;->N:Ljava/lang/Object;

    check-cast v2, La1/F;

    move-object v7, v2

    move v2, v6

    :goto_0
    if-nez v2, :cond_13

    sget-object v8, La1/k;->J:La1/k;

    iput-object v7, v0, LV/A;->N:Ljava/lang/Object;

    iput-object v4, v0, LV/A;->K:La1/j;

    iput v2, v0, LV/A;->L:I

    iput v3, v0, LV/A;->M:I

    invoke-virtual {v7, v8, v0}, La1/F;->c(La1/k;LB4/d;)Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v1, :cond_3

    return-object v1

    :cond_3
    :goto_1
    check-cast v8, La1/j;

    iget-object v9, v8, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v9}, Ljava/util/Collection;->size()I

    move-result v10

    move v11, v6

    :goto_2
    if-ge v11, v10, :cond_5

    invoke-interface {v9, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, La1/r;

    invoke-static {v12}, La1/q;->c(La1/r;)Z

    move-result v12

    if-nez v12, :cond_4

    goto :goto_3

    :cond_4
    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    :cond_5
    move v2, v3

    :goto_3
    iget-object v9, v8, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v9}, Ljava/util/Collection;->size()I

    move-result v10

    move v11, v6

    :goto_4
    if-ge v11, v10, :cond_8

    invoke-interface {v9, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, La1/r;

    invoke-virtual {v12}, La1/r;->b()Z

    move-result v13

    if-nez v13, :cond_7

    iget-object v13, v7, La1/F;->N:La1/H;

    iget-wide v13, v13, La1/H;->g0:J

    invoke-virtual {v7}, La1/F;->m()J

    move-result-wide v3

    invoke-static {v12, v13, v14, v3, v4}, La1/q;->g(La1/r;JJ)Z

    move-result v3

    if-eqz v3, :cond_6

    goto :goto_5

    :cond_6
    add-int/lit8 v11, v11, 0x1

    const/4 v3, 0x1

    const/4 v4, 0x0

    goto :goto_4

    :cond_7
    :goto_5
    const/4 v2, 0x1

    :cond_8
    iget v3, v8, La1/j;->c:I

    if-ne v3, v5, :cond_9

    iget-object v2, v0, LV/A;->O:Lkotlin/jvm/internal/q;

    const/4 v3, 0x1

    iput-boolean v3, v2, Lkotlin/jvm/internal/q;->I:Z

    move v2, v3

    goto :goto_6

    :cond_9
    const/4 v3, 0x1

    :goto_6
    sget-object v4, La1/k;->K:La1/k;

    iput-object v7, v0, LV/A;->N:Ljava/lang/Object;

    iput-object v8, v0, LV/A;->K:La1/j;

    iput v2, v0, LV/A;->L:I

    iput v5, v0, LV/A;->M:I

    invoke-virtual {v7, v4, v0}, La1/F;->c(La1/k;LB4/d;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v1, :cond_a

    return-object v1

    :cond_a
    move-object/from16 v17, v8

    move-object v8, v7

    move-object/from16 v7, v17

    :goto_7
    check-cast v4, La1/j;

    iget-object v4, v4, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v4}, Ljava/util/Collection;->size()I

    move-result v9

    move v10, v6

    :goto_8
    if-ge v10, v9, :cond_c

    invoke-interface {v4, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, La1/r;

    invoke-virtual {v11}, La1/r;->b()Z

    move-result v11

    if-eqz v11, :cond_b

    move v2, v3

    goto :goto_9

    :cond_b
    add-int/lit8 v10, v10, 0x1

    goto :goto_8

    :cond_c
    :goto_9
    iget-object v4, v0, LV/A;->P:Lkotlin/jvm/internal/u;

    iget-object v9, v4, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    check-cast v9, La1/r;

    iget-wide v9, v9, La1/r;->a:J

    invoke-static {v7, v9, v10}, LV/K;->i(La1/j;J)Z

    move-result v9

    iget-object v10, v0, LV/A;->Q:Lkotlin/jvm/internal/u;

    iget-object v7, v7, La1/j;->a:Ljava/lang/Object;

    if-eqz v9, :cond_10

    invoke-interface {v7}, Ljava/util/Collection;->size()I

    move-result v9

    move v11, v6

    :goto_a
    if-ge v11, v9, :cond_e

    invoke-interface {v7, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    move-object v13, v12

    check-cast v13, La1/r;

    iget-boolean v13, v13, La1/r;->d:Z

    if-eqz v13, :cond_d

    goto :goto_b

    :cond_d
    add-int/lit8 v11, v11, 0x1

    goto :goto_a

    :cond_e
    const/4 v12, 0x0

    :goto_b
    check-cast v12, La1/r;

    if-eqz v12, :cond_f

    iput-object v12, v4, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    iput-object v12, v10, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    goto :goto_f

    :cond_f
    move v2, v3

    move-object v7, v8

    :goto_c
    const/4 v4, 0x0

    goto/16 :goto_0

    :cond_10
    invoke-interface {v7}, Ljava/util/Collection;->size()I

    move-result v9

    move v11, v6

    :goto_d
    if-ge v11, v9, :cond_12

    invoke-interface {v7, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    move-object v13, v12

    check-cast v13, La1/r;

    iget-wide v13, v13, La1/r;->a:J

    iget-object v15, v4, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    check-cast v15, La1/r;

    move-object/from16 v16, v4

    iget-wide v3, v15, La1/r;->a:J

    invoke-static {v13, v14, v3, v4}, La1/q;->e(JJ)Z

    move-result v3

    if-eqz v3, :cond_11

    goto :goto_e

    :cond_11
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v4, v16

    const/4 v3, 0x1

    goto :goto_d

    :cond_12
    const/4 v12, 0x0

    :goto_e
    iput-object v12, v10, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    :goto_f
    move-object v7, v8

    const/4 v3, 0x1

    goto :goto_c

    :cond_13
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, La1/F;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LV/A;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV/A;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV/A;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
