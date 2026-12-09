.class public final enum Lcom/mta/tehreer/sfnt/WritingDirection;
.super Ljava/lang/Enum;
.source "WritingDirection.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mta/tehreer/sfnt/WritingDirection;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/mta/tehreer/sfnt/WritingDirection;

.field public static final enum LEFT_TO_RIGHT:Lcom/mta/tehreer/sfnt/WritingDirection;

.field public static final enum RIGHT_TO_LEFT:Lcom/mta/tehreer/sfnt/WritingDirection;


# instance fields
.field final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 26
    new-instance v0, Lcom/mta/tehreer/sfnt/WritingDirection;

    const/4 v1, 0x0

    const-string v2, "LEFT_TO_RIGHT"

    invoke-direct {v0, v2, v1, v1}, Lcom/mta/tehreer/sfnt/WritingDirection;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mta/tehreer/sfnt/WritingDirection;->LEFT_TO_RIGHT:Lcom/mta/tehreer/sfnt/WritingDirection;

    .line 30
    new-instance v0, Lcom/mta/tehreer/sfnt/WritingDirection;

    const/4 v2, 0x1

    const-string v3, "RIGHT_TO_LEFT"

    invoke-direct {v0, v3, v2, v2}, Lcom/mta/tehreer/sfnt/WritingDirection;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mta/tehreer/sfnt/WritingDirection;->RIGHT_TO_LEFT:Lcom/mta/tehreer/sfnt/WritingDirection;

    const/4 v0, 0x2

    new-array v0, v0, [Lcom/mta/tehreer/sfnt/WritingDirection;

    .line 22
    sget-object v3, Lcom/mta/tehreer/sfnt/WritingDirection;->LEFT_TO_RIGHT:Lcom/mta/tehreer/sfnt/WritingDirection;

    aput-object v3, v0, v1

    sget-object v1, Lcom/mta/tehreer/sfnt/WritingDirection;->RIGHT_TO_LEFT:Lcom/mta/tehreer/sfnt/WritingDirection;

    aput-object v1, v0, v2

    sput-object v0, Lcom/mta/tehreer/sfnt/WritingDirection;->$VALUES:[Lcom/mta/tehreer/sfnt/WritingDirection;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 34
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 35
    iput p3, p0, Lcom/mta/tehreer/sfnt/WritingDirection;->value:I

    return-void
.end method

.method static valueOf(I)Lcom/mta/tehreer/sfnt/WritingDirection;
    .locals 5

    .line 39
    invoke-static {}, Lcom/mta/tehreer/sfnt/WritingDirection;->values()[Lcom/mta/tehreer/sfnt/WritingDirection;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 40
    iget v4, v3, Lcom/mta/tehreer/sfnt/WritingDirection;->value:I

    if-ne v4, p0, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/mta/tehreer/sfnt/WritingDirection;
    .locals 1

    .line 22
    const-class v0, Lcom/mta/tehreer/sfnt/WritingDirection;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/mta/tehreer/sfnt/WritingDirection;

    return-object p0
.end method

.method public static values()[Lcom/mta/tehreer/sfnt/WritingDirection;
    .locals 1

    .line 22
    sget-object v0, Lcom/mta/tehreer/sfnt/WritingDirection;->$VALUES:[Lcom/mta/tehreer/sfnt/WritingDirection;

    invoke-virtual {v0}, [Lcom/mta/tehreer/sfnt/WritingDirection;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mta/tehreer/sfnt/WritingDirection;

    return-object v0
.end method
