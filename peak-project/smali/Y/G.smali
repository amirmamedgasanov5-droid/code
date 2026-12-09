.class public final enum LY/G;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum I:LY/G;

.field public static final synthetic J:[LY/G;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    new-instance v0, LY/G;

    const-string v1, "Visible"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, LY/G;

    const-string v2, "Clip"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, LY/G;->I:LY/G;

    new-instance v2, LY/G;

    const-string v3, "ExpandIndicator"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v3, LY/G;

    const-string v4, "ExpandOrCollapseIndicator"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    filled-new-array {v0, v1, v2, v3}, [LY/G;

    move-result-object v0

    sput-object v0, LY/G;->J:[LY/G;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)LY/G;
    .locals 1

    const-class v0, LY/G;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, LY/G;

    return-object p0
.end method

.method public static values()[LY/G;
    .locals 1

    sget-object v0, LY/G;->J:[LY/G;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [LY/G;

    return-object v0
.end method
