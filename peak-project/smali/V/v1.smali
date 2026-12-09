.class public final LV/v1;
.super LD4/i;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public K:I

.field public synthetic L:Ljava/lang/Object;

.field public final synthetic M:La1/k;

.field public final synthetic N:Lkotlin/jvm/internal/u;


# direct methods
.method public constructor <init>(La1/k;Lkotlin/jvm/internal/u;LB4/d;)V
    .locals 0

    iput-object p1, p0, LV/v1;->M:La1/k;

    iput-object p2, p0, LV/v1;->N:Lkotlin/jvm/internal/u;

    invoke-direct {p0, p3}, LD4/i;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 3

    new-instance v0, LV/v1;

    iget-object v1, p0, LV/v1;->M:La1/k;

    iget-object v2, p0, LV/v1;->N:Lkotlin/jvm/internal/u;

    invoke-direct {v0, v1, v2, p1}, LV/v1;-><init>(La1/k;Lkotlin/jvm/internal/u;LB4/d;)V

    iput-object p2, v0, LV/v1;->L:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 15

    move-object v0, p0

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LV/v1;->K:I

    sget-object v3, LV/d0;->a:LV/d0;

    iget-object v4, v0, LV/v1;->N:Lkotlin/jvm/internal/u;

    const/4 v5, 0x1

    const/4 v6, 0x2

    if-eqz v2, :cond_2

    if-eq v2, v5, :cond_1

    if-ne v2, v6, :cond_0

    iget-object v2, v0, LV/v1;->L:Ljava/lang/Object;

    check-cast v2, La1/F;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v7, p1

    goto/16 :goto_4

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    iget-object v2, v0, LV/v1;->L:Ljava/lang/Object;

    check-cast v2, La1/F;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v8, p1

    goto :goto_0

    :cond_2
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object v2, v0, LV/v1;->L:Ljava/lang/Object;

    check-cast v2, La1/F;

    :cond_3
    iput-object v2, v0, LV/v1;->L:Ljava/lang/Object;

    iput v5, v0, LV/v1;->K:I

    iget-object v8, v0, LV/v1;->M:La1/k;

    invoke-virtual {v2, v8, p0}, La1/F;->c(La1/k;LB4/d;)Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v1, :cond_4

    return-object v1

    :cond_4
    :goto_0
    check-cast v8, La1/j;

    iget-object v9, v8, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v9}, Ljava/util/Collection;->size()I

    move-result v10

    const/4 v11, 0x0

    :goto_1
    iget-object v12, v8, La1/j;->a:Ljava/lang/Object;

    if-ge v11, v10, :cond_c

    invoke-interface {v9, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, La1/r;

    invoke-static {v13}, La1/q;->b(La1/r;)Z

    move-result v13

    if-nez v13, :cond_b

    iget v8, v8, La1/j;->c:I

    if-ne v8, v6, :cond_5

    sget-object v1, LV/f0;->a:LV/f0;

    iput-object v1, v4, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    goto :goto_6

    :cond_5
    invoke-interface {v12}, Ljava/util/Collection;->size()I

    move-result v8

    const/4 v9, 0x0

    :goto_2
    if-ge v9, v8, :cond_8

    invoke-interface {v12, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, La1/r;

    invoke-virtual {v10}, La1/r;->b()Z

    move-result v11

    if-nez v11, :cond_7

    iget-object v11, v2, La1/F;->N:La1/H;

    iget-wide v13, v11, La1/H;->g0:J

    move/from16 p1, v8

    invoke-virtual {v2}, La1/F;->m()J

    move-result-wide v7

    invoke-static {v10, v13, v14, v7, v8}, La1/q;->g(La1/r;JJ)Z

    move-result v7

    if-eqz v7, :cond_6

    goto :goto_3

    :cond_6
    add-int/lit8 v9, v9, 0x1

    move/from16 v8, p1

    goto :goto_2

    :cond_7
    :goto_3
    iput-object v3, v4, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    goto :goto_6

    :cond_8
    sget-object v7, La1/k;->K:La1/k;

    iput-object v2, v0, LV/v1;->L:Ljava/lang/Object;

    iput v6, v0, LV/v1;->K:I

    invoke-virtual {v2, v7, p0}, La1/F;->c(La1/k;LB4/d;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v1, :cond_9

    return-object v1

    :cond_9
    :goto_4
    check-cast v7, La1/j;

    iget-object v7, v7, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v7}, Ljava/util/Collection;->size()I

    move-result v8

    const/4 v9, 0x0

    :goto_5
    if-ge v9, v8, :cond_3

    invoke-interface {v7, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, La1/r;

    invoke-virtual {v10}, La1/r;->b()Z

    move-result v10

    if-eqz v10, :cond_a

    iput-object v3, v4, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    goto :goto_6

    :cond_a
    add-int/lit8 v9, v9, 0x1

    goto :goto_5

    :cond_b
    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    :cond_c
    new-instance v1, LV/e0;

    const/4 v2, 0x0

    invoke-interface {v12, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La1/r;

    invoke-direct {v1, v2}, LV/e0;-><init>(La1/r;)V

    iput-object v1, v4, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    :goto_6
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, La1/F;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LV/v1;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV/v1;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV/v1;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
