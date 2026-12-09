.class public final LV3/L;
.super Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;
.source "SourceFile"


# static fields
.field private static final zbb:LV3/L;


# instance fields
.field private zbd:I

.field private zbe:Ljava/lang/String;

.field private zbf:I

.field private zbg:F

.field private zbh:J

.field private zbi:Z

.field private zbj:F

.field private zbk:F

.field private zbl:J

.field private zbm:I

.field private zbn:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LV3/L;

    invoke-direct {v0}, LV3/L;-><init>()V

    sput-object v0, LV3/L;->zbb:LV3/L;

    const-class v1, LV3/L;

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->d(Ljava/lang/Class;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;-><init>()V

    const-string v0, ""

    iput-object v0, p0, LV3/L;->zbe:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final i(ILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)Ljava/lang/Object;
    .locals 11

    add-int/lit8 p1, p1, -0x1

    if-eqz p1, :cond_4

    const/4 p2, 0x2

    if-eq p1, p2, :cond_3

    const/4 p2, 0x3

    if-eq p1, p2, :cond_2

    const/4 p2, 0x4

    if-eq p1, p2, :cond_1

    const/4 p2, 0x5

    if-eq p1, p2, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    sget-object p1, LV3/L;->zbb:LV3/L;

    return-object p1

    :cond_1
    new-instance p1, LV3/c;

    sget-object p2, LV3/L;->zbb:LV3/L;

    invoke-direct {p1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)V

    return-object p1

    :cond_2
    new-instance p1, LV3/L;

    invoke-direct {p1}, LV3/L;-><init>()V

    return-object p1

    :cond_3
    const-string v7, "zbk"

    const-string v8, "zbl"

    const-string v0, "zbd"

    const-string v1, "zbe"

    const-string v2, "zbf"

    const-string v3, "zbg"

    const-string v4, "zbh"

    const-string v5, "zbi"

    const-string v6, "zbj"

    const-string v9, "zbm"

    const-string v10, "zbn"

    filled-new-array/range {v0 .. v10}, [Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LV3/L;->zbb:LV3/L;

    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;

    const-string v1, "\u0001\n\u0000\u0001\u0001\n\n\u0000\u0000\u0000\u0001\u1008\u0000\u0002\u1004\u0001\u0003\u1001\u0002\u0004\u1002\u0003\u0005\u1007\u0004\u0006\u1001\u0005\u0007\u1001\u0006\u0008\u1002\u0007\t\u1004\u0008\n\u1002\t"

    invoke-direct {v0, p2, v1, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0

    :cond_4
    const/4 p1, 0x1

    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    return-object p1
.end method
