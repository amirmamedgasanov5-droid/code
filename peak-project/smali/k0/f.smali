.class public final Lk0/f;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic M:I

.field public N:I

.field public final synthetic O:Ljava/lang/Object;

.field public final synthetic P:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;LB4/d;I)V
    .locals 0

    iput p4, p0, Lk0/f;->M:I

    iput-object p1, p0, Lk0/f;->O:Ljava/lang/Object;

    iput-object p2, p0, Lk0/f;->P:Ljava/lang/Object;

    const/4 p1, 0x1

    invoke-direct {p0, p1, p3}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    iget v0, p0, Lk0/f;->M:I

    packed-switch v0, :pswitch_data_0

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Lk0/f;->N:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iput v2, p0, Lk0/f;->N:I

    iget-object p1, p0, Lk0/f;->P:Ljava/lang/Object;

    check-cast p1, Lv1/F;

    iget-object v1, p0, Lk0/f;->O:Ljava/lang/Object;

    check-cast v1, Lv1/g;

    invoke-virtual {v1, p1, p0}, Lv1/g;->c(Lv1/F;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    goto :goto_1

    :cond_2
    :goto_0
    move-object v0, p1

    :goto_1
    return-object v0

    :pswitch_0
    iget-object v0, p0, Lk0/f;->P:Ljava/lang/Object;

    check-cast v0, Lm0/b;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, p0, Lk0/f;->N:I

    sget-object v3, Lx4/n;->a:Lx4/n;

    const/4 v4, 0x0

    const/4 v5, 0x1

    iget-object v6, p0, Lk0/f;->O:Ljava/lang/Object;

    check-cast v6, Lm0/c;

    if-eqz v2, :cond_4

    if-ne v2, v5, :cond_3

    :try_start_0
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception p1

    goto :goto_5

    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    :try_start_1
    iget-object p1, v6, Lm0/c;->c:Lv0/g0;

    invoke-virtual {p1, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iput v5, p0, Lk0/f;->N:I

    iget-object p1, v0, Lm0/b;->b:LW4/c;

    invoke-virtual {p1, p0}, LW4/c;->o(LB4/d;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne p1, v1, :cond_5

    goto :goto_2

    :cond_5
    move-object p1, v3

    :goto_2
    if-ne p1, v1, :cond_6

    goto :goto_4

    :cond_6
    :goto_3
    iget-object p1, v6, Lm0/c;->c:Lv0/g0;

    invoke-virtual {p1, v4}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    move-object v1, v3

    :goto_4
    return-object v1

    :goto_5
    iget-object v0, v6, Lm0/c;->c:Lv0/g0;

    invoke-virtual {v0, v4}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    throw p1

    :pswitch_1
    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Lk0/f;->N:I

    sget-object v2, Lx4/n;->a:Lx4/n;

    const/4 v3, 0x0

    const/4 v4, 0x1

    iget-object v5, p0, Lk0/f;->O:Ljava/lang/Object;

    check-cast v5, Lk0/g;

    if-eqz v1, :cond_8

    if-ne v1, v4, :cond_7

    :try_start_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto/16 :goto_b

    :catchall_1
    move-exception p1

    goto/16 :goto_d

    :cond_7
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_8
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    new-instance p1, Lk0/e;

    invoke-direct {p1}, Lk0/e;-><init>()V

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lk0/d;

    new-instance v6, Lk0/b;

    iget-object v7, p0, Lk0/f;->P:Ljava/lang/Object;

    check-cast v7, Lm0/e;

    const/4 v8, 0x0

    invoke-direct {v6, v5, v7, v8}, Lk0/b;-><init>(Lk0/g;Lm0/e;I)V

    new-instance v8, Lk0/b;

    const/4 v9, 0x1

    invoke-direct {v8, v5, v7, v9}, Lk0/b;-><init>(Lk0/g;Lm0/e;I)V

    iget-object v7, v5, Lk0/g;->a:Landroid/view/View;

    invoke-direct {v1, p1, v6, v8, v7}, Lk0/d;-><init>(Lk0/e;Lk0/b;Lk0/b;Landroid/view/View;)V

    iget-object v6, v5, Lk0/g;->b:LK4/c;

    if-eqz v6, :cond_a

    invoke-interface {v6, v1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lk0/d;

    if-nez v6, :cond_9

    goto :goto_6

    :cond_9
    move-object v1, v6

    :cond_a
    :goto_6
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v6

    invoke-virtual {v7}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object v8

    if-eqz v8, :cond_b

    invoke-virtual {v8}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v8

    goto :goto_7

    :cond_b
    move-object v8, v3

    :goto_7
    if-eq v6, v8, :cond_d

    iget-object v6, v5, Lk0/g;->i:LH/i;

    if-nez v6, :cond_c

    new-instance v6, LH/i;

    const/4 v8, 0x5

    invoke-direct {v6, v5, v1, p1, v8}, LH/i;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    iput-object v6, v5, Lk0/g;->i:LH/i;

    :cond_c
    invoke-virtual {v7, v6}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_9

    :cond_d
    new-instance v6, Lk0/m;

    invoke-direct {v6, v1}, Lk0/m;-><init>(Lk0/d;)V

    invoke-virtual {v7, v6, v4}, Landroid/view/View;->startActionMode(Landroid/view/ActionMode$Callback;I)Landroid/view/ActionMode;

    move-result-object v1

    if-nez v1, :cond_e

    :goto_8
    move-object v0, v2

    goto :goto_c

    :cond_e
    iput-object v1, v5, Lk0/g;->h:Landroid/view/ActionMode;

    :goto_9
    :try_start_3
    iput v4, p0, Lk0/f;->N:I

    iget-object p1, p1, Lk0/e;->a:LW4/c;

    invoke-virtual {p1, p0}, LW4/c;->o(LB4/d;)Ljava/lang/Object;

    move-result-object p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-ne p1, v0, :cond_f

    goto :goto_a

    :cond_f
    move-object p1, v2

    :goto_a
    if-ne p1, v0, :cond_10

    goto :goto_c

    :cond_10
    :goto_b
    iget-object p1, v5, Lk0/g;->e:LF0/z;

    invoke-virtual {p1}, LF0/z;->a()V

    iget-object p1, v5, Lk0/g;->h:Landroid/view/ActionMode;

    if-eqz p1, :cond_11

    invoke-virtual {p1}, Landroid/view/ActionMode;->finish()V

    :cond_11
    iget-object p1, v5, Lk0/g;->i:LH/i;

    if-eqz p1, :cond_12

    iget-object v0, v5, Lk0/g;->a:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    :cond_12
    iput-object v3, v5, Lk0/g;->h:Landroid/view/ActionMode;

    goto :goto_8

    :goto_c
    return-object v0

    :goto_d
    iget-object v0, v5, Lk0/g;->e:LF0/z;

    invoke-virtual {v0}, LF0/z;->a()V

    iget-object v0, v5, Lk0/g;->h:Landroid/view/ActionMode;

    if-eqz v0, :cond_13

    invoke-virtual {v0}, Landroid/view/ActionMode;->finish()V

    :cond_13
    iget-object v0, v5, Lk0/g;->i:LH/i;

    if-eqz v0, :cond_14

    iget-object v1, v5, Lk0/g;->a:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    :cond_14
    iput-object v3, v5, Lk0/g;->h:Landroid/view/ActionMode;

    throw p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    iget v0, p0, Lk0/f;->M:I

    check-cast p1, LB4/d;

    packed-switch v0, :pswitch_data_0

    new-instance v0, Lk0/f;

    iget-object v1, p0, Lk0/f;->O:Ljava/lang/Object;

    check-cast v1, Lv1/g;

    iget-object v2, p0, Lk0/f;->P:Ljava/lang/Object;

    check-cast v2, Lv1/F;

    const/4 v3, 0x2

    invoke-direct {v0, v1, v2, p1, v3}, Lk0/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;LB4/d;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    invoke-virtual {v0, p1}, Lk0/f;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :pswitch_0
    new-instance v0, Lk0/f;

    iget-object v1, p0, Lk0/f;->O:Ljava/lang/Object;

    check-cast v1, Lm0/c;

    iget-object v2, p0, Lk0/f;->P:Ljava/lang/Object;

    check-cast v2, Lm0/b;

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, p1, v3}, Lk0/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;LB4/d;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    invoke-virtual {v0, p1}, Lk0/f;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :pswitch_1
    new-instance v0, Lk0/f;

    iget-object v1, p0, Lk0/f;->O:Ljava/lang/Object;

    check-cast v1, Lk0/g;

    iget-object v2, p0, Lk0/f;->P:Ljava/lang/Object;

    check-cast v2, Lm0/e;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, p1, v3}, Lk0/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;LB4/d;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    invoke-virtual {v0, p1}, Lk0/f;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
