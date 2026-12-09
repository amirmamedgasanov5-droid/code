.class public final enum Lz/c0;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum J:Lz/c0;

.field public static final enum K:Lz/c0;

.field public static final enum L:Lz/c0;

.field public static final enum M:Lz/c0;

.field public static final enum N:Lz/c0;

.field public static final enum O:Lz/c0;

.field public static final enum P:Lz/c0;

.field public static final enum Q:Lz/c0;

.field public static final synthetic R:[Lz/c0;


# instance fields
.field public final I:I


# direct methods
.method static constructor <clinit>()V
    .locals 10

    new-instance v0, Lz/c0;

    const-string v1, "VGA"

    const/4 v2, 0x0

    invoke-direct {v0, v2, v2, v1}, Lz/c0;-><init>(IILjava/lang/String;)V

    sput-object v0, Lz/c0;->J:Lz/c0;

    new-instance v1, Lz/c0;

    const-string v2, "s720p"

    const/4 v3, 0x1

    invoke-direct {v1, v3, v3, v2}, Lz/c0;-><init>(IILjava/lang/String;)V

    sput-object v1, Lz/c0;->K:Lz/c0;

    new-instance v2, Lz/c0;

    const-string v3, "PREVIEW"

    const/4 v4, 0x2

    invoke-direct {v2, v4, v4, v3}, Lz/c0;-><init>(IILjava/lang/String;)V

    sput-object v2, Lz/c0;->L:Lz/c0;

    new-instance v3, Lz/c0;

    const-string v4, "s1440p"

    const/4 v5, 0x3

    invoke-direct {v3, v5, v5, v4}, Lz/c0;-><init>(IILjava/lang/String;)V

    sput-object v3, Lz/c0;->M:Lz/c0;

    new-instance v4, Lz/c0;

    const-string v5, "RECORD"

    const/4 v6, 0x4

    invoke-direct {v4, v6, v6, v5}, Lz/c0;-><init>(IILjava/lang/String;)V

    sput-object v4, Lz/c0;->N:Lz/c0;

    new-instance v5, Lz/c0;

    const-string v6, "MAXIMUM"

    const/4 v7, 0x5

    invoke-direct {v5, v7, v7, v6}, Lz/c0;-><init>(IILjava/lang/String;)V

    sput-object v5, Lz/c0;->O:Lz/c0;

    new-instance v6, Lz/c0;

    const-string v7, "ULTRA_MAXIMUM"

    const/4 v8, 0x6

    invoke-direct {v6, v8, v8, v7}, Lz/c0;-><init>(IILjava/lang/String;)V

    sput-object v6, Lz/c0;->P:Lz/c0;

    new-instance v7, Lz/c0;

    const-string v8, "NOT_SUPPORT"

    const/4 v9, 0x7

    invoke-direct {v7, v9, v9, v8}, Lz/c0;-><init>(IILjava/lang/String;)V

    sput-object v7, Lz/c0;->Q:Lz/c0;

    filled-new-array/range {v0 .. v7}, [Lz/c0;

    move-result-object v0

    sput-object v0, Lz/c0;->R:[Lz/c0;

    return-void
.end method

.method public constructor <init>(IILjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p3, p1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p2, p0, Lz/c0;->I:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lz/c0;
    .locals 1

    const-class v0, Lz/c0;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lz/c0;

    return-object p0
.end method

.method public static values()[Lz/c0;
    .locals 1

    sget-object v0, Lz/c0;->R:[Lz/c0;

    invoke-virtual {v0}, [Lz/c0;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lz/c0;

    return-object v0
.end method
