.class public final LJ/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lz/g0;
.implements Lz/G;
.implements Lz/T;


# static fields
.field public static final J:Lz/c;


# instance fields
.field public final I:Lz/P;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lz/c;

    const-string v1, "camerax.core.streamSharing.captureTypes"

    const-class v2, Ljava/util/List;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lz/c;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/hardware/camera2/CaptureRequest$Key;)V

    sput-object v0, LJ/d;->J:Lz/c;

    return-void
.end method

.method public constructor <init>(Lz/P;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LJ/d;->I:Lz/P;

    return-void
.end method


# virtual methods
.method public final t()Lz/A;
    .locals 1

    iget-object v0, p0, LJ/d;->I:Lz/P;

    return-object v0
.end method
