.class public final Lf0/x;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:Lc0/b;

.field public final synthetic O:Lw1/u;

.field public final synthetic P:Lf0/T;

.field public final synthetic Q:Lf0/v0;

.field public final synthetic R:LV1/g;


# direct methods
.method public constructor <init>(Lc0/b;Lw1/u;Lf0/T;Lf0/v0;LV1/g;LB4/d;)V
    .locals 0

    iput-object p1, p0, Lf0/x;->N:Lc0/b;

    iput-object p2, p0, Lf0/x;->O:Lw1/u;

    iput-object p3, p0, Lf0/x;->P:Lf0/T;

    iput-object p4, p0, Lf0/x;->Q:Lf0/v0;

    iput-object p5, p0, Lf0/x;->R:LV1/g;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 7

    new-instance p2, Lf0/x;

    iget-object v4, p0, Lf0/x;->Q:Lf0/v0;

    iget-object v5, p0, Lf0/x;->R:LV1/g;

    iget-object v1, p0, Lf0/x;->N:Lc0/b;

    iget-object v2, p0, Lf0/x;->O:Lw1/u;

    iget-object v3, p0, Lf0/x;->P:Lf0/T;

    move-object v0, p2

    move-object v6, p1

    invoke-direct/range {v0 .. v6}, Lf0/x;-><init>(Lc0/b;Lw1/u;Lf0/T;Lf0/v0;LV1/g;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Lf0/x;->M:I

    sget-object v2, Lx4/n;->a:Lx4/n;

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v3, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_2

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, Lf0/x;->P:Lf0/T;

    iget-object p1, p1, Lf0/T;->a:Lf0/c0;

    iget-object v1, p0, Lf0/x;->Q:Lf0/v0;

    iget-object v1, v1, Lf0/v0;->a:Lr1/J;

    iput v3, p0, Lf0/x;->M:I

    iget-object v4, p0, Lf0/x;->O:Lw1/u;

    iget-wide v4, v4, Lw1/u;->b:J

    invoke-static {v4, v5}, Lr1/M;->e(J)I

    move-result v4

    iget-object v5, p0, Lf0/x;->R:LV1/g;

    invoke-virtual {v5, v4}, LV1/g;->a(I)I

    iget-object v5, v1, Lr1/J;->a:Lr1/I;

    iget-object v5, v5, Lr1/I;->a:Lr1/g;

    iget-object v5, v5, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v4, v5, :cond_2

    invoke-virtual {v1, v4}, Lr1/J;->b(I)LN0/c;

    move-result-object p1

    goto :goto_0

    :cond_2
    if-eqz v4, :cond_3

    sub-int/2addr v4, v3

    invoke-virtual {v1, v4}, Lr1/J;->b(I)LN0/c;

    move-result-object p1

    goto :goto_0

    :cond_3
    iget-object v1, p1, Lf0/c0;->g:LD1/c;

    iget-object v3, p1, Lf0/c0;->h:Lv1/m;

    iget-object p1, p1, Lf0/c0;->b:Lr1/N;

    invoke-static {p1, v1, v3}, Lf0/h0;->b(Lr1/N;LD1/c;Lv1/m;)J

    move-result-wide v3

    new-instance p1, LN0/c;

    const-wide v5, 0xffffffffL

    and-long/2addr v3, v5

    long-to-int v1, v3

    int-to-float v1, v1

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p1, v3, v3, v4, v1}, LN0/c;-><init>(FFFF)V

    :goto_0
    iget-object v1, p0, Lf0/x;->N:Lc0/b;

    invoke-virtual {v1, p1, p0}, Lc0/b;->a(LN0/c;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    goto :goto_1

    :cond_4
    move-object p1, v2

    :goto_1
    if-ne p1, v0, :cond_5

    return-object v0

    :cond_5
    :goto_2
    return-object v2
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lf0/x;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lf0/x;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lf0/x;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
