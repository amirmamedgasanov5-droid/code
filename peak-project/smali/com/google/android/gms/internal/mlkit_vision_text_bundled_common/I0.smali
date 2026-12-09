.class public final Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I0;
.super Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;
.source "SourceFile"


# static fields
.field private static final zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I0;


# instance fields
.field private zbd:I

.field private zbe:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

.field private zbf:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

.field private zbg:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

.field private zbh:J

.field private zbi:Ljava/lang/String;

.field private zbj:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

.field private zbk:Ljava/lang/String;

.field private zbl:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/E0;

.field private zbm:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/y0;

.field private zbn:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/B5;

.field private zbo:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I0;

    invoke-direct {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I0;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I0;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I0;

    const-class v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I0;

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->d(Ljava/lang/Class;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;-><init>()V

    sget-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/T5;->L:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/T5;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I0;->zbe:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I0;->zbf:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I0;->zbg:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    const-string v1, ""

    iput-object v1, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I0;->zbi:Ljava/lang/String;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I0;->zbj:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    iput-object v1, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I0;->zbk:Ljava/lang/String;

    sget-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I5;->L:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I5;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I0;->zbn:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/B5;

    return-void
.end method


# virtual methods
.method public final i(ILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)Ljava/lang/Object;
    .locals 16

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
    sget-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I0;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I0;

    return-object v0

    :cond_1
    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/f0;

    sget-object v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I0;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I0;

    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)V

    return-object v0

    :cond_2
    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I0;

    invoke-direct {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I0;-><init>()V

    return-object v0

    :cond_3
    const-string v12, "zbo"

    const-string v13, "zbg"

    const-string v1, "zbd"

    const-string v2, "zbe"

    const-class v3, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F0;

    const-string v4, "zbf"

    const-class v5, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/G0;

    const-string v6, "zbh"

    const-string v7, "zbi"

    const-string v8, "zbj"

    const-string v9, "zbk"

    const-string v10, "zbm"

    const-string v11, "zbn"

    const-class v14, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/D0;

    const-string v15, "zbl"

    filled-new-array/range {v1 .. v15}, [Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I0;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I0;

    new-instance v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;

    const-string v3, "\u0000\u000b\u0000\u0001\u0001\u000b\u000b\u0000\u0005\u0000\u0001\u001b\u0002\u001b\u0003\u0002\u0004\u0208\u0005\u021a\u0006\u0208\u0007\u1009\u0001\u0008%\t\u0004\n\u001b\u000b\u1009\u0000"

    invoke-direct {v2, v1, v3, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v2

    :cond_4
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    return-object v0
.end method
