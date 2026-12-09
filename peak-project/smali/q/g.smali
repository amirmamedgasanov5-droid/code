.class public final synthetic Lq/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lq/i;


# instance fields
.field public final synthetic a:J

.field public final synthetic b:LI1/i;


# direct methods
.method public synthetic constructor <init>(JLI1/i;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lq/g;->a:J

    iput-object p3, p0, Lq/g;->b:LI1/i;

    return-void
.end method


# virtual methods
.method public final e(Landroid/hardware/camera2/TotalCaptureResult;)Z
    .locals 2

    iget-wide v0, p0, Lq/g;->a:J

    invoke-static {p1, v0, v1}, Lq/j;->r(Landroid/hardware/camera2/TotalCaptureResult;J)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    iget-object v0, p0, Lq/g;->b:LI1/i;

    invoke-virtual {v0, p1}, LI1/i;->a(Ljava/lang/Object;)Z

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
