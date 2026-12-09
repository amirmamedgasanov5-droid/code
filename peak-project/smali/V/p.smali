.class public final LV/p;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:LV/r;

.field public final synthetic O:LT/l0;

.field public final synthetic P:LK4/e;


# direct methods
.method public constructor <init>(LV/r;LT/l0;LK4/e;LB4/d;)V
    .locals 0

    iput-object p1, p0, LV/p;->N:LV/r;

    iput-object p2, p0, LV/p;->O:LT/l0;

    iput-object p3, p0, LV/p;->P:LK4/e;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 3

    new-instance p2, LV/p;

    iget-object v0, p0, LV/p;->O:LT/l0;

    iget-object v1, p0, LV/p;->P:LK4/e;

    iget-object v2, p0, LV/p;->N:LV/r;

    invoke-direct {p2, v2, v0, v1, p1}, LV/p;-><init>(LV/r;LT/l0;LK4/e;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LV/p;->M:I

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

    iget-object p1, p0, LV/p;->N:LV/r;

    iget-object v5, p1, LV/r;->c:LT/q0;

    iget-object v7, p1, LV/r;->b:LV/q;

    new-instance v6, LV/o;

    iget-object v1, p0, LV/p;->P:LK4/e;

    const/4 v3, 0x0

    invoke-direct {v6, p1, v1, v3}, LV/o;-><init>(LV/r;LK4/e;LB4/d;)V

    iput v2, p0, LV/p;->M:I

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p1, LT/p0;

    const/4 v8, 0x0

    iget-object v4, p0, LV/p;->O:LT/l0;

    move-object v3, p1

    invoke-direct/range {v3 .. v8}, LT/p0;-><init>(LT/l0;LT/q0;LK4/e;Ljava/lang/Object;LB4/d;)V

    invoke-static {p1, p0}, LU4/y;->e(LK4/e;LB4/d;)Ljava/lang/Object;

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

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LV/p;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV/p;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV/p;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
