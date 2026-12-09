.class public final LT/n;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic M:LT/B;


# direct methods
.method public constructor <init>(LT/B;LB4/d;)V
    .locals 0

    iput-object p1, p0, LT/n;->M:LT/B;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 1

    new-instance p2, LT/n;

    iget-object v0, p0, LT/n;->M:LT/B;

    invoke-direct {p2, v0, p1}, LT/n;-><init>(LT/B;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LT/n;->M:LT/B;

    iget-object v0, p1, LT/B;->j0:LW/f;

    if-eqz v0, :cond_1

    new-instance v1, LW/g;

    invoke-direct {v1, v0}, LW/g;-><init>(LW/f;)V

    iget-object v0, p1, LT/B;->Y:LW/i;

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, LH0/p;->Y0()LU4/w;

    move-result-object v3

    new-instance v4, LT/c;

    invoke-direct {v4, v0, v1, v2}, LT/c;-><init>(LW/i;LW/g;LB4/d;)V

    const/4 v0, 0x3

    invoke-static {v3, v2, v2, v4, v0}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    :cond_0
    iput-object v2, p1, LT/B;->j0:LW/f;

    :cond_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LT/n;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LT/n;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LT/n;->h(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p2
.end method
