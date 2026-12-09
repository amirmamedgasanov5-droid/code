.class public final enum Lz/z;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum I:Lz/z;

.field public static final enum J:Lz/z;

.field public static final enum K:Lz/z;

.field public static final synthetic L:[Lz/z;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, Lz/z;

    const-string v1, "ALWAYS_OVERRIDE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lz/z;->I:Lz/z;

    new-instance v1, Lz/z;

    const-string v2, "REQUIRED"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lz/z;->J:Lz/z;

    new-instance v2, Lz/z;

    const-string v3, "OPTIONAL"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lz/z;->K:Lz/z;

    filled-new-array {v0, v1, v2}, [Lz/z;

    move-result-object v0

    sput-object v0, Lz/z;->L:[Lz/z;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lz/z;
    .locals 1

    const-class v0, Lz/z;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lz/z;

    return-object p0
.end method

.method public static values()[Lz/z;
    .locals 1

    sget-object v0, Lz/z;->L:[Lz/z;

    invoke-virtual {v0}, [Lz/z;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lz/z;

    return-object v0
.end method
