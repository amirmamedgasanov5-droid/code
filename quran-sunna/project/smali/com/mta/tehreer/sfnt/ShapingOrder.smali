.class public final enum Lcom/mta/tehreer/sfnt/ShapingOrder;
.super Ljava/lang/Enum;
.source "ShapingOrder.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mta/tehreer/sfnt/ShapingOrder;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/mta/tehreer/sfnt/ShapingOrder;

.field public static final enum BACKWARD:Lcom/mta/tehreer/sfnt/ShapingOrder;

.field public static final enum FORWARD:Lcom/mta/tehreer/sfnt/ShapingOrder;


# instance fields
.field final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 27
    new-instance v0, Lcom/mta/tehreer/sfnt/ShapingOrder;

    const/4 v1, 0x0

    const-string v2, "FORWARD"

    invoke-direct {v0, v2, v1, v1}, Lcom/mta/tehreer/sfnt/ShapingOrder;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mta/tehreer/sfnt/ShapingOrder;->FORWARD:Lcom/mta/tehreer/sfnt/ShapingOrder;

    .line 32
    new-instance v0, Lcom/mta/tehreer/sfnt/ShapingOrder;

    const/4 v2, 0x1

    const-string v3, "BACKWARD"

    invoke-direct {v0, v3, v2, v2}, Lcom/mta/tehreer/sfnt/ShapingOrder;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mta/tehreer/sfnt/ShapingOrder;->BACKWARD:Lcom/mta/tehreer/sfnt/ShapingOrder;

    const/4 v0, 0x2

    new-array v0, v0, [Lcom/mta/tehreer/sfnt/ShapingOrder;

    .line 22
    sget-object v3, Lcom/mta/tehreer/sfnt/ShapingOrder;->FORWARD:Lcom/mta/tehreer/sfnt/ShapingOrder;

    aput-object v3, v0, v1

    sget-object v1, Lcom/mta/tehreer/sfnt/ShapingOrder;->BACKWARD:Lcom/mta/tehreer/sfnt/ShapingOrder;

    aput-object v1, v0, v2

    sput-object v0, Lcom/mta/tehreer/sfnt/ShapingOrder;->$VALUES:[Lcom/mta/tehreer/sfnt/ShapingOrder;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 36
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 37
    iput p3, p0, Lcom/mta/tehreer/sfnt/ShapingOrder;->value:I

    return-void
.end method

.method static valueOf(I)Lcom/mta/tehreer/sfnt/ShapingOrder;
    .locals 5

    .line 41
    invoke-static {}, Lcom/mta/tehreer/sfnt/ShapingOrder;->values()[Lcom/mta/tehreer/sfnt/ShapingOrder;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 42
    iget v4, v3, Lcom/mta/tehreer/sfnt/ShapingOrder;->value:I

    if-ne v4, p0, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/mta/tehreer/sfnt/ShapingOrder;
    .locals 1

    .line 22
    const-class v0, Lcom/mta/tehreer/sfnt/ShapingOrder;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/mta/tehreer/sfnt/ShapingOrder;

    return-object p0
.end method

.method public static values()[Lcom/mta/tehreer/sfnt/ShapingOrder;
    .locals 1

    .line 22
    sget-object v0, Lcom/mta/tehreer/sfnt/ShapingOrder;->$VALUES:[Lcom/mta/tehreer/sfnt/ShapingOrder;

    invoke-virtual {v0}, [Lcom/mta/tehreer/sfnt/ShapingOrder;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mta/tehreer/sfnt/ShapingOrder;

    return-object v0
.end method
