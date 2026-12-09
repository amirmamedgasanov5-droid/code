.class public final Ly2/l;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic M:Lv0/Y;

.field public final synthetic N:Ly2/p;

.field public final synthetic O:LF0/v;


# direct methods
.method public constructor <init>(Lv0/Y;Ly2/p;LF0/v;LB4/d;)V
    .locals 0

    iput-object p1, p0, Ly2/l;->M:Lv0/Y;

    iput-object p2, p0, Ly2/l;->N:Ly2/p;

    iput-object p3, p0, Ly2/l;->O:LF0/v;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 3

    new-instance p2, Ly2/l;

    iget-object v0, p0, Ly2/l;->N:Ly2/p;

    iget-object v1, p0, Ly2/l;->M:Lv0/Y;

    iget-object v2, p0, Ly2/l;->O:LF0/v;

    invoke-direct {p2, v1, v0, v2, p1}, Ly2/l;-><init>(Lv0/Y;Ly2/p;LF0/v;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, Ly2/l;->M:Lv0/Y;

    invoke-interface {p1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    check-cast p1, Ljava/lang/Iterable;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lx2/k;

    iget-object v1, p0, Ly2/l;->N:Ly2/p;

    invoke-virtual {v1}, Lx2/M;->b()Lx2/m;

    move-result-object v2

    iget-object v2, v2, Lx2/m;->e:LX4/A;

    iget-object v2, v2, LX4/A;->I:LX4/z;

    check-cast v2, LX4/P;

    invoke-virtual {v2}, LX4/P;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v2, p0, Ly2/l;->O:LF0/v;

    invoke-virtual {v2, v0}, LF0/v;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {v1}, Lx2/M;->b()Lx2/m;

    move-result-object v1

    invoke-virtual {v1, v0}, Lx2/m;->b(Lx2/k;)V

    goto :goto_0

    :cond_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Ly2/l;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Ly2/l;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Ly2/l;->h(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p2
.end method
