.class public final Lj0/b;
.super LD4/i;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public K:I

.field public synthetic L:Ljava/lang/Object;

.field public final synthetic M:LK4/c;


# direct methods
.method public constructor <init>(LK4/c;LB4/d;)V
    .locals 0

    iput-object p1, p0, Lj0/b;->M:LK4/c;

    invoke-direct {p0, p2}, LD4/i;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance v0, Lj0/b;

    iget-object v1, p0, Lj0/b;->M:LK4/c;

    invoke-direct {v0, v1, p1}, Lj0/b;-><init>(LK4/c;LB4/d;)V

    iput-object p2, v0, Lj0/b;->L:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Lj0/b;->K:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    iget-object v1, p0, Lj0/b;->L:Ljava/lang/Object;

    check-cast v1, La1/F;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, Lj0/b;->L:Ljava/lang/Object;

    move-object v1, p1

    check-cast v1, La1/F;

    iput-object v1, p0, Lj0/b;->L:Ljava/lang/Object;

    iput v3, p0, Lj0/b;->K:I

    invoke-static {v1, p0}, LO3/K4;->a(La1/F;LD4/a;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    check-cast p1, La1/r;

    invoke-virtual {p1}, La1/r;->a()V

    new-instance v3, LN0/b;

    iget-wide v4, p1, La1/r;->c:J

    invoke-direct {v3, v4, v5}, LN0/b;-><init>(J)V

    iget-object p1, p0, Lj0/b;->M:LK4/c;

    invoke-interface {p1, v3}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x0

    iput-object p1, p0, Lj0/b;->L:Ljava/lang/Object;

    iput v2, p0, Lj0/b;->K:I

    sget-object p1, La1/k;->J:La1/k;

    invoke-static {v1, p1, p0}, LV/x1;->h(La1/F;La1/k;LD4/a;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    return-object v0

    :cond_4
    :goto_1
    check-cast p1, La1/r;

    if-eqz p1, :cond_5

    invoke-virtual {p1}, La1/r;->a()V

    :cond_5
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, La1/F;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lj0/b;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lj0/b;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lj0/b;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
