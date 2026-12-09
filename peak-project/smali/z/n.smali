.class public interface abstract Lz/n;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lz/T;


# static fields
.field public static final i:Lz/c;

.field public static final j:Lz/c;

.field public static final k:Lz/c;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lz/c;

    const-string v1, "camerax.core.camera.useCaseConfigFactory"

    const-class v2, Lz/j0;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lz/c;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/hardware/camera2/CaptureRequest$Key;)V

    sput-object v0, Lz/n;->i:Lz/c;

    new-instance v0, Lz/c;

    const-string v1, "camerax.core.camera.useCaseCombinationRequiredRule"

    const-class v2, Ljava/lang/Integer;

    invoke-direct {v0, v1, v2, v3}, Lz/c;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/hardware/camera2/CaptureRequest$Key;)V

    sput-object v0, Lz/n;->j:Lz/c;

    new-instance v0, Lz/c;

    const-string v1, "camerax.core.camera.SessionProcessor"

    const-class v2, Lz/a0;

    invoke-direct {v0, v1, v2, v3}, Lz/c;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/hardware/camera2/CaptureRequest$Key;)V

    sput-object v0, Lz/n;->k:Lz/c;

    return-void
.end method
