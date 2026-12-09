.class public final Ll0/g;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:Ljava/lang/Throwable;

.field public N:I

.field public final synthetic O:Ll0/h;

.field public final synthetic P:Lm0/f;


# direct methods
.method public constructor <init>(Ll0/h;Lm0/f;LB4/d;)V
    .locals 0

    iput-object p1, p0, Ll0/g;->O:Ll0/h;

    iput-object p2, p0, Ll0/g;->P:Lm0/f;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance p2, Ll0/g;

    iget-object v0, p0, Ll0/g;->O:Ll0/h;

    iget-object v1, p0, Ll0/g;->P:Lm0/f;

    invoke-direct {p2, v0, v1, p1}, Ll0/g;-><init>(Ll0/h;Lm0/f;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Ll0/g;->N:I

    sget-object v2, Lx4/n;->a:Lx4/n;

    const/4 v3, 0x4

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    iget-object v7, p0, Ll0/g;->O:Ll0/h;

    if-eqz v1, :cond_4

    if-eq v1, v6, :cond_3

    if-eq v1, v5, :cond_2

    if-eq v1, v4, :cond_1

    if-eq v1, v3, :cond_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_0
    iget-object v0, p0, Ll0/g;->M:Ljava/lang/Throwable;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_4

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_2

    :cond_2
    :try_start_0
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_3

    :cond_3
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_4
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    :try_start_1
    iget-object p1, v7, Ll0/h;->Z:Lq0/O;

    if-eqz p1, :cond_5

    iput v6, p0, Ll0/g;->N:I

    invoke-virtual {p1, p0}, Lq0/O;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_5

    return-object v0

    :cond_5
    :goto_0
    iget-object p1, p0, Ll0/g;->P:Lm0/f;

    iput v5, p0, Ll0/g;->N:I

    invoke-interface {p1, v7, p0}, Lm0/f;->a(Lm0/e;LD4/j;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne p1, v0, :cond_6

    return-object v0

    :cond_6
    :goto_1
    iget-object p1, v7, Ll0/h;->a0:Lq0/P;

    if-eqz p1, :cond_7

    iput v4, p0, Ll0/g;->N:I

    invoke-virtual {p1, p0}, Lq0/P;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    if-ne v2, v0, :cond_7

    return-object v0

    :cond_7
    :goto_2
    return-object v2

    :goto_3
    iget-object v1, v7, Ll0/h;->a0:Lq0/P;

    if-eqz v1, :cond_9

    iput-object p1, p0, Ll0/g;->M:Ljava/lang/Throwable;

    iput v3, p0, Ll0/g;->N:I

    invoke-virtual {v1, p0}, Lq0/P;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    if-ne v2, v0, :cond_8

    return-object v0

    :cond_8
    move-object v0, p1

    :goto_4
    move-object p1, v0

    :cond_9
    throw p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Ll0/g;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Ll0/g;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Ll0/g;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
