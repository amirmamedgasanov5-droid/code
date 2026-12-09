.class public final LV/O0;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public synthetic N:J

.field public final synthetic O:LV/P0;


# direct methods
.method public constructor <init>(LV/P0;LB4/d;)V
    .locals 0

    iput-object p1, p0, LV/O0;->O:LV/P0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance v0, LV/O0;

    iget-object v1, p0, LV/O0;->O:LV/P0;

    invoke-direct {v0, v1, p1}, LV/O0;-><init>(LV/P0;LB4/d;)V

    check-cast p2, LN0/b;

    iget-wide p1, p2, LN0/b;->a:J

    iput-wide p1, v0, LV/O0;->N:J

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LV/O0;->M:I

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

    iget-wide v3, p0, LV/O0;->N:J

    iget-object p1, p0, LV/O0;->O:LV/P0;

    iget-object p1, p1, LV/P0;->m0:LV/X0;

    iput v2, p0, LV/O0;->M:I

    invoke-static {p1, v3, v4, p0}, Landroidx/compose/foundation/gestures/a;->a(LV/X0;JLD4/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    check-cast p1, LN0/b;

    iget-wide v0, p1, LN0/b;->a:J

    check-cast p2, LB4/d;

    new-instance p1, LV/O0;

    iget-object v2, p0, LV/O0;->O:LV/P0;

    invoke-direct {p1, v2, p2}, LV/O0;-><init>(LV/P0;LB4/d;)V

    iput-wide v0, p1, LV/O0;->N:J

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV/O0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
