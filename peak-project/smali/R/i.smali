.class public final enum LR/i;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum I:LR/i;

.field public static final enum J:LR/i;

.field public static final synthetic K:[LR/i;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, LR/i;

    const-string v1, "BoundReached"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, LR/i;->I:LR/i;

    new-instance v1, LR/i;

    const-string v2, "Finished"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, LR/i;->J:LR/i;

    filled-new-array {v0, v1}, [LR/i;

    move-result-object v0

    sput-object v0, LR/i;->K:[LR/i;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)LR/i;
    .locals 1

    const-class v0, LR/i;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, LR/i;

    return-object p0
.end method

.method public static values()[LR/i;
    .locals 1

    sget-object v0, LR/i;->K:[LR/i;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [LR/i;

    return-object v0
.end method
