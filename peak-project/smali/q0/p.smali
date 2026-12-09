.class public final Lq0/p;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:Lc5/a;

.field public N:Lq0/r;

.field public O:I

.field public final synthetic P:Lq0/r;

.field public final synthetic Q:LD4/j;


# direct methods
.method public constructor <init>(Lq0/r;LK4/e;LB4/d;)V
    .locals 0

    iput-object p1, p0, Lq0/p;->P:Lq0/r;

    check-cast p2, LD4/j;

    iput-object p2, p0, Lq0/p;->Q:LD4/j;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance p2, Lq0/p;

    iget-object v0, p0, Lq0/p;->Q:LD4/j;

    iget-object v1, p0, Lq0/p;->P:Lq0/r;

    invoke-direct {p2, v1, v0, p1}, Lq0/p;-><init>(Lq0/r;LK4/e;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Lq0/p;->O:I

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v1, :cond_3

    if-eq v1, v4, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    iget-object v1, p0, Lq0/p;->M:Lc5/a;

    :try_start_0
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    goto :goto_4

    :cond_2
    iget-object v1, p0, Lq0/p;->N:Lq0/r;

    iget-object v4, p0, Lq0/p;->M:Lc5/a;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object p1, v4

    goto :goto_0

    :cond_3
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object v1, p0, Lq0/p;->P:Lq0/r;

    iget-object p1, v1, Lq0/r;->e:Lc5/d;

    iput-object p1, p0, Lq0/p;->M:Lc5/a;

    iput-object v1, p0, Lq0/p;->N:Lq0/r;

    iput v4, p0, Lq0/p;->O:I

    invoke-virtual {p1, v5, p0}, Lc5/d;->d(Ljava/lang/Object;LD4/c;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v0, :cond_4

    return-object v0

    :cond_4
    :goto_0
    :try_start_1
    iget-object v4, v1, Lq0/r;->f:Landroid/view/textclassifier/TextClassifier;

    if-eqz v4, :cond_5

    invoke-static {v4}, Lq0/k;->n(Landroid/view/textclassifier/TextClassifier;)Z

    move-result v6

    if-eqz v6, :cond_7

    goto :goto_1

    :catchall_1
    move-exception v0

    move-object v1, p1

    move-object p1, v0

    goto :goto_4

    :cond_5
    :goto_1
    new-instance v4, Lq0/o;

    invoke-direct {v4, v1, v5}, Lq0/o;-><init>(Lq0/r;LB4/d;)V

    iput-object p1, p0, Lq0/p;->M:Lc5/a;

    iput-object v5, p0, Lq0/p;->N:Lq0/r;

    iput v3, p0, Lq0/p;->O:I

    const-wide/16 v6, 0x12c

    invoke-static {v6, v7, v4, p0}, LU4/y;->z(JLK4/e;LD4/c;)Ljava/lang/Object;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-ne v1, v0, :cond_6

    return-object v0

    :cond_6
    move-object v8, v1

    move-object v1, p1

    move-object p1, v8

    :goto_2
    :try_start_2
    move-object v4, p1

    check-cast v4, Landroid/view/textclassifier/TextClassifier;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object p1, v1

    :cond_7
    check-cast p1, Lc5/d;

    invoke-virtual {p1, v5}, Lc5/d;->f(Ljava/lang/Object;)V

    new-instance p1, Lq0/n;

    iget-object v1, p0, Lq0/p;->Q:LD4/j;

    invoke-direct {p1, v4, v1, v5}, Lq0/n;-><init>(Landroid/view/textclassifier/TextClassifier;LK4/e;LB4/d;)V

    iput-object v5, p0, Lq0/p;->M:Lc5/a;

    iput-object v5, p0, Lq0/p;->N:Lq0/r;

    iput v2, p0, Lq0/p;->O:I

    const-wide/16 v1, 0xc8

    invoke-static {v1, v2, p1, p0}, LU4/y;->z(JLK4/e;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_8

    return-object v0

    :cond_8
    :goto_3
    return-object p1

    :goto_4
    check-cast v1, Lc5/d;

    invoke-virtual {v1, v5}, Lc5/d;->f(Ljava/lang/Object;)V

    throw p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lq0/p;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lq0/p;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lq0/p;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
