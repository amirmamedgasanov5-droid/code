.class public final enum Lz/k;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum I:Lz/k;

.field public static final enum J:Lz/k;

.field public static final enum K:Lz/k;

.field public static final enum L:Lz/k;

.field public static final enum M:Lz/k;

.field public static final enum N:Lz/k;

.field public static final enum O:Lz/k;

.field public static final synthetic P:[Lz/k;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    new-instance v0, Lz/k;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lz/k;->I:Lz/k;

    new-instance v1, Lz/k;

    const-string v2, "INACTIVE"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lz/k;->J:Lz/k;

    new-instance v2, Lz/k;

    const-string v3, "SCANNING"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lz/k;->K:Lz/k;

    new-instance v3, Lz/k;

    const-string v4, "PASSIVE_FOCUSED"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lz/k;->L:Lz/k;

    new-instance v4, Lz/k;

    const-string v5, "PASSIVE_NOT_FOCUSED"

    const/4 v6, 0x4

    invoke-direct {v4, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lz/k;->M:Lz/k;

    new-instance v5, Lz/k;

    const-string v6, "LOCKED_FOCUSED"

    const/4 v7, 0x5

    invoke-direct {v5, v6, v7}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lz/k;->N:Lz/k;

    new-instance v6, Lz/k;

    const-string v7, "LOCKED_NOT_FOCUSED"

    const/4 v8, 0x6

    invoke-direct {v6, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v6, Lz/k;->O:Lz/k;

    filled-new-array/range {v0 .. v6}, [Lz/k;

    move-result-object v0

    sput-object v0, Lz/k;->P:[Lz/k;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lz/k;
    .locals 1

    const-class v0, Lz/k;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lz/k;

    return-object p0
.end method

.method public static values()[Lz/k;
    .locals 1

    sget-object v0, Lz/k;->P:[Lz/k;

    invoke-virtual {v0}, [Lz/k;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lz/k;

    return-object v0
.end method
