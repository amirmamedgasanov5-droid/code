.class public final Lc0/f;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public synthetic M:Ljava/lang/Object;

.field public final synthetic N:Lc0/g;

.field public final synthetic O:Lg1/j0;

.field public final synthetic P:LL0/c;

.field public final synthetic Q:LL2/o;


# direct methods
.method public constructor <init>(Lc0/g;Lg1/j0;LL0/c;LL2/o;LB4/d;)V
    .locals 0

    iput-object p1, p0, Lc0/f;->N:Lc0/g;

    iput-object p2, p0, Lc0/f;->O:Lg1/j0;

    iput-object p3, p0, Lc0/f;->P:LL0/c;

    iput-object p4, p0, Lc0/f;->Q:LL2/o;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 7

    new-instance v6, Lc0/f;

    iget-object v3, p0, Lc0/f;->P:LL0/c;

    iget-object v4, p0, Lc0/f;->Q:LL2/o;

    iget-object v2, p0, Lc0/f;->O:Lg1/j0;

    iget-object v1, p0, Lc0/f;->N:Lc0/g;

    move-object v0, v6

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lc0/f;-><init>(Lc0/g;Lg1/j0;LL0/c;LL2/o;LB4/d;)V

    iput-object p2, v6, Lc0/f;->M:Ljava/lang/Object;

    return-object v6
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, Lc0/f;->M:Ljava/lang/Object;

    check-cast p1, LU4/w;

    new-instance v0, Lc0/d;

    iget-object v1, p0, Lc0/f;->O:Lg1/j0;

    iget-object v2, p0, Lc0/f;->P:LL0/c;

    iget-object v3, p0, Lc0/f;->N:Lc0/g;

    const/4 v4, 0x0

    invoke-direct {v0, v3, v1, v2, v4}, Lc0/d;-><init>(Lc0/g;Lg1/j0;LL0/c;LB4/d;)V

    const/4 v1, 0x3

    invoke-static {p1, v4, v4, v0, v1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    new-instance v0, Lc0/e;

    iget-object v2, p0, Lc0/f;->Q:LL2/o;

    invoke-direct {v0, v3, v2, v4}, Lc0/e;-><init>(Lc0/g;LL2/o;LB4/d;)V

    invoke-static {p1, v4, v4, v0, v1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lc0/f;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lc0/f;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lc0/f;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
