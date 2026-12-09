.class public final Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C0;
.super Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;
.source "SourceFile"


# static fields
.field private static final zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C0;


# instance fields
.field private zbd:I

.field private zbe:I

.field private zbf:Ljava/lang/Object;

.field private zbg:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/y0;

.field private zbh:Ljava/lang/String;

.field private zbi:Ljava/lang/String;

.field private zbj:Ljava/lang/String;

.field private zbk:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

.field private zbl:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

.field private zbm:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/L5;

.field private zbn:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C0;

    invoke-direct {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C0;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C0;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C0;

    const-class v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C0;

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->d(Ljava/lang/Class;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C0;->zbe:I

    sget-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/L5;->J:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/L5;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C0;->zbm:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/L5;

    const-string v0, ""

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C0;->zbh:Ljava/lang/String;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C0;->zbi:Ljava/lang/String;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C0;->zbj:Ljava/lang/String;

    sget-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/T5;->L:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/T5;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C0;->zbk:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C0;->zbl:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C0;->zbn:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    return-void
.end method


# virtual methods
.method public final i(ILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)Ljava/lang/Object;
    .locals 17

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
    sget-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C0;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C0;

    return-object v0

    :cond_1
    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/f0;

    sget-object v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C0;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C0;

    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)V

    return-object v0

    :cond_2
    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C0;

    invoke-direct {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C0;-><init>()V

    return-object v0

    :cond_3
    sget-object v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/z0;->a:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K5;

    const-string v13, "zbn"

    const-class v14, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c5;

    const-string v1, "zbf"

    const-string v2, "zbe"

    const-string v3, "zbd"

    const-string v4, "zbg"

    const-string v5, "zbh"

    const-string v6, "zbk"

    const-class v7, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/A0;

    const-string v8, "zbl"

    const-class v9, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/B0;

    const-class v10, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/x0;

    const-string v11, "zbm"

    const-string v15, "zbi"

    const-string v16, "zbj"

    filled-new-array/range {v1 .. v16}, [Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C0;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C0;

    new-instance v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;

    const-string v3, "\u0000\t\u0001\u0001\u0001\u000b\t\u0001\u0003\u0000\u0001\u1009\u0000\u0002\u0208\u0003\u001b\u0004\u001b\u0005<\u0000\u00082\t\u001b\n\u0208\u000b\u0208"

    invoke-direct {v2, v1, v3, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v2

    :cond_4
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    return-object v0
.end method
