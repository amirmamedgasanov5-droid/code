.class public final Ls0/d;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:LW/i;

.field public final synthetic O:LF0/v;


# direct methods
.method public constructor <init>(LW/i;LF0/v;LB4/d;)V
    .locals 0

    iput-object p1, p0, Ls0/d;->N:LW/i;

    iput-object p2, p0, Ls0/d;->O:LF0/v;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance p2, Ls0/d;

    iget-object v0, p0, Ls0/d;->N:LW/i;

    iget-object v1, p0, Ls0/d;->O:LF0/v;

    invoke-direct {p2, v0, v1, p1}, Ls0/d;-><init>(LW/i;LF0/v;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Ls0/d;->M:I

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

    iget-object p1, p0, Ls0/d;->N:LW/i;

    iget-object p1, p1, LW/i;->a:LX4/E;

    new-instance v1, Ls0/c;

    iget-object v3, p0, Ls0/d;->O:LF0/v;

    const/4 v4, 0x0

    invoke-direct {v1, v3, v4}, Ls0/c;-><init>(LF0/v;I)V

    iput v2, p0, Ls0/d;->M:I

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v1, p0}, LX4/E;->k(LX4/E;LX4/f;LB4/d;)V

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Ls0/d;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Ls0/d;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Ls0/d;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
