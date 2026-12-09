.class public final LV3/E;
.super Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;
.source "SourceFile"


# static fields
.field private static final zbd:LV3/E;


# instance fields
.field private zbA:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F6;

.field private zbB:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

.field private zbC:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d3;

.field private zbD:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/T2;

.field private zbE:LV3/d0;

.field private zbF:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/O6;

.field private zbG:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p;

.field private zbH:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/f5;

.field private zbI:Ljava/lang/String;

.field private zbJ:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/O3;

.field private zbK:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/v4;

.field private zbL:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J0;

.field private zbM:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J0;

.field private zbN:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J0;

.field private zbO:B

.field private zbe:I

.field private zbf:I

.field private zbg:J

.field private zbh:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/y2;

.field private zbi:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d3;

.field private zbj:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/T2;

.field private zbk:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/P2;

.field private zbl:I

.field private zbm:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C;

.field private zbn:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Q4;

.field private zbo:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/I;

.field private zbp:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/a3;

.field private zbq:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i2;

.field private zbr:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U1;

.field private zbs:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Q1;

.field private zbt:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/T0;

.field private zbu:LV3/M;

.field private zbv:Z

.field private zbw:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/y1;

.field private zbx:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q0;

.field private zby:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/X;

.field private zbz:LV3/p;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LV3/E;

    invoke-direct {v0}, LV3/E;-><init>()V

    sput-object v0, LV3/E;->zbd:LV3/E;

    const-class v1, LV3/E;

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->d(Ljava/lang/Class;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;-><init>()V

    const/4 v0, 0x2

    iput-byte v0, p0, LV3/E;->zbO:B

    sget-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/T5;->L:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/T5;

    iput-object v0, p0, LV3/E;->zbB:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    const-string v0, ""

    iput-object v0, p0, LV3/E;->zbI:Ljava/lang/String;

    return-void
.end method

.method public static p()LV3/E;
    .locals 1

    sget-object v0, LV3/E;->zbd:LV3/E;

    return-object v0
.end method

.method public static q([BLcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k5;)LV3/E;
    .locals 1

    sget-object v0, LV3/E;->zbd:LV3/E;

    invoke-static {v0, p0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->m(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;[BLcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k5;)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    move-result-object p0

    check-cast p0, LV3/E;

    return-object p0
.end method


# virtual methods
.method public final i(ILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)Ljava/lang/Object;
    .locals 40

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
    iput-byte v1, v0, LV3/E;->zbO:B

    const/4 v1, 0x0

    return-object v1

    :cond_1
    sget-object v1, LV3/E;->zbd:LV3/E;

    return-object v1

    :cond_2
    new-instance v1, LV3/D;

    sget-object v2, LV3/E;->zbd:LV3/E;

    invoke-direct {v1, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)V

    return-object v1

    :cond_3
    new-instance v1, LV3/E;

    invoke-direct {v1}, LV3/E;-><init>()V

    return-object v1

    :cond_4
    sget-object v10, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/a;->x:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/a;

    const-string v36, "zbK"

    const-string v37, "zbL"

    const-string v2, "zbe"

    const-string v3, "zbf"

    const-string v4, "zbg"

    const-string v5, "zbh"

    const-string v6, "zbi"

    const-string v7, "zbj"

    const-string v8, "zbk"

    const-string v9, "zbl"

    const-string v11, "zbm"

    const-string v12, "zbn"

    const-string v13, "zbo"

    const-string v14, "zbp"

    const-string v15, "zbq"

    const-string v16, "zbu"

    const-string v17, "zbr"

    const-string v18, "zbt"

    const-string v19, "zbv"

    const-string v20, "zbw"

    const-string v21, "zbs"

    const-string v22, "zbx"

    const-string v23, "zby"

    const-string v24, "zbz"

    const-string v25, "zbA"

    const-string v26, "zbB"

    const-class v27, LV3/H;

    const-string v28, "zbE"

    const-string v29, "zbF"

    const-string v30, "zbC"

    const-string v31, "zbD"

    const-string v32, "zbG"

    const-string v33, "zbH"

    const-string v34, "zbI"

    const-string v35, "zbJ"

    const-string v38, "zbM"

    const-string v39, "zbN"

    filled-new-array/range {v2 .. v39}, [Ljava/lang/Object;

    move-result-object v1

    sget-object v2, LV3/E;->zbd:LV3/E;

    new-instance v3, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;

    const-string v4, "\u0001\"\u0000\u0002\u0001\'\"\u0000\u0001\t\u0001\u1002\u0000\u0002\u1009\u0001\u0003\u1409\u0002\u0004\u1009\u0003\u0005\u1009\u0004\u0006\u180c\u0005\u0007\u1409\u0006\u0008\u1409\u0007\t\u1409\u0008\n\u1009\t\u000b\u1409\n\u000c\u1009\u000e\r\u1009\u000b\u000e\u1009\r\u0010\u1007\u000f\u0011\u1009\u0010\u0012\u1009\u000c\u0013\u1409\u0011\u0014\u1009\u0012\u0015\u1409\u0013\u0016\u1009\u0014\u0018\u001b\u0019\u1009\u0017\u001a\u1009\u0018\u001b\u1409\u0015\u001e\u1009\u0016\u001f\u1409\u0019!\u1009\u001a\"\u1008\u001b#\u1009\u001c$\u1009\u001d%\u1009\u001e&\u1009\u001f\'\u1009 "

    invoke-direct {v3, v2, v4, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v3

    :cond_5
    iget-byte v1, v0, LV3/E;->zbO:B

    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    return-object v1
.end method

.method public final r()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p;
    .locals 1

    iget-object v0, p0, LV3/E;->zbG:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p;

    if-nez v0, :cond_0

    invoke-static {}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p;->p()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p;

    move-result-object v0

    :cond_0
    return-object v0
.end method
