.class public final LR/A0;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:Lc5/a;

.field public N:LR/f0;

.field public O:I

.field public final synthetic P:LR/f0;


# direct methods
.method public constructor <init>(LR/f0;LB4/d;)V
    .locals 0

    iput-object p1, p0, LR/A0;->P:LR/f0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 1

    new-instance p2, LR/A0;

    iget-object v0, p0, LR/A0;->P:LR/f0;

    invoke-direct {p2, v0, p1}, LR/A0;-><init>(LR/f0;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LR/A0;->O:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v0, p0, LR/A0;->N:LR/f0;

    iget-object v1, p0, LR/A0;->M:Lc5/a;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LR/A0;->P:LR/f0;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, LR/C0;->b:Ljava/lang/Object;

    invoke-interface {v1}, Lx4/d;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LF0/z;

    sget-object v4, LR/C0;->a:LN2/p;

    iget-object v5, p1, LR/f0;->O:LA2/e;

    invoke-virtual {v1, p1, v4, v5}, LF0/z;->d(Ljava/lang/Object;LK4/c;LK4/a;)V

    iget-object v1, p1, LR/f0;->R:Lc5/d;

    iput-object v1, p0, LR/A0;->M:Lc5/a;

    iput-object p1, p0, LR/A0;->N:LR/f0;

    iput v2, p0, LR/A0;->O:I

    invoke-virtual {v1, v3, p0}, Lc5/d;->d(Ljava/lang/Object;LD4/c;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v0, :cond_2

    return-object v0

    :cond_2
    move-object v0, p1

    :goto_0
    :try_start_0
    iget-object p1, v0, LR/f0;->J:Lv0/g0;

    invoke-virtual {p1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v0, LR/f0;->L:Ljava/lang/Object;

    iget-object p1, v0, LR/f0;->Q:LU4/g;

    if-eqz p1, :cond_3

    iget-object v2, v0, LR/f0;->J:Lv0/g0;

    invoke-virtual {v2}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p1, v2}, LU4/g;->y(Ljava/lang/Object;)V

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_2

    :cond_3
    :goto_1
    iput-object v3, v0, LR/f0;->Q:LU4/g;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    check-cast v1, Lc5/d;

    invoke-virtual {v1, v3}, Lc5/d;->f(Ljava/lang/Object;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :goto_2
    check-cast v1, Lc5/d;

    invoke-virtual {v1, v3}, Lc5/d;->f(Ljava/lang/Object;)V

    throw p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LR/A0;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LR/A0;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LR/A0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
