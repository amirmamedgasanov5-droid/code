.class public final LV3/g;
.super Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;
.source "SourceFile"


# static fields
.field private static final zbb:LV3/g;


# instance fields
.field private zbd:I

.field private zbe:I

.field private zbf:Ljava/lang/Object;

.field private zbg:Z

.field private zbh:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/X2;

.field private zbi:Z

.field private zbj:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F2;

.field private zbk:F

.field private zbl:Z

.field private zbm:Z

.field private zbn:I

.field private zbo:Z

.field private zbp:F

.field private zbq:I

.field private zbr:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I1;

.field private zbs:B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LV3/g;

    invoke-direct {v0}, LV3/g;-><init>()V

    sput-object v0, LV3/g;->zbb:LV3/g;

    const-class v1, LV3/g;

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->d(Ljava/lang/Class;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, LV3/g;->zbe:I

    const/4 v0, 0x2

    iput-byte v0, p0, LV3/g;->zbs:B

    const/4 v0, -0x1

    iput v0, p0, LV3/g;->zbn:I

    return-void
.end method


# virtual methods
.method public final i(ILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)Ljava/lang/Object;
    .locals 19

    move-object/from16 v0, p0

    add-int/lit8 v1, p1, -0x1

    if-eqz v1, :cond_5

    const/4 v2, 0x2

    if-eq v1, v2, :cond_4

    const/4 v2, 0x3

    if-eq v1, v2, :cond_3

    const/4 v2, 0x4

    if-eq v1, v2, :cond_2

    const/4 v2, 0x5

    if-eq v1, v2, :cond_1

    if-nez p2, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    :goto_0
    iput-byte v1, v0, LV3/g;->zbs:B

    const/4 v1, 0x0

    return-object v1

    :cond_1
    sget-object v1, LV3/g;->zbb:LV3/g;

    return-object v1

    :cond_2
    new-instance v1, LV3/c;

    sget-object v2, LV3/g;->zbb:LV3/g;

    invoke-direct {v1, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)V

    return-object v1

    :cond_3
    new-instance v1, LV3/g;

    invoke-direct {v1}, LV3/g;-><init>()V

    return-object v1

    :cond_4
    const-string v15, "zbr"

    const-string v16, "zbk"

    const-string v2, "zbf"

    const-string v3, "zbe"

    const-string v4, "zbd"

    const-class v5, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/j0;

    const-string v6, "zbh"

    const-string v7, "zbj"

    const-string v8, "zbm"

    const-string v9, "zbn"

    const-string v10, "zbo"

    const-string v11, "zbg"

    const-string v12, "zbp"

    const-string v13, "zbq"

    const-string v14, "zbi"

    const-string v17, "zbl"

    const-class v18, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V1;

    filled-new-array/range {v2 .. v18}, [Ljava/lang/Object;

    move-result-object v1

    sget-object v2, LV3/g;->zbb:LV3/g;

    new-instance v3, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;

    const-string v4, "\u0004\u000e\u0001\u0001\u0001\u000e\u000e\u0000\u0000\u0001\u0001\u043c\u0000\u0002\u1009\u0001\u0003\u1009\u0003\u0004\u1007\u0006\u0005\u1004\u0007\u0006\u1007\u0008\u0007\u1007\u0000\u0008\u1001\t\t\u1004\n\n\u1007\u0002\u000b\u1009\u000b\u000c\u1001\u0004\r\u1007\u0005\u000e<\u0000"

    invoke-direct {v3, v2, v4, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v3

    :cond_5
    iget-byte v1, v0, LV3/g;->zbs:B

    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    return-object v1
.end method
