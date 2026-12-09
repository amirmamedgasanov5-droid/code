.class public final LW2/r;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:LW2/b;

.field public final synthetic O:LL2/j;

.field public final synthetic P:LW2/d;


# direct methods
.method public constructor <init>(LW2/b;LL2/j;LW2/d;LB4/d;)V
    .locals 0

    iput-object p1, p0, LW2/r;->N:LW2/b;

    iput-object p2, p0, LW2/r;->O:LL2/j;

    iput-object p3, p0, LW2/r;->P:LW2/d;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 3

    new-instance p2, LW2/r;

    iget-object v0, p0, LW2/r;->O:LL2/j;

    iget-object v1, p0, LW2/r;->P:LW2/d;

    iget-object v2, p0, LW2/r;->N:LW2/b;

    invoke-direct {p2, v2, v0, v1, p1}, LW2/r;-><init>(LW2/b;LL2/j;LW2/d;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LW2/r;->M:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LW2/r;->N:LW2/b;

    if-eqz p1, :cond_4

    iget-object p1, p1, LW2/b;->b:LW2/e;

    sget-object v1, LW2/e;->J:LW2/e;

    iget-object v3, p0, LW2/r;->O:LL2/j;

    if-ne p1, v1, :cond_2

    invoke-virtual {v3}, LL2/j;->f()V

    goto :goto_0

    :cond_2
    invoke-virtual {v3}, LL2/j;->b()V

    :goto_0
    iput v2, p0, LW2/r;->M:I

    const-wide/16 v1, 0x1194

    invoke-static {v1, v2, p0}, LU4/y;->f(JLB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_1
    iget-object p1, p0, LW2/r;->P:LW2/d;

    iget-object p1, p1, LW2/d;->c:Lv0/g0;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    :cond_4
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LW2/r;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LW2/r;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LW2/r;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
