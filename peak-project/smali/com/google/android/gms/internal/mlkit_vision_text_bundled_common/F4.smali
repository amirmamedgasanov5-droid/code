.class public final Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F4;
.super Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;
.source "SourceFile"


# static fields
.field private static final zbd:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F4;


# instance fields
.field private zbA:I

.field private zbB:F

.field private zbC:Z

.field private zbD:I

.field private zbE:B

.field private zbe:I

.field private zbf:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

.field private zbg:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t4;

.field private zbh:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t4;

.field private zbi:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t4;

.field private zbj:Ljava/lang/String;

.field private zbk:F

.field private zbl:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

.field private zbm:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

.field private zbn:F

.field private zbo:Ljava/lang/String;

.field private zbp:Z

.field private zbq:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

.field private zbr:I

.field private zbs:I

.field private zbt:Z

.field private zbu:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/A4;

.field private zbv:Z

.field private zbw:I

.field private zbx:I

.field private zby:I

.field private zbz:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V4;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F4;

    invoke-direct {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F4;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F4;->zbd:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F4;

    const-class v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F4;

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->d(Ljava/lang/Class;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;-><init>()V

    const/4 v0, 0x2

    iput-byte v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F4;->zbE:B

    sget-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/T5;->L:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/T5;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F4;->zbf:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    const-string v1, ""

    iput-object v1, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F4;->zbj:Ljava/lang/String;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F4;->zbl:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F4;->zbm:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    iput-object v1, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F4;->zbo:Ljava/lang/String;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F4;->zbq:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    return-void
.end method


# virtual methods
.method public final i(ILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)Ljava/lang/Object;
    .locals 33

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
    iput-byte v1, v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F4;->zbE:B

    const/4 v1, 0x0

    return-object v1

    :cond_1
    sget-object v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F4;->zbd:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F4;

    return-object v1

    :cond_2
    new-instance v1, LV3/D;

    sget-object v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F4;->zbd:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F4;

    invoke-direct {v1, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)V

    return-object v1

    :cond_3
    new-instance v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F4;

    invoke-direct {v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F4;-><init>()V

    return-object v1

    :cond_4
    sget-object v29, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/a;->e:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/a;

    const-string v28, "zbA"

    const-string v30, "zbB"

    const-string v2, "zbe"

    const-string v3, "zbf"

    const-class v4, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/S4;

    const-string v5, "zbg"

    const-string v6, "zbh"

    const-string v7, "zbj"

    const-string v8, "zbk"

    const-string v9, "zbm"

    const-class v10, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/u4;

    const-string v11, "zbn"

    const-string v12, "zbo"

    const-string v13, "zbl"

    const-class v14, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w4;

    const-string v15, "zbp"

    const-string v16, "zbq"

    const-class v17, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K4;

    const-string v18, "zbr"

    const-string v19, "zbs"

    const-string v20, "zbt"

    const-string v21, "zbu"

    const-string v22, "zbv"

    const-string v23, "zbw"

    const-string v24, "zbx"

    const-string v25, "zbi"

    const-string v26, "zby"

    const-string v27, "zbz"

    const-string v31, "zbC"

    const-string v32, "zbD"

    filled-new-array/range {v2 .. v32}, [Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F4;->zbd:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F4;

    new-instance v3, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;

    const-string v4, "\u0001\u0019\u0000\u0001\u0001d\u0019\u0000\u0004\u0006\u0001\u041b\u0002\u1409\u0000\u0003\u1409\u0001\u0004\u1008\u0003\u0005\u1001\u0004\u0006\u001b\u0007\u1001\u0005\u0008\u1008\u0006\t\u041b\n\u1007\u0007\u000b\u001b\u000c\u1004\u0008\r\u1004\t\u000e\u1007\n\u000f\u1409\u000b\u0010\u1007\u000c\u0011\u1004\r\u0012\u1004\u000e\u0013\u1409\u0002\u0014\u1004\u000f\u0015\u1009\u0010\u0016\u180c\u0011\u0017\u1001\u0012\u0018\u1007\u0013d\u1004\u0014"

    invoke-direct {v3, v2, v4, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v3

    :cond_5
    iget-byte v1, v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F4;->zbE:B

    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    return-object v1
.end method
