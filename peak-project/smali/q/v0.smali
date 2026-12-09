.class public final Lq/v0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lq/i;


# instance fields
.field public final synthetic a:LL/e;


# direct methods
.method public constructor <init>(LL/e;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq/v0;->a:LL/e;

    return-void
.end method


# virtual methods
.method public final e(Landroid/hardware/camera2/TotalCaptureResult;)Z
    .locals 1

    iget-object v0, p0, Lq/v0;->a:LL/e;

    iget-object v0, v0, LL/e;->e:Ljava/lang/Object;

    check-cast v0, Lq/w0;

    invoke-interface {v0, p1}, Lq/w0;->e(Landroid/hardware/camera2/TotalCaptureResult;)V

    const/4 p1, 0x0

    return p1
.end method
