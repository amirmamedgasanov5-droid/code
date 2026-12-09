.class public final enum Lr1/i;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum I:Lr1/i;

.field public static final enum J:Lr1/i;

.field public static final enum K:Lr1/i;

.field public static final enum L:Lr1/i;

.field public static final enum M:Lr1/i;

.field public static final enum N:Lr1/i;

.field public static final enum O:Lr1/i;

.field public static final synthetic P:[Lr1/i;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    new-instance v0, Lr1/i;

    const-string v1, "Paragraph"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lr1/i;->I:Lr1/i;

    new-instance v1, Lr1/i;

    const-string v2, "Span"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lr1/i;->J:Lr1/i;

    new-instance v2, Lr1/i;

    const-string v3, "VerbatimTts"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lr1/i;->K:Lr1/i;

    new-instance v3, Lr1/i;

    const-string v4, "Url"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lr1/i;->L:Lr1/i;

    new-instance v4, Lr1/i;

    const-string v5, "Link"

    const/4 v6, 0x4

    invoke-direct {v4, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lr1/i;->M:Lr1/i;

    new-instance v5, Lr1/i;

    const-string v6, "Clickable"

    const/4 v7, 0x5

    invoke-direct {v5, v6, v7}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lr1/i;->N:Lr1/i;

    new-instance v6, Lr1/i;

    const-string v7, "String"

    const/4 v8, 0x6

    invoke-direct {v6, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v6, Lr1/i;->O:Lr1/i;

    filled-new-array/range {v0 .. v6}, [Lr1/i;

    move-result-object v0

    sput-object v0, Lr1/i;->P:[Lr1/i;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lr1/i;
    .locals 1

    const-class v0, Lr1/i;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lr1/i;

    return-object p0
.end method

.method public static values()[Lr1/i;
    .locals 1

    sget-object v0, Lr1/i;->P:[Lr1/i;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lr1/i;

    return-object v0
.end method
