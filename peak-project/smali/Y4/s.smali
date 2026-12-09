.class public final LY4/s;
.super LD4/c;
.source "SourceFile"

# interfaces
.implements LX4/f;


# instance fields
.field public final L:LX4/f;

.field public final M:LB4/i;

.field public final N:I

.field public O:LB4/i;

.field public P:LB4/d;


# direct methods
.method public constructor <init>(LX4/f;LB4/i;)V
    .locals 2

    sget-object v0, LY4/p;->I:LY4/p;

    sget-object v1, LB4/j;->I:LB4/j;

    invoke-direct {p0, v0, v1}, LD4/c;-><init>(LB4/d;LB4/i;)V

    iput-object p1, p0, LY4/s;->L:LX4/f;

    iput-object p2, p0, LY4/s;->M:LB4/i;

    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    sget-object v0, LY4/r;->I:LY4/r;

    invoke-interface {p2, v0, p1}, LB4/i;->s(LK4/e;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    iput p1, p0, LY4/s;->N:I

    return-void
.end method


# virtual methods
.method public final a()LD4/d;
    .locals 2

    iget-object v0, p0, LY4/s;->P:LB4/d;

    instance-of v1, v0, LD4/d;

    if-eqz v1, :cond_0

    check-cast v0, LD4/d;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public final b(Ljava/lang/Object;LB4/d;)Ljava/lang/Object;
    .locals 1

    :try_start_0
    invoke-virtual {p0, p2, p1}, LY4/s;->j(LB4/d;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :catchall_0
    move-exception p1

    new-instance v0, LY4/n;

    invoke-interface {p2}, LB4/d;->q()LB4/i;

    move-result-object p2

    invoke-direct {v0, p2, p1}, LY4/n;-><init>(LB4/i;Ljava/lang/Throwable;)V

    iput-object v0, p0, LY4/s;->O:LB4/i;

    throw p1
.end method

.method public final g()Ljava/lang/StackTraceElement;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-static {p1}, Lx4/i;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, LY4/n;

    invoke-virtual {p0}, LY4/s;->q()LB4/i;

    move-result-object v2

    invoke-direct {v1, v2, v0}, LY4/n;-><init>(LB4/i;Ljava/lang/Throwable;)V

    iput-object v1, p0, LY4/s;->O:LB4/i;

    :cond_0
    iget-object v0, p0, LY4/s;->P:LB4/d;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, LB4/d;->y(Ljava/lang/Object;)V

    :cond_1
    sget-object p1, LC4/a;->I:LC4/a;

    return-object p1
.end method

.method public final j(LB4/d;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-interface {p1}, LB4/d;->q()LB4/i;

    move-result-object v0

    invoke-static {v0}, LU4/y;->g(LB4/i;)V

    iget-object v1, p0, LY4/s;->O:LB4/i;

    if-eq v1, v0, :cond_2

    instance-of v2, v1, LY4/n;

    if-nez v2, :cond_1

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, LH0/m;

    const/4 v3, 0x4

    invoke-direct {v2, v3, p0}, LH0/m;-><init>(ILjava/lang/Object;)V

    invoke-interface {v0, v2, v1}, LB4/i;->s(LK4/e;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    iget v2, p0, LY4/s;->N:I

    if-ne v1, v2, :cond_0

    iput-object v0, p0, LY4/s;->O:LB4/i;

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "Flow invariant is violated:\n\t\tFlow was collected in "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, LY4/s;->M:LB4/i;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ",\n\t\tbut emission happened in "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ".\n\t\tPlease refer to \'flow\' documentation or use \'flowOn\' instead"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    check-cast v1, LY4/n;

    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "\n            Flow exception transparency is violated:\n                Previous \'emit\' call has thrown exception "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v1, LY4/n;->I:Ljava/lang/Throwable;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", but then emission attempt of value \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, "\' has been detected.\n                Emissions from \'catch\' blocks are prohibited in order to avoid unspecified behaviour, \'Flow.catch\' operator can be used instead.\n                For a more detailed explanation, please refer to Flow documentation.\n            "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, LS4/k;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    :goto_0
    iput-object p1, p0, LY4/s;->P:LB4/d;

    sget-object p1, LY4/u;->a:LY4/t;

    iget-object v0, p0, LY4/s;->L:LX4/f;

    const-string v1, "null cannot be cast to non-null type kotlinx.coroutines.flow.FlowCollector<kotlin.Any?>"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v0, p2, p0}, LX4/f;->b(Ljava/lang/Object;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    invoke-static {p1, p2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    const/4 p2, 0x0

    iput-object p2, p0, LY4/s;->P:LB4/d;

    :cond_3
    return-object p1
.end method

.method public final q()LB4/i;
    .locals 1

    iget-object v0, p0, LY4/s;->O:LB4/i;

    if-nez v0, :cond_0

    sget-object v0, LB4/j;->I:LB4/j;

    :cond_0
    return-object v0
.end method
