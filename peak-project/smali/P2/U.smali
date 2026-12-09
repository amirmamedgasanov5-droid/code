.class public final LP2/U;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:LF0/v;

.field public final synthetic O:LY2/h;

.field public final synthetic P:LK4/c;

.field public final synthetic Q:I


# direct methods
.method public constructor <init>(LF0/v;LY2/h;LK4/c;ILB4/d;)V
    .locals 0

    iput-object p1, p0, LP2/U;->N:LF0/v;

    iput-object p2, p0, LP2/U;->O:LY2/h;

    iput-object p3, p0, LP2/U;->P:LK4/c;

    iput p4, p0, LP2/U;->Q:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 6

    new-instance p2, LP2/U;

    iget-object v3, p0, LP2/U;->P:LK4/c;

    iget v4, p0, LP2/U;->Q:I

    iget-object v1, p0, LP2/U;->N:LF0/v;

    iget-object v2, p0, LP2/U;->O:LY2/h;

    move-object v0, p2

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, LP2/U;-><init>(LF0/v;LY2/h;LK4/c;ILB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LP2/U;->M:I

    iget-object v2, p0, LP2/U;->O:LY2/h;

    iget-object v3, p0, LP2/U;->N:LF0/v;

    iget-wide v4, v2, LY2/h;->a:J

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

    new-instance p1, Ljava/lang/Long;

    invoke-direct {p1, v4, v5}, Ljava/lang/Long;-><init>(J)V

    invoke-virtual {v3, p1}, LF0/v;->add(Ljava/lang/Object;)Z

    iput v2, p0, LP2/U;->M:I

    const-wide/16 v1, 0x104

    invoke-static {v1, v2, p0}, LU4/y;->f(JLB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    new-instance p1, Ljava/lang/Integer;

    iget v0, p0, LP2/U;->Q:I

    invoke-direct {p1, v0}, Ljava/lang/Integer;-><init>(I)V

    iget-object v0, p0, LP2/U;->P:LK4/c;

    invoke-interface {v0, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p1, Ljava/lang/Long;

    invoke-direct {p1, v4, v5}, Ljava/lang/Long;-><init>(J)V

    invoke-virtual {v3, p1}, LF0/v;->remove(Ljava/lang/Object;)Z

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LP2/U;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LP2/U;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LP2/U;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
