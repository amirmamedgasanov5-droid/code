.class public final synthetic Lq/o0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lq/q0;

.field public final synthetic K:Lq/q0;


# direct methods
.method public synthetic constructor <init>(Lq/q0;Lq/q0;I)V
    .locals 0

    iput p3, p0, Lq/o0;->I:I

    iput-object p1, p0, Lq/o0;->J:Lq/q0;

    iput-object p2, p0, Lq/o0;->K:Lq/q0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    iget v0, p0, Lq/o0;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Lq/o0;->J:Lq/q0;

    iget-object v1, v0, Lq/q0;->f:Lq/W;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, v0, Lq/q0;->f:Lq/W;

    iget-object v1, p0, Lq/o0;->K:Lq/q0;

    invoke-virtual {v0, v1}, Lq/W;->g(Lq/q0;)V

    return-void

    :pswitch_0
    iget-object v0, p0, Lq/o0;->J:Lq/q0;

    iget-object v1, p0, Lq/o0;->K:Lq/q0;

    iget-object v2, v0, Lq/q0;->b:LP3/j5;

    iget-object v3, v2, LP3/j5;->J:Ljava/lang/Object;

    monitor-enter v3

    :try_start_0
    iget-object v4, v2, LP3/j5;->K:Ljava/lang/Object;

    check-cast v4, Ljava/util/LinkedHashSet;

    invoke-interface {v4, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    iget-object v2, v2, LP3/j5;->L:Ljava/lang/Object;

    check-cast v2, Ljava/util/LinkedHashSet;

    invoke-interface {v2, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v0, v1}, Lq/q0;->g(Lq/q0;)V

    iget-object v2, v0, Lq/q0;->f:Lq/W;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, v0, Lq/q0;->f:Lq/W;

    invoke-virtual {v0, v1}, Lq/W;->c(Lq/q0;)V

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
