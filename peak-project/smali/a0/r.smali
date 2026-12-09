.class public final La0/r;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic M:La0/s;

.field public final synthetic N:I

.field public final synthetic O:I


# direct methods
.method public constructor <init>(La0/s;IILB4/d;)V
    .locals 0

    iput-object p1, p0, La0/r;->M:La0/s;

    iput p2, p0, La0/r;->N:I

    iput p3, p0, La0/r;->O:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 3

    new-instance p2, La0/r;

    iget v0, p0, La0/r;->N:I

    iget v1, p0, La0/r;->O:I

    iget-object v2, p0, La0/r;->M:La0/s;

    invoke-direct {p2, v2, v0, v1, p1}, La0/r;-><init>(La0/s;IILB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, La0/r;->M:La0/s;

    iget-object v0, p1, La0/s;->e:LR0/a;

    iget-object v1, v0, LR0/a;->b:Ljava/lang/Object;

    check-cast v1, Lv0/d0;

    invoke-virtual {v1}, Lv0/d0;->h()I

    move-result v1

    const/4 v2, 0x0

    iget v3, p0, La0/r;->N:I

    iget v4, p0, La0/r;->O:I

    if-ne v1, v3, :cond_0

    iget-object v1, v0, LR0/a;->c:Ljava/lang/Object;

    check-cast v1, Lv0/d0;

    invoke-virtual {v1}, Lv0/d0;->h()I

    move-result v1

    if-eq v1, v4, :cond_1

    :cond_0
    iget-object v1, p1, La0/s;->n:Landroidx/compose/foundation/lazy/layout/b;

    invoke-virtual {v1}, Landroidx/compose/foundation/lazy/layout/b;->d()V

    iput-object v2, v1, Landroidx/compose/foundation/lazy/layout/b;->b:LF0/A;

    const/4 v5, -0x1

    iput v5, v1, Landroidx/compose/foundation/lazy/layout/b;->c:I

    :cond_1
    invoke-virtual {v0, v3, v4}, LR0/a;->h(II)V

    iput-object v2, v0, LR0/a;->d:Ljava/lang/Object;

    iget-object p1, p1, La0/s;->k:Lg1/I;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lg1/I;->k()V

    :cond_2
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LV/z0;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, La0/r;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, La0/r;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, La0/r;->h(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p2
.end method
