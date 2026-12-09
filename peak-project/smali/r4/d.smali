.class public final synthetic Lr4/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lr4/d;->I:I

    iput-object p2, p0, Lr4/d;->J:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 5

    iget v0, p0, Lr4/d;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Lr4/d;->J:Ljava/lang/Object;

    check-cast v0, Lv0/v0;

    iget-object v1, v0, Lv0/v0;->b:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    invoke-virtual {v0}, Lv0/v0;->w()LU4/f;

    move-result-object v2

    iget-object v3, v0, Lv0/v0;->t:LX4/P;

    invoke-virtual {v3}, LX4/P;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lv0/q0;

    sget-object v4, Lv0/q0;->J:Lv0/q0;

    invoke-virtual {v3, v4}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez v3, :cond_1

    monitor-exit v1

    if-eqz v2, :cond_0

    sget-object v0, Lx4/n;->a:Lx4/n;

    check-cast v2, LU4/g;

    invoke-virtual {v2, v0}, LU4/g;->y(Ljava/lang/Object;)V

    :cond_0
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :cond_1
    :try_start_1
    const-string v2, "Recomposer shutdown; frame clock awaiter will never resume"

    iget-object v0, v0, Lv0/v0;->d:Ljava/lang/Throwable;

    new-instance v3, Ljava/util/concurrent/CancellationException;

    invoke-direct {v3, v2}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    throw v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0

    :pswitch_0
    iget-object v0, p0, Lr4/d;->J:Ljava/lang/Object;

    check-cast v0, Lr4/f;

    invoke-virtual {v0}, Lr4/f;->k1()V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
