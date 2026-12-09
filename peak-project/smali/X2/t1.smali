.class public final LX2/t1;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public synthetic N:Ljava/lang/Object;

.field public final synthetic O:LM0/r;


# direct methods
.method public constructor <init>(LM0/r;LB4/d;)V
    .locals 0

    iput-object p1, p0, LX2/t1;->O:LM0/r;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance v0, LX2/t1;

    iget-object v1, p0, LX2/t1;->O:LM0/r;

    invoke-direct {v0, v1, p1}, LX2/t1;-><init>(LM0/r;LB4/d;)V

    iput-object p2, v0, LX2/t1;->N:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    iget-object v0, p0, LX2/t1;->N:Ljava/lang/Object;

    check-cast v0, LU4/w;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, p0, LX2/t1;->M:I

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v3, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iput-object v0, p0, LX2/t1;->N:Ljava/lang/Object;

    iput v3, p0, LX2/t1;->M:I

    const-wide/16 v2, 0x140

    invoke-static {v2, v3, p0}, LU4/y;->f(JLB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_2

    return-object v1

    :cond_2
    :goto_0
    iget-object p1, p0, LX2/t1;->O:LM0/r;

    :try_start_0
    invoke-static {p1}, LM0/r;->b(LM0/r;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    invoke-static {p1}, LP3/g5;->a(Ljava/lang/Throwable;)Lx4/h;

    :goto_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LX2/t1;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LX2/t1;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LX2/t1;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
