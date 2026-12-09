.class public final LV3/W;
.super Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;
.source "SourceFile"


# static fields
.field private static final zbb:LV3/W;


# instance fields
.field private zbd:I

.field private zbe:I

.field private zbf:Ljava/lang/String;

.field private zbg:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LV3/W;

    invoke-direct {v0}, LV3/W;-><init>()V

    sput-object v0, LV3/W;->zbb:LV3/W;

    const-class v1, LV3/W;

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->d(Ljava/lang/Class;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;-><init>()V

    const-string v0, ""

    iput-object v0, p0, LV3/W;->zbf:Ljava/lang/String;

    sget-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/T5;->L:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/T5;

    iput-object v0, p0, LV3/W;->zbg:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    return-void
.end method

.method public static p([BLcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k5;)LV3/W;
    .locals 1

    sget-object v0, LV3/W;->zbb:LV3/W;

    invoke-static {v0, p0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->m(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;[BLcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k5;)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    move-result-object p0

    check-cast p0, LV3/W;

    return-object p0
.end method


# virtual methods
.method public final i(ILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)Ljava/lang/Object;
    .locals 3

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
    sget-object p1, LV3/W;->zbb:LV3/W;

    return-object p1

    :cond_1
    new-instance p1, LV3/Q;

    sget-object p2, LV3/W;->zbb:LV3/W;

    invoke-direct {p1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)V

    return-object p1

    :cond_2
    new-instance p1, LV3/W;

    invoke-direct {p1}, LV3/W;-><init>()V

    return-object p1

    :cond_3
    const-string p1, "zbe"

    const-string p2, "zbf"

    const-string v0, "zbd"

    const-string v1, "zbg"

    const-class v2, LV3/d;

    filled-new-array {v0, p1, p2, v1, v2}, [Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LV3/W;->zbb:LV3/W;

    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;

    const-string v1, "\u0001\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0001\u0000\u0001\u1004\u0000\u0002\u1008\u0001\u0003\u001b"

    invoke-direct {v0, p2, v1, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0

    :cond_4
    const/4 p1, 0x1

    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    return-object p1
.end method

.method public final o()I
    .locals 1

    iget v0, p0, LV3/W;->zbe:I

    return v0
.end method

.method public final q()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, LV3/W;->zbf:Ljava/lang/String;

    return-object v0
.end method

.method public final r()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;
    .locals 1

    iget-object v0, p0, LV3/W;->zbg:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    return-object v0
.end method
