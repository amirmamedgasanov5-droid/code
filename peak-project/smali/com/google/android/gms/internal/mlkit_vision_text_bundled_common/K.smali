.class public final Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K;
.super Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;
.source "SourceFile"


# static fields
.field private static final zbd:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K;


# instance fields
.field private zbe:I

.field private zbf:I

.field private zbg:Ljava/lang/Object;

.field private zbh:I

.field private zbi:Ljava/lang/Object;

.field private zbj:Ljava/lang/String;

.field private zbk:Ljava/lang/String;

.field private zbl:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;

.field private zbm:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/m6;

.field private zbn:I

.field private zbo:I

.field private zbp:Z

.field private zbq:I

.field private zbr:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;

.field private zbs:B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K;

    invoke-direct {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K;->zbd:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K;

    const-class v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K;

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->d(Ljava/lang/Class;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K;->zbf:I

    iput v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K;->zbh:I

    const/4 v0, 0x2

    iput-byte v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K;->zbs:B

    const-string v0, "FaceAttributesClientBrainEmbedder"

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K;->zbj:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K;->zbk:Ljava/lang/String;

    sget-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;->J:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g5;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K;->zbl:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K;->zbp:Z

    iput v1, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K;->zbq:I

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K;->zbr:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;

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
    iput-byte v1, v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K;->zbs:B

    const/4 v1, 0x0

    return-object v1

    :cond_1
    sget-object v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K;->zbd:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K;

    return-object v1

    :cond_2
    new-instance v1, LV3/D;

    sget-object v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K;->zbd:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K;

    invoke-direct {v1, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)V

    return-object v1

    :cond_3
    new-instance v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K;

    invoke-direct {v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K;-><init>()V

    return-object v1

    :cond_4
    sget-object v10, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/a;->m:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/a;

    const-string v15, "zbm"

    const-string v16, "zbr"

    const-string v2, "zbg"

    const-string v3, "zbf"

    const-string v4, "zbi"

    const-string v5, "zbh"

    const-string v6, "zbe"

    const-class v7, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r;

    const-string v8, "zbp"

    const-string v9, "zbq"

    const-class v11, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Q;

    const-string v12, "zbj"

    const-string v13, "zbk"

    const-string v14, "zbn"

    const-string v17, "zbl"

    const-string v18, "zbo"

    filled-new-array/range {v2 .. v18}, [Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K;->zbd:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K;

    new-instance v3, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;

    const-string v4, "\u0004\r\u0002\u0001\u0002\u0010\r\u0000\u0000\u0001\u0002<\u0000\u0003;\u0000\u0004\u1007\u0006\u0005\u180c\u0007\u0007\u043c\u0001\u0008;\u0001\t\u1008\u0000\n\u1008\u0001\u000c\u1004\u0004\r\u1009\u0003\u000e\u100a\u0008\u000f\u100a\u0002\u0010\u1004\u0005"

    invoke-direct {v3, v2, v4, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v3

    :cond_5
    iget-byte v1, v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K;->zbs:B

    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    return-object v1
.end method
