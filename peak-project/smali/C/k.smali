.class public final LC/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:I

.field public final synthetic K:Ljava/lang/Object;

.field public final synthetic L:Ljava/lang/Object;


# direct methods
.method public constructor <init>(LC/l;ILW3/a;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, LC/k;->I:I

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LC/k;->L:Ljava/lang/Object;

    iput p2, p0, LC/k;->J:I

    iput-object p3, p0, LC/k;->K:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/widget/TextView;Landroid/graphics/Typeface;I)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, LC/k;->I:I

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LC/k;->K:Ljava/lang/Object;

    iput-object p2, p0, LC/k;->L:Ljava/lang/Object;

    iput p3, p0, LC/k;->J:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 12

    iget v0, p0, LC/k;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LC/k;->L:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/Typeface;

    iget v1, p0, LC/k;->J:I

    iget-object v2, p0, LC/k;->K:Ljava/lang/Object;

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v2, v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    return-void

    :pswitch_0
    iget v0, p0, LC/k;->J:I

    iget-object v1, p0, LC/k;->K:Ljava/lang/Object;

    check-cast v1, LW3/a;

    const-string v2, "Less than 0 remaining futures"

    iget-object v3, p0, LC/k;->L:Ljava/lang/Object;

    check-cast v3, LC/l;

    iget-object v4, v3, LC/l;->L:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v5, v3, LC/l;->J:Ljava/util/ArrayList;

    invoke-virtual {v3}, LC/l;->isDone()Z

    move-result v6

    iget-boolean v7, v3, LC/l;->K:Z

    if-nez v6, :cond_d

    if-nez v5, :cond_0

    goto/16 :goto_d

    :cond_0
    const/4 v6, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    :try_start_0
    invoke-interface {v1}, Ljava/util/concurrent/Future;->isDone()Z

    move-result v10

    const-string v11, "Tried to set value from future which is not done"

    invoke-static {v11, v10}, LO3/S3;->e(Ljava/lang/String;Z)V

    invoke-static {v1}, LC/h;->b(Ljava/util/concurrent/Future;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v5, v0, v1}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    move-result v0

    if-ltz v0, :cond_1

    goto :goto_0

    :cond_1
    move v8, v9

    :goto_0
    invoke-static {v2, v8}, LO3/S3;->e(Ljava/lang/String;Z)V

    if-nez v0, :cond_e

    iget-object v0, v3, LC/l;->J:Ljava/util/ArrayList;

    if-eqz v0, :cond_2

    iget-object v1, v3, LC/l;->N:LI1/i;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    :goto_1
    invoke-virtual {v1, v2}, LI1/i;->a(Ljava/lang/Object;)Z

    goto/16 :goto_e

    :cond_2
    invoke-virtual {v3}, LC/l;->isDone()Z

    move-result v0

    invoke-static {v6, v0}, LO3/S3;->e(Ljava/lang/String;Z)V

    goto/16 :goto_e

    :catchall_0
    move-exception v0

    goto/16 :goto_8

    :catch_0
    move-exception v0

    goto :goto_2

    :catch_1
    move-exception v0

    goto :goto_4

    :catch_2
    move-exception v0

    goto :goto_6

    :goto_2
    :try_start_1
    iget-object v1, v3, LC/l;->N:LI1/i;

    invoke-virtual {v1, v0}, LI1/i;->b(Ljava/lang/Throwable;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    move-result v0

    if-ltz v0, :cond_3

    goto :goto_3

    :cond_3
    move v8, v9

    :goto_3
    invoke-static {v2, v8}, LO3/S3;->e(Ljava/lang/String;Z)V

    if-nez v0, :cond_e

    iget-object v0, v3, LC/l;->J:Ljava/util/ArrayList;

    if-eqz v0, :cond_2

    iget-object v1, v3, LC/l;->N:LI1/i;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    goto :goto_1

    :goto_4
    if-eqz v7, :cond_4

    :try_start_2
    iget-object v1, v3, LC/l;->N:LI1/i;

    invoke-virtual {v1, v0}, LI1/i;->b(Ljava/lang/Throwable;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_4
    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    move-result v0

    if-ltz v0, :cond_5

    goto :goto_5

    :cond_5
    move v8, v9

    :goto_5
    invoke-static {v2, v8}, LO3/S3;->e(Ljava/lang/String;Z)V

    if-nez v0, :cond_e

    iget-object v0, v3, LC/l;->J:Ljava/util/ArrayList;

    if-eqz v0, :cond_2

    iget-object v1, v3, LC/l;->N:LI1/i;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    goto :goto_1

    :goto_6
    if-eqz v7, :cond_6

    :try_start_3
    iget-object v1, v3, LC/l;->N:LI1/i;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    invoke-virtual {v1, v0}, LI1/i;->b(Ljava/lang/Throwable;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :cond_6
    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    move-result v0

    if-ltz v0, :cond_7

    goto :goto_7

    :cond_7
    move v8, v9

    :goto_7
    invoke-static {v2, v8}, LO3/S3;->e(Ljava/lang/String;Z)V

    if-nez v0, :cond_e

    iget-object v0, v3, LC/l;->J:Ljava/util/ArrayList;

    if-eqz v0, :cond_2

    iget-object v1, v3, LC/l;->N:LI1/i;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    goto :goto_1

    :catch_3
    if-eqz v7, :cond_b

    :try_start_4
    invoke-virtual {v3, v9}, LC/l;->cancel(Z)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_b

    :goto_8
    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    move-result v1

    if-ltz v1, :cond_8

    goto :goto_9

    :cond_8
    move v8, v9

    :goto_9
    invoke-static {v2, v8}, LO3/S3;->e(Ljava/lang/String;Z)V

    if-nez v1, :cond_a

    iget-object v1, v3, LC/l;->J:Ljava/util/ArrayList;

    if-eqz v1, :cond_9

    iget-object v2, v3, LC/l;->N:LI1/i;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v2, v3}, LI1/i;->a(Ljava/lang/Object;)Z

    goto :goto_a

    :cond_9
    invoke-virtual {v3}, LC/l;->isDone()Z

    move-result v1

    invoke-static {v6, v1}, LO3/S3;->e(Ljava/lang/String;Z)V

    :cond_a
    :goto_a
    throw v0

    :cond_b
    :goto_b
    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    move-result v0

    if-ltz v0, :cond_c

    goto :goto_c

    :cond_c
    move v8, v9

    :goto_c
    invoke-static {v2, v8}, LO3/S3;->e(Ljava/lang/String;Z)V

    if-nez v0, :cond_e

    iget-object v0, v3, LC/l;->J:Ljava/util/ArrayList;

    if-eqz v0, :cond_2

    iget-object v1, v3, LC/l;->N:LI1/i;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    goto/16 :goto_1

    :cond_d
    :goto_d
    const-string v0, "Future was done before all dependencies completed"

    invoke-static {v0, v7}, LO3/S3;->e(Ljava/lang/String;Z)V

    :cond_e
    :goto_e
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
