.class public final Lc/m;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic M:Lc/l;

.field public final synthetic N:Z


# direct methods
.method public constructor <init>(Lc/l;ZLB4/d;)V
    .locals 0

    iput-object p1, p0, Lc/m;->M:Lc/l;

    iput-boolean p2, p0, Lc/m;->N:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance p2, Lc/m;

    iget-object v0, p0, Lc/m;->M:Lc/l;

    iget-boolean v1, p0, Lc/m;->N:Z

    invoke-direct {p2, v0, v1, p1}, Lc/m;-><init>(Lc/l;ZLB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, Lc/m;->M:Lc/l;

    iget-boolean v0, p0, Lc/m;->N:Z

    if-nez v0, :cond_0

    iget-boolean v1, p1, Lb/v;->a:Z

    if-eqz v1, :cond_0

    iget-object v1, p1, Lc/l;->f:LT3/h;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, LT3/h;->m()V

    :cond_0
    iput-boolean v0, p1, Lb/v;->a:Z

    iget-object p1, p1, Lb/v;->c:Lkotlin/jvm/internal/i;

    if-eqz p1, :cond_1

    invoke-interface {p1}, LK4/a;->invoke()Ljava/lang/Object;

    :cond_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lc/m;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lc/m;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lc/m;->h(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p2
.end method
