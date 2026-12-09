.class public interface abstract LD/m;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lz/T;


# static fields
.field public static final d:Lz/c;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lz/c;

    const-string v1, "camerax.core.useCaseEventCallback"

    const-class v2, Lx/W;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lz/c;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/hardware/camera2/CaptureRequest$Key;)V

    sput-object v0, LD/m;->d:Lz/c;

    return-void
.end method
