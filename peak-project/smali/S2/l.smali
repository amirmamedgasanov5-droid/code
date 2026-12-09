.class public final enum LS2/l;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum I:LS2/l;

.field public static final enum J:LS2/l;

.field public static final enum K:LS2/l;

.field public static final enum L:LS2/l;

.field public static final enum M:LS2/l;

.field public static final enum N:LS2/l;

.field public static final enum O:LS2/l;

.field public static final synthetic P:[LS2/l;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    new-instance v0, LS2/l;

    const-string v1, "Hit"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, LS2/l;->I:LS2/l;

    new-instance v1, LS2/l;

    const-string v2, "Block"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, LS2/l;->J:LS2/l;

    new-instance v2, LS2/l;

    const-string v3, "Can"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v2, LS2/l;->K:LS2/l;

    new-instance v3, LS2/l;

    const-string v4, "Graze"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, LS2/l;->L:LS2/l;

    new-instance v4, LS2/l;

    const-string v5, "Power"

    const/4 v6, 0x4

    invoke-direct {v4, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v4, LS2/l;->M:LS2/l;

    new-instance v5, LS2/l;

    const-string v6, "Wave"

    const/4 v7, 0x5

    invoke-direct {v5, v6, v7}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v5, LS2/l;->N:LS2/l;

    new-instance v6, LS2/l;

    const-string v7, "Over"

    const/4 v8, 0x6

    invoke-direct {v6, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v6, LS2/l;->O:LS2/l;

    filled-new-array/range {v0 .. v6}, [LS2/l;

    move-result-object v0

    sput-object v0, LS2/l;->P:[LS2/l;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)LS2/l;
    .locals 1

    const-class v0, LS2/l;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, LS2/l;

    return-object p0
.end method

.method public static values()[LS2/l;
    .locals 1

    sget-object v0, LS2/l;->P:[LS2/l;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [LS2/l;

    return-object v0
.end method
