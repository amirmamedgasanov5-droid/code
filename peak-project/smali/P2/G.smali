.class public final enum LP2/G;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum I:LP2/G;

.field public static final enum J:LP2/G;

.field public static final synthetic K:[LP2/G;

.field public static final synthetic L:LE4/b;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, LP2/G;

    const-string v1, "P4P"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, LP2/G;->I:LP2/G;

    new-instance v1, LP2/G;

    const-string v2, "KG"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, LP2/G;->J:LP2/G;

    filled-new-array {v0, v1}, [LP2/G;

    move-result-object v0

    sput-object v0, LP2/G;->K:[LP2/G;

    new-instance v1, LE4/b;

    invoke-direct {v1, v0}, LE4/b;-><init>([Ljava/lang/Enum;)V

    sput-object v1, LP2/G;->L:LE4/b;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)LP2/G;
    .locals 1

    const-class v0, LP2/G;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, LP2/G;

    return-object p0
.end method

.method public static values()[LP2/G;
    .locals 1

    sget-object v0, LP2/G;->K:[LP2/G;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [LP2/G;

    return-object v0
.end method
