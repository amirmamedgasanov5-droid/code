.class public final Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r0;
.super Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;
.source "SourceFile"


# static fields
.field private static final zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r0;


# instance fields
.field private zbd:I

.field private zbe:F

.field private zbf:F

.field private zbg:F

.field private zbh:F

.field private zbi:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/s0;

.field private zbj:F

.field private zbk:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/m0;

.field private zbl:F

.field private zbm:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;

.field private zbn:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;

.field private zbo:B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r0;

    invoke-direct {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r0;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r0;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r0;

    const-class v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r0;

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->d(Ljava/lang/Class;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;-><init>()V

    const/4 v0, 0x2

    iput-byte v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r0;->zbo:B

    sget-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;->J:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g5;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r0;->zbm:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r0;->zbn:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;

    return-void
.end method


# virtual methods
.method public final i(ILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)Ljava/lang/Object;
    .locals 11

    add-int/lit8 p1, p1, -0x1

    if-eqz p1, :cond_5

    const/4 v0, 0x2

    if-eq p1, v0, :cond_4

    const/4 v0, 0x3

    if-eq p1, v0, :cond_3

    const/4 v0, 0x4

    if-eq p1, v0, :cond_2

    const/4 v0, 0x5

    if-eq p1, v0, :cond_1

    if-nez p2, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    :goto_0
    iput-byte p1, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r0;->zbo:B

    const/4 p1, 0x0

    return-object p1

    :cond_1
    sget-object p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r0;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r0;

    return-object p1

    :cond_2
    new-instance p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/f0;

    sget-object p2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r0;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r0;

    invoke-direct {p1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)V

    return-object p1

    :cond_3
    new-instance p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r0;

    invoke-direct {p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r0;-><init>()V

    return-object p1

    :cond_4
    const-string v7, "zbj"

    const-string v8, "zbk"

    const-string v0, "zbd"

    const-string v1, "zbe"

    const-string v2, "zbf"

    const-string v3, "zbg"

    const-string v4, "zbh"

    const-string v5, "zbl"

    const-string v6, "zbm"

    const-string v9, "zbi"

    const-string v10, "zbn"

    filled-new-array/range {v0 .. v10}, [Ljava/lang/Object;

    move-result-object p1

    sget-object p2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r0;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r0;

    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;

    const-string v1, "\u0001\n\u0000\u0001\u0001\n\n\u0000\u0000\u0004\u0001\u1501\u0000\u0002\u1501\u0001\u0003\u1501\u0002\u0004\u1001\u0003\u0005\u1001\u0007\u0006\u100a\u0008\u0007\u1001\u0005\u0008\u1009\u0006\t\u1409\u0004\n\u100a\t"

    invoke-direct {v0, p2, v1, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0

    :cond_5
    iget-byte p1, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r0;->zbo:B

    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    return-object p1
.end method
