.class public final enum Lz/l;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum I:Lz/l;

.field public static final enum J:Lz/l;

.field public static final enum K:Lz/l;

.field public static final enum L:Lz/l;

.field public static final enum M:Lz/l;

.field public static final synthetic N:[Lz/l;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Lz/l;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lz/l;->I:Lz/l;

    new-instance v1, Lz/l;

    const-string v2, "INACTIVE"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lz/l;->J:Lz/l;

    new-instance v2, Lz/l;

    const-string v3, "METERING"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lz/l;->K:Lz/l;

    new-instance v3, Lz/l;

    const-string v4, "CONVERGED"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lz/l;->L:Lz/l;

    new-instance v4, Lz/l;

    const-string v5, "LOCKED"

    const/4 v6, 0x4

    invoke-direct {v4, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lz/l;->M:Lz/l;

    filled-new-array {v0, v1, v2, v3, v4}, [Lz/l;

    move-result-object v0

    sput-object v0, Lz/l;->N:[Lz/l;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lz/l;
    .locals 1

    const-class v0, Lz/l;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lz/l;

    return-object p0
.end method

.method public static values()[Lz/l;
    .locals 1

    sget-object v0, Lz/l;->N:[Lz/l;

    invoke-virtual {v0}, [Lz/l;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lz/l;

    return-object v0
.end method
