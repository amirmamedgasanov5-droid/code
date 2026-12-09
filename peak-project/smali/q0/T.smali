.class public final Lq0/T;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:Lq0/Z;


# direct methods
.method public constructor <init>(Lq0/Z;LB4/d;)V
    .locals 0

    iput-object p1, p0, Lq0/T;->N:Lq0/Z;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 1

    new-instance p2, Lq0/T;

    iget-object v0, p0, Lq0/T;->N:Lq0/Z;

    invoke-direct {p2, v0, p1}, Lq0/T;-><init>(Lq0/Z;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Lq0/T;->M:I

    sget-object v2, Lx4/n;->a:Lx4/n;

    const/4 v3, 0x1

    iget-object v4, p0, Lq0/T;->N:Lq0/Z;

    if-eqz v1, :cond_1

    if-ne v1, v3, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    invoke-virtual {v4}, Lq0/Z;->n()Lw1/u;

    move-result-object p1

    iget-wide v5, p1, Lw1/u;->b:J

    invoke-static {v5, v6}, Lr1/M;->c(J)Z

    move-result p1

    if-eqz p1, :cond_2

    return-object v2

    :cond_2
    iget-object p1, v4, Lq0/Z;->g:Lh1/i0;

    if-eqz p1, :cond_3

    invoke-virtual {v4}, Lq0/Z;->n()Lw1/u;

    move-result-object v1

    invoke-static {v1}, LP3/b5;->a(Lw1/u;)Lr1/g;

    move-result-object v1

    invoke-static {v1}, LX/b;->a(Lr1/g;)Lh1/h0;

    move-result-object v1

    iput v3, p0, Lq0/T;->M:I

    check-cast p1, Lh1/g;

    invoke-virtual {p1, v1}, Lh1/g;->a(Lh1/h0;)V

    if-ne v2, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    invoke-virtual {v4}, Lq0/Z;->n()Lw1/u;

    move-result-object p1

    invoke-virtual {v4}, Lq0/Z;->n()Lw1/u;

    move-result-object v0

    iget-object v0, v0, Lw1/u;->a:Lr1/g;

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-static {p1, v0}, LP3/b5;->c(Lw1/u;I)Lr1/g;

    move-result-object p1

    invoke-virtual {v4}, Lq0/Z;->n()Lw1/u;

    move-result-object v0

    invoke-virtual {v4}, Lq0/Z;->n()Lw1/u;

    move-result-object v1

    iget-object v1, v1, Lw1/u;->a:Lr1/g;

    iget-object v1, v1, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-static {v0, v1}, LP3/b5;->b(Lw1/u;I)Lr1/g;

    move-result-object v0

    new-instance v1, Lr1/d;

    invoke-direct {v1, p1}, Lr1/d;-><init>(Lr1/g;)V

    invoke-virtual {v1, v0}, Lr1/d;->a(Lr1/g;)V

    invoke-virtual {v1}, Lr1/d;->b()Lr1/g;

    move-result-object p1

    invoke-virtual {v4}, Lq0/Z;->n()Lw1/u;

    move-result-object v0

    iget-wide v0, v0, Lw1/u;->b:J

    invoke-static {v0, v1}, Lr1/M;->f(J)I

    move-result v0

    invoke-static {v0, v0}, Lr1/D;->b(II)J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lq0/Z;->e(Lr1/g;J)Lw1/u;

    move-result-object p1

    iget-object v0, v4, Lq0/Z;->c:LK4/c;

    invoke-interface {v0, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lr1/M;

    iget-wide v5, p1, Lw1/u;->b:J

    invoke-direct {v0, v5, v6}, Lr1/M;-><init>(J)V

    iput-object v0, v4, Lq0/Z;->v:Lr1/M;

    sget-object p1, Lf0/G;->I:Lf0/G;

    invoke-virtual {v4, p1}, Lq0/Z;->q(Lf0/G;)V

    iget-object p1, v4, Lq0/Z;->a:Lf0/w0;

    iput-boolean v3, p1, Lf0/w0;->f:Z

    return-object v2
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lq0/T;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lq0/T;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lq0/T;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
