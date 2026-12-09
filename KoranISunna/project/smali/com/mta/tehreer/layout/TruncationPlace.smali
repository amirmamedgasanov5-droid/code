.class public final enum Lcom/mta/tehreer/layout/TruncationPlace;
.super Ljava/lang/Enum;
.source "TruncationPlace.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mta/tehreer/layout/TruncationPlace;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/mta/tehreer/layout/TruncationPlace;

.field public static final enum END:Lcom/mta/tehreer/layout/TruncationPlace;

.field public static final enum MIDDLE:Lcom/mta/tehreer/layout/TruncationPlace;

.field public static final enum START:Lcom/mta/tehreer/layout/TruncationPlace;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 26
    new-instance v0, Lcom/mta/tehreer/layout/TruncationPlace;

    const/4 v1, 0x0

    const-string v2, "START"

    invoke-direct {v0, v2, v1}, Lcom/mta/tehreer/layout/TruncationPlace;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mta/tehreer/layout/TruncationPlace;->START:Lcom/mta/tehreer/layout/TruncationPlace;

    .line 30
    new-instance v0, Lcom/mta/tehreer/layout/TruncationPlace;

    const/4 v2, 0x1

    const-string v3, "MIDDLE"

    invoke-direct {v0, v3, v2}, Lcom/mta/tehreer/layout/TruncationPlace;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mta/tehreer/layout/TruncationPlace;->MIDDLE:Lcom/mta/tehreer/layout/TruncationPlace;

    .line 34
    new-instance v0, Lcom/mta/tehreer/layout/TruncationPlace;

    const/4 v3, 0x2

    const-string v4, "END"

    invoke-direct {v0, v4, v3}, Lcom/mta/tehreer/layout/TruncationPlace;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mta/tehreer/layout/TruncationPlace;->END:Lcom/mta/tehreer/layout/TruncationPlace;

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/mta/tehreer/layout/TruncationPlace;

    .line 22
    sget-object v4, Lcom/mta/tehreer/layout/TruncationPlace;->START:Lcom/mta/tehreer/layout/TruncationPlace;

    aput-object v4, v0, v1

    sget-object v1, Lcom/mta/tehreer/layout/TruncationPlace;->MIDDLE:Lcom/mta/tehreer/layout/TruncationPlace;

    aput-object v1, v0, v2

    sget-object v1, Lcom/mta/tehreer/layout/TruncationPlace;->END:Lcom/mta/tehreer/layout/TruncationPlace;

    aput-object v1, v0, v3

    sput-object v0, Lcom/mta/tehreer/layout/TruncationPlace;->$VALUES:[Lcom/mta/tehreer/layout/TruncationPlace;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 22
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/mta/tehreer/layout/TruncationPlace;
    .locals 1

    .line 22
    const-class v0, Lcom/mta/tehreer/layout/TruncationPlace;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/mta/tehreer/layout/TruncationPlace;

    return-object p0
.end method

.method public static values()[Lcom/mta/tehreer/layout/TruncationPlace;
    .locals 1

    .line 22
    sget-object v0, Lcom/mta/tehreer/layout/TruncationPlace;->$VALUES:[Lcom/mta/tehreer/layout/TruncationPlace;

    invoke-virtual {v0}, [Lcom/mta/tehreer/layout/TruncationPlace;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mta/tehreer/layout/TruncationPlace;

    return-object v0
.end method
