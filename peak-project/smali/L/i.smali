.class public final enum LL/i;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum J:LL/i;

.field public static final synthetic K:[LL/i;


# instance fields
.field public final I:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, LL/i;

    const-string v1, "PERFORMANCE"

    const/4 v2, 0x0

    invoke-direct {v0, v2, v2, v1}, LL/i;-><init>(IILjava/lang/String;)V

    sput-object v0, LL/i;->J:LL/i;

    new-instance v1, LL/i;

    const-string v2, "COMPATIBLE"

    const/4 v3, 0x1

    invoke-direct {v1, v3, v3, v2}, LL/i;-><init>(IILjava/lang/String;)V

    filled-new-array {v0, v1}, [LL/i;

    move-result-object v0

    sput-object v0, LL/i;->K:[LL/i;

    return-void
.end method

.method public constructor <init>(IILjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p3, p1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p2, p0, LL/i;->I:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)LL/i;
    .locals 1

    const-class v0, LL/i;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, LL/i;

    return-object p0
.end method

.method public static values()[LL/i;
    .locals 1

    sget-object v0, LL/i;->K:[LL/i;

    invoke-virtual {v0}, [LL/i;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [LL/i;

    return-object v0
.end method
