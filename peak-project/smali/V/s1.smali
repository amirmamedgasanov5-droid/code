.class public final LV/s1;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public synthetic N:Ljava/lang/Object;

.field public final synthetic O:La1/u;

.field public final synthetic P:LK4/f;

.field public final synthetic Q:LK4/c;

.field public final synthetic R:LK4/c;

.field public final synthetic S:LK4/c;


# direct methods
.method public constructor <init>(La1/u;LK4/f;LK4/c;LK4/c;LK4/c;LB4/d;)V
    .locals 0

    iput-object p1, p0, LV/s1;->O:La1/u;

    iput-object p2, p0, LV/s1;->P:LK4/f;

    iput-object p3, p0, LV/s1;->Q:LK4/c;

    iput-object p4, p0, LV/s1;->R:LK4/c;

    iput-object p5, p0, LV/s1;->S:LK4/c;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 8

    new-instance v7, LV/s1;

    iget-object v4, p0, LV/s1;->R:LK4/c;

    iget-object v5, p0, LV/s1;->S:LK4/c;

    iget-object v1, p0, LV/s1;->O:La1/u;

    iget-object v2, p0, LV/s1;->P:LK4/f;

    iget-object v3, p0, LV/s1;->Q:LK4/c;

    move-object v0, v7

    move-object v6, p1

    invoke-direct/range {v0 .. v6}, LV/s1;-><init>(La1/u;LK4/f;LK4/c;LK4/c;LK4/c;LB4/d;)V

    iput-object p2, v7, LV/s1;->N:Ljava/lang/Object;

    return-object v7
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LV/s1;->M:I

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

    iget-object p1, p0, LV/s1;->N:Ljava/lang/Object;

    move-object v4, p1

    check-cast v4, LU4/w;

    new-instance v9, LV/y0;

    iget-object p1, p0, LV/s1;->O:La1/u;

    invoke-direct {v9, p1}, LV/y0;-><init>(LD1/c;)V

    new-instance v1, LV/r1;

    iget-object v6, p0, LV/s1;->Q:LK4/c;

    iget-object v7, p0, LV/s1;->R:LK4/c;

    iget-object v5, p0, LV/s1;->P:LK4/f;

    iget-object v8, p0, LV/s1;->S:LK4/c;

    const/4 v10, 0x0

    move-object v3, v1

    invoke-direct/range {v3 .. v10}, LV/r1;-><init>(LU4/w;LK4/f;LK4/c;LK4/c;LK4/c;LV/y0;LB4/d;)V

    iput v2, p0, LV/s1;->M:I

    invoke-static {p1, v1, p0}, LO3/W3;->b(La1/u;LK4/e;LB4/d;)Ljava/lang/Object;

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

    invoke-virtual {p0, p2, p1}, LV/s1;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV/s1;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV/s1;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
