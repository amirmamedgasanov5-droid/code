.class public final Lq/z;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lq/G;


# instance fields
.field public final a:Lq/j;

.field public final b:LY/B;

.field public final c:I

.field public d:Z


# direct methods
.method public constructor <init>(Lq/j;ILY/B;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lq/z;->d:Z

    iput-object p1, p0, Lq/z;->a:Lq/j;

    iput p2, p0, Lq/z;->c:I

    iput-object p3, p0, Lq/z;->b:LY/B;

    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 1

    iget v0, p0, Lq/z;->c:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final b()V
    .locals 3

    iget-boolean v0, p0, Lq/z;->d:Z

    if-eqz v0, :cond_0

    const-string v0, "Camera2CapturePipeline"

    const-string v1, "cancel TriggerAePreCapture"

    invoke-static {v0, v1}, LP3/c5;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lq/z;->a:Lq/j;

    iget-object v0, v0, Lq/j;->O:Lq/e0;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lq/e0;->a(ZZ)V

    iget-object v0, p0, Lq/z;->b:LY/B;

    iput-boolean v1, v0, LY/B;->b:Z

    :cond_0
    return-void
.end method

.method public final c(Landroid/hardware/camera2/TotalCaptureResult;)LW3/a;
    .locals 4

    iget v0, p0, Lq/z;->c:I

    invoke-static {v0, p1}, Lq/K;->b(ILandroid/hardware/camera2/TotalCaptureResult;)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "Camera2CapturePipeline"

    const-string v0, "Trigger AE"

    invoke-static {p1, v0}, LP3/c5;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lq/z;->d:Z

    new-instance p1, LC/e;

    const/16 v0, 0xe

    invoke-direct {p1, v0, p0}, LC/e;-><init>(ILjava/lang/Object;)V

    invoke-static {p1}, LO3/D2;->a(LI1/j;)LI1/l;

    move-result-object p1

    invoke-static {p1}, LC/d;->b(LW3/a;)LC/d;

    move-result-object p1

    new-instance v0, LD/c;

    const/16 v1, 0xd

    invoke-direct {v0, v1}, LD/c;-><init>(I)V

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Lq3/i;

    const/4 v3, 0x1

    invoke-direct {v2, v3, v0}, Lq3/i;-><init>(ILjava/lang/Object;)V

    invoke-static {p1, v2, v1}, LC/h;->f(LW3/a;LC/a;Ljava/util/concurrent/Executor;)LC/b;

    move-result-object p1

    return-object p1

    :cond_0
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p1}, LC/h;->c(Ljava/lang/Object;)LC/j;

    move-result-object p1

    return-object p1
.end method
