.class public final LY4/d;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public synthetic N:Ljava/lang/Object;

.field public final synthetic O:LX4/f;

.field public final synthetic P:LY4/f;


# direct methods
.method public constructor <init>(LX4/f;LY4/f;LB4/d;)V
    .locals 0

    iput-object p1, p0, LY4/d;->O:LX4/f;

    iput-object p2, p0, LY4/d;->P:LY4/f;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 3

    new-instance v0, LY4/d;

    iget-object v1, p0, LY4/d;->O:LX4/f;

    iget-object v2, p0, LY4/d;->P:LY4/f;

    invoke-direct {v0, v1, v2, p1}, LY4/d;-><init>(LX4/f;LY4/f;LB4/d;)V

    iput-object p2, v0, LY4/d;->N:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LY4/d;->M:I

    sget-object v2, Lx4/n;->a:Lx4/n;

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v3, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LY4/d;->N:Ljava/lang/Object;

    check-cast p1, LU4/w;

    iget-object v1, p0, LY4/d;->P:LY4/f;

    invoke-virtual {v1, p1}, LY4/f;->g(LU4/w;)LW4/p;

    move-result-object p1

    iput v3, p0, LY4/d;->M:I

    iget-object v1, p0, LY4/d;->O:LX4/f;

    invoke-static {v1, p1, v3, p0}, LX4/F;->f(LX4/f;LW4/p;ZLB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    goto :goto_0

    :cond_2
    move-object p1, v2

    :goto_0
    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_1
    return-object v2
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LY4/d;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LY4/d;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LY4/d;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
