.class public final enum LL/l;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum I:LL/l;

.field public static final enum J:LL/l;

.field public static final synthetic K:[LL/l;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, LL/l;

    const-string v1, "IDLE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, LL/l;->I:LL/l;

    new-instance v1, LL/l;

    const-string v2, "STREAMING"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, LL/l;->J:LL/l;

    filled-new-array {v0, v1}, [LL/l;

    move-result-object v0

    sput-object v0, LL/l;->K:[LL/l;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)LL/l;
    .locals 1

    const-class v0, LL/l;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, LL/l;

    return-object p0
.end method

.method public static values()[LL/l;
    .locals 1

    sget-object v0, LL/l;->K:[LL/l;

    invoke-virtual {v0}, [LL/l;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [LL/l;

    return-object v0
.end method
