.class public final enum Lz/r;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum J:Lz/r;

.field public static final enum K:Lz/r;

.field public static final enum L:Lz/r;

.field public static final enum M:Lz/r;

.field public static final enum N:Lz/r;

.field public static final enum O:Lz/r;

.field public static final enum P:Lz/r;

.field public static final enum Q:Lz/r;

.field public static final synthetic R:[Lz/r;


# instance fields
.field public final I:Z


# direct methods
.method static constructor <clinit>()V
    .locals 11

    new-instance v0, Lz/r;

    const-string v1, "PENDING_OPEN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lz/r;-><init>(Ljava/lang/String;IZ)V

    sput-object v0, Lz/r;->J:Lz/r;

    new-instance v1, Lz/r;

    const-string v3, "OPENING"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lz/r;-><init>(Ljava/lang/String;IZ)V

    sput-object v1, Lz/r;->K:Lz/r;

    new-instance v3, Lz/r;

    const-string v5, "OPEN"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v4}, Lz/r;-><init>(Ljava/lang/String;IZ)V

    sput-object v3, Lz/r;->L:Lz/r;

    new-instance v5, Lz/r;

    const-string v6, "CONFIGURED"

    const/4 v7, 0x3

    invoke-direct {v5, v6, v7, v4}, Lz/r;-><init>(Ljava/lang/String;IZ)V

    sput-object v5, Lz/r;->M:Lz/r;

    new-instance v6, Lz/r;

    const-string v7, "CLOSING"

    const/4 v8, 0x4

    invoke-direct {v6, v7, v8, v4}, Lz/r;-><init>(Ljava/lang/String;IZ)V

    sput-object v6, Lz/r;->N:Lz/r;

    new-instance v7, Lz/r;

    const-string v8, "CLOSED"

    const/4 v9, 0x5

    invoke-direct {v7, v8, v9, v2}, Lz/r;-><init>(Ljava/lang/String;IZ)V

    sput-object v7, Lz/r;->O:Lz/r;

    new-instance v8, Lz/r;

    const-string v9, "RELEASING"

    const/4 v10, 0x6

    invoke-direct {v8, v9, v10, v4}, Lz/r;-><init>(Ljava/lang/String;IZ)V

    sput-object v8, Lz/r;->P:Lz/r;

    new-instance v9, Lz/r;

    const-string v4, "RELEASED"

    const/4 v10, 0x7

    invoke-direct {v9, v4, v10, v2}, Lz/r;-><init>(Ljava/lang/String;IZ)V

    sput-object v9, Lz/r;->Q:Lz/r;

    move-object v2, v3

    move-object v3, v5

    move-object v4, v6

    move-object v5, v7

    move-object v6, v8

    move-object v7, v9

    filled-new-array/range {v0 .. v7}, [Lz/r;

    move-result-object v0

    sput-object v0, Lz/r;->R:[Lz/r;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IZ)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-boolean p3, p0, Lz/r;->I:Z

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lz/r;
    .locals 1

    const-class v0, Lz/r;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lz/r;

    return-object p0
.end method

.method public static values()[Lz/r;
    .locals 1

    sget-object v0, Lz/r;->R:[Lz/r;

    invoke-virtual {v0}, [Lz/r;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lz/r;

    return-object v0
.end method
