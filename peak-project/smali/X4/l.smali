.class public final LX4/l;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LX4/e;


# instance fields
.field public final synthetic I:I

.field public final J:Ljava/lang/Object;


# direct methods
.method public constructor <init>(LK4/e;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, LX4/l;->I:I

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    check-cast p1, LD4/j;

    iput-object p1, p0, LX4/l;->J:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(LX4/e;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, LX4/l;->I:I

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, LX4/l;->J:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final c(LX4/f;LB4/d;)Ljava/lang/Object;
    .locals 6

    iget v0, p0, LX4/l;->I:I

    packed-switch v0, :pswitch_data_0

    instance-of v0, p2, LX4/a;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, LX4/a;

    iget v1, v0, LX4/a;->O:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, LX4/a;->O:I

    goto :goto_0

    :cond_0
    new-instance v0, LX4/a;

    invoke-direct {v0, p0, p2}, LX4/a;-><init>(LX4/l;LB4/d;)V

    :goto_0
    iget-object p2, v0, LX4/a;->M:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LX4/a;->O:I

    sget-object v3, Lx4/n;->a:Lx4/n;

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v4, :cond_1

    iget-object p1, v0, LX4/a;->L:LY4/s;

    :try_start_0
    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p2

    goto :goto_5

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    new-instance p2, LY4/s;

    iget-object v2, v0, LD4/c;->J:LB4/i;

    invoke-static {v2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-direct {p2, p1, v2}, LY4/s;-><init>(LX4/f;LB4/i;)V

    :try_start_1
    iput-object p2, v0, LX4/a;->L:LY4/s;

    iput v4, v0, LX4/a;->O:I

    iget-object p1, p0, LX4/l;->J:Ljava/lang/Object;

    check-cast p1, LD4/j;

    invoke-interface {p1, p2, v0}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-ne p1, v1, :cond_3

    goto :goto_1

    :cond_3
    move-object p1, v3

    :goto_1
    if-ne p1, v1, :cond_4

    goto :goto_3

    :cond_4
    move-object p1, p2

    :goto_2
    invoke-virtual {p1}, LD4/c;->i()V

    move-object v1, v3

    :goto_3
    return-object v1

    :goto_4
    move-object v5, p2

    move-object p2, p1

    move-object p1, v5

    goto :goto_5

    :catchall_1
    move-exception p1

    goto :goto_4

    :goto_5
    invoke-virtual {p1}, LD4/c;->i()V

    throw p2

    :pswitch_0
    new-instance v0, Lkotlin/jvm/internal/s;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v1, LW/n;

    const/4 v2, 0x1

    invoke-direct {v1, v0, v2, p1}, LW/n;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iget-object p1, p0, LX4/l;->J:Ljava/lang/Object;

    check-cast p1, LX4/e;

    invoke-interface {p1, v1, p2}, LX4/e;->c(LX4/f;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_5

    goto :goto_6

    :cond_5
    sget-object p1, Lx4/n;->a:Lx4/n;

    :goto_6
    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
