.class public final Ls0/V;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public synthetic N:Ljava/lang/Object;

.field public final synthetic O:Ls0/Y;


# direct methods
.method public constructor <init>(Ls0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, Ls0/V;->O:Ls0/Y;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance v0, Ls0/V;

    iget-object v1, p0, Ls0/V;->O:Ls0/Y;

    invoke-direct {v0, v1, p1}, Ls0/V;-><init>(Ls0/Y;LB4/d;)V

    iput-object p2, v0, Ls0/V;->N:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Ls0/V;->M:I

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

    iget-object p1, p0, Ls0/V;->N:Ljava/lang/Object;

    move-object v3, p1

    check-cast v3, La1/u;

    new-instance v5, Ls0/U;

    iget-object p1, p0, Ls0/V;->O:Ls0/Y;

    const/4 v1, 0x0

    invoke-direct {v5, p1, v1}, Ls0/U;-><init>(Ls0/Y;LB4/d;)V

    new-instance v6, Ls0/Q;

    const/4 v1, 0x2

    invoke-direct {v6, p1, v1}, Ls0/Q;-><init>(Ls0/Y;I)V

    iput v2, p0, Ls0/V;->M:I

    const/4 v4, 0x0

    const/4 v8, 0x3

    move-object v7, p0

    invoke-static/range {v3 .. v8}, LV/x1;->d(La1/u;LM2/a;LK4/f;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, La1/u;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Ls0/V;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Ls0/V;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Ls0/V;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
