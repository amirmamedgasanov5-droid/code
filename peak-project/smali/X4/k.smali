.class public final LX4/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LX4/e;


# instance fields
.field public final synthetic I:LX4/b;

.field public final synthetic J:Lc/j;


# direct methods
.method public constructor <init>(LX4/b;Lc/j;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LX4/k;->I:LX4/b;

    iput-object p2, p0, LX4/k;->J:Lc/j;

    return-void
.end method


# virtual methods
.method public final c(LX4/f;LB4/d;)Ljava/lang/Object;
    .locals 9

    instance-of v0, p2, LX4/j;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, LX4/j;

    iget v1, v0, LX4/j;->M:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, LX4/j;->M:I

    goto :goto_0

    :cond_0
    new-instance v0, LX4/j;

    invoke-direct {v0, p0, p2}, LX4/j;-><init>(LX4/k;LB4/d;)V

    :goto_0
    iget-object p2, v0, LX4/j;->L:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LX4/j;->M:I

    sget-object v3, Lx4/n;->a:Lx4/n;

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v2, :cond_4

    if-eq v2, v6, :cond_3

    if-eq v2, v5, :cond_2

    if-ne v2, v4, :cond_1

    iget-object p1, v0, LX4/j;->O:Ljava/lang/Object;

    check-cast p1, LY4/s;

    :try_start_0
    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p2

    goto :goto_4

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    iget-object p1, v0, LX4/j;->O:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Throwable;

    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_6

    :cond_3
    iget-object p1, v0, LX4/j;->P:LX4/f;

    iget-object v2, v0, LX4/j;->O:Ljava/lang/Object;

    check-cast v2, LX4/k;

    :try_start_1
    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    goto :goto_5

    :cond_4
    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    :try_start_2
    iget-object p2, p0, LX4/k;->I:LX4/b;

    iput-object p0, v0, LX4/j;->O:Ljava/lang/Object;

    iput-object p1, v0, LX4/j;->P:LX4/f;

    iput v6, v0, LX4/j;->M:I

    invoke-virtual {p2, p1, v0}, LX4/b;->c(LX4/f;LB4/d;)Ljava/lang/Object;

    move-result-object p2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    if-ne p2, v1, :cond_5

    return-object v1

    :cond_5
    move-object v2, p0

    :goto_1
    new-instance p2, LY4/s;

    iget-object v5, v0, LD4/c;->J:LB4/i;

    invoke-static {v5}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-direct {p2, p1, v5}, LY4/s;-><init>(LX4/f;LB4/i;)V

    :try_start_3
    iget-object p1, v2, LX4/k;->J:Lc/j;

    iput-object p2, v0, LX4/j;->O:Ljava/lang/Object;

    iput-object v7, v0, LX4/j;->P:LX4/f;

    iput v4, v0, LX4/j;->M:I

    invoke-virtual {p1, p2, v7, v0}, Lc/j;->d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-ne v3, v1, :cond_6

    return-object v1

    :cond_6
    move-object p1, p2

    :goto_2
    invoke-virtual {p1}, LD4/c;->i()V

    return-object v3

    :goto_3
    move-object v8, p2

    move-object p2, p1

    move-object p1, v8

    goto :goto_4

    :catchall_2
    move-exception p1

    goto :goto_3

    :goto_4
    invoke-virtual {p1}, LD4/c;->i()V

    throw p2

    :catchall_3
    move-exception p1

    move-object v2, p0

    :goto_5
    new-instance p2, LX4/S;

    invoke-direct {p2, p1}, LX4/S;-><init>(Ljava/lang/Throwable;)V

    iget-object v2, v2, LX4/k;->J:Lc/j;

    iput-object p1, v0, LX4/j;->O:Ljava/lang/Object;

    iput-object v7, v0, LX4/j;->P:LX4/f;

    iput v5, v0, LX4/j;->M:I

    invoke-static {p2, v2, p1, v0}, LX4/F;->c(LX4/S;Lc/j;Ljava/lang/Throwable;LD4/c;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_7

    return-object v1

    :cond_7
    :goto_6
    throw p1
.end method
