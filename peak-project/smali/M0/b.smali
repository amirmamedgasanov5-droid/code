.class public final enum LM0/b;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum I:LM0/b;

.field public static final enum J:LM0/b;

.field public static final enum K:LM0/b;

.field public static final synthetic L:[LM0/b;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    new-instance v0, LM0/b;

    const-string v1, "None"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, LM0/b;->I:LM0/b;

    new-instance v1, LM0/b;

    const-string v2, "Cancelled"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, LM0/b;->J:LM0/b;

    new-instance v2, LM0/b;

    const-string v3, "Redirected"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v2, LM0/b;->K:LM0/b;

    new-instance v3, LM0/b;

    const-string v4, "RedirectCancelled"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    filled-new-array {v0, v1, v2, v3}, [LM0/b;

    move-result-object v0

    sput-object v0, LM0/b;->L:[LM0/b;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)LM0/b;
    .locals 1

    const-class v0, LM0/b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, LM0/b;

    return-object p0
.end method

.method public static values()[LM0/b;
    .locals 1

    sget-object v0, LM0/b;->L:[LM0/b;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [LM0/b;

    return-object v0
.end method
