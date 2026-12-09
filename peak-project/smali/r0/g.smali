.class public final Lr0/g;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public synthetic N:Ljava/lang/Object;

.field public final synthetic O:LW/i;

.field public final synthetic P:Lr0/a;


# direct methods
.method public constructor <init>(LW/i;Lr0/a;LB4/d;)V
    .locals 0

    iput-object p1, p0, Lr0/g;->O:LW/i;

    iput-object p2, p0, Lr0/g;->P:Lr0/a;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 3

    new-instance v0, Lr0/g;

    iget-object v1, p0, Lr0/g;->O:LW/i;

    iget-object v2, p0, Lr0/g;->P:Lr0/a;

    invoke-direct {v0, v1, v2, p1}, Lr0/g;-><init>(LW/i;Lr0/a;LB4/d;)V

    iput-object p2, v0, Lr0/g;->N:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Lr0/g;->M:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, Lr0/g;->N:Ljava/lang/Object;

    check-cast p1, LU4/w;

    iget-object v1, p0, Lr0/g;->O:LW/i;

    iget-object v1, v1, LW/i;->a:LX4/E;

    new-instance v3, LW/n;

    iget-object v4, p0, Lr0/g;->P:Lr0/a;

    const/4 v5, 0x4

    invoke-direct {v3, v4, v5, p1}, LW/n;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iput v2, p0, Lr0/g;->M:I

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v3, p0}, LX4/E;->k(LX4/E;LX4/f;LB4/d;)V

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lr0/g;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lr0/g;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lr0/g;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
