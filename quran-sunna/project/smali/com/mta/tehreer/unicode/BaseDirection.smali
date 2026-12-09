.class public final enum Lcom/mta/tehreer/unicode/BaseDirection;
.super Ljava/lang/Enum;
.source "BaseDirection.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mta/tehreer/unicode/BaseDirection;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/mta/tehreer/unicode/BaseDirection;

.field public static final enum DEFAULT_LEFT_TO_RIGHT:Lcom/mta/tehreer/unicode/BaseDirection;

.field public static final enum DEFAULT_RIGHT_TO_LEFT:Lcom/mta/tehreer/unicode/BaseDirection;

.field public static final enum LEFT_TO_RIGHT:Lcom/mta/tehreer/unicode/BaseDirection;

.field public static final enum RIGHT_TO_LEFT:Lcom/mta/tehreer/unicode/BaseDirection;


# instance fields
.field final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 26
    new-instance v0, Lcom/mta/tehreer/unicode/BaseDirection;

    const/4 v1, 0x0

    const-string v2, "LEFT_TO_RIGHT"

    invoke-direct {v0, v2, v1, v1}, Lcom/mta/tehreer/unicode/BaseDirection;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mta/tehreer/unicode/BaseDirection;->LEFT_TO_RIGHT:Lcom/mta/tehreer/unicode/BaseDirection;

    .line 30
    new-instance v0, Lcom/mta/tehreer/unicode/BaseDirection;

    const/4 v2, 0x1

    const-string v3, "RIGHT_TO_LEFT"

    invoke-direct {v0, v3, v2, v2}, Lcom/mta/tehreer/unicode/BaseDirection;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mta/tehreer/unicode/BaseDirection;->RIGHT_TO_LEFT:Lcom/mta/tehreer/unicode/BaseDirection;

    .line 36
    new-instance v0, Lcom/mta/tehreer/unicode/BaseDirection;

    const/4 v3, 0x2

    const-string v4, "DEFAULT_LEFT_TO_RIGHT"

    const/16 v5, 0xfe

    invoke-direct {v0, v4, v3, v5}, Lcom/mta/tehreer/unicode/BaseDirection;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mta/tehreer/unicode/BaseDirection;->DEFAULT_LEFT_TO_RIGHT:Lcom/mta/tehreer/unicode/BaseDirection;

    .line 42
    new-instance v0, Lcom/mta/tehreer/unicode/BaseDirection;

    const/4 v4, 0x3

    const-string v5, "DEFAULT_RIGHT_TO_LEFT"

    const/16 v6, 0xfd

    invoke-direct {v0, v5, v4, v6}, Lcom/mta/tehreer/unicode/BaseDirection;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mta/tehreer/unicode/BaseDirection;->DEFAULT_RIGHT_TO_LEFT:Lcom/mta/tehreer/unicode/BaseDirection;

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/mta/tehreer/unicode/BaseDirection;

    .line 22
    sget-object v5, Lcom/mta/tehreer/unicode/BaseDirection;->LEFT_TO_RIGHT:Lcom/mta/tehreer/unicode/BaseDirection;

    aput-object v5, v0, v1

    sget-object v1, Lcom/mta/tehreer/unicode/BaseDirection;->RIGHT_TO_LEFT:Lcom/mta/tehreer/unicode/BaseDirection;

    aput-object v1, v0, v2

    sget-object v1, Lcom/mta/tehreer/unicode/BaseDirection;->DEFAULT_LEFT_TO_RIGHT:Lcom/mta/tehreer/unicode/BaseDirection;

    aput-object v1, v0, v3

    sget-object v1, Lcom/mta/tehreer/unicode/BaseDirection;->DEFAULT_RIGHT_TO_LEFT:Lcom/mta/tehreer/unicode/BaseDirection;

    aput-object v1, v0, v4

    sput-object v0, Lcom/mta/tehreer/unicode/BaseDirection;->$VALUES:[Lcom/mta/tehreer/unicode/BaseDirection;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 46
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 47
    iput p3, p0, Lcom/mta/tehreer/unicode/BaseDirection;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/mta/tehreer/unicode/BaseDirection;
    .locals 1

    .line 22
    const-class v0, Lcom/mta/tehreer/unicode/BaseDirection;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/mta/tehreer/unicode/BaseDirection;

    return-object p0
.end method

.method public static values()[Lcom/mta/tehreer/unicode/BaseDirection;
    .locals 1

    .line 22
    sget-object v0, Lcom/mta/tehreer/unicode/BaseDirection;->$VALUES:[Lcom/mta/tehreer/unicode/BaseDirection;

    invoke-virtual {v0}, [Lcom/mta/tehreer/unicode/BaseDirection;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mta/tehreer/unicode/BaseDirection;

    return-object v0
.end method
