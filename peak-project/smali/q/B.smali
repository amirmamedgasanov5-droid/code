.class public final synthetic Lq/B;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LC/a;
.implements LI1/j;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput-object p2, p0, Lq/B;->J:Ljava/lang/Object;

    iput p1, p0, Lq/B;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;)LW3/a;
    .locals 3

    check-cast p1, Landroid/hardware/camera2/TotalCaptureResult;

    iget-object v0, p0, Lq/B;->J:Ljava/lang/Object;

    check-cast v0, Lq/F;

    iget v1, p0, Lq/B;->I:I

    invoke-static {v1, p1}, Lq/K;->b(ILandroid/hardware/camera2/TotalCaptureResult;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-wide v1, Lq/F;->j:J

    iput-wide v1, v0, Lq/F;->f:J

    :cond_0
    iget-object v0, v0, Lq/F;->h:Lq/D;

    invoke-virtual {v0, p1}, Lq/D;->c(Landroid/hardware/camera2/TotalCaptureResult;)LW3/a;

    move-result-object p1

    return-object p1
.end method

.method public b(LI1/i;)Ljava/lang/Object;
    .locals 4

    iget-object v0, p0, Lq/B;->J:Ljava/lang/Object;

    check-cast v0, LL/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lb/k;

    iget v2, p0, Lq/B;->I:I

    const/4 v3, 0x2

    invoke-direct {v1, v0, p1, v2, v3}, Lb/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;II)V

    iget-object p1, v0, LL/e;->d:Ljava/lang/Object;

    check-cast p1, LB/k;

    invoke-virtual {p1, v1}, LB/k;->execute(Ljava/lang/Runnable;)V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "setExposureCompensationIndex["

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "]"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
