.class public final Lz/x;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final i:Lz/c;

.field public static final j:Lz/c;

.field public static final k:Lz/c;


# instance fields
.field public final a:Ljava/util/ArrayList;

.field public final b:Lz/P;

.field public final c:I

.field public final d:Landroid/util/Range;

.field public final e:Ljava/util/List;

.field public final f:Z

.field public final g:Lz/d0;

.field public final h:Lz/m;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    new-instance v1, Lz/c;

    const-string v2, "camerax.core.captureConfig.rotation"

    const/4 v3, 0x0

    invoke-direct {v1, v2, v0, v3}, Lz/c;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/hardware/camera2/CaptureRequest$Key;)V

    sput-object v1, Lz/x;->i:Lz/c;

    new-instance v0, Lz/c;

    const-string v1, "camerax.core.captureConfig.jpegQuality"

    const-class v2, Ljava/lang/Integer;

    invoke-direct {v0, v1, v2, v3}, Lz/c;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/hardware/camera2/CaptureRequest$Key;)V

    sput-object v0, Lz/x;->j:Lz/c;

    new-instance v0, Lz/c;

    const-string v1, "camerax.core.captureConfig.resolvedFrameRate"

    const-class v2, Landroid/util/Range;

    invoke-direct {v0, v1, v2, v3}, Lz/c;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/hardware/camera2/CaptureRequest$Key;)V

    sput-object v0, Lz/x;->k:Lz/c;

    return-void
.end method

.method public constructor <init>(Ljava/util/ArrayList;Lz/P;ILandroid/util/Range;Ljava/util/ArrayList;ZLz/d0;Lz/m;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lz/x;->a:Ljava/util/ArrayList;

    iput-object p2, p0, Lz/x;->b:Lz/P;

    iput p3, p0, Lz/x;->c:I

    iput-object p4, p0, Lz/x;->d:Landroid/util/Range;

    invoke-static {p5}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lz/x;->e:Ljava/util/List;

    iput-boolean p6, p0, Lz/x;->f:Z

    iput-object p7, p0, Lz/x;->g:Lz/d0;

    iput-object p8, p0, Lz/x;->h:Lz/m;

    return-void
.end method
