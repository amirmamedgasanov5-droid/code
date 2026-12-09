.class public final Lx/q;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LD/l;


# static fields
.field public static final J:Lz/c;

.field public static final K:Lz/c;

.field public static final L:Lz/c;

.field public static final M:Lz/c;

.field public static final N:Lz/c;

.field public static final O:Lz/c;

.field public static final P:Lz/c;


# instance fields
.field public final I:Lz/P;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lz/c;

    const-string v1, "camerax.core.appConfig.cameraFactoryProvider"

    const-class v2, Lo/a;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lz/c;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/hardware/camera2/CaptureRequest$Key;)V

    sput-object v0, Lx/q;->J:Lz/c;

    new-instance v0, Lz/c;

    const-string v1, "camerax.core.appConfig.deviceSurfaceManagerProvider"

    const-class v2, Lo/b;

    invoke-direct {v0, v1, v2, v3}, Lz/c;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/hardware/camera2/CaptureRequest$Key;)V

    sput-object v0, Lx/q;->K:Lz/c;

    new-instance v0, Lz/c;

    const-string v1, "camerax.core.appConfig.useCaseConfigFactoryProvider"

    const-class v2, Lo/c;

    invoke-direct {v0, v1, v2, v3}, Lz/c;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/hardware/camera2/CaptureRequest$Key;)V

    sput-object v0, Lx/q;->L:Lz/c;

    new-instance v0, Lz/c;

    const-string v1, "camerax.core.appConfig.cameraExecutor"

    const-class v2, Ljava/util/concurrent/Executor;

    invoke-direct {v0, v1, v2, v3}, Lz/c;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/hardware/camera2/CaptureRequest$Key;)V

    sput-object v0, Lx/q;->M:Lz/c;

    new-instance v0, Lz/c;

    const-string v1, "camerax.core.appConfig.schedulerHandler"

    const-class v2, Landroid/os/Handler;

    invoke-direct {v0, v1, v2, v3}, Lz/c;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/hardware/camera2/CaptureRequest$Key;)V

    sput-object v0, Lx/q;->N:Lz/c;

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    new-instance v1, Lz/c;

    const-string v2, "camerax.core.appConfig.minimumLoggingLevel"

    invoke-direct {v1, v2, v0, v3}, Lz/c;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/hardware/camera2/CaptureRequest$Key;)V

    sput-object v1, Lx/q;->O:Lz/c;

    new-instance v0, Lz/c;

    const-string v1, "camerax.core.appConfig.availableCamerasLimiter"

    const-class v2, Lx/m;

    invoke-direct {v0, v1, v2, v3}, Lz/c;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/hardware/camera2/CaptureRequest$Key;)V

    sput-object v0, Lx/q;->P:Lz/c;

    return-void
.end method

.method public constructor <init>(Lz/P;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lx/q;->I:Lz/P;

    return-void
.end method


# virtual methods
.method public final t()Lz/A;
    .locals 1

    iget-object v0, p0, Lx/q;->I:Lz/P;

    return-object v0
.end method
