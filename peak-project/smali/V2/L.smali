.class public final enum LV2/L;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum I:LV2/L;

.field public static final enum J:LV2/L;

.field public static final synthetic K:[LV2/L;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, LV2/L;

    const-string v1, "Accordion"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, LV2/L;->I:LV2/L;

    new-instance v1, LV2/L;

    const-string v2, "More"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, LV2/L;->J:LV2/L;

    filled-new-array {v0, v1}, [LV2/L;

    move-result-object v0

    sput-object v0, LV2/L;->K:[LV2/L;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)LV2/L;
    .locals 1

    const-class v0, LV2/L;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, LV2/L;

    return-object p0
.end method

.method public static values()[LV2/L;
    .locals 1

    sget-object v0, LV2/L;->K:[LV2/L;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [LV2/L;

    return-object v0
.end method
