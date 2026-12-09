.class public final Lb0/t;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:LR/z;

.field public N:I

.field public final synthetic O:Lb0/y;

.field public final synthetic P:LR/z;

.field public final synthetic Q:J


# direct methods
.method public constructor <init>(Lb0/y;LR/z;JLB4/d;)V
    .locals 0

    iput-object p1, p0, Lb0/t;->O:Lb0/y;

    iput-object p2, p0, Lb0/t;->P:LR/z;

    iput-wide p3, p0, Lb0/t;->Q:J

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 6

    new-instance p2, Lb0/t;

    iget-object v2, p0, Lb0/t;->P:LR/z;

    iget-wide v3, p0, Lb0/t;->Q:J

    iget-object v1, p0, Lb0/t;->O:Lb0/y;

    move-object v0, p2

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lb0/t;-><init>(Lb0/y;LR/z;JLB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    const/4 v7, 0x0

    sget-object v8, LC4/a;->I:LC4/a;

    iget v0, p0, Lb0/t;->N:I

    iget-object v9, p0, Lb0/t;->O:Lb0/y;

    iget-wide v1, p0, Lb0/t;->Q:J

    const/4 v3, 0x2

    const/4 v4, 0x1

    iget-object v5, v9, Lb0/y;->o:LR/c;

    if-eqz v0, :cond_2

    if-eq v0, v4, :cond_1

    if-ne v0, v3, :cond_0

    :try_start_0
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_2

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget-object v0, p0, Lb0/t;->M:LR/z;

    :try_start_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    :try_start_2
    invoke-virtual {v5}, LR/c;->f()Z

    move-result v0
    :try_end_2
    .catch Ljava/util/concurrent/CancellationException; {:try_start_2 .. :try_end_2} :catch_0

    iget-object v6, p0, Lb0/t;->P:LR/z;

    if-eqz v0, :cond_4

    :try_start_3
    instance-of v0, v6, LR/i0;

    if-eqz v0, :cond_3

    check-cast v6, LR/i0;

    goto :goto_0

    :cond_3
    sget-object v6, Lb0/z;->a:LR/i0;

    :cond_4
    :goto_0
    move-object v0, v6

    invoke-virtual {v5}, LR/c;->f()Z

    move-result v6

    if-nez v6, :cond_6

    new-instance v6, LD1/j;

    invoke-direct {v6, v1, v2}, LD1/j;-><init>(J)V

    iput-object v0, p0, Lb0/t;->M:LR/z;

    iput v4, p0, Lb0/t;->N:I

    invoke-virtual {v5, p0, v6}, LR/c;->g(LB4/d;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v8, :cond_5

    return-object v8

    :cond_5
    :goto_1
    iget-object v4, v9, Lb0/y;->c:LA2/e;

    invoke-virtual {v4}, LA2/e;->invoke()Ljava/lang/Object;

    :cond_6
    move-object v4, v0

    invoke-virtual {v5}, LR/c;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LD1/j;

    iget-wide v5, v0, LD1/j;->a:J

    invoke-static {v5, v6, v1, v2}, LD1/j;->c(JJ)J

    move-result-wide v0

    iget-object v2, v9, Lb0/y;->o:LR/c;

    new-instance v5, LD1/j;

    invoke-direct {v5, v0, v1}, LD1/j;-><init>(J)V

    new-instance v6, Lb0/s;

    invoke-direct {v6, v9, v0, v1, v7}, Lb0/s;-><init>(Ljava/lang/Object;JI)V

    const/4 v0, 0x0

    iput-object v0, p0, Lb0/t;->M:LR/z;

    iput v3, p0, Lb0/t;->N:I

    const/4 v3, 0x0

    const/4 v10, 0x4

    move-object v0, v2

    move-object v1, v5

    move-object v2, v4

    move-object v4, v6

    move-object v5, p0

    move v6, v10

    invoke-static/range {v0 .. v6}, LR/c;->b(LR/c;Ljava/lang/Object;LR/l;Ljava/lang/Object;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v8, :cond_7

    return-object v8

    :cond_7
    :goto_2
    sget v0, Lb0/y;->t:I

    invoke-virtual {v9, v7}, Lb0/y;->f(Z)V

    iput-boolean v7, v9, Lb0/y;->g:Z
    :try_end_3
    .catch Ljava/util/concurrent/CancellationException; {:try_start_3 .. :try_end_3} :catch_0

    :catch_0
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lb0/t;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lb0/t;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lb0/t;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
