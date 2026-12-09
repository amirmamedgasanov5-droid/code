.class public final Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;
.super Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;
.source "SourceFile"


# static fields
.field private static final zbd:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;


# instance fields
.field private zbA:Ljava/lang/String;

.field private zbB:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

.field private zbC:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/z5;

.field private zbD:I

.field private zbE:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h;

.field private zbF:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/b;

.field private zbG:I

.field private zbH:B

.field private zbe:I

.field private zbf:I

.field private zbg:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/A5;

.field private zbh:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/e;

.field private zbi:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i;

.field private zbj:I

.field private zbk:I

.field private zbl:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/j4;

.field private zbm:F

.field private zbn:F

.field private zbo:F

.field private zbp:F

.field private zbq:F

.field private zbr:Ljava/lang/String;

.field private zbs:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k;

.field private zbt:Ljava/lang/String;

.field private zbu:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/f;

.field private zbv:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/m;

.field private zbw:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n;

.field private zbx:I

.field private zby:J

.field private zbz:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c5;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;

    invoke-direct {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->zbd:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;

    const-class v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->d(Ljava/lang/Class;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;-><init>()V

    const/4 v0, 0x2

    iput-byte v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->zbH:B

    const/4 v1, -0x1

    iput v1, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->zbf:I

    sget-object v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/x5;->L:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/x5;

    iput-object v1, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->zbg:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/A5;

    iput v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->zbj:I

    const-string v0, ""

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->zbr:Ljava/lang/String;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->zbt:Ljava/lang/String;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->zbA:Ljava/lang/String;

    sget-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/T5;->L:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/T5;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->zbB:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    sget-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p5;->L:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p5;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->zbC:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/z5;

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
    iput-byte v1, v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->zbH:B

    const/4 v1, 0x0

    return-object v1

    :cond_1
    sget-object v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->zbd:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;

    return-object v1

    :cond_2
    new-instance v1, LV3/D;

    sget-object v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->zbd:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;

    invoke-direct {v1, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)V

    return-object v1

    :cond_3
    new-instance v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;

    invoke-direct {v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;-><init>()V

    return-object v1

    :cond_4
    sget-object v7, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/a;->f:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/a;

    sget-object v9, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/a;->e:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/a;

    const-string v29, "zbg"

    const-string v30, "zbF"

    const-string v2, "zbe"

    const-string v3, "zbf"

    const-string v4, "zbh"

    const-string v5, "zbi"

    const-string v6, "zbj"

    const-string v8, "zbk"

    const-string v10, "zbl"

    const-string v11, "zbp"

    const-string v12, "zbr"

    const-string v13, "zbs"

    const-string v14, "zbm"

    const-string v15, "zbt"

    const-string v16, "zbu"

    const-string v17, "zbv"

    const-string v18, "zbw"

    const-string v19, "zbx"

    const-string v20, "zby"

    const-string v21, "zbz"

    const-string v22, "zbo"

    const-string v23, "zbA"

    const-string v24, "zbB"

    const-string v25, "zbC"

    const-string v26, "zbD"

    const-string v27, "zbn"

    const-string v28, "zbE"

    const-string v31, "zbq"

    const-string v32, "zbG"

    filled-new-array/range {v2 .. v32}, [Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->zbd:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;

    new-instance v3, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;

    const-string v4, "\u0001\u001c\u0000\u0001\u0001 \u001c\u0000\u0003\u0005\u0001\u1004\u0000\u0002\u1409\u0001\u0003\u1409\u0002\u0004\u180c\u0003\u0005\u180c\u0004\u0006\u1009\u0005\u0007\u1001\t\u0008\u1008\u000b\r\u1409\u000c\u000e\u1001\u0006\u000f\u1008\r\u0010\u1409\u000e\u0011\u1009\u000f\u0012\u1009\u0010\u0013\u1004\u0011\u0014\u1002\u0012\u0015\u1009\u0013\u0016\u1001\u0008\u0017\u1008\u0014\u0018\u001a\u0019\u0013\u001a\u1004\u0015\u001b\u1001\u0007\u001c\u1009\u0016\u001d\'\u001e\u1409\u0017\u001f\u1001\n \u1004\u0018"

    invoke-direct {v3, v2, v4, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v3

    :cond_5
    iget-byte v1, v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->zbH:B

    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    return-object v1
.end method

.method public final p()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->zbt:Ljava/lang/String;

    return-object v0
.end method

.method public final q()I
    .locals 1

    iget v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->zbj:I

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->a(I)I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x3

    :cond_0
    return v0
.end method

.method public final r()F
    .locals 1

    iget v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->zbp:F

    return v0
.end method

.method public final s()I
    .locals 1

    iget v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->zbf:I

    return v0
.end method

.method public final t()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/e;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->zbh:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/e;

    if-nez v0, :cond_0

    invoke-static {}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/e;->s()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/e;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method public final u()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->zbs:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k;

    if-nez v0, :cond_0

    invoke-static {}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k;->o()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k;

    move-result-object v0

    :cond_0
    return-object v0
.end method
