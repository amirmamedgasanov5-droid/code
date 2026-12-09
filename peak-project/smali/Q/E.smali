.class public final enum LQ/E;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum I:LQ/E;

.field public static final enum J:LQ/E;

.field public static final enum K:LQ/E;

.field public static final synthetic L:[LQ/E;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, LQ/E;

    const-string v1, "PreEnter"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, LQ/E;->I:LQ/E;

    new-instance v1, LQ/E;

    const-string v2, "Visible"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, LQ/E;->J:LQ/E;

    new-instance v2, LQ/E;

    const-string v3, "PostExit"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v2, LQ/E;->K:LQ/E;

    filled-new-array {v0, v1, v2}, [LQ/E;

    move-result-object v0

    sput-object v0, LQ/E;->L:[LQ/E;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)LQ/E;
    .locals 1

    const-class v0, LQ/E;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, LQ/E;

    return-object p0
.end method

.method public static values()[LQ/E;
    .locals 1

    sget-object v0, LQ/E;->L:[LQ/E;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [LQ/E;

    return-object v0
.end method
