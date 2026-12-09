.class public final synthetic Lq/l;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lq/t;

.field public final synthetic K:Ljava/util/ArrayList;


# direct methods
.method public synthetic constructor <init>(Lq/t;Ljava/util/ArrayList;I)V
    .locals 0

    iput p3, p0, Lq/l;->I:I

    iput-object p1, p0, Lq/l;->J:Lq/t;

    iput-object p2, p0, Lq/l;->K:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 9

    iget v0, p0, Lq/l;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Lq/l;->J:Lq/t;

    iget-object v1, p0, Lq/l;->K:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v3, 0x0

    move v4, v3

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lq/b;

    iget-object v7, v0, Lq/t;->I:Ly/h;

    iget-object v8, v5, Lq/b;->a:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ly/h;->q(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_0

    iget-object v7, v0, Lq/t;->I:Ly/h;

    iget-object v8, v5, Lq/b;->a:Ljava/lang/String;

    iget-object v7, v7, Ly/h;->K:Ljava/lang/Object;

    check-cast v7, Ljava/util/LinkedHashMap;

    invoke-interface {v7, v8}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v7, v5, Lq/b;->a:Ljava/lang/String;

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v5, v5, Lq/b;->b:Ljava/lang/Class;

    const-class v7, Lx/J;

    if-ne v5, v7, :cond_0

    move v4, v6

    goto :goto_0

    :cond_1
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    goto/16 :goto_2

    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v5, "Use cases ["

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, ", "

    invoke-static {v5, v2}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "] now DETACHED for camera"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lq/t;->r(Ljava/lang/String;Ljava/lang/Throwable;)V

    if-eqz v4, :cond_3

    iget-object v1, v0, Lq/t;->N:Lq/j;

    iget-object v1, v1, Lq/j;->O:Lq/e0;

    iput-object v2, v1, Lq/e0;->e:Landroid/util/Rational;

    :cond_3
    invoke-virtual {v0}, Lq/t;->i()V

    iget-object v1, v0, Lq/t;->I:Ly/h;

    invoke-virtual {v1}, Ly/h;->m()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, v0, Lq/t;->N:Lq/j;

    iget-object v1, v1, Lq/j;->S:Lq/x0;

    iput-boolean v3, v1, Lq/x0;->c:Z

    goto :goto_1

    :cond_4
    invoke-virtual {v0}, Lq/t;->K()V

    :goto_1
    iget-object v1, v0, Lq/t;->I:Ly/h;

    invoke-virtual {v1}, Ly/h;->l()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    const/4 v4, 0x4

    if-eqz v1, :cond_9

    iget-object v1, v0, Lq/t;->N:Lq/j;

    invoke-virtual {v1}, Lq/j;->f()V

    invoke-virtual {v0}, Lq/t;->C()V

    iget-object v1, v0, Lq/t;->N:Lq/j;

    invoke-virtual {v1, v3}, Lq/j;->s(Z)V

    invoke-virtual {v0}, Lq/t;->x()Lq/X;

    move-result-object v1

    iput-object v1, v0, Lq/t;->S:Lq/X;

    const-string v1, "Closing camera."

    invoke-virtual {v0, v1, v2}, Lq/t;->r(Ljava/lang/String;Ljava/lang/Throwable;)V

    iget v1, v0, Lq/t;->h0:I

    invoke-static {v1}, Lq/q;->g(I)I

    move-result v1

    if-eq v1, v6, :cond_7

    const/4 v3, 0x2

    const/4 v5, 0x6

    if-eq v1, v3, :cond_6

    const/4 v3, 0x3

    if-eq v1, v3, :cond_5

    if-eq v1, v4, :cond_5

    if-eq v1, v5, :cond_6

    iget v1, v0, Lq/t;->h0:I

    invoke-static {v1}, Lq/q;->h(I)Ljava/lang/String;

    move-result-object v1

    const-string v3, "close() ignored due to being in state: "

    invoke-virtual {v3, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Lq/t;->r(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_2

    :cond_5
    invoke-virtual {v0, v5}, Lq/t;->D(I)V

    invoke-virtual {v0}, Lq/t;->p()V

    goto :goto_2

    :cond_6
    iget-object v1, v0, Lq/t;->O:Lq/s;

    invoke-virtual {v1}, Lq/s;->a()Z

    move-result v1

    invoke-virtual {v0, v5}, Lq/t;->D(I)V

    if-eqz v1, :cond_a

    invoke-virtual {v0}, Lq/t;->w()Z

    move-result v1

    invoke-static {v2, v1}, LO3/S3;->e(Ljava/lang/String;Z)V

    invoke-virtual {v0}, Lq/t;->s()V

    goto :goto_2

    :cond_7
    iget-object v1, v0, Lq/t;->Q:Landroid/hardware/camera2/CameraDevice;

    if-nez v1, :cond_8

    move v3, v6

    :cond_8
    invoke-static {v2, v3}, LO3/S3;->e(Ljava/lang/String;Z)V

    invoke-virtual {v0, v6}, Lq/t;->D(I)V

    goto :goto_2

    :cond_9
    invoke-virtual {v0}, Lq/t;->J()V

    invoke-virtual {v0}, Lq/t;->C()V

    iget v1, v0, Lq/t;->h0:I

    if-ne v1, v4, :cond_a

    invoke-virtual {v0}, Lq/t;->z()V

    :cond_a
    :goto_2
    return-void

    :pswitch_0
    iget-object v0, p0, Lq/l;->K:Ljava/util/ArrayList;

    iget-object v1, p0, Lq/l;->J:Lq/t;

    iget-object v2, v1, Lq/t;->N:Lq/j;

    :try_start_0
    invoke-virtual {v1, v0}, Lq/t;->G(Ljava/util/ArrayList;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v2}, Lq/j;->f()V

    return-void

    :catchall_0
    move-exception v0

    invoke-virtual {v2}, Lq/j;->f()V

    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
