.class public interface abstract Lz/F;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lz/T;


# static fields
.field public static final m:Lz/c;

.field public static final n:Lz/c;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    new-instance v1, Lz/c;

    const-string v2, "camerax.core.imageInput.inputFormat"

    const/4 v3, 0x0

    invoke-direct {v1, v2, v0, v3}, Lz/c;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/hardware/camera2/CaptureRequest$Key;)V

    sput-object v1, Lz/F;->m:Lz/c;

    new-instance v0, Lz/c;

    const-string v1, "camerax.core.imageInput.inputDynamicRange"

    const-class v2, Lx/s;

    invoke-direct {v0, v1, v2, v3}, Lz/c;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/hardware/camera2/CaptureRequest$Key;)V

    sput-object v0, Lz/F;->n:Lz/c;

    return-void
.end method


# virtual methods
.method public v()I
    .locals 1

    sget-object v0, Lz/F;->m:Lz/c;

    invoke-interface {p0, v0}, Lz/T;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method
