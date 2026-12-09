.class public final LV/b1;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:LD4/j;

.field public final synthetic O:LV/y0;

.field public final synthetic P:La1/r;


# direct methods
.method public constructor <init>(LK4/f;LV/y0;La1/r;LB4/d;)V
    .locals 0

    check-cast p1, LD4/j;

    iput-object p1, p0, LV/b1;->N:LD4/j;

    iput-object p2, p0, LV/b1;->O:LV/y0;

    iput-object p3, p0, LV/b1;->P:La1/r;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 3

    new-instance p2, LV/b1;

    iget-object v0, p0, LV/b1;->O:LV/y0;

    iget-object v1, p0, LV/b1;->N:LD4/j;

    iget-object v2, p0, LV/b1;->P:La1/r;

    invoke-direct {p2, v1, v0, v2, p1}, LV/b1;-><init>(LK4/f;LV/y0;La1/r;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LV/b1;->M:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LV/b1;->P:La1/r;

    iget-wide v3, p1, La1/r;->c:J

    new-instance p1, LN0/b;

    invoke-direct {p1, v3, v4}, LN0/b;-><init>(J)V

    iput v2, p0, LV/b1;->M:I

    iget-object v1, p0, LV/b1;->N:LD4/j;

    iget-object v2, p0, LV/b1;->O:LV/y0;

    invoke-interface {v1, v2, p1, p0}, LK4/f;->d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LV/b1;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV/b1;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV/b1;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
