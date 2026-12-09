.class public final Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w3;
.super Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;
.source "SourceFile"


# static fields
.field private static final zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w3;


# instance fields
.field private zbd:I

.field private zbe:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

.field private zbf:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

.field private zbg:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

.field private zbh:I

.field private zbi:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

.field private zbj:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

.field private zbk:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

.field private zbl:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

.field private zbm:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

.field private zbn:I

.field private zbo:Z

.field private zbp:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/L3;

.field private zbq:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/M3;

.field private zbr:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

.field private zbs:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/z3;

.field private zbt:Ljava/lang/String;

.field private zbu:Ljava/lang/String;

.field private zbv:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/A3;

.field private zbw:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

.field private zbx:B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w3;

    invoke-direct {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w3;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w3;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w3;

    const-class v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w3;

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->d(Ljava/lang/Class;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;-><init>()V

    const/4 v0, 0x2

    iput-byte v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w3;->zbx:B

    sget-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/T5;->L:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/T5;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w3;->zbe:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w3;->zbf:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w3;->zbg:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w3;->zbi:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w3;->zbj:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w3;->zbk:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w3;->zbl:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w3;->zbm:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w3;->zbr:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    const-string v1, ""

    iput-object v1, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w3;->zbt:Ljava/lang/String;

    iput-object v1, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w3;->zbu:Ljava/lang/String;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w3;->zbw:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    return-void
.end method


# virtual methods
.method public final i(ILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)Ljava/lang/Object;
    .locals 28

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
    iput-byte v1, v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w3;->zbx:B

    const/4 v1, 0x0

    return-object v1

    :cond_1
    sget-object v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w3;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w3;

    return-object v1

    :cond_2
    new-instance v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/H2;

    sget-object v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w3;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w3;

    invoke-direct {v1, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)V

    return-object v1

    :cond_3
    new-instance v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w3;

    invoke-direct {v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w3;-><init>()V

    return-object v1

    :cond_4
    const-string v24, "zbo"

    const-string v25, "zbv"

    const-string v2, "zbd"

    const-string v3, "zbe"

    const-class v4, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/v3;

    const-string v5, "zbf"

    const-class v6, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F3;

    const-string v7, "zbg"

    const-class v8, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/H3;

    const-string v9, "zbh"

    const-string v10, "zbi"

    const-class v11, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J3;

    const-string v12, "zbj"

    const-string v13, "zbn"

    const-string v14, "zbp"

    const-string v15, "zbq"

    const-string v16, "zbr"

    const-class v17, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/x3;

    const-string v18, "zbk"

    const-string v19, "zbl"

    const-string v20, "zbm"

    const-string v21, "zbs"

    const-string v22, "zbt"

    const-string v23, "zbu"

    const-string v26, "zbw"

    const-class v27, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c5;

    filled-new-array/range {v2 .. v27}, [Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w3;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w3;

    new-instance v3, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;

    const-string v4, "\u0000\u0013\u0000\u0001\u0001\u03ea\u0013\u0000\n\u0008\u0001\u041b\u0006\u041b\u0007\u041b\u0008\u0004\t\u041b\n\u021a\u000b\u0004\u000c\u1409\u0000\r\u1409\u0001\u000e\u041b\u000f\u021a\u0010\u021a\u0011\u021a\u0012\u1009\u0002\u0013\u0208\u0014\u0208\u0015\u0007\u03e9\u1409\u0003\u03ea\u001b"

    invoke-direct {v3, v2, v4, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v3

    :cond_5
    iget-byte v1, v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w3;->zbx:B

    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    return-object v1
.end method
