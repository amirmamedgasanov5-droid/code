.class public final enum Li3/e;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum I:Li3/e;

.field public static final enum J:Li3/e;

.field public static final enum K:Li3/e;

.field public static final synthetic L:[Li3/e;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, Li3/e;

    const-string v1, "NETWORK_UNMETERED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Li3/e;->I:Li3/e;

    new-instance v1, Li3/e;

    const-string v2, "DEVICE_IDLE"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Li3/e;->J:Li3/e;

    new-instance v2, Li3/e;

    const-string v3, "DEVICE_CHARGING"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v2, Li3/e;->K:Li3/e;

    filled-new-array {v0, v1, v2}, [Li3/e;

    move-result-object v0

    sput-object v0, Li3/e;->L:[Li3/e;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Li3/e;
    .locals 1

    const-class v0, Li3/e;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Li3/e;

    return-object p0
.end method

.method public static values()[Li3/e;
    .locals 1

    sget-object v0, Li3/e;->L:[Li3/e;

    invoke-virtual {v0}, [Li3/e;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Li3/e;

    return-object v0
.end method
