.class public interface abstract LD/l;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lz/T;


# static fields
.field public static final b:Lz/c;

.field public static final c:Lz/c;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lz/c;

    const-string v1, "camerax.core.target.name"

    const-class v2, Ljava/lang/String;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lz/c;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/hardware/camera2/CaptureRequest$Key;)V

    sput-object v0, LD/l;->b:Lz/c;

    new-instance v0, Lz/c;

    const-string v1, "camerax.core.target.class"

    const-class v2, Ljava/lang/Class;

    invoke-direct {v0, v1, v2, v3}, Lz/c;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/hardware/camera2/CaptureRequest$Key;)V

    sput-object v0, LD/l;->c:Lz/c;

    return-void
.end method
