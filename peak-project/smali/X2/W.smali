.class public final LX2/W;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic M:LX2/T;

.field public final synthetic N:LL2/j;

.field public final synthetic O:Lv0/Y;


# direct methods
.method public constructor <init>(LX2/T;LL2/j;Lv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LX2/W;->M:LX2/T;

    iput-object p2, p0, LX2/W;->N:LL2/j;

    iput-object p3, p0, LX2/W;->O:Lv0/Y;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 3

    new-instance p2, LX2/W;

    iget-object v0, p0, LX2/W;->N:LL2/j;

    iget-object v1, p0, LX2/W;->O:Lv0/Y;

    iget-object v2, p0, LX2/W;->M:LX2/T;

    invoke-direct {p2, v2, v0, v1, p1}, LX2/W;-><init>(LX2/T;LL2/j;Lv0/Y;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    sget p1, LX2/X;->e:I

    iget-object p1, p0, LX2/W;->O:Lv0/Y;

    invoke-interface {p1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, LX2/W;->M:LX2/T;

    if-eqz v0, :cond_0

    iget-object v0, p0, LX2/W;->N:LL2/j;

    invoke-virtual {v0}, LL2/j;->f()V

    :cond_0
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {p1, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LX2/W;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LX2/W;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LX2/W;->h(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p2
.end method
