.class public abstract LV/x1;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LV/U;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, LV/U;

    const/4 v1, 0x3

    const/4 v2, 0x0

    const/4 v3, 0x2

    invoke-direct {v0, v1, v2, v3}, LV/U;-><init>(ILB4/d;I)V

    sput-object v0, LV/x1;->a:LV/U;

    return-void
.end method

.method public static final a(La1/F;LD4/a;)Ljava/lang/Object;
    .locals 8

    instance-of v0, p1, LV/a1;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, LV/a1;

    iget v1, v0, LV/a1;->N:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, LV/a1;->N:I

    goto :goto_0

    :cond_0
    new-instance v0, LV/a1;

    invoke-direct {v0, p1}, LD4/c;-><init>(LB4/d;)V

    :goto_0
    iget-object p1, v0, LV/a1;->M:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LV/a1;->N:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, LV/a1;->L:La1/F;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_2

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    :goto_1
    iput-object p0, v0, LV/a1;->L:La1/F;

    iput v3, v0, LV/a1;->N:I

    sget-object p1, La1/k;->J:La1/k;

    invoke-virtual {p0, p1, v0}, La1/F;->c(La1/k;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_3

    goto :goto_5

    :cond_3
    :goto_2
    check-cast p1, La1/j;

    iget-object v2, p1, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v4

    const/4 v5, 0x0

    move v6, v5

    :goto_3
    if-ge v6, v4, :cond_4

    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, La1/r;

    invoke-virtual {v7}, La1/r;->a()V

    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    :cond_4
    iget-object p1, p1, La1/j;->a:Ljava/lang/Object;

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v2

    :goto_4
    if-ge v5, v2, :cond_6

    invoke-interface {p1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La1/r;

    iget-boolean v4, v4, La1/r;->d:Z

    if-eqz v4, :cond_5

    goto :goto_1

    :cond_5
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    :cond_6
    sget-object v1, Lx4/n;->a:Lx4/n;

    :goto_5
    return-object v1
.end method

.method public static final b(La1/F;ZLa1/k;LB4/d;)Ljava/lang/Object;
    .locals 5

    instance-of v0, p3, LV/Y0;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, LV/Y0;

    iget v1, v0, LV/Y0;->P:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, LV/Y0;->P:I

    goto :goto_0

    :cond_0
    new-instance v0, LV/Y0;

    invoke-direct {v0, p3}, LD4/c;-><init>(LB4/d;)V

    :goto_0
    iget-object p3, v0, LV/Y0;->O:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LV/Y0;->P:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-boolean p0, v0, LV/Y0;->N:Z

    iget-object p1, v0, LV/Y0;->M:La1/k;

    iget-object p2, v0, LV/Y0;->L:La1/F;

    invoke-static {p3}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object v4, p1

    move p1, p0

    move-object p0, p2

    move-object p2, v4

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p3}, LP3/g5;->b(Ljava/lang/Object;)V

    :cond_3
    iput-object p0, v0, LV/Y0;->L:La1/F;

    iput-object p2, v0, LV/Y0;->M:La1/k;

    iput-boolean p1, v0, LV/Y0;->N:Z

    iput v3, v0, LV/Y0;->P:I

    invoke-virtual {p0, p2, v0}, La1/F;->c(La1/k;LB4/d;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v1, :cond_4

    return-object v1

    :cond_4
    :goto_1
    check-cast p3, La1/j;

    invoke-static {p3, p1}, LV/x1;->e(La1/j;Z)Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object p0, p3, La1/j;->a:Ljava/lang/Object;

    const/4 p1, 0x0

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic c(La1/F;LB4/d;I)Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x1

    and-int/2addr p2, v0

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    sget-object p2, La1/k;->J:La1/k;

    invoke-static {p0, v0, p2, p1}, LV/x1;->b(La1/F;ZLa1/k;LB4/d;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static d(La1/u;LM2/a;LK4/f;LK4/c;LB4/d;I)Ljava/lang/Object;
    .locals 9

    and-int/lit8 v0, p5, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move-object v6, v1

    goto :goto_0

    :cond_0
    move-object v6, p1

    :goto_0
    and-int/lit8 p1, p5, 0x4

    if-eqz p1, :cond_1

    sget-object p2, LV/x1;->a:LV/U;

    :cond_1
    move-object v4, p2

    and-int/lit8 p1, p5, 0x8

    if-eqz p1, :cond_2

    move-object v7, v1

    goto :goto_1

    :cond_2
    move-object v7, p3

    :goto_1
    new-instance p1, LV/s1;

    const/4 v8, 0x0

    const/4 v5, 0x0

    move-object v2, p1

    move-object v3, p0

    invoke-direct/range {v2 .. v8}, LV/s1;-><init>(La1/u;LK4/f;LK4/c;LK4/c;LK4/c;LB4/d;)V

    invoke-static {p1, p4}, LU4/y;->e(LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p0

    sget-object p1, LC4/a;->I:LC4/a;

    if-ne p0, p1, :cond_3

    goto :goto_2

    :cond_3
    sget-object p0, Lx4/n;->a:Lx4/n;

    :goto_2
    return-object p0
.end method

.method public static e(La1/j;Z)Z
    .locals 6

    iget-object p0, p0, La1/j;->a:Ljava/lang/Object;

    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x1

    if-ge v2, v0, :cond_3

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La1/r;

    if-eqz p1, :cond_1

    invoke-virtual {v4}, La1/r;->b()Z

    move-result v5

    if-nez v5, :cond_0

    iget-boolean v5, v4, La1/r;->h:Z

    if-nez v5, :cond_0

    iget-boolean v4, v4, La1/r;->d:Z

    if-eqz v4, :cond_0

    goto :goto_1

    :cond_0
    move v3, v1

    goto :goto_1

    :cond_1
    invoke-static {v4}, La1/q;->a(La1/r;)Z

    move-result v3

    :goto_1
    if-nez v3, :cond_2

    goto :goto_2

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    move v1, v3

    :goto_2
    return v1
.end method

.method public static f(LU4/w;LU4/Y;LK4/e;)LU4/o0;
    .locals 3

    sget-object v0, LU4/x;->L:LU4/x;

    new-instance v1, LV/t1;

    const/4 v2, 0x0

    invoke-direct {v1, p1, p2, v2}, LV/t1;-><init>(LU4/Y;LK4/e;LB4/d;)V

    const/4 p1, 0x1

    invoke-static {p0, v2, v0, v1, p1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    move-result-object p0

    return-object p0
.end method

.method public static final g(La1/F;La1/k;LD4/a;)Ljava/lang/Object;
    .locals 7

    instance-of v0, p2, LV/u1;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, LV/u1;

    iget v1, v0, LV/u1;->N:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, LV/u1;->N:I

    goto :goto_0

    :cond_0
    new-instance v0, LV/u1;

    invoke-direct {v0, p2}, LD4/c;-><init>(LB4/d;)V

    :goto_0
    iget-object p2, v0, LV/u1;->M:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LV/u1;->N:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, LV/u1;->L:Lkotlin/jvm/internal/u;

    :try_start_0
    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catch La1/l; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    new-instance p2, Lkotlin/jvm/internal/u;

    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    sget-object v2, LV/d0;->a:LV/d0;

    iput-object v2, p2, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    :try_start_1
    invoke-virtual {p0}, La1/F;->M()Lh1/O0;

    move-result-object v2

    invoke-interface {v2}, Lh1/O0;->f()J

    move-result-wide v4

    new-instance v2, LV/v1;

    const/4 v6, 0x0

    invoke-direct {v2, p1, p2, v6}, LV/v1;-><init>(La1/k;Lkotlin/jvm/internal/u;LB4/d;)V

    iput-object p2, v0, LV/u1;->L:Lkotlin/jvm/internal/u;

    iput v3, v0, LV/u1;->N:I

    invoke-virtual {p0, v4, v5, v2, v0}, La1/F;->N(JLK4/e;LD4/c;)Ljava/lang/Object;

    move-result-object p0
    :try_end_1
    .catch La1/l; {:try_start_1 .. :try_end_1} :catch_0

    if-ne p0, v1, :cond_3

    return-object v1

    :cond_3
    move-object p0, p2

    :goto_1
    iget-object p0, p0, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    return-object p0

    :catch_0
    sget-object p0, LV/f0;->a:LV/f0;

    return-object p0
.end method

.method public static final h(La1/F;La1/k;LD4/a;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v0, p2

    instance-of v1, v0, LV/w1;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, LV/w1;

    iget v2, v1, LV/w1;->O:I

    const/high16 v3, -0x80000000

    and-int v4, v2, v3

    if-eqz v4, :cond_0

    sub-int/2addr v2, v3

    iput v2, v1, LV/w1;->O:I

    goto :goto_0

    :cond_0
    new-instance v1, LV/w1;

    invoke-direct {v1, v0}, LD4/c;-><init>(LB4/d;)V

    :goto_0
    iget-object v0, v1, LV/w1;->N:Ljava/lang/Object;

    sget-object v2, LC4/a;->I:LC4/a;

    iget v3, v1, LV/w1;->O:I

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x2

    if-eqz v3, :cond_4

    if-eq v3, v4, :cond_3

    if-ne v3, v6, :cond_2

    iget-object v3, v1, LV/w1;->M:La1/k;

    iget-object v8, v1, LV/w1;->L:La1/F;

    invoke-static {v0}, LP3/g5;->b(Ljava/lang/Object;)V

    :cond_1
    move-object v15, v3

    move-object v3, v1

    move-object v1, v15

    goto/16 :goto_6

    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    iget-object v3, v1, LV/w1;->M:La1/k;

    iget-object v8, v1, LV/w1;->L:La1/F;

    invoke-static {v0}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_2

    :cond_4
    invoke-static {v0}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v0, p0

    move-object v3, v1

    move-object/from16 v1, p1

    :goto_1
    iput-object v0, v3, LV/w1;->L:La1/F;

    iput-object v1, v3, LV/w1;->M:La1/k;

    iput v4, v3, LV/w1;->O:I

    invoke-virtual {v0, v1, v3}, La1/F;->c(La1/k;LB4/d;)Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v2, :cond_5

    return-object v2

    :cond_5
    move-object v15, v8

    move-object v8, v0

    move-object v0, v15

    move-object/from16 v16, v3

    move-object v3, v1

    move-object/from16 v1, v16

    :goto_2
    check-cast v0, La1/j;

    iget-object v9, v0, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v9}, Ljava/util/Collection;->size()I

    move-result v10

    const/4 v11, 0x0

    :goto_3
    iget-object v12, v0, La1/j;->a:Ljava/lang/Object;

    if-ge v11, v10, :cond_c

    invoke-interface {v9, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, La1/r;

    invoke-static {v13}, La1/q;->b(La1/r;)Z

    move-result v13

    if-nez v13, :cond_b

    invoke-interface {v12}, Ljava/util/Collection;->size()I

    move-result v0

    const/4 v9, 0x0

    :goto_4
    if-ge v9, v0, :cond_8

    invoke-interface {v12, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, La1/r;

    invoke-virtual {v10}, La1/r;->b()Z

    move-result v11

    if-nez v11, :cond_7

    iget-object v11, v8, La1/F;->N:La1/H;

    iget-wide v13, v11, La1/H;->g0:J

    invoke-virtual {v8}, La1/F;->m()J

    move-result-wide v6

    invoke-static {v10, v13, v14, v6, v7}, La1/q;->g(La1/r;JJ)Z

    move-result v6

    if-eqz v6, :cond_6

    goto :goto_5

    :cond_6
    add-int/lit8 v9, v9, 0x1

    const/4 v6, 0x2

    goto :goto_4

    :cond_7
    :goto_5
    return-object v5

    :cond_8
    sget-object v0, La1/k;->K:La1/k;

    iput-object v8, v1, LV/w1;->L:La1/F;

    iput-object v3, v1, LV/w1;->M:La1/k;

    const/4 v6, 0x2

    iput v6, v1, LV/w1;->O:I

    invoke-virtual {v8, v0, v1}, La1/F;->c(La1/k;LB4/d;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_1

    return-object v2

    :goto_6
    check-cast v0, La1/j;

    iget-object v0, v0, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v7

    const/4 v9, 0x0

    :goto_7
    if-ge v9, v7, :cond_a

    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, La1/r;

    invoke-virtual {v10}, La1/r;->b()Z

    move-result v10

    if-eqz v10, :cond_9

    return-object v5

    :cond_9
    add-int/lit8 v9, v9, 0x1

    goto :goto_7

    :cond_a
    move-object v0, v8

    goto/16 :goto_1

    :cond_b
    add-int/lit8 v11, v11, 0x1

    goto :goto_3

    :cond_c
    const/4 v7, 0x0

    invoke-interface {v12, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
