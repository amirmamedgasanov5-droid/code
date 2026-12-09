.class public final Lq0/V;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:Lq0/r;

.field public final synthetic O:Ljava/lang/String;

.field public final synthetic P:J

.field public final synthetic Q:Lr1/M;

.field public final synthetic R:Lq0/Z;

.field public final synthetic S:LV1/g;


# direct methods
.method public constructor <init>(Lq0/r;Ljava/lang/String;JLr1/M;Lq0/Z;LV1/g;LB4/d;)V
    .locals 0

    iput-object p1, p0, Lq0/V;->N:Lq0/r;

    iput-object p2, p0, Lq0/V;->O:Ljava/lang/String;

    iput-wide p3, p0, Lq0/V;->P:J

    iput-object p5, p0, Lq0/V;->Q:Lr1/M;

    iput-object p6, p0, Lq0/V;->R:Lq0/Z;

    iput-object p7, p0, Lq0/V;->S:LV1/g;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p8}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 9

    new-instance p2, Lq0/V;

    iget-object v6, p0, Lq0/V;->R:Lq0/Z;

    iget-object v7, p0, Lq0/V;->S:LV1/g;

    iget-object v1, p0, Lq0/V;->N:Lq0/r;

    iget-object v2, p0, Lq0/V;->O:Ljava/lang/String;

    iget-wide v3, p0, Lq0/V;->P:J

    iget-object v5, p0, Lq0/V;->Q:Lr1/M;

    move-object v0, p2

    move-object v8, p1

    invoke-direct/range {v0 .. v8}, Lq0/V;-><init>(Lq0/r;Ljava/lang/String;JLr1/M;Lq0/Z;LV1/g;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Lq0/V;->M:I

    iget-object v8, p0, Lq0/V;->O:Ljava/lang/String;

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_2

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iput v2, p0, Lq0/V;->M:I

    iget-object p1, p0, Lq0/V;->N:Lq0/r;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v9, 0x0

    if-nez v1, :cond_2

    goto :goto_0

    :cond_2
    iget-wide v4, p0, Lq0/V;->P:J

    invoke-static {v4, v5}, Lr1/M;->c(J)Z

    move-result v1

    if-eqz v1, :cond_3

    :goto_0
    move-object p1, v9

    goto :goto_1

    :cond_3
    new-instance v1, Lq0/q;

    const/4 v7, 0x0

    move-object v2, v1

    move-object v3, v8

    move-object v6, p1

    invoke-direct/range {v2 .. v7}, Lq0/q;-><init>(Ljava/lang/CharSequence;JLq0/r;LB4/d;)V

    new-instance v2, Lq0/p;

    invoke-direct {v2, p1, v1, v9}, Lq0/p;-><init>(Lq0/r;LK4/e;LB4/d;)V

    iget-object p1, p1, Lq0/r;->a:LB4/i;

    invoke-static {p1, v2, p0}, LU4/y;->y(LB4/i;LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    :goto_1
    if-ne p1, v0, :cond_4

    return-object v0

    :cond_4
    :goto_2
    check-cast p1, Lr1/M;

    sget-object v0, Lx4/n;->a:Lx4/n;

    if-eqz p1, :cond_5

    iget-wide v1, p1, Lr1/M;->a:J

    const/16 p1, 0x20

    shr-long v3, v1, p1

    long-to-int p1, v3

    iget-object v3, p0, Lq0/V;->S:LV1/g;

    invoke-virtual {v3, p1}, LV1/g;->b(I)I

    const-wide v4, 0xffffffffL

    and-long/2addr v1, v4

    long-to-int v1, v1

    invoke-virtual {v3, v1}, LV1/g;->b(I)I

    invoke-static {p1, v1}, Lr1/D;->b(II)J

    move-result-wide v1

    iget-object p1, p0, Lq0/V;->Q:Lr1/M;

    invoke-static {v1, v2, p1}, Lr1/M;->a(JLjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    iget-object p1, p0, Lq0/V;->R:Lq0/Z;

    invoke-virtual {p1}, Lq0/Z;->n()Lw1/u;

    move-result-object v4

    iget-object v4, v4, Lw1/u;->a:Lr1/g;

    iget-object v4, v4, Lr1/g;->J:Ljava/lang/String;

    invoke-static {v4, v8}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    iget-object v4, p1, Lq0/Z;->b:LV1/g;

    if-ne v3, v4, :cond_5

    iget-object v3, p1, Lq0/Z;->c:LK4/c;

    invoke-virtual {p1}, Lq0/Z;->n()Lw1/u;

    move-result-object v4

    iget-object v4, v4, Lw1/u;->a:Lr1/g;

    invoke-static {v4, v1, v2}, Lq0/Z;->e(Lr1/g;J)Lw1/u;

    move-result-object v4

    invoke-interface {v3, v4}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lr1/M;

    invoke-direct {v3, v1, v2}, Lr1/M;-><init>(J)V

    iput-object v3, p1, Lq0/Z;->v:Lr1/M;

    :cond_5
    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lq0/V;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lq0/V;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lq0/V;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
