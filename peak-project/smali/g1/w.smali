.class public final enum Lg1/w;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum I:Lg1/w;

.field public static final enum J:Lg1/w;

.field public static final enum K:Lg1/w;

.field public static final enum L:Lg1/w;

.field public static final synthetic M:[Lg1/w;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    new-instance v0, Lg1/w;

    const-string v1, "LookaheadMeasurement"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lg1/w;->I:Lg1/w;

    new-instance v1, Lg1/w;

    const-string v2, "LookaheadPlacement"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lg1/w;->J:Lg1/w;

    new-instance v2, Lg1/w;

    const-string v3, "Measurement"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lg1/w;->K:Lg1/w;

    new-instance v3, Lg1/w;

    const-string v4, "Placement"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lg1/w;->L:Lg1/w;

    filled-new-array {v0, v1, v2, v3}, [Lg1/w;

    move-result-object v0

    sput-object v0, Lg1/w;->M:[Lg1/w;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lg1/w;
    .locals 1

    const-class v0, Lg1/w;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lg1/w;

    return-object p0
.end method

.method public static values()[Lg1/w;
    .locals 1

    sget-object v0, Lg1/w;->M:[Lg1/w;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lg1/w;

    return-object v0
.end method
