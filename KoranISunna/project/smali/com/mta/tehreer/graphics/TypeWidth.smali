.class public final enum Lcom/mta/tehreer/graphics/TypeWidth;
.super Ljava/lang/Enum;
.source "TypeWidth.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mta/tehreer/graphics/TypeWidth;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/mta/tehreer/graphics/TypeWidth;

.field private static final ALL_VALUES:[Lcom/mta/tehreer/graphics/TypeWidth;

.field public static final enum CONDENSED:Lcom/mta/tehreer/graphics/TypeWidth;

.field public static final enum EXPANDED:Lcom/mta/tehreer/graphics/TypeWidth;

.field public static final enum EXTRA_CONDENSED:Lcom/mta/tehreer/graphics/TypeWidth;

.field public static final enum EXTRA_EXPANDED:Lcom/mta/tehreer/graphics/TypeWidth;

.field public static final enum NORMAL:Lcom/mta/tehreer/graphics/TypeWidth;

.field public static final enum SEMI_CONDENSED:Lcom/mta/tehreer/graphics/TypeWidth;

.field public static final enum SEMI_EXPANDED:Lcom/mta/tehreer/graphics/TypeWidth;

.field public static final enum ULTRA_CONDENSED:Lcom/mta/tehreer/graphics/TypeWidth;

.field public static final enum ULTRA_EXPANDED:Lcom/mta/tehreer/graphics/TypeWidth;


# instance fields
.field final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 12

    .line 26
    new-instance v0, Lcom/mta/tehreer/graphics/TypeWidth;

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v3, "ULTRA_CONDENSED"

    invoke-direct {v0, v3, v1, v2}, Lcom/mta/tehreer/graphics/TypeWidth;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mta/tehreer/graphics/TypeWidth;->ULTRA_CONDENSED:Lcom/mta/tehreer/graphics/TypeWidth;

    .line 27
    new-instance v0, Lcom/mta/tehreer/graphics/TypeWidth;

    const/4 v3, 0x2

    const-string v4, "EXTRA_CONDENSED"

    invoke-direct {v0, v4, v2, v3}, Lcom/mta/tehreer/graphics/TypeWidth;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mta/tehreer/graphics/TypeWidth;->EXTRA_CONDENSED:Lcom/mta/tehreer/graphics/TypeWidth;

    .line 28
    new-instance v0, Lcom/mta/tehreer/graphics/TypeWidth;

    const/4 v4, 0x3

    const-string v5, "CONDENSED"

    invoke-direct {v0, v5, v3, v4}, Lcom/mta/tehreer/graphics/TypeWidth;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mta/tehreer/graphics/TypeWidth;->CONDENSED:Lcom/mta/tehreer/graphics/TypeWidth;

    .line 29
    new-instance v0, Lcom/mta/tehreer/graphics/TypeWidth;

    const/4 v5, 0x4

    const-string v6, "SEMI_CONDENSED"

    invoke-direct {v0, v6, v4, v5}, Lcom/mta/tehreer/graphics/TypeWidth;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mta/tehreer/graphics/TypeWidth;->SEMI_CONDENSED:Lcom/mta/tehreer/graphics/TypeWidth;

    .line 30
    new-instance v0, Lcom/mta/tehreer/graphics/TypeWidth;

    const/4 v6, 0x5

    const-string v7, "NORMAL"

    invoke-direct {v0, v7, v5, v6}, Lcom/mta/tehreer/graphics/TypeWidth;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mta/tehreer/graphics/TypeWidth;->NORMAL:Lcom/mta/tehreer/graphics/TypeWidth;

    .line 31
    new-instance v0, Lcom/mta/tehreer/graphics/TypeWidth;

    const/4 v7, 0x6

    const-string v8, "SEMI_EXPANDED"

    invoke-direct {v0, v8, v6, v7}, Lcom/mta/tehreer/graphics/TypeWidth;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mta/tehreer/graphics/TypeWidth;->SEMI_EXPANDED:Lcom/mta/tehreer/graphics/TypeWidth;

    .line 32
    new-instance v0, Lcom/mta/tehreer/graphics/TypeWidth;

    const/4 v8, 0x7

    const-string v9, "EXPANDED"

    invoke-direct {v0, v9, v7, v8}, Lcom/mta/tehreer/graphics/TypeWidth;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mta/tehreer/graphics/TypeWidth;->EXPANDED:Lcom/mta/tehreer/graphics/TypeWidth;

    .line 33
    new-instance v0, Lcom/mta/tehreer/graphics/TypeWidth;

    const/16 v9, 0x8

    const-string v10, "EXTRA_EXPANDED"

    invoke-direct {v0, v10, v8, v9}, Lcom/mta/tehreer/graphics/TypeWidth;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mta/tehreer/graphics/TypeWidth;->EXTRA_EXPANDED:Lcom/mta/tehreer/graphics/TypeWidth;

    .line 34
    new-instance v0, Lcom/mta/tehreer/graphics/TypeWidth;

    const/16 v10, 0x9

    const-string v11, "ULTRA_EXPANDED"

    invoke-direct {v0, v11, v9, v10}, Lcom/mta/tehreer/graphics/TypeWidth;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mta/tehreer/graphics/TypeWidth;->ULTRA_EXPANDED:Lcom/mta/tehreer/graphics/TypeWidth;

    new-array v0, v10, [Lcom/mta/tehreer/graphics/TypeWidth;

    .line 25
    sget-object v10, Lcom/mta/tehreer/graphics/TypeWidth;->ULTRA_CONDENSED:Lcom/mta/tehreer/graphics/TypeWidth;

    aput-object v10, v0, v1

    sget-object v1, Lcom/mta/tehreer/graphics/TypeWidth;->EXTRA_CONDENSED:Lcom/mta/tehreer/graphics/TypeWidth;

    aput-object v1, v0, v2

    sget-object v1, Lcom/mta/tehreer/graphics/TypeWidth;->CONDENSED:Lcom/mta/tehreer/graphics/TypeWidth;

    aput-object v1, v0, v3

    sget-object v1, Lcom/mta/tehreer/graphics/TypeWidth;->SEMI_CONDENSED:Lcom/mta/tehreer/graphics/TypeWidth;

    aput-object v1, v0, v4

    sget-object v1, Lcom/mta/tehreer/graphics/TypeWidth;->NORMAL:Lcom/mta/tehreer/graphics/TypeWidth;

    aput-object v1, v0, v5

    sget-object v1, Lcom/mta/tehreer/graphics/TypeWidth;->SEMI_EXPANDED:Lcom/mta/tehreer/graphics/TypeWidth;

    aput-object v1, v0, v6

    sget-object v1, Lcom/mta/tehreer/graphics/TypeWidth;->EXPANDED:Lcom/mta/tehreer/graphics/TypeWidth;

    aput-object v1, v0, v7

    sget-object v1, Lcom/mta/tehreer/graphics/TypeWidth;->EXTRA_EXPANDED:Lcom/mta/tehreer/graphics/TypeWidth;

    aput-object v1, v0, v8

    sget-object v1, Lcom/mta/tehreer/graphics/TypeWidth;->ULTRA_EXPANDED:Lcom/mta/tehreer/graphics/TypeWidth;

    aput-object v1, v0, v9

    sput-object v0, Lcom/mta/tehreer/graphics/TypeWidth;->$VALUES:[Lcom/mta/tehreer/graphics/TypeWidth;

    .line 36
    invoke-static {}, Lcom/mta/tehreer/graphics/TypeWidth;->values()[Lcom/mta/tehreer/graphics/TypeWidth;

    move-result-object v0

    sput-object v0, Lcom/mta/tehreer/graphics/TypeWidth;->ALL_VALUES:[Lcom/mta/tehreer/graphics/TypeWidth;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 44
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 45
    iput p3, p0, Lcom/mta/tehreer/graphics/TypeWidth;->value:I

    return-void
.end method

.method static valueOf(I)Lcom/mta/tehreer/graphics/TypeWidth;
    .locals 2

    add-int/lit8 p0, p0, -0x1

    .line 58
    sget-object v0, Lcom/mta/tehreer/graphics/TypeWidth;->ALL_VALUES:[Lcom/mta/tehreer/graphics/TypeWidth;

    const/16 v1, 0x8

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v1, 0x0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    aget-object p0, v0, p0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/mta/tehreer/graphics/TypeWidth;
    .locals 1

    .line 25
    const-class v0, Lcom/mta/tehreer/graphics/TypeWidth;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/mta/tehreer/graphics/TypeWidth;

    return-object p0
.end method

.method public static values()[Lcom/mta/tehreer/graphics/TypeWidth;
    .locals 1

    .line 25
    sget-object v0, Lcom/mta/tehreer/graphics/TypeWidth;->$VALUES:[Lcom/mta/tehreer/graphics/TypeWidth;

    invoke-virtual {v0}, [Lcom/mta/tehreer/graphics/TypeWidth;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mta/tehreer/graphics/TypeWidth;

    return-object v0
.end method
