.class public final enum Lcom/mta/tehreer/graphics/TypeWeight;
.super Ljava/lang/Enum;
.source "TypeWeight.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mta/tehreer/graphics/TypeWeight;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/mta/tehreer/graphics/TypeWeight;

.field private static final ALL_VALUES:[Lcom/mta/tehreer/graphics/TypeWeight;

.field public static final enum BOLD:Lcom/mta/tehreer/graphics/TypeWeight;

.field public static final enum EXTRA_BOLD:Lcom/mta/tehreer/graphics/TypeWeight;

.field public static final enum EXTRA_LIGHT:Lcom/mta/tehreer/graphics/TypeWeight;

.field public static final enum HEAVY:Lcom/mta/tehreer/graphics/TypeWeight;

.field public static final enum LIGHT:Lcom/mta/tehreer/graphics/TypeWeight;

.field public static final enum MEDIUM:Lcom/mta/tehreer/graphics/TypeWeight;

.field public static final enum REGULAR:Lcom/mta/tehreer/graphics/TypeWeight;

.field public static final enum SEMI_BOLD:Lcom/mta/tehreer/graphics/TypeWeight;

.field public static final enum THIN:Lcom/mta/tehreer/graphics/TypeWeight;


# instance fields
.field final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 12

    .line 25
    new-instance v0, Lcom/mta/tehreer/graphics/TypeWeight;

    const/4 v1, 0x0

    const-string v2, "THIN"

    const/16 v3, 0x64

    invoke-direct {v0, v2, v1, v3}, Lcom/mta/tehreer/graphics/TypeWeight;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mta/tehreer/graphics/TypeWeight;->THIN:Lcom/mta/tehreer/graphics/TypeWeight;

    .line 26
    new-instance v0, Lcom/mta/tehreer/graphics/TypeWeight;

    const/4 v2, 0x1

    const-string v3, "EXTRA_LIGHT"

    const/16 v4, 0xc8

    invoke-direct {v0, v3, v2, v4}, Lcom/mta/tehreer/graphics/TypeWeight;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mta/tehreer/graphics/TypeWeight;->EXTRA_LIGHT:Lcom/mta/tehreer/graphics/TypeWeight;

    .line 27
    new-instance v0, Lcom/mta/tehreer/graphics/TypeWeight;

    const/4 v3, 0x2

    const-string v4, "LIGHT"

    const/16 v5, 0x12c

    invoke-direct {v0, v4, v3, v5}, Lcom/mta/tehreer/graphics/TypeWeight;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mta/tehreer/graphics/TypeWeight;->LIGHT:Lcom/mta/tehreer/graphics/TypeWeight;

    .line 28
    new-instance v0, Lcom/mta/tehreer/graphics/TypeWeight;

    const/4 v4, 0x3

    const-string v5, "REGULAR"

    const/16 v6, 0x190

    invoke-direct {v0, v5, v4, v6}, Lcom/mta/tehreer/graphics/TypeWeight;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mta/tehreer/graphics/TypeWeight;->REGULAR:Lcom/mta/tehreer/graphics/TypeWeight;

    .line 29
    new-instance v0, Lcom/mta/tehreer/graphics/TypeWeight;

    const/4 v5, 0x4

    const-string v6, "MEDIUM"

    const/16 v7, 0x1f4

    invoke-direct {v0, v6, v5, v7}, Lcom/mta/tehreer/graphics/TypeWeight;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mta/tehreer/graphics/TypeWeight;->MEDIUM:Lcom/mta/tehreer/graphics/TypeWeight;

    .line 30
    new-instance v0, Lcom/mta/tehreer/graphics/TypeWeight;

    const/4 v6, 0x5

    const-string v7, "SEMI_BOLD"

    const/16 v8, 0x258

    invoke-direct {v0, v7, v6, v8}, Lcom/mta/tehreer/graphics/TypeWeight;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mta/tehreer/graphics/TypeWeight;->SEMI_BOLD:Lcom/mta/tehreer/graphics/TypeWeight;

    .line 31
    new-instance v0, Lcom/mta/tehreer/graphics/TypeWeight;

    const/4 v7, 0x6

    const-string v8, "BOLD"

    const/16 v9, 0x2bc

    invoke-direct {v0, v8, v7, v9}, Lcom/mta/tehreer/graphics/TypeWeight;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mta/tehreer/graphics/TypeWeight;->BOLD:Lcom/mta/tehreer/graphics/TypeWeight;

    .line 32
    new-instance v0, Lcom/mta/tehreer/graphics/TypeWeight;

    const/4 v8, 0x7

    const-string v9, "EXTRA_BOLD"

    const/16 v10, 0x320

    invoke-direct {v0, v9, v8, v10}, Lcom/mta/tehreer/graphics/TypeWeight;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mta/tehreer/graphics/TypeWeight;->EXTRA_BOLD:Lcom/mta/tehreer/graphics/TypeWeight;

    .line 33
    new-instance v0, Lcom/mta/tehreer/graphics/TypeWeight;

    const/16 v9, 0x8

    const-string v10, "HEAVY"

    const/16 v11, 0x384

    invoke-direct {v0, v10, v9, v11}, Lcom/mta/tehreer/graphics/TypeWeight;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mta/tehreer/graphics/TypeWeight;->HEAVY:Lcom/mta/tehreer/graphics/TypeWeight;

    const/16 v0, 0x9

    new-array v0, v0, [Lcom/mta/tehreer/graphics/TypeWeight;

    .line 24
    sget-object v10, Lcom/mta/tehreer/graphics/TypeWeight;->THIN:Lcom/mta/tehreer/graphics/TypeWeight;

    aput-object v10, v0, v1

    sget-object v1, Lcom/mta/tehreer/graphics/TypeWeight;->EXTRA_LIGHT:Lcom/mta/tehreer/graphics/TypeWeight;

    aput-object v1, v0, v2

    sget-object v1, Lcom/mta/tehreer/graphics/TypeWeight;->LIGHT:Lcom/mta/tehreer/graphics/TypeWeight;

    aput-object v1, v0, v3

    sget-object v1, Lcom/mta/tehreer/graphics/TypeWeight;->REGULAR:Lcom/mta/tehreer/graphics/TypeWeight;

    aput-object v1, v0, v4

    sget-object v1, Lcom/mta/tehreer/graphics/TypeWeight;->MEDIUM:Lcom/mta/tehreer/graphics/TypeWeight;

    aput-object v1, v0, v5

    sget-object v1, Lcom/mta/tehreer/graphics/TypeWeight;->SEMI_BOLD:Lcom/mta/tehreer/graphics/TypeWeight;

    aput-object v1, v0, v6

    sget-object v1, Lcom/mta/tehreer/graphics/TypeWeight;->BOLD:Lcom/mta/tehreer/graphics/TypeWeight;

    aput-object v1, v0, v7

    sget-object v1, Lcom/mta/tehreer/graphics/TypeWeight;->EXTRA_BOLD:Lcom/mta/tehreer/graphics/TypeWeight;

    aput-object v1, v0, v8

    sget-object v1, Lcom/mta/tehreer/graphics/TypeWeight;->HEAVY:Lcom/mta/tehreer/graphics/TypeWeight;

    aput-object v1, v0, v9

    sput-object v0, Lcom/mta/tehreer/graphics/TypeWeight;->$VALUES:[Lcom/mta/tehreer/graphics/TypeWeight;

    .line 35
    invoke-static {}, Lcom/mta/tehreer/graphics/TypeWeight;->values()[Lcom/mta/tehreer/graphics/TypeWeight;

    move-result-object v0

    sput-object v0, Lcom/mta/tehreer/graphics/TypeWeight;->ALL_VALUES:[Lcom/mta/tehreer/graphics/TypeWeight;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 43
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 44
    iput p3, p0, Lcom/mta/tehreer/graphics/TypeWeight;->value:I

    return-void
.end method

.method static valueOf(I)Lcom/mta/tehreer/graphics/TypeWeight;
    .locals 2

    int-to-float p0, p0

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p0, v0

    const/high16 v0, 0x3f000000    # 0.5f

    sub-float/2addr p0, v0

    float-to-int p0, p0

    .line 56
    sget-object v0, Lcom/mta/tehreer/graphics/TypeWeight;->ALL_VALUES:[Lcom/mta/tehreer/graphics/TypeWeight;

    const/16 v1, 0x8

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v1, 0x0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    aget-object p0, v0, p0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/mta/tehreer/graphics/TypeWeight;
    .locals 1

    .line 24
    const-class v0, Lcom/mta/tehreer/graphics/TypeWeight;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/mta/tehreer/graphics/TypeWeight;

    return-object p0
.end method

.method public static values()[Lcom/mta/tehreer/graphics/TypeWeight;
    .locals 1

    .line 24
    sget-object v0, Lcom/mta/tehreer/graphics/TypeWeight;->$VALUES:[Lcom/mta/tehreer/graphics/TypeWeight;

    invoke-virtual {v0}, [Lcom/mta/tehreer/graphics/TypeWeight;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mta/tehreer/graphics/TypeWeight;

    return-object v0
.end method
