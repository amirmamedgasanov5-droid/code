.class public final LV/t1;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public synthetic N:Ljava/lang/Object;

.field public final synthetic O:LU4/Y;

.field public final synthetic P:LD4/j;


# direct methods
.method public constructor <init>(LU4/Y;LK4/e;LB4/d;)V
    .locals 0

    iput-object p1, p0, LV/t1;->O:LU4/Y;

    check-cast p2, LD4/j;

    iput-object p2, p0, LV/t1;->P:LD4/j;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 3

    new-instance v0, LV/t1;

    iget-object v1, p0, LV/t1;->P:LD4/j;

    iget-object v2, p0, LV/t1;->O:LU4/Y;

    invoke-direct {v0, v2, v1, p1}, LV/t1;-><init>(LU4/Y;LK4/e;LB4/d;)V

    iput-object p2, v0, LV/t1;->N:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LV/t1;->M:I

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
    iget-object v1, p0, LV/t1;->N:Ljava/lang/Object;

    check-cast v1, LU4/w;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LV/t1;->N:Ljava/lang/Object;

    move-object v1, p1

    check-cast v1, LU4/w;

    iput-object v1, p0, LV/t1;->N:Ljava/lang/Object;

    iput v3, p0, LV/t1;->M:I

    iget-object p1, p0, LV/t1;->O:LU4/Y;

    invoke-interface {p1, p0}, LU4/Y;->k(LD4/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    const/4 p1, 0x0

    iput-object p1, p0, LV/t1;->N:Ljava/lang/Object;

    iput v2, p0, LV/t1;->M:I

    iget-object p1, p0, LV/t1;->P:LD4/j;

    invoke-interface {p1, v1, p0}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    return-object v0

    :cond_4
    :goto_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LV/t1;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV/t1;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV/t1;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
