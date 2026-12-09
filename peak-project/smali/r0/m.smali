.class public final Lr0/m;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public synthetic M:Ljava/lang/Object;

.field public final synthetic N:Lr0/p;


# direct methods
.method public constructor <init>(Lr0/p;LB4/d;)V
    .locals 0

    iput-object p1, p0, Lr0/m;->N:Lr0/p;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance v0, Lr0/m;

    iget-object v1, p0, Lr0/m;->N:Lr0/p;

    invoke-direct {v0, v1, p1}, Lr0/m;-><init>(Lr0/p;LB4/d;)V

    iput-object p2, v0, Lr0/m;->M:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, Lr0/m;->M:Ljava/lang/Object;

    check-cast p1, LU4/w;

    new-instance v0, Lr0/j;

    iget-object v1, p0, Lr0/m;->N:Lr0/p;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lr0/j;-><init>(Lr0/p;LB4/d;)V

    const/4 v3, 0x3

    invoke-static {p1, v2, v2, v0, v3}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    new-instance v0, Lr0/k;

    invoke-direct {v0, v1, v2}, Lr0/k;-><init>(Lr0/p;LB4/d;)V

    invoke-static {p1, v2, v2, v0, v3}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    new-instance v0, Lr0/l;

    invoke-direct {v0, v1, v2}, Lr0/l;-><init>(Lr0/p;LB4/d;)V

    invoke-static {p1, v2, v2, v0, v3}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lr0/m;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lr0/m;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lr0/m;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
