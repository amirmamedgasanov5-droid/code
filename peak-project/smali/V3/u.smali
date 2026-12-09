.class public final LV3/u;
.super Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;
.source "SourceFile"


# static fields
.field private static final zbb:LV3/u;


# instance fields
.field private zbd:I

.field private zbe:I

.field private zbf:Ljava/lang/Object;

.field private zbg:LV3/K;

.field private zbh:Z

.field private zbi:LV3/c0;

.field private zbj:LV3/b0;

.field private zbk:LV3/F;

.field private zbl:I

.field private zbm:B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LV3/u;

    invoke-direct {v0}, LV3/u;-><init>()V

    sput-object v0, LV3/u;->zbb:LV3/u;

    const-class v1, LV3/u;

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->d(Ljava/lang/Class;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, LV3/u;->zbe:I

    const/4 v0, 0x2

    iput-byte v0, p0, LV3/u;->zbm:B

    return-void
.end method

.method public static p()LV3/t;
    .locals 1

    sget-object v0, LV3/u;->zbb:LV3/u;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->k()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;

    move-result-object v0

    check-cast v0, LV3/t;

    return-object v0
.end method

.method public static synthetic q(LV3/u;LV3/b0;)V
    .locals 0

    iput-object p1, p0, LV3/u;->zbj:LV3/b0;

    iget p1, p0, LV3/u;->zbd:I

    or-int/lit8 p1, p1, 0x8

    iput p1, p0, LV3/u;->zbd:I

    return-void
.end method

.method public static synthetic r(LV3/u;LV3/K;)V
    .locals 0

    iput-object p1, p0, LV3/u;->zbg:LV3/K;

    iget p1, p0, LV3/u;->zbd:I

    or-int/lit8 p1, p1, 0x1

    iput p1, p0, LV3/u;->zbd:I

    return-void
.end method


# virtual methods
.method public final i(ILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)Ljava/lang/Object;
    .locals 9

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
    iput-byte p1, p0, LV3/u;->zbm:B

    const/4 p1, 0x0

    return-object p1

    :cond_1
    sget-object p1, LV3/u;->zbb:LV3/u;

    return-object p1

    :cond_2
    new-instance p1, LV3/t;

    sget-object p2, LV3/u;->zbb:LV3/u;

    invoke-direct {p1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)V

    return-object p1

    :cond_3
    new-instance p1, LV3/u;

    invoke-direct {p1}, LV3/u;-><init>()V

    return-object p1

    :cond_4
    const-string v5, "zbj"

    const-string v6, "zbi"

    const-string v0, "zbf"

    const-string v1, "zbe"

    const-string v2, "zbd"

    const-string v3, "zbg"

    const-string v4, "zbh"

    const-string v7, "zbk"

    const-string v8, "zbl"

    filled-new-array/range {v0 .. v8}, [Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LV3/u;->zbb:LV3/u;

    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;

    const-string v1, "\u0001\u0008\u0001\u0001\u0001\u0008\u0008\u0000\u0000\u0001\u0001\u1409\u0000\u0002\u1007\u0001\u0003\u1009\u0003\u0004\u1009\u0002\u0005:\u0000\u0006:\u0000\u0007\u1009\u0004\u0008\u1004\u0005"

    invoke-direct {v0, p2, v1, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U5;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0

    :cond_5
    iget-byte p1, p0, LV3/u;->zbm:B

    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    return-object p1
.end method

.method public final o()I
    .locals 1

    iget v0, p0, LV3/u;->zbl:I

    return v0
.end method

.method public final s()Z
    .locals 2

    iget v0, p0, LV3/u;->zbe:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_0

    iget-object v0, p0, LV3/u;->zbf:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final t()Z
    .locals 2

    iget v0, p0, LV3/u;->zbe:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_0

    iget-object v0, p0, LV3/u;->zbf:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final u()Z
    .locals 1

    iget v0, p0, LV3/u;->zbd:I

    and-int/lit8 v0, v0, 0x20

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
