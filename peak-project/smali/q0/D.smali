.class public final Lq0/D;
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

    iput-object p1, p0, Lq0/D;->M:LK4/c;

    invoke-direct {p0, p2}, LD4/i;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance v0, Lq0/D;

    iget-object v1, p0, Lq0/D;->M:LK4/c;

    invoke-direct {v0, v1, p1}, Lq0/D;-><init>(LK4/c;LB4/d;)V

    iput-object p2, v0, Lq0/D;->L:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Lq0/D;->K:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lq0/D;->L:Ljava/lang/Object;

    check-cast v1, La1/F;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, Lq0/D;->L:Ljava/lang/Object;

    check-cast p1, La1/F;

    move-object v1, p1

    :goto_0
    sget-object p1, La1/k;->I:La1/k;

    iput-object v1, p0, Lq0/D;->L:Ljava/lang/Object;

    iput v2, p0, Lq0/D;->K:I

    invoke-virtual {v1, p1, p0}, La1/F;->c(La1/k;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_1
    check-cast p1, La1/j;

    invoke-static {p1}, LP3/m0;->d(La1/j;)Z

    move-result p1

    xor-int/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iget-object v3, p0, Lq0/D;->M:LK4/c;

    invoke-interface {v3, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, La1/F;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lq0/D;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lq0/D;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lq0/D;->h(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, LC4/a;->I:LC4/a;

    return-object p1
.end method
