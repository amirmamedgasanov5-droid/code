.class public final Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J0;
.super Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;
.source "SourceFile"


# static fields
.field private static final zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J0;


# instance fields
.field private zbd:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

.field private zbe:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

.field private zbf:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

.field private zbg:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J0;

    invoke-direct {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J0;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J0;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J0;

    const-class v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J0;

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->d(Ljava/lang/Class;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;-><init>()V

    sget-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/T5;->L:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/T5;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J0;->zbd:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J0;->zbe:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J0;->zbf:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J0;->zbg:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    return-void
.end method


# virtual methods
.method public final i(ILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)Ljava/lang/Object;
    .locals 8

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
    sget-object p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J0;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J0;

    return-object p1

    :cond_1
    new-instance p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/f0;

    sget-object p2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J0;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J0;

    invoke-direct {p1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)V

    return-object p1

    :cond_2
    new-instance p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J0;

    invoke-direct {p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J0;-><init>()V

    return-object p1

    :cond_3
    const-string v4, "zbf"

    const-class v5, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/M0;

    const-string v0, "zbd"

    const-class v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C0;

    const-string v2, "zbe"

    const-class v3, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w0;

    const-string v6, "zbg"

    const-class v7, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I0;

    filled-new-array/range {v0 .. v7}, [Ljava/lang/Object;

    move-result-object p1

    sget-object p2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J0;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J0;

    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;

    const-string v1, "\u0000\u0004\u0000\u0000\u0001\u0004\u0004\u0000\u0004\u0000\u0001\u001b\u0002\u001b\u0003\u001b\u0004\u001b"

    invoke-direct {v0, p2, v1, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0

    :cond_4
    const/4 p1, 0x1

    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    return-object p1
.end method
