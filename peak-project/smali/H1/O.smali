.class public final enum LH1/O;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum I:LH1/O;

.field public static final enum J:LH1/O;

.field public static final synthetic K:[LH1/O;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, LH1/O;

    const-string v1, "Inherit"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, LH1/O;->I:LH1/O;

    new-instance v1, LH1/O;

    const-string v2, "SecureOn"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, LH1/O;->J:LH1/O;

    new-instance v2, LH1/O;

    const-string v3, "SecureOff"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    filled-new-array {v0, v1, v2}, [LH1/O;

    move-result-object v0

    sput-object v0, LH1/O;->K:[LH1/O;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)LH1/O;
    .locals 1

    const-class v0, LH1/O;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, LH1/O;

    return-object p0
.end method

.method public static values()[LH1/O;
    .locals 1

    sget-object v0, LH1/O;->K:[LH1/O;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [LH1/O;

    return-object v0
.end method
