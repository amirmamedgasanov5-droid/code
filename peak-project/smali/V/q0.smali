.class public final LV/q0;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public synthetic N:Ljava/lang/Object;

.field public final synthetic O:LV/u0;


# direct methods
.method public constructor <init>(LV/u0;LB4/d;)V
    .locals 0

    iput-object p1, p0, LV/q0;->O:LV/u0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance v0, LV/q0;

    iget-object v1, p0, LV/q0;->O:LV/u0;

    invoke-direct {v0, v1, p1}, LV/q0;-><init>(LV/u0;LB4/d;)V

    iput-object p2, v0, LV/q0;->N:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LV/q0;->M:I

    iget-object v8, p0, LV/q0;->O:LV/u0;

    const/4 v9, 0x0

    const/4 v10, 0x2

    const/4 v11, 0x1

    if-eqz v1, :cond_3

    if-eq v1, v11, :cond_2

    if-ne v1, v10, :cond_1

    iget-object v1, p0, LV/q0;->N:Ljava/lang/Object;

    check-cast v1, LU4/w;

    :try_start_0
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    move-object p1, v1

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_2

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    iget-object v1, p0, LV/q0;->N:Ljava/lang/Object;

    check-cast v1, LU4/w;

    :try_start_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :cond_3
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LV/q0;->N:Ljava/lang/Object;

    check-cast p1, LU4/w;

    :goto_0
    :try_start_2
    invoke-interface {p1}, LU4/w;->f()LB4/i;

    move-result-object v1

    invoke-static {v1}, LU4/y;->o(LB4/i;)Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, v8, LV/u0;->f:Ljava/lang/Object;

    check-cast v1, LW4/c;

    iput-object p1, p0, LV/q0;->N:Ljava/lang/Object;

    iput v11, p0, LV/q0;->M:I

    invoke-virtual {v1, p0}, LW4/c;->o(LB4/d;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_4

    return-object v0

    :cond_4
    move-object v12, v1

    move-object v1, p1

    move-object p1, v12

    :goto_1
    move-object v4, p1

    check-cast v4, LV/i0;

    iget-object p1, v8, LV/u0;->e:Ljava/lang/Object;

    check-cast p1, LD1/c;

    sget v2, LV/h0;->a:F

    invoke-interface {p1, v2}, LD1/c;->o0(F)F

    move-result v5

    iget-object p1, v8, LV/u0;->e:Ljava/lang/Object;

    check-cast p1, LD1/c;

    sget v2, LV/h0;->b:F

    invoke-interface {p1, v2}, LD1/c;->o0(F)F

    move-result v6

    iget-object p1, v8, LV/u0;->b:Ljava/lang/Object;

    move-object v3, p1

    check-cast v3, LV/X0;

    iput-object v1, p0, LV/q0;->N:Ljava/lang/Object;

    iput v10, p0, LV/q0;->M:I

    move-object v2, v8

    move-object v7, p0

    invoke-static/range {v2 .. v7}, LV/u0;->a(LV/u0;LV/X0;LV/i0;FFLD4/c;)Ljava/lang/Object;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-ne p1, v0, :cond_0

    return-object v0

    :cond_5
    iput-object v9, v8, LV/u0;->g:Ljava/lang/Object;

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :goto_2
    iput-object v9, v8, LV/u0;->g:Ljava/lang/Object;

    throw p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LV/q0;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV/q0;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV/q0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
