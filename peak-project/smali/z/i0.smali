.class public final enum Lz/i0;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum I:Lz/i0;

.field public static final enum J:Lz/i0;

.field public static final enum K:Lz/i0;

.field public static final enum L:Lz/i0;

.field public static final enum M:Lz/i0;

.field public static final enum N:Lz/i0;

.field public static final synthetic O:[Lz/i0;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    new-instance v0, Lz/i0;

    const-string v1, "IMAGE_CAPTURE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lz/i0;->I:Lz/i0;

    new-instance v1, Lz/i0;

    const-string v2, "PREVIEW"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lz/i0;->J:Lz/i0;

    new-instance v2, Lz/i0;

    const-string v3, "IMAGE_ANALYSIS"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lz/i0;->K:Lz/i0;

    new-instance v3, Lz/i0;

    const-string v4, "VIDEO_CAPTURE"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lz/i0;->L:Lz/i0;

    new-instance v4, Lz/i0;

    const-string v5, "STREAM_SHARING"

    const/4 v6, 0x4

    invoke-direct {v4, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lz/i0;->M:Lz/i0;

    new-instance v5, Lz/i0;

    const-string v6, "METERING_REPEATING"

    const/4 v7, 0x5

    invoke-direct {v5, v6, v7}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lz/i0;->N:Lz/i0;

    filled-new-array/range {v0 .. v5}, [Lz/i0;

    move-result-object v0

    sput-object v0, Lz/i0;->O:[Lz/i0;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lz/i0;
    .locals 1

    const-class v0, Lz/i0;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lz/i0;

    return-object p0
.end method

.method public static values()[Lz/i0;
    .locals 1

    sget-object v0, Lz/i0;->O:[Lz/i0;

    invoke-virtual {v0}, [Lz/i0;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lz/i0;

    return-object v0
.end method
