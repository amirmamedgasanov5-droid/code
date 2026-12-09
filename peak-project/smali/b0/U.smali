.class public final Lb0/U;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:Lb0/V;

.field public final synthetic O:I


# direct methods
.method public constructor <init>(Lb0/V;ILB4/d;)V
    .locals 0

    iput-object p1, p0, Lb0/U;->N:Lb0/V;

    iput p2, p0, Lb0/U;->O:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance p2, Lb0/U;

    iget-object v0, p0, Lb0/U;->N:Lb0/V;

    iget v1, p0, Lb0/U;->O:I

    invoke-direct {p2, v0, v1, p1}, Lb0/U;-><init>(Lb0/V;ILB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Lb0/U;->M:I

    sget-object v2, Lx4/n;->a:Lx4/n;

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v3, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_2

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, Lb0/U;->N:Lb0/V;

    iget-object p1, p1, Lb0/V;->X:La0/d;

    iput v3, p0, Lb0/U;->M:I

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, La0/s;->x:Lo0/p;

    iget-object p1, p1, La0/d;->a:La0/s;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, La0/r;

    const/4 v3, 0x0

    iget v4, p0, Lb0/U;->O:I

    const/4 v5, 0x0

    invoke-direct {v1, p1, v4, v3, v5}, La0/r;-><init>(La0/s;IILB4/d;)V

    sget-object v3, LT/l0;->I:LT/l0;

    invoke-virtual {p1, v3, v1, p0}, La0/s;->d(LT/l0;LK4/e;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    goto :goto_0

    :cond_2
    move-object p1, v2

    :goto_0
    if-ne p1, v0, :cond_3

    goto :goto_1

    :cond_3
    move-object p1, v2

    :goto_1
    if-ne p1, v0, :cond_4

    return-object v0

    :cond_4
    :goto_2
    return-object v2
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lb0/U;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lb0/U;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lb0/U;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
