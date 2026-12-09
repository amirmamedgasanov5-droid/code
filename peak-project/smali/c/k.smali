.class public final Lc/k;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:Lkotlin/jvm/internal/q;

.field public N:I

.field public final synthetic O:Lc/l;

.field public final synthetic P:LK4/e;

.field public final synthetic Q:LT3/h;


# direct methods
.method public constructor <init>(Lc/l;LK4/e;LT3/h;LB4/d;)V
    .locals 0

    iput-object p1, p0, Lc/k;->O:Lc/l;

    iput-object p2, p0, Lc/k;->P:LK4/e;

    iput-object p3, p0, Lc/k;->Q:LT3/h;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 3

    new-instance p2, Lc/k;

    iget-object v0, p0, Lc/k;->O:Lc/l;

    iget-object v1, p0, Lc/k;->P:LK4/e;

    iget-object v2, p0, Lc/k;->Q:LT3/h;

    invoke-direct {p2, v0, v1, v2, p1}, Lc/k;-><init>(Lc/l;LK4/e;LT3/h;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Lc/k;->N:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v0, p0, Lc/k;->M:Lkotlin/jvm/internal/q;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, Lc/k;->O:Lc/l;

    iget-boolean p1, p1, Lb/v;->a:Z

    if-eqz p1, :cond_4

    new-instance p1, Lkotlin/jvm/internal/q;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iget-object v1, p0, Lc/k;->Q:LT3/h;

    iget-object v1, v1, LT3/h;->K:Ljava/lang/Object;

    check-cast v1, LW4/c;

    new-instance v3, LX4/b;

    invoke-direct {v3, v1, v2}, LX4/b;-><init>(LW4/c;Z)V

    new-instance v1, Lc/j;

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct {v1, p1, v4, v5}, Lc/j;-><init>(Ljava/lang/Object;LB4/d;I)V

    new-instance v4, LX4/k;

    invoke-direct {v4, v3, v1}, LX4/k;-><init>(LX4/b;Lc/j;)V

    iput-object p1, p0, Lc/k;->M:Lkotlin/jvm/internal/q;

    iput v2, p0, Lc/k;->N:I

    iget-object v1, p0, Lc/k;->P:LK4/e;

    invoke-interface {v1, v4, p0}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_2

    return-object v0

    :cond_2
    move-object v0, p1

    :goto_0
    iget-boolean p1, v0, Lkotlin/jvm/internal/q;->I:Z

    if-eqz p1, :cond_3

    goto :goto_1

    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "You must collect the progress flow"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4
    :goto_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lc/k;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lc/k;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lc/k;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
