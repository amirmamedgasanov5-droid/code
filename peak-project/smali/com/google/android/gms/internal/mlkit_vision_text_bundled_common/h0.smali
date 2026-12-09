.class public final Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h0;
.super Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;
.source "SourceFile"


# static fields
.field private static final zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h0;


# instance fields
.field private zbd:I

.field private zbe:Ljava/lang/String;

.field private zbf:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;

.field private zbg:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i0;

.field private zbh:Ljava/lang/String;

.field private zbi:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;

.field private zbj:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i0;

.field private zbk:Ljava/lang/String;

.field private zbl:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;

.field private zbm:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i0;

.field private zbn:Ljava/lang/String;

.field private zbo:Ljava/lang/String;

.field private zbp:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i0;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h0;

    invoke-direct {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h0;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h0;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h0;

    const-class v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h0;

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->d(Ljava/lang/Class;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h0;->zbe:Ljava/lang/String;

    sget-object v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;->J:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g5;

    iput-object v1, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h0;->zbf:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h0;->zbh:Ljava/lang/String;

    iput-object v1, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h0;->zbi:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h0;->zbk:Ljava/lang/String;

    iput-object v1, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h0;->zbl:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h0;->zbn:Ljava/lang/String;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h0;->zbo:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final i(ILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)Ljava/lang/Object;
    .locals 13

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
    sget-object p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h0;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h0;

    return-object p1

    :cond_1
    new-instance p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/f0;

    sget-object p2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h0;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h0;

    invoke-direct {p1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)V

    return-object p1

    :cond_2
    new-instance p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h0;

    invoke-direct {p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h0;-><init>()V

    return-object p1

    :cond_3
    const-string v9, "zbg"

    const-string v10, "zbj"

    const-string v0, "zbd"

    const-string v1, "zbe"

    const-string v2, "zbf"

    const-string v3, "zbi"

    const-string v4, "zbh"

    const-string v5, "zbk"

    const-string v6, "zbl"

    const-string v7, "zbn"

    const-string v8, "zbo"

    const-string v11, "zbm"

    const-string v12, "zbp"

    filled-new-array/range {v0 .. v12}, [Ljava/lang/Object;

    move-result-object p1

    sget-object p2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h0;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h0;

    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;

    const-string v1, "\u0001\u000c\u0000\u0001\u0001\u000c\u000c\u0000\u0000\u0000\u0001\u1008\u0000\u0002\u100a\u0001\u0003\u100a\u0004\u0004\u1008\u0003\u0005\u1008\u0006\u0006\u100a\u0007\u0007\u1008\t\u0008\u1008\n\t\u1009\u0002\n\u1009\u0005\u000b\u1009\u0008\u000c\u1009\u000b"

    invoke-direct {v0, p2, v1, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0

    :cond_4
    const/4 p1, 0x1

    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    return-object p1
.end method
