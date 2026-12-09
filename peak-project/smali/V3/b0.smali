.class public final LV3/b0;
.super Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;
.source "SourceFile"


# static fields
.field private static final zbb:LV3/b0;


# instance fields
.field private zbd:I

.field private zbe:I

.field private zbf:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LV3/b0;

    invoke-direct {v0}, LV3/b0;-><init>()V

    sput-object v0, LV3/b0;->zbb:LV3/b0;

    const-class v1, LV3/b0;

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->d(Ljava/lang/Class;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, LV3/b0;->zbe:I

    return-void
.end method

.method public static o()LV3/a0;
    .locals 1

    sget-object v0, LV3/b0;->zbb:LV3/b0;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->k()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;

    move-result-object v0

    check-cast v0, LV3/a0;

    return-object v0
.end method

.method public static synthetic p(LV3/b0;)V
    .locals 2

    const/4 v0, 0x1

    iput v0, p0, LV3/b0;->zbe:I

    iget v1, p0, LV3/b0;->zbd:I

    or-int/2addr v0, v1

    iput v0, p0, LV3/b0;->zbd:I

    return-void
.end method


# virtual methods
.method public final i(ILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)Ljava/lang/Object;
    .locals 2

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
    sget-object p1, LV3/b0;->zbb:LV3/b0;

    return-object p1

    :cond_1
    new-instance p1, LV3/a0;

    sget-object p2, LV3/b0;->zbb:LV3/b0;

    invoke-direct {p1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)V

    return-object p1

    :cond_2
    new-instance p1, LV3/b0;

    invoke-direct {p1}, LV3/b0;-><init>()V

    return-object p1

    :cond_3
    sget-object p1, LV3/a;->j:LV3/a;

    const-string p2, "zbd"

    const-string v0, "zbe"

    const-string v1, "zbf"

    filled-new-array {p2, v0, p1, v1}, [Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LV3/b0;->zbb:LV3/b0;

    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;

    const-string v1, "\u0001\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0000\u0000\u0001\u180c\u0000\u0002\u1007\u0001"

    invoke-direct {v0, p2, v1, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0

    :cond_4
    const/4 p1, 0x1

    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    return-object p1
.end method
