.class public final LX2/L;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public M:I

.field public synthetic N:LV/y0;

.field public final synthetic O:LL2/j;


# direct methods
.method public constructor <init>(LL2/j;LB4/d;)V
    .locals 0

    iput-object p1, p0, LX2/L;->O:LL2/j;

    const/4 p1, 0x3

    invoke-direct {p0, p1, p2}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, LV/y0;

    check-cast p2, LN0/b;

    iget-wide v0, p2, LN0/b;->a:J

    check-cast p3, LB4/d;

    new-instance p2, LX2/L;

    iget-object v0, p0, LX2/L;->O:LL2/j;

    invoke-direct {p2, v0, p3}, LX2/L;-><init>(LL2/j;LB4/d;)V

    iput-object p1, p2, LX2/L;->N:LV/y0;

    sget-object p1, Lx4/n;->a:Lx4/n;

    invoke-virtual {p2, p1}, LX2/L;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    iget-object v0, p0, LX2/L;->N:LV/y0;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, p0, LX2/L;->M:I

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v3, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LX2/L;->O:LL2/j;

    invoke-virtual {p1}, LL2/j;->b()V

    const/4 p1, 0x0

    iput-object p1, p0, LX2/L;->N:LV/y0;

    iput v3, p0, LX2/L;->M:I

    invoke-virtual {v0, p0}, LV/y0;->y(LD4/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_2

    return-object v1

    :cond_2
    :goto_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
