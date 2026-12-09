.class public final LV/T0;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:LV/X0;

.field public N:Lkotlin/jvm/internal/t;

.field public O:J

.field public P:I

.field public synthetic Q:Ljava/lang/Object;

.field public final synthetic R:LV/X0;

.field public final synthetic S:Lkotlin/jvm/internal/t;

.field public final synthetic T:J


# direct methods
.method public constructor <init>(LV/X0;Lkotlin/jvm/internal/t;JLB4/d;)V
    .locals 0

    iput-object p1, p0, LV/T0;->R:LV/X0;

    iput-object p2, p0, LV/T0;->S:Lkotlin/jvm/internal/t;

    iput-wide p3, p0, LV/T0;->T:J

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 7

    new-instance v6, LV/T0;

    iget-object v2, p0, LV/T0;->S:Lkotlin/jvm/internal/t;

    iget-wide v3, p0, LV/T0;->T:J

    iget-object v1, p0, LV/T0;->R:LV/X0;

    move-object v0, v6

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, LV/T0;-><init>(LV/X0;Lkotlin/jvm/internal/t;JLB4/d;)V

    iput-object p2, v6, LV/T0;->Q:Ljava/lang/Object;

    return-object v6
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LV/T0;->P:I

    sget-object v2, LV/v0;->J:LV/v0;

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v3, :cond_0

    iget-wide v0, p0, LV/T0;->O:J

    iget-object v4, p0, LV/T0;->N:Lkotlin/jvm/internal/t;

    iget-object v5, p0, LV/T0;->M:LV/X0;

    iget-object v6, p0, LV/T0;->Q:Ljava/lang/Object;

    check-cast v6, LV/X0;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LV/T0;->Q:Ljava/lang/Object;

    check-cast p1, LV/U0;

    new-instance v1, LV/S0;

    iget-object v5, p0, LV/T0;->R:LV/X0;

    invoke-direct {v1, v5, p1}, LV/S0;-><init>(LV/X0;LV/U0;)V

    iget-object p1, v5, LV/X0;->c:LV/n;

    iget-object v4, p0, LV/T0;->S:Lkotlin/jvm/internal/t;

    iget-wide v6, v4, Lkotlin/jvm/internal/t;->I:J

    iget-object v8, v5, LV/X0;->d:LV/v0;

    iget-wide v9, p0, LV/T0;->T:J

    if-ne v8, v2, :cond_2

    invoke-static {v9, v10}, LD1/q;->b(J)F

    move-result v8

    goto :goto_0

    :cond_2
    invoke-static {v9, v10}, LD1/q;->c(J)F

    move-result v8

    :goto_0
    invoke-virtual {v5, v8}, LV/X0;->d(F)F

    move-result v8

    iput-object v5, p0, LV/T0;->Q:Ljava/lang/Object;

    iput-object v5, p0, LV/T0;->M:LV/X0;

    iput-object v4, p0, LV/T0;->N:Lkotlin/jvm/internal/t;

    iput-wide v6, p0, LV/T0;->O:J

    iput v3, p0, LV/T0;->P:I

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v9, LV/m;

    const/4 v10, 0x0

    invoke-direct {v9, v8, p1, v1, v10}, LV/m;-><init>(FLV/n;LV/S0;LB4/d;)V

    iget-object p1, p1, LV/n;->b:LH0/s;

    invoke-static {p1, v9, p0}, LU4/y;->y(LB4/i;LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    move-wide v0, v6

    move-object v6, v5

    :goto_1
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    invoke-virtual {v6, p1}, LV/X0;->d(F)F

    move-result p1

    iget-object v5, v5, LV/X0;->d:LV/v0;

    const/4 v6, 0x0

    if-ne v5, v2, :cond_4

    const/4 v2, 0x2

    invoke-static {v0, v1, p1, v6, v2}, LD1/q;->a(JFFI)J

    move-result-wide v0

    goto :goto_2

    :cond_4
    invoke-static {v0, v1, v6, p1, v3}, LD1/q;->a(JFFI)J

    move-result-wide v0

    :goto_2
    iput-wide v0, v4, Lkotlin/jvm/internal/t;->I:J

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LV/U0;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LV/T0;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV/T0;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV/T0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
