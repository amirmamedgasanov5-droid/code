.class public final enum Lcom/mta/tehreer/graphics/TypeSlope;
.super Ljava/lang/Enum;
.source "TypeSlope.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mta/tehreer/graphics/TypeSlope;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/mta/tehreer/graphics/TypeSlope;

.field private static final ALL_VALUES:[Lcom/mta/tehreer/graphics/TypeSlope;

.field public static final enum ITALIC:Lcom/mta/tehreer/graphics/TypeSlope;

.field public static final enum OBLIQUE:Lcom/mta/tehreer/graphics/TypeSlope;

.field public static final enum PLAIN:Lcom/mta/tehreer/graphics/TypeSlope;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 28
    new-instance v0, Lcom/mta/tehreer/graphics/TypeSlope;

    const/4 v1, 0x0

    const-string v2, "PLAIN"

    invoke-direct {v0, v2, v1}, Lcom/mta/tehreer/graphics/TypeSlope;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mta/tehreer/graphics/TypeSlope;->PLAIN:Lcom/mta/tehreer/graphics/TypeSlope;

    .line 32
    new-instance v0, Lcom/mta/tehreer/graphics/TypeSlope;

    const/4 v2, 0x1

    const-string v3, "ITALIC"

    invoke-direct {v0, v3, v2}, Lcom/mta/tehreer/graphics/TypeSlope;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mta/tehreer/graphics/TypeSlope;->ITALIC:Lcom/mta/tehreer/graphics/TypeSlope;

    .line 36
    new-instance v0, Lcom/mta/tehreer/graphics/TypeSlope;

    const/4 v3, 0x2

    const-string v4, "OBLIQUE"

    invoke-direct {v0, v4, v3}, Lcom/mta/tehreer/graphics/TypeSlope;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mta/tehreer/graphics/TypeSlope;->OBLIQUE:Lcom/mta/tehreer/graphics/TypeSlope;

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/mta/tehreer/graphics/TypeSlope;

    .line 24
    sget-object v4, Lcom/mta/tehreer/graphics/TypeSlope;->PLAIN:Lcom/mta/tehreer/graphics/TypeSlope;

    aput-object v4, v0, v1

    sget-object v1, Lcom/mta/tehreer/graphics/TypeSlope;->ITALIC:Lcom/mta/tehreer/graphics/TypeSlope;

    aput-object v1, v0, v2

    sget-object v1, Lcom/mta/tehreer/graphics/TypeSlope;->OBLIQUE:Lcom/mta/tehreer/graphics/TypeSlope;

    aput-object v1, v0, v3

    sput-object v0, Lcom/mta/tehreer/graphics/TypeSlope;->$VALUES:[Lcom/mta/tehreer/graphics/TypeSlope;

    .line 38
    invoke-static {}, Lcom/mta/tehreer/graphics/TypeSlope;->values()[Lcom/mta/tehreer/graphics/TypeSlope;

    move-result-object v0

    sput-object v0, Lcom/mta/tehreer/graphics/TypeSlope;->ALL_VALUES:[Lcom/mta/tehreer/graphics/TypeSlope;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 24
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method static valueOf(I)Lcom/mta/tehreer/graphics/TypeSlope;
    .locals 1

    .line 41
    sget-object v0, Lcom/mta/tehreer/graphics/TypeSlope;->ALL_VALUES:[Lcom/mta/tehreer/graphics/TypeSlope;

    aget-object p0, v0, p0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/mta/tehreer/graphics/TypeSlope;
    .locals 1

    .line 24
    const-class v0, Lcom/mta/tehreer/graphics/TypeSlope;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/mta/tehreer/graphics/TypeSlope;

    return-object p0
.end method

.method public static values()[Lcom/mta/tehreer/graphics/TypeSlope;
    .locals 1

    .line 24
    sget-object v0, Lcom/mta/tehreer/graphics/TypeSlope;->$VALUES:[Lcom/mta/tehreer/graphics/TypeSlope;

    invoke-virtual {v0}, [Lcom/mta/tehreer/graphics/TypeSlope;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mta/tehreer/graphics/TypeSlope;

    return-object v0
.end method
