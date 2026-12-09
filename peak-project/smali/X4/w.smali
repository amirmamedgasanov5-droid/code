.class public final LX4/w;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public synthetic N:Ljava/lang/Object;

.field public final synthetic O:LX4/e;

.field public final synthetic P:LX4/P;

.field public final synthetic Q:Ljava/lang/Float;


# direct methods
.method public constructor <init>(LX4/e;LX4/P;Ljava/lang/Float;LB4/d;)V
    .locals 0

    iput-object p1, p0, LX4/w;->O:LX4/e;

    iput-object p2, p0, LX4/w;->P:LX4/P;

    iput-object p3, p0, LX4/w;->Q:Ljava/lang/Float;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 4

    new-instance v0, LX4/w;

    iget-object v1, p0, LX4/w;->P:LX4/P;

    iget-object v2, p0, LX4/w;->Q:Ljava/lang/Float;

    iget-object v3, p0, LX4/w;->O:LX4/e;

    invoke-direct {v0, v3, v1, v2, p1}, LX4/w;-><init>(LX4/e;LX4/P;Ljava/lang/Float;LB4/d;)V

    iput-object p2, v0, LX4/w;->N:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LX4/w;->M:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LX4/w;->N:Ljava/lang/Object;

    check-cast p1, LX4/H;

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    iget-object v1, p0, LX4/w;->P:LX4/P;

    if-eqz p1, :cond_4

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2

    goto :goto_0

    :cond_2
    sget-object p1, LX4/F;->a:LZ4/u;

    iget-object v0, p0, LX4/w;->Q:Ljava/lang/Float;

    if-eq v0, p1, :cond_3

    const/4 p1, 0x0

    invoke-virtual {v1, p1, v0}, LX4/P;->j(Ljava/lang/Object;Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "MutableStateFlow.resetReplayCache is not supported"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4
    iput v2, p0, LX4/w;->M:I

    iget-object p1, p0, LX4/w;->O:LX4/e;

    invoke-interface {p1, v1, p0}, LX4/e;->c(LX4/f;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_5

    return-object v0

    :cond_5
    :goto_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LX4/H;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LX4/w;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LX4/w;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LX4/w;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
