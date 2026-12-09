.class public final LT/K;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:LW/i;

.field public final synthetic O:LW/h;

.field public final synthetic P:LU4/G;


# direct methods
.method public constructor <init>(LW/i;LW/h;LU4/G;LB4/d;)V
    .locals 0

    iput-object p1, p0, LT/K;->N:LW/i;

    iput-object p2, p0, LT/K;->O:LW/h;

    iput-object p3, p0, LT/K;->P:LU4/G;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 3

    new-instance p2, LT/K;

    iget-object v0, p0, LT/K;->O:LW/h;

    iget-object v1, p0, LT/K;->P:LU4/G;

    iget-object v2, p0, LT/K;->N:LW/i;

    invoke-direct {p2, v2, v0, v1, p1}, LT/K;-><init>(LW/i;LW/h;LU4/G;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LT/K;->M:I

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

    iput v2, p0, LT/K;->M:I

    iget-object p1, p0, LT/K;->O:LW/h;

    iget-object v1, p0, LT/K;->N:LW/i;

    invoke-virtual {v1, p1, p0}, LW/i;->a(LW/h;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    iget-object p1, p0, LT/K;->P:LU4/G;

    if-eqz p1, :cond_3

    invoke-interface {p1}, LU4/G;->a()V

    :cond_3
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LT/K;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LT/K;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LT/K;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
