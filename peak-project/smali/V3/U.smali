.class public final LV3/U;
.super Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;
.source "SourceFile"


# static fields
.field private static final zbb:LV3/U;


# instance fields
.field private zbd:I

.field private zbe:I

.field private zbf:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/j0;

.field private zbg:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Y2;

.field private zbh:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/e2;

.field private zbi:LV3/h0;

.field private zbj:B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LV3/U;

    invoke-direct {v0}, LV3/U;-><init>()V

    sput-object v0, LV3/U;->zbb:LV3/U;

    const-class v1, LV3/U;

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->d(Ljava/lang/Class;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;-><init>()V

    const/4 v0, 0x2

    iput-byte v0, p0, LV3/U;->zbj:B

    return-void
.end method


# virtual methods
.method public final i(ILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)Ljava/lang/Object;
    .locals 7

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
    iput-byte p1, p0, LV3/U;->zbj:B

    const/4 p1, 0x0

    return-object p1

    :cond_1
    sget-object p1, LV3/U;->zbb:LV3/U;

    return-object p1

    :cond_2
    new-instance p1, LV3/Q;

    sget-object p2, LV3/U;->zbb:LV3/U;

    invoke-direct {p1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)V

    return-object p1

    :cond_3
    new-instance p1, LV3/U;

    invoke-direct {p1}, LV3/U;-><init>()V

    return-object p1

    :cond_4
    sget-object v4, LV3/a;->i:LV3/a;

    const-string v2, "zbh"

    const-string v3, "zbe"

    const-string v0, "zbd"

    const-string v1, "zbg"

    const-string v5, "zbi"

    const-string v6, "zbf"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LV3/U;->zbb:LV3/U;

    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;

    const-string v1, "\u0001\u0005\u0000\u0001\u0001\u0005\u0005\u0000\u0000\u0001\u0001\u1009\u0002\u0002\u1009\u0003\u0003\u180c\u0000\u0004\u1009\u0004\u0005\u1409\u0001"

    invoke-direct {v0, p2, v1, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0

    :cond_5
    iget-byte p1, p0, LV3/U;->zbj:B

    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    return-object p1
.end method
