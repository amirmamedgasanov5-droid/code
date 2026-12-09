.class public final LX2/C;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic M:LL2/j;

.field public final synthetic N:Lv0/Y;


# direct methods
.method public constructor <init>(LL2/j;Lv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LX2/C;->M:LL2/j;

    iput-object p2, p0, LX2/C;->N:Lv0/Y;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance p2, LX2/C;

    iget-object v0, p0, LX2/C;->M:LL2/j;

    iget-object v1, p0, LX2/C;->N:Lv0/Y;

    invoke-direct {p2, v0, v1, p1}, LX2/C;-><init>(LL2/j;Lv0/Y;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LX2/C;->N:Lv0/Y;

    invoke-static {p1}, LX2/r;->d(Lv0/Y;)I

    move-result p1

    if-lez p1, :cond_0

    iget-object p1, p0, LX2/C;->M:LL2/j;

    invoke-virtual {p1}, LL2/j;->b()V

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LX2/C;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LX2/C;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LX2/C;->h(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p2
.end method
