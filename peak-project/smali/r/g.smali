.class public final synthetic Lr/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic I:Lq/h;

.field public final synthetic J:Landroid/hardware/camera2/CameraCaptureSession;

.field public final synthetic K:Landroid/hardware/camera2/CaptureRequest;

.field public final synthetic L:J

.field public final synthetic M:J


# direct methods
.method public synthetic constructor <init>(Lq/h;Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;JJ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lr/g;->I:Lq/h;

    iput-object p2, p0, Lr/g;->J:Landroid/hardware/camera2/CameraCaptureSession;

    iput-object p3, p0, Lr/g;->K:Landroid/hardware/camera2/CaptureRequest;

    iput-wide p4, p0, Lr/g;->L:J

    iput-wide p6, p0, Lr/g;->M:J

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    iget-object v0, p0, Lr/g;->I:Lq/h;

    iget-object v0, v0, Lq/h;->b:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    iget-object v2, p0, Lr/g;->J:Landroid/hardware/camera2/CameraCaptureSession;

    iget-object v3, p0, Lr/g;->K:Landroid/hardware/camera2/CaptureRequest;

    iget-wide v4, p0, Lr/g;->L:J

    iget-wide v6, p0, Lr/g;->M:J

    invoke-virtual/range {v1 .. v7}, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;->onCaptureStarted(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;JJ)V

    return-void
.end method
