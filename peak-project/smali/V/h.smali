.class public final LV/h;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public synthetic N:Ljava/lang/Object;

.field public final synthetic O:LV/i;

.field public final synthetic P:LV/z1;

.field public final synthetic Q:LV/c;


# direct methods
.method public constructor <init>(LV/i;LV/z1;LV/c;LB4/d;)V
    .locals 0

    iput-object p1, p0, LV/h;->O:LV/i;

    iput-object p2, p0, LV/h;->P:LV/z1;

    iput-object p3, p0, LV/h;->Q:LV/c;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 4

    new-instance v0, LV/h;

    iget-object v1, p0, LV/h;->P:LV/z1;

    iget-object v2, p0, LV/h;->Q:LV/c;

    iget-object v3, p0, LV/h;->O:LV/i;

    invoke-direct {v0, v3, v1, v2, p1}, LV/h;-><init>(LV/i;LV/z1;LV/c;LB4/d;)V

    iput-object p2, v0, LV/h;->N:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LV/h;->M:I

    iget-object v8, p0, LV/h;->O:LV/i;

    const/4 v9, 0x1

    const/4 v10, 0x0

    const/4 v11, 0x0

    if-eqz v1, :cond_1

    if-ne v1, v9, :cond_0

    :try_start_0
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_2

    :catch_0
    move-exception p1

    move-object v11, p1

    goto :goto_1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LV/h;->N:Ljava/lang/Object;

    check-cast p1, LU4/w;

    invoke-interface {p1}, LU4/w;->f()LB4/i;

    move-result-object p1

    invoke-static {p1}, LU4/y;->k(LB4/i;)LU4/Y;

    move-result-object v6

    :try_start_1
    iput-boolean v9, v8, LV/i;->f0:Z

    iget-object p1, v8, LV/i;->X:LV/X0;

    sget-object v1, LT/l0;->I:LT/l0;

    new-instance v12, LV/g;

    iget-object v3, p0, LV/h;->P:LV/z1;

    iget-object v5, p0, LV/h;->Q:LV/c;

    const/4 v7, 0x0

    move-object v2, v12

    move-object v4, v8

    invoke-direct/range {v2 .. v7}, LV/g;-><init>(LV/z1;LV/i;LV/c;LU4/Y;LB4/d;)V

    iput v9, p0, LV/h;->M:I

    invoke-virtual {p1, v1, v12, p0}, LV/X0;->f(LT/l0;LK4/e;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    iget-object p1, v8, LV/i;->a0:LC/f;

    invoke-virtual {p1}, LC/f;->t()V
    :try_end_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    iput-boolean v10, v8, LV/i;->f0:Z

    iget-object p1, v8, LV/i;->a0:LC/f;

    invoke-virtual {p1, v11}, LC/f;->j(Ljava/util/concurrent/CancellationException;)V

    iput-boolean v10, v8, LV/i;->c0:Z

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :goto_1
    :try_start_2
    throw v11
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_2
    iput-boolean v10, v8, LV/i;->f0:Z

    iget-object v0, v8, LV/i;->a0:LC/f;

    invoke-virtual {v0, v11}, LC/f;->j(Ljava/util/concurrent/CancellationException;)V

    iput-boolean v10, v8, LV/i;->c0:Z

    throw p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LV/h;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV/h;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV/h;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
