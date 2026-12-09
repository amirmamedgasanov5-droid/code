.class public final Lq/J;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lq/G;


# static fields
.field public static final e:J

.field public static final synthetic f:I


# instance fields
.field public final a:Lq/j;

.field public final b:I

.field public c:Z

.field public final d:LB/k;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x2

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v0

    sput-wide v0, Lq/J;->e:J

    return-void
.end method

.method public constructor <init>(Lq/j;ILB/k;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lq/J;->c:Z

    iput-object p1, p0, Lq/J;->a:Lq/j;

    iput p2, p0, Lq/J;->b:I

    iput-object p3, p0, Lq/J;->d:LB/k;

    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 1

    iget v0, p0, Lq/J;->b:I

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

    iget-boolean v0, p0, Lq/J;->c:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lq/J;->a:Lq/j;

    iget-object v0, v0, Lq/j;->Q:Lq/u0;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lq/u0;->a(LI1/i;Z)V

    const-string v0, "Camera2CapturePipeline"

    const-string v1, "Turn off torch"

    invoke-static {v0, v1}, LP3/c5;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public final c(Landroid/hardware/camera2/TotalCaptureResult;)LW3/a;
    .locals 4

    iget v0, p0, Lq/J;->b:I

    invoke-static {v0, p1}, Lq/K;->b(ILandroid/hardware/camera2/TotalCaptureResult;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lq/J;->a:Lq/j;

    iget-boolean p1, p1, Lq/j;->W:Z

    const-string v0, "Camera2CapturePipeline"

    if-eqz p1, :cond_0

    const-string p1, "Torch already on, not turn on"

    invoke-static {v0, p1}, LP3/c5;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const-string p1, "Turn on torch"

    invoke-static {v0, p1}, LP3/c5;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lq/J;->c:Z

    new-instance p1, Lq/I;

    invoke-direct {p1, p0}, Lq/I;-><init>(Lq/J;)V

    invoke-static {p1}, LO3/D2;->a(LI1/j;)LI1/l;

    move-result-object p1

    invoke-static {p1}, LC/d;->b(LW3/a;)LC/d;

    move-result-object p1

    new-instance v0, Lq/I;

    invoke-direct {v0, p0}, Lq/I;-><init>(Lq/J;)V

    iget-object v1, p0, Lq/J;->d:LB/k;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v0, v1}, LC/h;->f(LW3/a;LC/a;Ljava/util/concurrent/Executor;)LC/b;

    move-result-object p1

    new-instance v0, LD/c;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, LD/c;-><init>(I)V

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object v1

    new-instance v2, Lq3/i;

    const/4 v3, 0x1

    invoke-direct {v2, v3, v0}, Lq3/i;-><init>(ILjava/lang/Object;)V

    invoke-static {p1, v2, v1}, LC/h;->f(LW3/a;LC/a;Ljava/util/concurrent/Executor;)LC/b;

    move-result-object p1

    return-object p1

    :cond_1
    :goto_0
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p1}, LC/h;->c(Ljava/lang/Object;)LC/j;

    move-result-object p1

    return-object p1
.end method
