.class public final enum LL2/g;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum I:LL2/g;

.field public static final enum J:LL2/g;

.field public static final enum K:LL2/g;

.field public static final synthetic L:[LL2/g;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, LL2/g;

    const-string v1, "None"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, LL2/g;->I:LL2/g;

    new-instance v1, LL2/g;

    const-string v2, "Light"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, LL2/g;->J:LL2/g;

    new-instance v2, LL2/g;

    const-string v3, "Success"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v2, LL2/g;->K:LL2/g;

    filled-new-array {v0, v1, v2}, [LL2/g;

    move-result-object v0

    sput-object v0, LL2/g;->L:[LL2/g;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)LL2/g;
    .locals 1

    const-class v0, LL2/g;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, LL2/g;

    return-object p0
.end method

.method public static values()[LL2/g;
    .locals 1

    sget-object v0, LL2/g;->L:[LL2/g;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [LL2/g;

    return-object v0
.end method
