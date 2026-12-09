.class public interface abstract Lz/g0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LD/l;
.implements LD/m;
.implements Lz/F;


# static fields
.field public static final A:Lz/c;

.field public static final B:Lz/c;

.field public static final C:Lz/c;

.field public static final D:Lz/c;

.field public static final E:Lz/c;

.field public static final F:Lz/c;

.field public static final G:Lz/c;

.field public static final H:Lz/c;

.field public static final y:Lz/c;

.field public static final z:Lz/c;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lz/c;

    const-string v1, "camerax.core.useCase.defaultSessionConfig"

    const-class v2, Lz/Z;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lz/c;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/hardware/camera2/CaptureRequest$Key;)V

    sput-object v0, Lz/g0;->y:Lz/c;

    new-instance v0, Lz/c;

    const-string v1, "camerax.core.useCase.defaultCaptureConfig"

    const-class v2, Lz/x;

    invoke-direct {v0, v1, v2, v3}, Lz/c;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/hardware/camera2/CaptureRequest$Key;)V

    sput-object v0, Lz/g0;->z:Lz/c;

    new-instance v0, Lz/c;

    const-string v1, "camerax.core.useCase.sessionConfigUnpacker"

    const-class v2, Lq/M;

    invoke-direct {v0, v1, v2, v3}, Lz/c;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/hardware/camera2/CaptureRequest$Key;)V

    sput-object v0, Lz/g0;->A:Lz/c;

    new-instance v0, Lz/c;

    const-string v1, "camerax.core.useCase.captureConfigUnpacker"

    const-class v2, Lq/y;

    invoke-direct {v0, v1, v2, v3}, Lz/c;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/hardware/camera2/CaptureRequest$Key;)V

    sput-object v0, Lz/g0;->B:Lz/c;

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    new-instance v1, Lz/c;

    const-string v2, "camerax.core.useCase.surfaceOccupancyPriority"

    invoke-direct {v1, v2, v0, v3}, Lz/c;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/hardware/camera2/CaptureRequest$Key;)V

    sput-object v1, Lz/g0;->C:Lz/c;

    new-instance v0, Lz/c;

    const-string v1, "camerax.core.useCase.cameraSelector"

    const-class v2, Lx/m;

    invoke-direct {v0, v1, v2, v3}, Lz/c;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/hardware/camera2/CaptureRequest$Key;)V

    sput-object v0, Lz/g0;->D:Lz/c;

    new-instance v0, Lz/c;

    const-string v1, "camerax.core.useCase.targetFrameRate"

    const-class v2, Landroid/util/Range;

    invoke-direct {v0, v1, v2, v3}, Lz/c;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/hardware/camera2/CaptureRequest$Key;)V

    sput-object v0, Lz/g0;->E:Lz/c;

    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    new-instance v1, Lz/c;

    const-string v2, "camerax.core.useCase.zslDisabled"

    invoke-direct {v1, v2, v0, v3}, Lz/c;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/hardware/camera2/CaptureRequest$Key;)V

    sput-object v1, Lz/g0;->F:Lz/c;

    new-instance v1, Lz/c;

    const-string v2, "camerax.core.useCase.highResolutionDisabled"

    invoke-direct {v1, v2, v0, v3}, Lz/c;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/hardware/camera2/CaptureRequest$Key;)V

    sput-object v1, Lz/g0;->G:Lz/c;

    new-instance v0, Lz/c;

    const-string v1, "camerax.core.useCase.captureType"

    const-class v2, Lz/i0;

    invoke-direct {v0, v1, v2, v3}, Lz/c;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/hardware/camera2/CaptureRequest$Key;)V

    sput-object v0, Lz/g0;->H:Lz/c;

    return-void
.end method


# virtual methods
.method public l()Lz/i0;
    .locals 1

    sget-object v0, Lz/g0;->H:Lz/c;

    invoke-interface {p0, v0}, Lz/T;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lz/i0;

    return-object v0
.end method
