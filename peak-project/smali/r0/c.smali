.class public final Lr0/c;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:Lr0/p;

.field public final synthetic O:Lr0/d;

.field public final synthetic P:LW/k;


# direct methods
.method public constructor <init>(Lr0/p;Lr0/d;LW/k;LB4/d;)V
    .locals 0

    iput-object p1, p0, Lr0/c;->N:Lr0/p;

    iput-object p2, p0, Lr0/c;->O:Lr0/d;

    iput-object p3, p0, Lr0/c;->P:LW/k;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 3

    new-instance p2, Lr0/c;

    iget-object v0, p0, Lr0/c;->O:Lr0/d;

    iget-object v1, p0, Lr0/c;->P:LW/k;

    iget-object v2, p0, Lr0/c;->N:Lr0/p;

    invoke-direct {p2, v2, v0, v1, p1}, Lr0/c;-><init>(Lr0/p;Lr0/d;LW/k;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Lr0/c;->M:I

    iget-object v2, p0, Lr0/c;->P:LW/k;

    const/4 v3, 0x1

    iget-object v4, p0, Lr0/c;->O:Lr0/d;

    if-eqz v1, :cond_1

    if-ne v1, v3, :cond_0

    :try_start_0
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    :try_start_1
    iget-object p1, p0, Lr0/c;->N:Lr0/p;

    iput v3, p0, Lr0/c;->M:I

    invoke-virtual {p1, p0}, Lr0/p;->a(LD4/c;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    iget-object p1, v4, Lr0/d;->g0:LO/L;

    invoke-virtual {p1, v2}, LO/L;->k(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v4}, Lg1/f;->m(Lg1/p;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :goto_1
    iget-object v0, v4, Lr0/d;->g0:LO/L;

    invoke-virtual {v0, v2}, LO/L;->k(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v4}, Lg1/f;->m(Lg1/p;)V

    throw p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lr0/c;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lr0/c;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lr0/c;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
