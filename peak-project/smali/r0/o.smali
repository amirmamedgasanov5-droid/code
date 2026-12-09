.class public final Lr0/o;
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

    iput-object p1, p0, Lr0/o;->N:Lr0/p;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance v0, Lr0/o;

    iget-object v1, p0, Lr0/o;->N:Lr0/p;

    invoke-direct {v0, v1, p1}, Lr0/o;-><init>(Lr0/p;LB4/d;)V

    iput-object p2, v0, Lr0/o;->M:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, Lr0/o;->M:Ljava/lang/Object;

    check-cast p1, LU4/w;

    new-instance v0, Lr0/n;

    iget-object v1, p0, Lr0/o;->N:Lr0/p;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lr0/n;-><init>(Lr0/p;LB4/d;)V

    const/4 v1, 0x3

    invoke-static {p1, v2, v2, v0, v1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lr0/o;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lr0/o;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lr0/o;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
