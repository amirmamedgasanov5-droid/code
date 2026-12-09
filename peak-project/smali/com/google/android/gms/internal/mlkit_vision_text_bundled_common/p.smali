.class public final Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p;
.super Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;
.source "SourceFile"


# static fields
.field private static final zbd:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p;


# instance fields
.field private zbe:I

.field private zbf:I

.field private zbg:I

.field private zbh:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i;

.field private zbi:Ljava/lang/String;

.field private zbj:I

.field private zbk:I

.field private zbl:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

.field private zbm:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k;

.field private zbn:Ljava/lang/String;

.field private zbo:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

.field private zbp:J

.field private zbq:B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p;

    invoke-direct {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p;->zbd:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p;

    const-class v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p;

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->d(Ljava/lang/Class;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;-><init>()V

    const/4 v0, 0x2

    iput-byte v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p;->zbq:B

    const-string v0, ""

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p;->zbi:Ljava/lang/String;

    sget-object v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/T5;->L:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/T5;

    iput-object v1, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p;->zbl:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p;->zbn:Ljava/lang/String;

    iput-object v1, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p;->zbo:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    return-void
.end method

.method public static p()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p;
    .locals 1

    sget-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p;->zbd:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p;

    return-object v0
.end method


# virtual methods
.method public final i(ILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)Ljava/lang/Object;
    .locals 13

    add-int/lit8 p1, p1, -0x1

    if-eqz p1, :cond_5

    const/4 v0, 0x2

    if-eq p1, v0, :cond_4

    const/4 v0, 0x3

    if-eq p1, v0, :cond_3

    const/4 v0, 0x4

    if-eq p1, v0, :cond_2

    const/4 v0, 0x5

    if-eq p1, v0, :cond_1

    if-nez p2, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    :goto_0
    iput-byte p1, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p;->zbq:B

    const/4 p1, 0x0

    return-object p1

    :cond_1
    sget-object p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p;->zbd:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p;

    return-object p1

    :cond_2
    new-instance p1, LV3/D;

    sget-object p2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p;->zbd:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p;

    invoke-direct {p1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)V

    return-object p1

    :cond_3
    new-instance p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p;

    invoke-direct {p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p;-><init>()V

    return-object p1

    :cond_4
    const-string v9, "zbm"

    const-string v10, "zbn"

    const-string v0, "zbe"

    const-string v1, "zbf"

    const-string v2, "zbg"

    const-string v3, "zbh"

    const-string v4, "zbi"

    const-string v5, "zbj"

    const-string v6, "zbk"

    const-string v7, "zbl"

    const-class v8, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;

    const-string v11, "zbo"

    const-string v12, "zbp"

    filled-new-array/range {v0 .. v12}, [Ljava/lang/Object;

    move-result-object p1

    sget-object p2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p;->zbd:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p;

    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;

    const-string v1, "\u0001\u000b\u0000\u0001\u0001\u000b\u000b\u0000\u0002\u0003\u0001\u1004\u0000\u0002\u1004\u0001\u0003\u1409\u0002\u0004\u1008\u0003\u0005\u1004\u0004\u0006\u1004\u0005\u0007\u041b\u0008\u1409\u0006\t\u1008\u0007\n\u001a\u000b\u1002\u0008"

    invoke-direct {v0, p2, v1, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0

    :cond_5
    iget-byte p1, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p;->zbq:B

    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    return-object p1
.end method

.method public final q()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p;->zbl:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    return-object v0
.end method
