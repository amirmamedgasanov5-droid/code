.class public final LX2/k;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic M:LL2/j;

.field public final synthetic N:LX2/Y;

.field public final synthetic O:Lv0/Y;

.field public final synthetic P:Lv0/Y;


# direct methods
.method public constructor <init>(LL2/j;LX2/Y;Lv0/Y;Lv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LX2/k;->M:LL2/j;

    iput-object p2, p0, LX2/k;->N:LX2/Y;

    iput-object p3, p0, LX2/k;->O:Lv0/Y;

    iput-object p4, p0, LX2/k;->P:Lv0/Y;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 6

    new-instance p2, LX2/k;

    iget-object v3, p0, LX2/k;->O:Lv0/Y;

    iget-object v4, p0, LX2/k;->P:Lv0/Y;

    iget-object v1, p0, LX2/k;->M:LL2/j;

    iget-object v2, p0, LX2/k;->N:LX2/Y;

    move-object v0, p2

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, LX2/k;-><init>(LL2/j;LX2/Y;Lv0/Y;Lv0/Y;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LX2/k;->O:Lv0/Y;

    invoke-static {p1}, LX2/q;->d(Lv0/Y;)I

    move-result p1

    if-lez p1, :cond_0

    iget-object p1, p0, LX2/k;->M:LL2/j;

    invoke-virtual {p1}, LL2/j;->b()V

    iget-object p1, p0, LX2/k;->N:LX2/Y;

    iget-boolean p1, p1, LX2/Y;->d:Z

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iget-object v0, p0, LX2/k;->P:Lv0/Y;

    invoke-interface {v0, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LX2/k;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LX2/k;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LX2/k;->h(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p2
.end method
