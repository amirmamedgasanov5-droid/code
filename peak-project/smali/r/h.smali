.class public final synthetic Lr/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic I:Lq/h;

.field public final synthetic J:Landroid/hardware/camera2/CameraCaptureSession;

.field public final synthetic K:I

.field public final synthetic L:J


# direct methods
.method public synthetic constructor <init>(Lq/h;Landroid/hardware/camera2/CameraCaptureSession;IJ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lr/h;->I:Lq/h;

    iput-object p2, p0, Lr/h;->J:Landroid/hardware/camera2/CameraCaptureSession;

    iput p3, p0, Lr/h;->K:I

    iput-wide p4, p0, Lr/h;->L:J

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    iget-object v0, p0, Lr/h;->I:Lq/h;

    iget-object v0, v0, Lq/h;->b:Ljava/lang/Object;

    check-cast v0, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    iget-object v1, p0, Lr/h;->J:Landroid/hardware/camera2/CameraCaptureSession;

    iget v2, p0, Lr/h;->K:I

    iget-wide v3, p0, Lr/h;->L:J

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;->onCaptureSequenceCompleted(Landroid/hardware/camera2/CameraCaptureSession;IJ)V

    return-void
.end method
