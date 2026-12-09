.class public final Lh1/Q;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public synthetic N:Ljava/lang/Object;

.field public final synthetic O:Lh1/S;


# direct methods
.method public constructor <init>(Lh1/S;LB4/d;)V
    .locals 0

    iput-object p1, p0, Lh1/Q;->O:Lh1/S;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance v0, Lh1/Q;

    iget-object v1, p0, Lh1/Q;->O:Lh1/S;

    invoke-direct {v0, v1, p1}, Lh1/Q;-><init>(Lh1/S;LB4/d;)V

    iput-object p2, v0, Lh1/Q;->N:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Lh1/Q;->M:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-eq v1, v2, :cond_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_0
    iget-object v0, p0, Lh1/Q;->N:Ljava/lang/Object;

    check-cast v0, Lh1/x0;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, Lh1/Q;->N:Ljava/lang/Object;

    check-cast p1, Lh1/x0;

    iput-object p1, p0, Lh1/Q;->N:Ljava/lang/Object;

    iget-object v1, p0, Lh1/Q;->O:Lh1/S;

    iput v2, p0, Lh1/Q;->M:I

    new-instance v3, LU4/g;

    invoke-static {p0}, LO3/v;->b(LB4/d;)LB4/d;

    move-result-object v4

    invoke-direct {v3, v2, v4}, LU4/g;-><init>(ILB4/d;)V

    invoke-virtual {v3}, LU4/g;->p()V

    iget-object v2, v1, Lh1/S;->J:Lw1/v;

    iget-object v4, v2, Lw1/v;->a:Lw1/p;

    invoke-interface {v4}, Lw1/p;->g()V

    new-instance v5, Lw1/B;

    invoke-direct {v5, v2, v4}, Lw1/B;-><init>(Lw1/v;Lw1/p;)V

    iget-object v2, v2, Lw1/v;->b:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v2, v5}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    new-instance v2, LG1/d;

    const/16 v4, 0xb

    invoke-direct {v2, p1, v4, v1}, LG1/d;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v3, v2}, LU4/g;->s(LK4/c;)V

    invoke-virtual {v3}, LU4/g;->o()Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lh1/x0;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lh1/Q;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lh1/Q;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lh1/Q;->h(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, LC4/a;->I:LC4/a;

    return-object p1
.end method
