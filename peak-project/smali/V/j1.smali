.class public final LV/j1;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic M:LV/y0;


# direct methods
.method public constructor <init>(LV/y0;LB4/d;)V
    .locals 0

    iput-object p1, p0, LV/j1;->M:LV/y0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 1

    new-instance p2, LV/j1;

    iget-object v0, p0, LV/j1;->M:LV/y0;

    invoke-direct {p2, v0, p1}, LV/j1;-><init>(LV/y0;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LV/j1;->M:LV/y0;

    invoke-virtual {p1}, LV/y0;->c()V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LV/j1;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV/j1;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV/j1;->h(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p2
.end method
