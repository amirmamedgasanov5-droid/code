.class public final enum LR2/b;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum I:LR2/b;

.field public static final enum J:LR2/b;

.field public static final enum K:LR2/b;

.field public static final enum L:LR2/b;

.field public static final synthetic M:[LR2/b;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    new-instance v0, LR2/b;

    const-string v1, "Idle"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, LR2/b;->I:LR2/b;

    new-instance v1, LR2/b;

    const-string v2, "Loading"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, LR2/b;->J:LR2/b;

    new-instance v2, LR2/b;

    const-string v3, "Success"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v2, LR2/b;->K:LR2/b;

    new-instance v3, LR2/b;

    const-string v4, "Error"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, LR2/b;->L:LR2/b;

    filled-new-array {v0, v1, v2, v3}, [LR2/b;

    move-result-object v0

    sput-object v0, LR2/b;->M:[LR2/b;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)LR2/b;
    .locals 1

    const-class v0, LR2/b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, LR2/b;

    return-object p0
.end method

.method public static values()[LR2/b;
    .locals 1

    sget-object v0, LR2/b;->M:[LR2/b;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [LR2/b;

    return-object v0
.end method
