.class public final Lf0/B;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:La1/u;

.field public final synthetic O:Lq0/Z;


# direct methods
.method public constructor <init>(La1/u;Lq0/Z;LB4/d;)V
    .locals 0

    iput-object p1, p0, Lf0/B;->N:La1/u;

    iput-object p2, p0, Lf0/B;->O:Lq0/Z;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance p2, Lf0/B;

    iget-object v0, p0, Lf0/B;->N:La1/u;

    iget-object v1, p0, Lf0/B;->O:Lq0/Z;

    invoke-direct {p2, v0, v1, p1}, Lf0/B;-><init>(La1/u;Lq0/Z;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Lf0/B;->M:I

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

    new-instance v4, Lf0/n;

    iget-object p1, p0, Lf0/B;->O:Lq0/Z;

    const/4 v1, 0x1

    invoke-direct {v4, p1, v1}, Lf0/n;-><init>(Lq0/Z;I)V

    iput v2, p0, Lf0/B;->M:I

    const/4 v3, 0x0

    const/4 v6, 0x7

    iget-object v1, p0, Lf0/B;->N:La1/u;

    const/4 v2, 0x0

    move-object v5, p0

    invoke-static/range {v1 .. v6}, LV/x1;->d(La1/u;LM2/a;LK4/f;LK4/c;LB4/d;I)Ljava/lang/Object;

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

    invoke-virtual {p0, p2, p1}, Lf0/B;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lf0/B;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lf0/B;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
