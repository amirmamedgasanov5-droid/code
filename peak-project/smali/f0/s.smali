.class public final Lf0/s;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:Lf0/T;

.field public final synthetic O:Lv0/Y;

.field public final synthetic P:Lw1/v;

.field public final synthetic Q:Lq0/Z;

.field public final synthetic R:Lw1/k;


# direct methods
.method public constructor <init>(Lf0/T;Lv0/Y;Lw1/v;Lq0/Z;Lw1/k;LB4/d;)V
    .locals 0

    iput-object p1, p0, Lf0/s;->N:Lf0/T;

    iput-object p2, p0, Lf0/s;->O:Lv0/Y;

    iput-object p3, p0, Lf0/s;->P:Lw1/v;

    iput-object p4, p0, Lf0/s;->Q:Lq0/Z;

    iput-object p5, p0, Lf0/s;->R:Lw1/k;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 7

    new-instance p2, Lf0/s;

    iget-object v4, p0, Lf0/s;->Q:Lq0/Z;

    iget-object v1, p0, Lf0/s;->N:Lf0/T;

    iget-object v2, p0, Lf0/s;->O:Lv0/Y;

    iget-object v3, p0, Lf0/s;->P:Lw1/v;

    iget-object v5, p0, Lf0/s;->R:Lw1/k;

    move-object v0, p2

    move-object v6, p1

    invoke-direct/range {v0 .. v6}, Lf0/s;-><init>(Lf0/T;Lv0/Y;Lw1/v;Lq0/Z;Lw1/k;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Lf0/s;->M:I

    iget-object v8, p0, Lf0/s;->N:Lf0/T;

    const/4 v9, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v9, :cond_0

    :try_start_0
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    :try_start_1
    iget-object p1, p0, Lf0/s;->O:Lv0/Y;

    new-instance v1, LX2/M0;

    const/4 v2, 0x7

    invoke-direct {v1, p1, v2}, LX2/M0;-><init>(Lv0/Y;I)V

    invoke-static {v1}, Lv0/b;->z(LK4/a;)LX4/l;

    move-result-object p1

    new-instance v1, LT/E;

    iget-object v4, p0, Lf0/s;->P:Lw1/v;

    iget-object v5, p0, Lf0/s;->Q:Lq0/Z;

    iget-object v6, p0, Lf0/s;->R:Lw1/k;

    const/4 v7, 0x2

    move-object v2, v1

    move-object v3, v8

    invoke-direct/range {v2 .. v7}, LT/E;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    iput v9, p0, Lf0/s;->M:I

    invoke-virtual {p1, v1, p0}, LX4/l;->c(LX4/f;LB4/d;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    invoke-static {v8}, Lf0/O;->k(Lf0/T;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :goto_1
    invoke-static {v8}, Lf0/O;->k(Lf0/T;)V

    throw p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lf0/s;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lf0/s;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lf0/s;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
