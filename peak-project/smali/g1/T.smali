.class public final enum Lg1/T;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum I:Lg1/T;

.field public static final enum J:Lg1/T;

.field public static final enum K:Lg1/T;

.field public static final synthetic L:[Lg1/T;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, Lg1/T;

    const-string v1, "IsPlacedInLookahead"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lg1/T;->I:Lg1/T;

    new-instance v1, Lg1/T;

    const-string v2, "IsPlacedInApproach"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lg1/T;->J:Lg1/T;

    new-instance v2, Lg1/T;

    const-string v3, "IsNotPlaced"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lg1/T;->K:Lg1/T;

    filled-new-array {v0, v1, v2}, [Lg1/T;

    move-result-object v0

    sput-object v0, Lg1/T;->L:[Lg1/T;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lg1/T;
    .locals 1

    const-class v0, Lg1/T;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lg1/T;

    return-object p0
.end method

.method public static values()[Lg1/T;
    .locals 1

    sget-object v0, Lg1/T;->L:[Lg1/T;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lg1/T;

    return-object v0
.end method
