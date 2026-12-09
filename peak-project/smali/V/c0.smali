.class public final LV/c0;
.super LD4/i;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public K:I

.field public synthetic L:Ljava/lang/Object;

.field public final synthetic M:LB4/i;

.field public final synthetic N:LD4/i;


# direct methods
.method public constructor <init>(LB4/i;LK4/e;LB4/d;)V
    .locals 0

    iput-object p1, p0, LV/c0;->M:LB4/i;

    check-cast p2, LD4/i;

    iput-object p2, p0, LV/c0;->N:LD4/i;

    invoke-direct {p0, p3}, LD4/i;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 3

    new-instance v0, LV/c0;

    iget-object v1, p0, LV/c0;->N:LD4/i;

    iget-object v2, p0, LV/c0;->M:LB4/i;

    invoke-direct {v0, v2, v1, p1}, LV/c0;-><init>(LB4/i;LK4/e;LB4/d;)V

    iput-object p2, v0, LV/c0;->L:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LV/c0;->K:I

    sget-object v2, La1/k;->K:La1/k;

    iget-object v3, p0, LV/c0;->M:LB4/i;

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eqz v1, :cond_4

    if-eq v1, v6, :cond_3

    if-eq v1, v5, :cond_1

    if-ne v1, v4, :cond_0

    iget-object v1, p0, LV/c0;->L:Ljava/lang/Object;

    check-cast v1, La1/F;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    iget-object v1, p0, LV/c0;->L:Ljava/lang/Object;

    check-cast v1, La1/F;

    :try_start_0
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    :goto_0
    move-object p1, v1

    goto :goto_1

    :catch_0
    move-exception p1

    goto :goto_3

    :cond_3
    iget-object v1, p0, LV/c0;->L:Ljava/lang/Object;

    check-cast v1, La1/F;

    :try_start_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :cond_4
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LV/c0;->L:Ljava/lang/Object;

    check-cast p1, La1/F;

    :goto_1
    invoke-static {v3}, LU4/y;->o(LB4/i;)Z

    move-result v1

    if-eqz v1, :cond_7

    :try_start_2
    iget-object v1, p0, LV/c0;->N:LD4/i;

    iput-object p1, p0, LV/c0;->L:Ljava/lang/Object;

    iput v6, p0, LV/c0;->K:I

    invoke-interface {v1, p1, p0}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_2
    .catch Ljava/util/concurrent/CancellationException; {:try_start_2 .. :try_end_2} :catch_1

    if-ne v1, v0, :cond_5

    return-object v0

    :cond_5
    move-object v1, p1

    :goto_2
    :try_start_3
    iput-object v1, p0, LV/c0;->L:Ljava/lang/Object;

    iput v5, p0, LV/c0;->K:I

    invoke-static {v1, v2, p0}, LO3/W3;->a(La1/F;La1/k;LD4/a;)Ljava/lang/Object;

    move-result-object p1
    :try_end_3
    .catch Ljava/util/concurrent/CancellationException; {:try_start_3 .. :try_end_3} :catch_0

    if-ne p1, v0, :cond_2

    return-object v0

    :catch_1
    move-exception v1

    move-object v8, v1

    move-object v1, p1

    move-object p1, v8

    :goto_3
    invoke-static {v3}, LU4/y;->o(LB4/i;)Z

    move-result v7

    if-eqz v7, :cond_6

    iput-object v1, p0, LV/c0;->L:Ljava/lang/Object;

    iput v4, p0, LV/c0;->K:I

    invoke-static {v1, v2, p0}, LO3/W3;->a(La1/F;La1/k;LD4/a;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_6
    throw p1

    :cond_7
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, La1/F;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LV/c0;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV/c0;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV/c0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
