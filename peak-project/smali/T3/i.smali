.class public final LT3/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/concurrent/Executor;


# instance fields
.field public final synthetic I:I

.field public final J:Landroid/os/Handler;


# direct methods
.method public constructor <init>()V
    .locals 4

    const/4 v0, 0x0

    iput v0, p0, LT3/i;->I:I

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, LK3/d;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    const/4 v2, 0x3

    const/4 v3, 0x0

    .line 3
    invoke-direct {v0, v1, v2, v3}, LK3/d;-><init>(Landroid/os/Looper;IZ)V

    .line 4
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 5
    iput-object v0, p0, LT3/i;->J:Landroid/os/Handler;

    return-void
.end method

.method public synthetic constructor <init>(LK3/d;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, LT3/i;->I:I

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LT3/i;->J:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public final execute(Ljava/lang/Runnable;)V
    .locals 1

    iget v0, p0, LT3/i;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LT3/i;->J:Landroid/os/Handler;

    check-cast v0, LK3/d;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :pswitch_0
    iget-object v0, p0, LT3/i;->J:Landroid/os/Handler;

    check-cast v0, LK3/d;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
