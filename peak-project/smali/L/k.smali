.class public final enum LL/k;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum J:LL/k;

.field public static final enum K:LL/k;

.field public static final enum L:LL/k;

.field public static final enum M:LL/k;

.field public static final synthetic N:[LL/k;


# instance fields
.field public final I:I


# direct methods
.method static constructor <clinit>()V
    .locals 8

    new-instance v0, LL/k;

    const-string v1, "FILL_START"

    const/4 v2, 0x0

    invoke-direct {v0, v2, v2, v1}, LL/k;-><init>(IILjava/lang/String;)V

    new-instance v1, LL/k;

    const-string v2, "FILL_CENTER"

    const/4 v3, 0x1

    invoke-direct {v1, v3, v3, v2}, LL/k;-><init>(IILjava/lang/String;)V

    sput-object v1, LL/k;->J:LL/k;

    new-instance v2, LL/k;

    const-string v3, "FILL_END"

    const/4 v4, 0x2

    invoke-direct {v2, v4, v4, v3}, LL/k;-><init>(IILjava/lang/String;)V

    new-instance v3, LL/k;

    const-string v4, "FIT_START"

    const/4 v5, 0x3

    invoke-direct {v3, v5, v5, v4}, LL/k;-><init>(IILjava/lang/String;)V

    sput-object v3, LL/k;->K:LL/k;

    new-instance v4, LL/k;

    const-string v5, "FIT_CENTER"

    const/4 v6, 0x4

    invoke-direct {v4, v6, v6, v5}, LL/k;-><init>(IILjava/lang/String;)V

    sput-object v4, LL/k;->L:LL/k;

    new-instance v5, LL/k;

    const-string v6, "FIT_END"

    const/4 v7, 0x5

    invoke-direct {v5, v7, v7, v6}, LL/k;-><init>(IILjava/lang/String;)V

    sput-object v5, LL/k;->M:LL/k;

    filled-new-array/range {v0 .. v5}, [LL/k;

    move-result-object v0

    sput-object v0, LL/k;->N:[LL/k;

    return-void
.end method

.method public constructor <init>(IILjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p3, p1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p2, p0, LL/k;->I:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)LL/k;
    .locals 1

    const-class v0, LL/k;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, LL/k;

    return-object p0
.end method

.method public static values()[LL/k;
    .locals 1

    sget-object v0, LL/k;->N:[LL/k;

    invoke-virtual {v0}, [LL/k;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [LL/k;

    return-object v0
.end method
