.class public final LT/m;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic M:LT/B;


# direct methods
.method public constructor <init>(LT/B;LB4/d;)V
    .locals 0

    iput-object p1, p0, LT/m;->M:LT/B;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 1

    new-instance p2, LT/m;

    iget-object v0, p0, LT/m;->M:LT/B;

    invoke-direct {p2, v0, p1}, LT/m;-><init>(LT/B;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LT/m;->M:LT/B;

    iget-object v0, p1, LT/B;->j0:LW/f;

    if-nez v0, :cond_1

    new-instance v0, LW/f;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iget-object v1, p1, LT/B;->Y:LW/i;

    if-eqz v1, :cond_0

    invoke-virtual {p1}, LH0/p;->Y0()LU4/w;

    move-result-object v2

    new-instance v3, LT/b;

    const/4 v4, 0x0

    invoke-direct {v3, v1, v0, v4}, LT/b;-><init>(LW/i;LW/f;LB4/d;)V

    const/4 v1, 0x3

    invoke-static {v2, v4, v4, v3, v1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    :cond_0
    iput-object v0, p1, LT/B;->j0:LW/f;

    :cond_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LT/m;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LT/m;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LT/m;->h(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p2
.end method
