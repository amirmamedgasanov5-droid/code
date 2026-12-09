.class public final Lr/r;
.super Landroid/hardware/camera2/CameraDevice$StateCallback;
.source "SourceFile"


# instance fields
.field public final a:Landroid/hardware/camera2/CameraDevice$StateCallback;

.field public final b:LB/k;


# direct methods
.method public constructor <init>(LB/k;Landroid/hardware/camera2/CameraDevice$StateCallback;)V
    .locals 0

    invoke-direct {p0}, Landroid/hardware/camera2/CameraDevice$StateCallback;-><init>()V

    iput-object p1, p0, Lr/r;->b:LB/k;

    iput-object p2, p0, Lr/r;->a:Landroid/hardware/camera2/CameraDevice$StateCallback;

    return-void
.end method


# virtual methods
.method public final onClosed(Landroid/hardware/camera2/CameraDevice;)V
    .locals 2

    new-instance v0, Lr/q;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lr/q;-><init>(Lr/r;Landroid/hardware/camera2/CameraDevice;I)V

    iget-object p1, p0, Lr/r;->b:LB/k;

    invoke-virtual {p1, v0}, LB/k;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final onDisconnected(Landroid/hardware/camera2/CameraDevice;)V
    .locals 2

    new-instance v0, Lr/q;

    const/4 v1, 0x1

    invoke-direct {v0, p0, p1, v1}, Lr/q;-><init>(Lr/r;Landroid/hardware/camera2/CameraDevice;I)V

    iget-object p1, p0, Lr/r;->b:LB/k;

    invoke-virtual {p1, v0}, LB/k;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final onError(Landroid/hardware/camera2/CameraDevice;I)V
    .locals 2

    new-instance v0, Lb/k;

    const/4 v1, 0x4

    invoke-direct {v0, p0, p1, p2, v1}, Lb/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;II)V

    iget-object p1, p0, Lr/r;->b:LB/k;

    invoke-virtual {p1, v0}, LB/k;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final onOpened(Landroid/hardware/camera2/CameraDevice;)V
    .locals 2

    new-instance v0, Lr/q;

    const/4 v1, 0x2

    invoke-direct {v0, p0, p1, v1}, Lr/q;-><init>(Lr/r;Landroid/hardware/camera2/CameraDevice;I)V

    iget-object p1, p0, Lr/r;->b:LB/k;

    invoke-virtual {p1, v0}, LB/k;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
