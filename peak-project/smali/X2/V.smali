.class public final enum LX2/V;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum I:LX2/V;

.field public static final enum J:LX2/V;

.field public static final enum K:LX2/V;

.field public static final synthetic L:[LX2/V;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, LX2/V;

    const-string v1, "Weight"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, LX2/V;->I:LX2/V;

    new-instance v1, LX2/V;

    const-string v2, "Bodyweight"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, LX2/V;->J:LX2/V;

    new-instance v2, LX2/V;

    const-string v3, "Relative"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v2, LX2/V;->K:LX2/V;

    filled-new-array {v0, v1, v2}, [LX2/V;

    move-result-object v0

    sput-object v0, LX2/V;->L:[LX2/V;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)LX2/V;
    .locals 1

    const-class v0, LX2/V;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, LX2/V;

    return-object p0
.end method

.method public static values()[LX2/V;
    .locals 1

    sget-object v0, LX2/V;->L:[LX2/V;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [LX2/V;

    return-object v0
.end method
