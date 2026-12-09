.class public final Lq/x0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lr/p;

.field public final b:LB/d;

.field public c:Z

.field public d:Z

.field public final e:Z

.field public final f:Z

.field public g:Lx/L;

.field public h:LJ/e;

.field public i:Lx/S;

.field public j:Landroid/media/ImageWriter;


# direct methods
.method public constructor <init>(Lr/p;)V
    .locals 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lq/x0;->c:Z

    iput-boolean v0, p0, Lq/x0;->d:Z

    iput-boolean v0, p0, Lq/x0;->e:Z

    iput-boolean v0, p0, Lq/x0;->f:Z

    iput-object p1, p0, Lq/x0;->a:Lr/p;

    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->REQUEST_AVAILABLE_CAPABILITIES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p1, v1}, Lr/p;->a(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    const/4 v1, 0x1

    if-eqz p1, :cond_1

    array-length v2, p1

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_1

    aget v4, p1, v3

    const/4 v5, 0x4

    if-ne v4, v5, :cond_0

    move p1, v1

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    move p1, v0

    :goto_1
    iput-boolean p1, p0, Lq/x0;->e:Z

    sget-object p1, Lt/k;->a:Lq/p;

    const-class v2, Lt/I;

    invoke-virtual {p1, v2}, Lq/p;->B(Ljava/lang/Class;)Lz/S;

    move-result-object p1

    if-eqz p1, :cond_2

    move v0, v1

    :cond_2
    iput-boolean v0, p0, Lq/x0;->f:Z

    new-instance p1, LB/d;

    new-instance v0, LD/c;

    const/16 v1, 0x12

    invoke-direct {v0, v1}, LD/c;-><init>(I)V

    invoke-direct {p1, v0}, LB/d;-><init>(LD/c;)V

    iput-object p1, p0, Lq/x0;->b:LB/d;

    return-void
.end method
