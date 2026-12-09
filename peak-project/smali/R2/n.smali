.class public final LR2/n;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic M:Z

.field public final synthetic N:Lv0/Y;


# direct methods
.method public constructor <init>(ZLv0/Y;LB4/d;)V
    .locals 0

    iput-boolean p1, p0, LR2/n;->M:Z

    iput-object p2, p0, LR2/n;->N:Lv0/Y;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance p2, LR2/n;

    iget-boolean v0, p0, LR2/n;->M:Z

    iget-object v1, p0, LR2/n;->N:Lv0/Y;

    invoke-direct {p2, v0, v1, p1}, LR2/n;-><init>(ZLv0/Y;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-boolean p1, p0, LR2/n;->M:Z

    if-eqz p1, :cond_0

    sget-object p1, LR2/q;->a:LS4/i;

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iget-object v0, p0, LR2/n;->N:Lv0/Y;

    invoke-interface {v0, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LR2/n;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LR2/n;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LR2/n;->h(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p2
.end method
