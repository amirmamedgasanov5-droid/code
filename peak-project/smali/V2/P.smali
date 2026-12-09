.class public final enum LV2/P;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum I:LV2/P;

.field public static final enum J:LV2/P;

.field public static final enum K:LV2/P;

.field public static final enum L:LV2/P;

.field public static final enum M:LV2/P;

.field public static final synthetic N:[LV2/P;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, LV2/P;

    const-string v1, "Camera"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, LV2/P;->I:LV2/P;

    new-instance v1, LV2/P;

    const-string v2, "Reading"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, LV2/P;->J:LV2/P;

    new-instance v2, LV2/P;

    const-string v3, "Verify"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v2, LV2/P;->K:LV2/P;

    new-instance v3, LV2/P;

    const-string v4, "Failed"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, LV2/P;->L:LV2/P;

    new-instance v4, LV2/P;

    const-string v5, "NoCamera"

    const/4 v6, 0x4

    invoke-direct {v4, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v4, LV2/P;->M:LV2/P;

    filled-new-array {v0, v1, v2, v3, v4}, [LV2/P;

    move-result-object v0

    sput-object v0, LV2/P;->N:[LV2/P;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)LV2/P;
    .locals 1

    const-class v0, LV2/P;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, LV2/P;

    return-object p0
.end method

.method public static values()[LV2/P;
    .locals 1

    sget-object v0, LV2/P;->N:[LV2/P;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [LV2/P;

    return-object v0
.end method
