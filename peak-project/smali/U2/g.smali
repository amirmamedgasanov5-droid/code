.class public final LU2/g;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic M:Ljava/lang/Integer;

.field public final synthetic N:LK4/a;

.field public final synthetic O:Lv0/d0;


# direct methods
.method public constructor <init>(Ljava/lang/Integer;LK4/a;Lv0/d0;LB4/d;)V
    .locals 0

    iput-object p1, p0, LU2/g;->M:Ljava/lang/Integer;

    iput-object p2, p0, LU2/g;->N:LK4/a;

    iput-object p3, p0, LU2/g;->O:Lv0/d0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 3

    new-instance p2, LU2/g;

    iget-object v0, p0, LU2/g;->N:LK4/a;

    iget-object v1, p0, LU2/g;->O:Lv0/d0;

    iget-object v2, p0, LU2/g;->M:Ljava/lang/Integer;

    invoke-direct {p2, v2, v0, v1, p1}, LU2/g;-><init>(Ljava/lang/Integer;LK4/a;Lv0/d0;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LU2/g;->M:Ljava/lang/Integer;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-static {p1, v0, v1}, LO3/y3;->e(III)I

    move-result p1

    iget-object v0, p0, LU2/g;->O:Lv0/d0;

    invoke-virtual {v0, p1}, Lv0/d0;->i(I)V

    iget-object p1, p0, LU2/g;->N:LK4/a;

    invoke-interface {p1}, LK4/a;->invoke()Ljava/lang/Object;

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LU2/g;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LU2/g;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LU2/g;->h(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p2
.end method
