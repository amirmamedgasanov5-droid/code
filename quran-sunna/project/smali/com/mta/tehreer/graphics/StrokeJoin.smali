.class public final enum Lcom/mta/tehreer/graphics/StrokeJoin;
.super Ljava/lang/Enum;
.source "StrokeJoin.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mta/tehreer/graphics/StrokeJoin;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/mta/tehreer/graphics/StrokeJoin;

.field public static final enum BEVEL:Lcom/mta/tehreer/graphics/StrokeJoin;

.field public static final enum MITER:Lcom/mta/tehreer/graphics/StrokeJoin;

.field public static final enum ROUND:Lcom/mta/tehreer/graphics/StrokeJoin;


# instance fields
.field final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 26
    new-instance v0, Lcom/mta/tehreer/graphics/StrokeJoin;

    const/4 v1, 0x1

    const/4 v2, 0x0

    const-string v3, "BEVEL"

    invoke-direct {v0, v3, v2, v1}, Lcom/mta/tehreer/graphics/StrokeJoin;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mta/tehreer/graphics/StrokeJoin;->BEVEL:Lcom/mta/tehreer/graphics/StrokeJoin;

    .line 30
    new-instance v0, Lcom/mta/tehreer/graphics/StrokeJoin;

    const/4 v3, 0x2

    const-string v4, "MITER"

    invoke-direct {v0, v4, v1, v3}, Lcom/mta/tehreer/graphics/StrokeJoin;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mta/tehreer/graphics/StrokeJoin;->MITER:Lcom/mta/tehreer/graphics/StrokeJoin;

    .line 34
    new-instance v0, Lcom/mta/tehreer/graphics/StrokeJoin;

    const-string v4, "ROUND"

    invoke-direct {v0, v4, v3, v2}, Lcom/mta/tehreer/graphics/StrokeJoin;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mta/tehreer/graphics/StrokeJoin;->ROUND:Lcom/mta/tehreer/graphics/StrokeJoin;

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/mta/tehreer/graphics/StrokeJoin;

    .line 22
    sget-object v4, Lcom/mta/tehreer/graphics/StrokeJoin;->BEVEL:Lcom/mta/tehreer/graphics/StrokeJoin;

    aput-object v4, v0, v2

    sget-object v2, Lcom/mta/tehreer/graphics/StrokeJoin;->MITER:Lcom/mta/tehreer/graphics/StrokeJoin;

    aput-object v2, v0, v1

    sget-object v1, Lcom/mta/tehreer/graphics/StrokeJoin;->ROUND:Lcom/mta/tehreer/graphics/StrokeJoin;

    aput-object v1, v0, v3

    sput-object v0, Lcom/mta/tehreer/graphics/StrokeJoin;->$VALUES:[Lcom/mta/tehreer/graphics/StrokeJoin;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 38
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 39
    iput p3, p0, Lcom/mta/tehreer/graphics/StrokeJoin;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/mta/tehreer/graphics/StrokeJoin;
    .locals 1

    .line 22
    const-class v0, Lcom/mta/tehreer/graphics/StrokeJoin;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/mta/tehreer/graphics/StrokeJoin;

    return-object p0
.end method

.method public static values()[Lcom/mta/tehreer/graphics/StrokeJoin;
    .locals 1

    .line 22
    sget-object v0, Lcom/mta/tehreer/graphics/StrokeJoin;->$VALUES:[Lcom/mta/tehreer/graphics/StrokeJoin;

    invoke-virtual {v0}, [Lcom/mta/tehreer/graphics/StrokeJoin;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mta/tehreer/graphics/StrokeJoin;

    return-object v0
.end method
