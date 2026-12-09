.class public final enum LJ0/f;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum I:LJ0/f;

.field public static final enum J:LJ0/f;

.field public static final synthetic K:[LJ0/f;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, LJ0/f;

    const-string v1, "VIEW_APPEAR"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, LJ0/f;->I:LJ0/f;

    new-instance v1, LJ0/f;

    const-string v2, "VIEW_DISAPPEAR"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, LJ0/f;->J:LJ0/f;

    filled-new-array {v0, v1}, [LJ0/f;

    move-result-object v0

    sput-object v0, LJ0/f;->K:[LJ0/f;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)LJ0/f;
    .locals 1

    const-class v0, LJ0/f;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, LJ0/f;

    return-object p0
.end method

.method public static values()[LJ0/f;
    .locals 1

    sget-object v0, LJ0/f;->K:[LJ0/f;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [LJ0/f;

    return-object v0
.end method
