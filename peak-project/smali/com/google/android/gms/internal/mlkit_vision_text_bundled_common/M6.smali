.class public final Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/M6;
.super Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;
.source "SourceFile"


# static fields
.field private static final zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/M6;


# instance fields
.field private zbd:I

.field private zbe:I

.field private zbf:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I6;

.field private zbg:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/z6;

.field private zbh:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q6;

.field private zbi:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C6;

.field private zbj:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/x6;

.field private zbk:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t6;

.field private zbl:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/N6;

.field private zbm:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/u6;

.field private zbn:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/A6;

.field private zbo:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/B6;

.field private zbp:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/B6;

.field private zbq:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/B6;

.field private zbr:Z

.field private zbs:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/y6;

.field private zbt:I

.field private zbu:Z

.field private zbv:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K6;

.field private zbw:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r6;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/M6;

    invoke-direct {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/M6;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/M6;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/M6;

    const-class v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/M6;

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->d(Ljava/lang/Class;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/M6;->zbt:I

    return-void
.end method


# virtual methods
.method public final i(ILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)Ljava/lang/Object;
    .locals 22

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
    sget-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/M6;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/M6;

    return-object v0

    :cond_1
    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/s6;

    sget-object v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/M6;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/M6;

    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)V

    return-object v0

    :cond_2
    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/M6;

    invoke-direct {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/M6;-><init>()V

    return-object v0

    :cond_3
    sget-object v3, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P3;->n:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P3;

    const-string v18, "zbu"

    const-string v19, "zbv"

    const-string v1, "zbd"

    const-string v2, "zbe"

    const-string v4, "zbf"

    const-string v5, "zbg"

    const-string v6, "zbh"

    const-string v7, "zbi"

    const-string v8, "zbo"

    const-string v9, "zbp"

    const-string v10, "zbq"

    const-string v11, "zbr"

    const-string v12, "zbj"

    const-string v13, "zbs"

    const-string v14, "zbk"

    const-string v15, "zbl"

    const-string v16, "zbt"

    const-string v17, "zbm"

    const-string v20, "zbn"

    const-string v21, "zbw"

    filled-new-array/range {v1 .. v21}, [Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/M6;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/M6;

    new-instance v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;

    const-string v3, "\u0001\u0013\u0000\u0001\u0001\u0013\u0013\u0000\u0000\u0000\u0001\u180c\u0000\u0002\u1009\u0001\u0003\u1009\u0002\u0004\u1009\u0003\u0005\u1009\u0004\u0006\u1009\n\u0007\u1009\u000b\u0008\u1009\u000c\t\u1007\r\n\u1009\u0005\u000b\u1009\u000e\u000c\u1009\u0006\r\u1009\u0007\u000e\u1004\u000f\u000f\u1009\u0008\u0010\u1007\u0010\u0011\u1009\u0011\u0012\u1009\t\u0013\u1009\u0012"

    invoke-direct {v2, v1, v3, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v2

    :cond_4
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    return-object v0
.end method
