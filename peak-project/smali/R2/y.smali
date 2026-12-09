.class public final enum LR2/y;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum I:LR2/y;

.field public static final enum J:LR2/y;

.field public static final enum K:LR2/y;

.field public static final enum L:LR2/y;

.field public static final synthetic M:[LR2/y;

.field public static final synthetic N:LE4/b;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    new-instance v0, LR2/y;

    const-string v1, "Welcome"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, LR2/y;->I:LR2/y;

    new-instance v1, LR2/y;

    const-string v2, "Profile"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, LR2/y;->J:LR2/y;

    new-instance v2, LR2/y;

    const-string v3, "Age"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v2, LR2/y;->K:LR2/y;

    new-instance v3, LR2/y;

    const-string v4, "Workouts"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, LR2/y;->L:LR2/y;

    filled-new-array {v0, v1, v2, v3}, [LR2/y;

    move-result-object v0

    sput-object v0, LR2/y;->M:[LR2/y;

    new-instance v1, LE4/b;

    invoke-direct {v1, v0}, LE4/b;-><init>([Ljava/lang/Enum;)V

    sput-object v1, LR2/y;->N:LE4/b;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)LR2/y;
    .locals 1

    const-class v0, LR2/y;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, LR2/y;

    return-object p0
.end method

.method public static values()[LR2/y;
    .locals 1

    sget-object v0, LR2/y;->M:[LR2/y;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [LR2/y;

    return-object v0
.end method
