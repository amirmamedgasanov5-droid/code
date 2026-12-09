.class public final Lh1/Y;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv0/V;


# instance fields
.field public final synthetic I:I

.field public final J:Ljava/lang/Object;

.field public final K:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroid/view/Choreographer;Lh1/W;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lh1/Y;->I:I

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lh1/Y;->J:Ljava/lang/Object;

    .line 3
    iput-object p2, p0, Lh1/Y;->K:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lv0/V;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lh1/Y;->I:I

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh1/Y;->J:Ljava/lang/Object;

    .line 5
    new-instance p1, LD/j;

    const/4 v0, 0x4

    invoke-direct {p1, v0}, LD/j;-><init>(I)V

    iput-object p1, p0, Lh1/Y;->K:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final l(LB4/h;)LB4/i;
    .locals 1

    iget v0, p0, Lh1/Y;->I:I

    packed-switch v0, :pswitch_data_0

    invoke-static {p0, p1}, LO3/p;->b(LB4/g;LB4/h;)LB4/i;

    move-result-object p1

    return-object p1

    :pswitch_0
    invoke-static {p0, p1}, LO3/p;->b(LB4/g;LB4/h;)LB4/i;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final r(LB4/h;)LB4/g;
    .locals 1

    iget v0, p0, Lh1/Y;->I:I

    packed-switch v0, :pswitch_data_0

    invoke-static {p0, p1}, LO3/p;->a(LB4/g;LB4/h;)LB4/g;

    move-result-object p1

    return-object p1

    :pswitch_0
    invoke-static {p0, p1}, LO3/p;->a(LB4/g;LB4/h;)LB4/g;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final s(LK4/e;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lh1/Y;->I:I

    packed-switch v0, :pswitch_data_0

    invoke-interface {p1, p2, p0}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :pswitch_0
    invoke-interface {p1, p2, p0}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final u(LB4/i;)LB4/i;
    .locals 1

    iget v0, p0, Lh1/Y;->I:I

    packed-switch v0, :pswitch_data_0

    invoke-static {p0, p1}, LO3/p;->c(LB4/g;LB4/i;)LB4/i;

    move-result-object p1

    return-object p1

    :pswitch_0
    invoke-static {p0, p1}, LO3/p;->c(LB4/g;LB4/i;)LB4/i;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final x(LK4/c;LB4/d;)Ljava/lang/Object;
    .locals 6

    iget v0, p0, Lh1/Y;->I:I

    packed-switch v0, :pswitch_data_0

    instance-of v0, p2, Lv0/h0;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lv0/h0;

    iget v1, v0, Lv0/h0;->O:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lv0/h0;->O:I

    goto :goto_0

    :cond_0
    new-instance v0, Lv0/h0;

    invoke-direct {v0, p0, p2}, Lv0/h0;-><init>(Lh1/Y;LB4/d;)V

    :goto_0
    iget-object p2, v0, Lv0/h0;->M:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, Lv0/h0;->O:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v4, :cond_2

    if-ne v2, v3, :cond_1

    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_3

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    iget-object p1, v0, Lv0/h0;->L:LK4/c;

    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_2

    :cond_3
    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p2, p0, Lh1/Y;->K:Ljava/lang/Object;

    check-cast p2, LD/j;

    iput-object p1, v0, Lv0/h0;->L:LK4/c;

    iput v4, v0, Lv0/h0;->O:I

    iget-object v2, p2, LD/j;->c:Ljava/lang/Object;

    monitor-enter v2

    :try_start_0
    iget-boolean v5, p2, LD/j;->b:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    monitor-exit v2

    if-eqz v5, :cond_4

    sget-object p2, Lx4/n;->a:Lx4/n;

    goto :goto_1

    :cond_4
    new-instance v2, LU4/g;

    invoke-static {v0}, LO3/v;->b(LB4/d;)LB4/d;

    move-result-object v5

    invoke-direct {v2, v4, v5}, LU4/g;-><init>(ILB4/d;)V

    invoke-virtual {v2}, LU4/g;->p()V

    iget-object v4, p2, LD/j;->c:Ljava/lang/Object;

    monitor-enter v4

    :try_start_1
    iget-object v5, p2, LD/j;->d:Ljava/lang/Object;

    check-cast v5, Ljava/util/ArrayList;

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v4

    new-instance v4, LF0/a;

    const/4 v5, 0x6

    invoke-direct {v4, p2, v5, v2}, LF0/a;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v2, v4}, LU4/g;->s(LK4/c;)V

    invoke-virtual {v2}, LU4/g;->o()Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_5

    goto :goto_1

    :cond_5
    sget-object p2, Lx4/n;->a:Lx4/n;

    :goto_1
    if-ne p2, v1, :cond_6

    goto :goto_4

    :cond_6
    :goto_2
    iget-object p2, p0, Lh1/Y;->J:Ljava/lang/Object;

    check-cast p2, Lv0/V;

    const/4 v2, 0x0

    iput-object v2, v0, Lv0/h0;->L:LK4/c;

    iput v3, v0, Lv0/h0;->O:I

    invoke-interface {p2, p1, v0}, Lv0/V;->x(LK4/c;LB4/d;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_7

    goto :goto_4

    :cond_7
    :goto_3
    move-object v1, p2

    :goto_4
    return-object v1

    :catchall_0
    move-exception p1

    monitor-exit v4

    throw p1

    :catchall_1
    move-exception p1

    monitor-exit v2

    throw p1

    :pswitch_0
    iget-object v0, p0, Lh1/Y;->K:Ljava/lang/Object;

    check-cast v0, Lh1/W;

    if-nez v0, :cond_9

    invoke-interface {p2}, LB4/d;->q()LB4/i;

    move-result-object v0

    sget-object v1, LB4/e;->I:LB4/e;

    invoke-interface {v0, v1}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object v0

    instance-of v1, v0, Lh1/W;

    if-eqz v1, :cond_8

    check-cast v0, Lh1/W;

    goto :goto_5

    :cond_8
    const/4 v0, 0x0

    :cond_9
    :goto_5
    new-instance v1, LU4/g;

    invoke-static {p2}, LO3/v;->b(LB4/d;)LB4/d;

    move-result-object p2

    const/4 v2, 0x1

    invoke-direct {v1, v2, p2}, LU4/g;-><init>(ILB4/d;)V

    invoke-virtual {v1}, LU4/g;->p()V

    new-instance p2, Lh1/X;

    invoke-direct {p2, v1, p0, p1}, Lh1/X;-><init>(LU4/g;Lh1/Y;LK4/c;)V

    if-eqz v0, :cond_b

    iget-object p1, v0, Lh1/W;->K:Landroid/view/Choreographer;

    iget-object v3, p0, Lh1/Y;->J:Ljava/lang/Object;

    check-cast v3, Landroid/view/Choreographer;

    invoke-static {p1, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, v0, Lh1/W;->M:Ljava/lang/Object;

    monitor-enter p1

    :try_start_2
    iget-object v3, v0, Lh1/W;->O:Ljava/util/ArrayList;

    invoke-virtual {v3, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-boolean v3, v0, Lh1/W;->R:Z

    if-nez v3, :cond_a

    iput-boolean v2, v0, Lh1/W;->R:Z

    iget-object v2, v0, Lh1/W;->K:Landroid/view/Choreographer;

    iget-object v3, v0, Lh1/W;->S:Lh1/V;

    invoke-virtual {v2, v3}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_6

    :catchall_2
    move-exception p2

    goto :goto_7

    :cond_a
    :goto_6
    monitor-exit p1

    new-instance p1, LG1/d;

    const/16 v2, 0xc

    invoke-direct {p1, v0, v2, p2}, LG1/d;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v1, p1}, LU4/g;->s(LK4/c;)V

    goto :goto_8

    :goto_7
    monitor-exit p1

    throw p2

    :cond_b
    iget-object p1, p0, Lh1/Y;->J:Ljava/lang/Object;

    check-cast p1, Landroid/view/Choreographer;

    invoke-virtual {p1, p2}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    new-instance p1, LG1/d;

    const/16 v0, 0xd

    invoke-direct {p1, p0, v0, p2}, LG1/d;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v1, p1}, LU4/g;->s(LK4/c;)V

    :goto_8
    invoke-virtual {v1}, LU4/g;->o()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
