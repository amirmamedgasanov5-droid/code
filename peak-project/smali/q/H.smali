.class public final Lq/H;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lq/i;


# instance fields
.field public a:LI1/i;

.field public final b:LI1/l;

.field public final c:J

.field public final d:LD/c;

.field public volatile e:Ljava/lang/Long;


# direct methods
.method public constructor <init>(JLD/c;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, LC/e;

    const/16 v1, 0x11

    invoke-direct {v0, v1, p0}, LC/e;-><init>(ILjava/lang/Object;)V

    invoke-static {v0}, LO3/D2;->a(LI1/j;)LI1/l;

    move-result-object v0

    iput-object v0, p0, Lq/H;->b:LI1/l;

    const/4 v0, 0x0

    iput-object v0, p0, Lq/H;->e:Ljava/lang/Long;

    iput-wide p1, p0, Lq/H;->c:J

    iput-object p3, p0, Lq/H;->d:LD/c;

    return-void
.end method


# virtual methods
.method public final e(Landroid/hardware/camera2/TotalCaptureResult;)Z
    .locals 8

    sget-object v0, Landroid/hardware/camera2/CaptureResult;->SENSOR_TIMESTAMP:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lq/H;->e:Ljava/lang/Long;

    if-nez v1, :cond_0

    iput-object v0, p0, Lq/H;->e:Ljava/lang/Long;

    :cond_0
    iget-object v1, p0, Lq/H;->e:Ljava/lang/Long;

    const-wide/16 v2, 0x0

    iget-wide v4, p0, Lq/H;->c:J

    cmp-long v2, v2, v4

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    sub-long/2addr v4, v6

    iget-wide v6, p0, Lq/H;->c:J

    cmp-long v2, v4, v6

    if-lez v2, :cond_1

    iget-object p1, p0, Lq/H;->a:LI1/i;

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, LI1/i;->a(Ljava/lang/Object;)Z

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "Wait for capture result timeout, current:"

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " first: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Camera2CapturePipeline"

    invoke-static {v0, p1}, LP3/c5;->a(Ljava/lang/String;Ljava/lang/String;)V

    return v3

    :cond_1
    iget-object v0, p0, Lq/H;->d:LD/c;

    if-eqz v0, :cond_2

    iget v0, v0, LD/c;->I:I

    packed-switch v0, :pswitch_data_0

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lq/K;->a(Landroid/hardware/camera2/TotalCaptureResult;Z)Z

    move-result v0

    goto :goto_0

    :pswitch_0
    const/4 v0, 0x0

    invoke-static {p1, v0}, Lq/K;->a(Landroid/hardware/camera2/TotalCaptureResult;Z)Z

    move-result v0

    :goto_0
    if-nez v0, :cond_2

    const/4 p1, 0x0

    return p1

    :cond_2
    iget-object v0, p0, Lq/H;->a:LI1/i;

    invoke-virtual {v0, p1}, LI1/i;->a(Ljava/lang/Object;)Z

    return v3

    :pswitch_data_0
    .packed-switch 0xe
        :pswitch_0
    .end packed-switch
.end method
