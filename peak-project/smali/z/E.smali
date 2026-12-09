.class public final Lz/E;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lz/g0;
.implements Lz/G;
.implements LD/i;


# static fields
.field public static final J:Lz/c;

.field public static final K:Lz/c;

.field public static final L:Lz/c;

.field public static final M:Lz/c;

.field public static final N:Lz/c;

.field public static final O:Lz/c;

.field public static final P:Lz/c;

.field public static final Q:Lz/c;


# instance fields
.field public final I:Lz/P;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    new-instance v1, Lz/c;

    const-string v2, "camerax.core.imageCapture.captureMode"

    const/4 v3, 0x0

    invoke-direct {v1, v2, v0, v3}, Lz/c;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/hardware/camera2/CaptureRequest$Key;)V

    sput-object v1, Lz/E;->J:Lz/c;

    new-instance v1, Lz/c;

    const-string v2, "camerax.core.imageCapture.flashMode"

    invoke-direct {v1, v2, v0, v3}, Lz/c;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/hardware/camera2/CaptureRequest$Key;)V

    sput-object v1, Lz/E;->K:Lz/c;

    new-instance v1, Lz/c;

    const-string v2, "camerax.core.imageCapture.captureBundle"

    const-class v4, Lx/r;

    invoke-direct {v1, v2, v4, v3}, Lz/c;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/hardware/camera2/CaptureRequest$Key;)V

    sput-object v1, Lz/E;->L:Lz/c;

    new-instance v1, Lz/c;

    const-string v2, "camerax.core.imageCapture.bufferFormat"

    const-class v4, Ljava/lang/Integer;

    invoke-direct {v1, v2, v4, v3}, Lz/c;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/hardware/camera2/CaptureRequest$Key;)V

    sput-object v1, Lz/E;->M:Lz/c;

    new-instance v1, Lz/c;

    const-string v2, "camerax.core.imageCapture.imageReaderProxyProvider"

    const-class v4, Lx/C;

    invoke-direct {v1, v2, v4, v3}, Lz/c;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/hardware/camera2/CaptureRequest$Key;)V

    sput-object v1, Lz/E;->N:Lz/c;

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    new-instance v2, Lz/c;

    const-string v4, "camerax.core.imageCapture.useSoftwareJpegEncoder"

    invoke-direct {v2, v4, v1, v3}, Lz/c;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/hardware/camera2/CaptureRequest$Key;)V

    sput-object v2, Lz/E;->O:Lz/c;

    new-instance v1, Lz/c;

    const-string v2, "camerax.core.imageCapture.flashType"

    invoke-direct {v1, v2, v0, v3}, Lz/c;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/hardware/camera2/CaptureRequest$Key;)V

    sput-object v1, Lz/E;->P:Lz/c;

    new-instance v1, Lz/c;

    const-string v2, "camerax.core.imageCapture.jpegCompressionQuality"

    invoke-direct {v1, v2, v0, v3}, Lz/c;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/hardware/camera2/CaptureRequest$Key;)V

    sput-object v1, Lz/E;->Q:Lz/c;

    return-void
.end method

.method public constructor <init>(Lz/P;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lz/E;->I:Lz/P;

    return-void
.end method


# virtual methods
.method public final t()Lz/A;
    .locals 1

    iget-object v0, p0, Lz/E;->I:Lz/P;

    return-object v0
.end method

.method public final v()I
    .locals 1

    sget-object v0, Lz/F;->m:Lz/c;

    invoke-interface {p0, v0}, Lz/T;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method
