.class public final Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/R4;
.super Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;
.source "SourceFile"


# static fields
.field private static final zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/R4;


# instance fields
.field private zbd:I

.field private zbe:I

.field private zbf:I

.field private zbg:F

.field private zbh:F

.field private zbi:I

.field private zbj:I

.field private zbk:I

.field private zbl:I

.field private zbm:I

.field private zbn:Ljava/lang/String;

.field private zbo:F

.field private zbp:Ljava/lang/String;

.field private zbq:F

.field private zbr:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

.field private zbs:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/z5;

.field private zbt:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/z5;

.field private zbu:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

.field private zbv:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/z5;

.field private zbw:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/z5;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/R4;

    invoke-direct {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/R4;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/R4;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/R4;

    const-class v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/R4;

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->d(Ljava/lang/Class;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/R4;->zbn:Ljava/lang/String;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/R4;->zbp:Ljava/lang/String;

    sget-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/T5;->L:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/T5;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/R4;->zbr:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    sget-object v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p5;->L:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p5;

    iput-object v1, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/R4;->zbs:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/z5;

    iput-object v1, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/R4;->zbt:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/z5;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/R4;->zbu:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    iput-object v1, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/R4;->zbv:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/z5;

    iput-object v1, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/R4;->zbw:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/z5;

    return-void
.end method


# virtual methods
.method public final i(ILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)Ljava/lang/Object;
    .locals 21

    add-int/lit8 v0, p1, -0x1

    if-eqz v0, :cond_4

    const/4 v1, 0x2

    if-eq v0, v1, :cond_3

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2

    const/4 v1, 0x4

    if-eq v0, v1, :cond_1

    const/4 v1, 0x5

    if-eq v0, v1, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    sget-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/R4;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/R4;

    return-object v0

    :cond_1
    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C4;

    sget-object v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/R4;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/R4;

    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)V

    return-object v0

    :cond_2
    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/R4;

    invoke-direct {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/R4;-><init>()V

    return-object v0

    :cond_3
    const-string v17, "zbt"

    const-string v18, "zbu"

    const-string v1, "zbd"

    const-string v2, "zbe"

    const-string v3, "zbf"

    const-string v4, "zbg"

    const-string v5, "zbh"

    const-string v6, "zbi"

    const-string v7, "zbj"

    const-string v8, "zbk"

    const-string v9, "zbl"

    const-string v10, "zbm"

    const-string v11, "zbp"

    const-string v12, "zbr"

    const-string v13, "zbn"

    const-string v14, "zbo"

    const-string v15, "zbq"

    const-string v16, "zbs"

    const-string v19, "zbv"

    const-string v20, "zbw"

    filled-new-array/range {v1 .. v20}, [Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/R4;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/R4;

    new-instance v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;

    const-string v3, "\u0001\u0013\u0000\u0001\u0001\u0013\u0013\u0000\u0006\u0000\u0001\u1004\u0000\u0002\u1004\u0001\u0003\u1001\u0002\u0004\u1001\u0003\u0005\u1004\u0004\u0006\u1004\u0005\u0007\u1004\u0006\u0008\u1004\u0007\t\u1004\u0008\n\u1008\u000b\u000b\u001a\u000c\u1008\t\r\u1001\n\u000e\u1001\u000c\u000f$\u0010$\u0011\u001a\u0012$\u0013$"

    invoke-direct {v2, v1, v3, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v2

    :cond_4
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    return-object v0
.end method
