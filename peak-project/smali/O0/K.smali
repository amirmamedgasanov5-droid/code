.class public final enum LO0/K;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum I:LO0/K;

.field public static final synthetic J:[LO0/K;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, LO0/K;

    const-string v1, "CounterClockwise"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, LO0/K;->I:LO0/K;

    new-instance v1, LO0/K;

    const-string v2, "Clockwise"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    filled-new-array {v0, v1}, [LO0/K;

    move-result-object v0

    sput-object v0, LO0/K;->J:[LO0/K;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)LO0/K;
    .locals 1

    const-class v0, LO0/K;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, LO0/K;

    return-object p0
.end method

.method public static values()[LO0/K;
    .locals 1

    sget-object v0, LO0/K;->J:[LO0/K;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [LO0/K;

    return-object v0
.end method
