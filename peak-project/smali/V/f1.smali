.class public final LV/f1;
.super LD4/i;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public K:LU4/o0;

.field public L:I

.field public synthetic M:Ljava/lang/Object;

.field public final synthetic N:LU4/w;

.field public final synthetic O:LD4/j;

.field public final synthetic P:LK4/c;

.field public final synthetic Q:LV/y0;


# direct methods
.method public constructor <init>(LU4/w;LK4/f;LK4/c;LV/y0;LB4/d;)V
    .locals 0

    iput-object p1, p0, LV/f1;->N:LU4/w;

    check-cast p2, LD4/j;

    iput-object p2, p0, LV/f1;->O:LD4/j;

    iput-object p3, p0, LV/f1;->P:LK4/c;

    iput-object p4, p0, LV/f1;->Q:LV/y0;

    invoke-direct {p0, p5}, LD4/i;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 7

    new-instance v6, LV/f1;

    iget-object v3, p0, LV/f1;->P:LK4/c;

    iget-object v4, p0, LV/f1;->Q:LV/y0;

    iget-object v2, p0, LV/f1;->O:LD4/j;

    iget-object v1, p0, LV/f1;->N:LU4/w;

    move-object v0, v6

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, LV/f1;-><init>(LU4/w;LK4/f;LK4/c;LV/y0;LB4/d;)V

    iput-object p2, v6, LV/f1;->M:Ljava/lang/Object;

    return-object v6
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LV/f1;->L:I

    iget-object v2, p0, LV/f1;->Q:LV/y0;

    const/4 v3, 0x0

    const/4 v4, 0x1

    iget-object v5, p0, LV/f1;->N:LU4/w;

    const/4 v6, 0x2

    if-eqz v1, :cond_2

    if-eq v1, v4, :cond_1

    if-ne v1, v6, :cond_0

    iget-object v0, p0, LV/f1;->M:Ljava/lang/Object;

    check-cast v0, LU4/Y;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    iget-object v1, p0, LV/f1;->K:LU4/o0;

    iget-object v4, p0, LV/f1;->M:Ljava/lang/Object;

    check-cast v4, La1/F;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LV/f1;->M:Ljava/lang/Object;

    check-cast p1, La1/F;

    sget-object v1, LV/x1;->a:LV/U;

    sget-object v1, LU4/x;->L:LU4/x;

    new-instance v7, LV/e1;

    invoke-direct {v7, v2, v3}, LV/e1;-><init>(LV/y0;LB4/d;)V

    invoke-static {v5, v3, v1, v7, v4}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    move-result-object v1

    iput-object p1, p0, LV/f1;->M:Ljava/lang/Object;

    iput-object v1, p0, LV/f1;->K:LU4/o0;

    iput v4, p0, LV/f1;->L:I

    const/4 v4, 0x3

    invoke-static {p1, p0, v4}, LV/x1;->c(La1/F;LB4/d;I)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v0, :cond_3

    return-object v0

    :cond_3
    move-object v9, v4

    move-object v4, p1

    move-object p1, v9

    :goto_0
    check-cast p1, La1/r;

    invoke-virtual {p1}, La1/r;->a()V

    sget-object v7, LV/x1;->a:LV/U;

    iget-object v8, p0, LV/f1;->O:LD4/j;

    if-eq v8, v7, :cond_4

    new-instance v7, LV/b1;

    invoke-direct {v7, v8, v2, p1, v3}, LV/b1;-><init>(LK4/f;LV/y0;La1/r;LB4/d;)V

    invoke-static {v5, v1, v7}, LV/x1;->f(LU4/w;LU4/Y;LK4/e;)LU4/o0;

    :cond_4
    iput-object v1, p0, LV/f1;->M:Ljava/lang/Object;

    iput-object v3, p0, LV/f1;->K:LU4/o0;

    iput v6, p0, LV/f1;->L:I

    sget-object p1, La1/k;->J:La1/k;

    invoke-static {v4, p1, p0}, LV/x1;->h(La1/F;La1/k;LD4/a;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_5

    return-object v0

    :cond_5
    move-object v0, v1

    :goto_1
    check-cast p1, La1/r;

    if-nez p1, :cond_6

    new-instance p1, LV/c1;

    invoke-direct {p1, v2, v3}, LV/c1;-><init>(LV/y0;LB4/d;)V

    invoke-static {v5, v0, p1}, LV/x1;->f(LU4/w;LU4/Y;LK4/e;)LU4/o0;

    goto :goto_2

    :cond_6
    invoke-virtual {p1}, La1/r;->a()V

    new-instance v1, LV/d1;

    invoke-direct {v1, v2, v3}, LV/d1;-><init>(LV/y0;LB4/d;)V

    invoke-static {v5, v0, v1}, LV/x1;->f(LU4/w;LU4/Y;LK4/e;)LU4/o0;

    iget-object v0, p0, LV/f1;->P:LK4/c;

    new-instance v1, LN0/b;

    iget-wide v2, p1, La1/r;->c:J

    invoke-direct {v1, v2, v3}, LN0/b;-><init>(J)V

    invoke-interface {v0, v1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_2
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, La1/F;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LV/f1;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV/f1;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV/f1;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
