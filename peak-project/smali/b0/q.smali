.class public final Lb0/q;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:Z

.field public final synthetic O:Lb0/y;

.field public final synthetic P:LR/z;

.field public final synthetic Q:LR0/c;


# direct methods
.method public constructor <init>(ZLb0/y;LR/z;LR0/c;LB4/d;)V
    .locals 0

    iput-boolean p1, p0, Lb0/q;->N:Z

    iput-object p2, p0, Lb0/q;->O:Lb0/y;

    iput-object p3, p0, Lb0/q;->P:LR/z;

    iput-object p4, p0, Lb0/q;->Q:LR0/c;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 6

    new-instance p2, Lb0/q;

    iget-object v3, p0, Lb0/q;->P:LR/z;

    iget-object v4, p0, Lb0/q;->Q:LR0/c;

    iget-boolean v1, p0, Lb0/q;->N:Z

    iget-object v2, p0, Lb0/q;->O:Lb0/y;

    move-object v0, p2

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lb0/q;-><init>(ZLb0/y;LR/z;LR0/c;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    const/4 v0, 0x0

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, p0, Lb0/q;->M:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    iget-object v5, p0, Lb0/q;->O:Lb0/y;

    if-eqz v2, :cond_2

    if-eq v2, v4, :cond_1

    if-ne v2, v3, :cond_0

    :try_start_0
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_2

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :try_start_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    :try_start_2
    iget-boolean p1, p0, Lb0/q;->N:Z

    if-eqz p1, :cond_3

    iget-object p1, v5, Lb0/y;->p:LR/c;

    new-instance v2, Ljava/lang/Float;

    const/4 v6, 0x0

    invoke-direct {v2, v6}, Ljava/lang/Float;-><init>(F)V

    iput v4, p0, Lb0/q;->M:I

    invoke-virtual {p1, p0, v2}, LR/c;->g(LB4/d;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_3

    return-object v1

    :cond_3
    :goto_0
    iget-object v6, v5, Lb0/y;->p:LR/c;

    new-instance v7, Ljava/lang/Float;

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-direct {v7, p1}, Ljava/lang/Float;-><init>(F)V

    iget-object v8, p0, Lb0/q;->P:LR/z;

    iget-object p1, p0, Lb0/q;->Q:LR0/c;

    new-instance v10, Lb0/p;

    invoke-direct {v10, p1, v5, v0}, Lb0/p;-><init>(LR0/c;Lb0/y;I)V

    iput v3, p0, Lb0/q;->M:I

    const/4 v9, 0x0

    const/4 v12, 0x4

    move-object v11, p0

    invoke-static/range {v6 .. v12}, LR/c;->b(LR/c;Ljava/lang/Object;LR/l;Ljava/lang/Object;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_4

    return-object v1

    :cond_4
    :goto_1
    check-cast p1, LR/j;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    sget p1, Lb0/y;->t:I

    invoke-virtual {v5, v0}, Lb0/y;->d(Z)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :goto_2
    sget v1, Lb0/y;->t:I

    invoke-virtual {v5, v0}, Lb0/y;->d(Z)V

    throw p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lb0/q;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lb0/q;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lb0/q;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
