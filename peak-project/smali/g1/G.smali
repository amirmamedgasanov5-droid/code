.class public final enum Lg1/G;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum I:Lg1/G;

.field public static final enum J:Lg1/G;

.field public static final enum K:Lg1/G;

.field public static final synthetic L:[Lg1/G;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, Lg1/G;

    const-string v1, "InMeasureBlock"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lg1/G;->I:Lg1/G;

    new-instance v1, Lg1/G;

    const-string v2, "InLayoutBlock"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lg1/G;->J:Lg1/G;

    new-instance v2, Lg1/G;

    const-string v3, "NotUsed"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lg1/G;->K:Lg1/G;

    filled-new-array {v0, v1, v2}, [Lg1/G;

    move-result-object v0

    sput-object v0, Lg1/G;->L:[Lg1/G;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lg1/G;
    .locals 1

    const-class v0, Lg1/G;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lg1/G;

    return-object p0
.end method

.method public static values()[Lg1/G;
    .locals 1

    sget-object v0, Lg1/G;->L:[Lg1/G;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lg1/G;

    return-object v0
.end method
