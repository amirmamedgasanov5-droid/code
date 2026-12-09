.class public final Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/f3;
.super Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;
.source "SourceFile"


# static fields
.field private static final zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/f3;


# instance fields
.field private zbd:I

.field private zbe:I

.field private zbf:I

.field private zbg:I

.field private zbh:I

.field private zbi:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/A5;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/f3;

    invoke-direct {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/f3;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/f3;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/f3;

    const-class v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/f3;

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->d(Ljava/lang/Class;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/f3;->zbe:I

    const/4 v0, 0x4

    iput v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/f3;->zbg:I

    const/16 v0, 0xf0

    iput v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/f3;->zbh:I

    sget-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/x5;->L:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/x5;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/f3;->zbi:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/A5;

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
    sget-object p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/f3;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/f3;

    return-object p1

    :cond_1
    new-instance p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/H2;

    sget-object p2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/f3;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/f3;

    invoke-direct {p1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)V

    return-object p1

    :cond_2
    new-instance p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/f3;

    invoke-direct {p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/f3;-><init>()V

    return-object p1

    :cond_3
    sget-object v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/a;->E:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/a;

    sget-object v7, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/a;->D:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/a;

    const-string v5, "zbh"

    const-string v6, "zbi"

    const-string v0, "zbd"

    const-string v1, "zbe"

    const-string v3, "zbf"

    const-string v4, "zbg"

    filled-new-array/range {v0 .. v7}, [Ljava/lang/Object;

    move-result-object p1

    sget-object p2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/f3;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/f3;

    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;

    const-string v1, "\u0001\u0005\u0000\u0001\u0003\n\u0005\u0000\u0001\u0000\u0003\u180c\u0000\u0007\u1004\u0001\u0008\u1004\u0002\t\u1004\u0003\n\u082c"

    invoke-direct {v0, p2, v1, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0

    :cond_4
    const/4 p1, 0x1

    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    return-object p1
.end method
