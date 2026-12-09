.class public final enum LS2/q;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum I:LS2/q;

.field public static final enum J:LS2/q;

.field public static final enum K:LS2/q;

.field public static final synthetic L:[LS2/q;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, LS2/q;

    const-string v1, "Can"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, LS2/q;->I:LS2/q;

    new-instance v1, LS2/q;

    const-string v2, "Shield"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, LS2/q;->J:LS2/q;

    new-instance v2, LS2/q;

    const-string v3, "Slow"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v2, LS2/q;->K:LS2/q;

    filled-new-array {v0, v1, v2}, [LS2/q;

    move-result-object v0

    sput-object v0, LS2/q;->L:[LS2/q;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)LS2/q;
    .locals 1

    const-class v0, LS2/q;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, LS2/q;

    return-object p0
.end method

.method public static values()[LS2/q;
    .locals 1

    sget-object v0, LS2/q;->L:[LS2/q;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [LS2/q;

    return-object v0
.end method
