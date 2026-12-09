.class public final Lv0/t0;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:LC/e;

.field public N:I

.field public synthetic O:Ljava/lang/Object;

.field public final synthetic P:Lv0/v0;

.field public final synthetic Q:LV2/l1;

.field public final synthetic R:Lv0/V;


# direct methods
.method public constructor <init>(Lv0/v0;LV2/l1;Lv0/V;LB4/d;)V
    .locals 0

    iput-object p1, p0, Lv0/t0;->P:Lv0/v0;

    iput-object p2, p0, Lv0/t0;->Q:LV2/l1;

    iput-object p3, p0, Lv0/t0;->R:Lv0/V;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 4

    new-instance v0, Lv0/t0;

    iget-object v1, p0, Lv0/t0;->Q:LV2/l1;

    iget-object v2, p0, Lv0/t0;->R:Lv0/V;

    iget-object v3, p0, Lv0/t0;->P:Lv0/v0;

    invoke-direct {v0, v3, v1, v2, p1}, Lv0/t0;-><init>(Lv0/v0;LV2/l1;Lv0/V;LB4/d;)V

    iput-object p2, v0, Lv0/t0;->O:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    const/4 v0, 0x1

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, p0, Lv0/t0;->N:I

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    if-ne v2, v0, :cond_0

    iget-object v0, p0, Lv0/t0;->M:LC/e;

    iget-object v1, p0, Lv0/t0;->O:Ljava/lang/Object;

    check-cast v1, LU4/Y;

    :try_start_0
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_3

    :catchall_0
    move-exception p1

    goto/16 :goto_6

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, Lv0/t0;->O:Ljava/lang/Object;

    check-cast p1, LU4/w;

    invoke-interface {p1}, LU4/w;->f()LB4/i;

    move-result-object p1

    invoke-static {p1}, LU4/y;->k(LB4/i;)LU4/Y;

    move-result-object p1

    iget-object v2, p0, Lv0/t0;->P:Lv0/v0;

    iget-object v4, v2, Lv0/v0;->b:Ljava/lang/Object;

    monitor-enter v4

    :try_start_1
    iget-object v5, v2, Lv0/v0;->d:Ljava/lang/Throwable;

    if-nez v5, :cond_d

    iget-object v5, v2, Lv0/v0;->t:LX4/P;

    invoke-virtual {v5}, LX4/P;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lv0/q0;

    sget-object v6, Lv0/q0;->J:Lv0/q0;

    invoke-virtual {v5, v6}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v5

    if-lez v5, :cond_c

    iget-object v5, v2, Lv0/v0;->c:LU4/Y;

    if-nez v5, :cond_b

    iput-object p1, v2, Lv0/v0;->c:LU4/Y;

    invoke-virtual {v2}, Lv0/v0;->w()LU4/f;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    monitor-exit v4

    iget-object v2, p0, Lv0/t0;->P:Lv0/v0;

    new-instance v4, LE0/a;

    const/16 v5, 0xc

    invoke-direct {v4, v5, v2}, LE0/a;-><init>(ILjava/lang/Object;)V

    sget-object v2, LF0/q;->a:LE0/g;

    invoke-static {v2}, LF0/q;->f(LK4/c;)Ljava/lang/Object;

    sget-object v2, LF0/q;->c:Ljava/lang/Object;

    monitor-enter v2

    :try_start_2
    sget-object v5, LF0/q;->h:Ljava/lang/Object;

    invoke-static {v5, v4}, Ly4/l;->D(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v5

    sput-object v5, LF0/q;->h:Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    monitor-exit v2

    new-instance v2, LC/e;

    invoke-direct {v2, v0, v4}, LC/e;-><init>(ILjava/lang/Object;)V

    sget-object v4, Lv0/v0;->y:LX4/P;

    iget-object v4, p0, Lv0/t0;->P:Lv0/v0;

    iget-object v4, v4, Lv0/v0;->x:Lv0/U;

    :cond_2
    sget-object v5, Lv0/v0;->y:LX4/P;

    invoke-virtual {v5}, LX4/P;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ly0/b;

    move-object v7, v6

    check-cast v7, LB0/b;

    iget-object v8, v7, LB0/b;->K:LA0/c;

    invoke-virtual {v8, v4}, LA0/c;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3

    goto :goto_0

    :cond_3
    invoke-virtual {v7}, Ly4/a;->isEmpty()Z

    move-result v9

    sget-object v10, LC0/b;->a:LC0/b;

    if-eqz v9, :cond_4

    new-instance v7, LB0/a;

    invoke-direct {v7, v10, v10}, LB0/a;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v8, v4, v7}, LA0/c;->a(Ljava/lang/Object;LB0/a;)LA0/c;

    move-result-object v7

    new-instance v8, LB0/b;

    invoke-direct {v8, v4, v4, v7}, LB0/b;-><init>(Ljava/lang/Object;Ljava/lang/Object;LA0/c;)V

    move-object v7, v8

    goto :goto_0

    :cond_4
    iget-object v9, v7, LB0/b;->J:Ljava/lang/Object;

    invoke-virtual {v8, v9}, LA0/c;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    invoke-static {v11}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    check-cast v11, LB0/a;

    new-instance v12, LB0/a;

    iget-object v11, v11, LB0/a;->a:Ljava/lang/Object;

    invoke-direct {v12, v11, v4}, LB0/a;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v8, v9, v12}, LA0/c;->a(Ljava/lang/Object;LB0/a;)LA0/c;

    move-result-object v8

    new-instance v11, LB0/a;

    invoke-direct {v11, v9, v10}, LB0/a;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v8, v4, v11}, LA0/c;->a(Ljava/lang/Object;LB0/a;)LA0/c;

    move-result-object v8

    new-instance v9, LB0/b;

    iget-object v7, v7, LB0/b;->I:Ljava/lang/Object;

    invoke-direct {v9, v7, v4, v8}, LB0/b;-><init>(Ljava/lang/Object;Ljava/lang/Object;LA0/c;)V

    move-object v7, v9

    :goto_0
    if-eq v6, v7, :cond_6

    sget-object v8, LY4/b;->b:LZ4/u;

    if-nez v6, :cond_5

    move-object v6, v8

    :cond_5
    invoke-virtual {v5, v6, v7}, LX4/P;->j(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    :cond_6
    :try_start_3
    iget-object v4, p0, Lv0/t0;->P:Lv0/v0;

    iget-object v5, v4, Lv0/v0;->b:Ljava/lang/Object;

    monitor-enter v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    invoke-virtual {v4}, Lv0/v0;->z()Ljava/util/List;

    move-result-object v4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    :try_start_5
    monitor-exit v5

    invoke-interface {v4}, Ljava/util/Collection;->size()I

    move-result v5

    const/4 v6, 0x0

    :goto_1
    if-ge v6, v5, :cond_7

    invoke-interface {v4, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lv0/x;

    invoke-virtual {v7}, Lv0/x;->t()V

    add-int/2addr v6, v0

    goto :goto_1

    :goto_2
    move-object v1, p1

    move-object p1, v0

    move-object v0, v2

    goto :goto_6

    :catchall_1
    move-exception v0

    goto :goto_2

    :cond_7
    new-instance v4, Lv0/s0;

    iget-object v5, p0, Lv0/t0;->Q:LV2/l1;

    iget-object v6, p0, Lv0/t0;->R:Lv0/V;

    invoke-direct {v4, v5, v6, v3}, Lv0/s0;-><init>(LV2/l1;Lv0/V;LB4/d;)V

    iput-object p1, p0, Lv0/t0;->O:Ljava/lang/Object;

    iput-object v2, p0, Lv0/t0;->M:LC/e;

    iput v0, p0, Lv0/t0;->N:I

    invoke-static {v4, p0}, LU4/y;->e(LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    if-ne v0, v1, :cond_8

    return-object v1

    :cond_8
    move-object v1, p1

    move-object v0, v2

    :goto_3
    invoke-virtual {v0}, LC/e;->e()V

    iget-object p1, p0, Lv0/t0;->P:Lv0/v0;

    iget-object v0, p1, Lv0/v0;->b:Ljava/lang/Object;

    monitor-enter v0

    :try_start_6
    iget-object v2, p1, Lv0/v0;->c:LU4/Y;

    if-ne v2, v1, :cond_9

    iput-object v3, p1, Lv0/v0;->c:LU4/Y;

    goto :goto_4

    :catchall_2
    move-exception p1

    goto :goto_5

    :cond_9
    :goto_4
    invoke-virtual {p1}, Lv0/v0;->w()LU4/f;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    monitor-exit v0

    sget-object p1, Lv0/v0;->y:LX4/P;

    iget-object p1, p0, Lv0/t0;->P:Lv0/v0;

    iget-object p1, p1, Lv0/v0;->x:Lv0/U;

    invoke-static {p1}, Lv0/U;->b(Lv0/U;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :goto_5
    monitor-exit v0

    throw p1

    :catchall_3
    move-exception v0

    :try_start_7
    monitor-exit v5

    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    :goto_6
    invoke-virtual {v0}, LC/e;->e()V

    iget-object v0, p0, Lv0/t0;->P:Lv0/v0;

    iget-object v2, v0, Lv0/v0;->b:Ljava/lang/Object;

    monitor-enter v2

    :try_start_8
    iget-object v4, v0, Lv0/v0;->c:LU4/Y;

    if-ne v4, v1, :cond_a

    iput-object v3, v0, Lv0/v0;->c:LU4/Y;

    goto :goto_7

    :catchall_4
    move-exception p1

    goto :goto_8

    :cond_a
    :goto_7
    invoke-virtual {v0}, Lv0/v0;->w()LU4/f;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    monitor-exit v2

    sget-object v0, Lv0/v0;->y:LX4/P;

    iget-object v0, p0, Lv0/t0;->P:Lv0/v0;

    iget-object v0, v0, Lv0/v0;->x:Lv0/U;

    invoke-static {v0}, Lv0/U;->b(Lv0/U;)V

    throw p1

    :goto_8
    monitor-exit v2

    throw p1

    :catchall_5
    move-exception p1

    monitor-exit v2

    throw p1

    :catchall_6
    move-exception p1

    goto :goto_9

    :cond_b
    :try_start_9
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Recomposer already running"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_c
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Recomposer shut down"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_d
    throw v5
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    :goto_9
    monitor-exit v4

    throw p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lv0/t0;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lv0/t0;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lv0/t0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
