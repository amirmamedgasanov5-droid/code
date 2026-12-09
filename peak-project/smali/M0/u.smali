.class public final enum LM0/u;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum I:LM0/u;

.field public static final enum J:LM0/u;

.field public static final enum K:LM0/u;

.field public static final enum L:LM0/u;

.field public static final synthetic M:[LM0/u;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    new-instance v0, LM0/u;

    const-string v1, "Active"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, LM0/u;->I:LM0/u;

    new-instance v1, LM0/u;

    const-string v2, "ActiveParent"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, LM0/u;->J:LM0/u;

    new-instance v2, LM0/u;

    const-string v3, "Captured"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v2, LM0/u;->K:LM0/u;

    new-instance v3, LM0/u;

    const-string v4, "Inactive"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, LM0/u;->L:LM0/u;

    filled-new-array {v0, v1, v2, v3}, [LM0/u;

    move-result-object v0

    sput-object v0, LM0/u;->M:[LM0/u;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)LM0/u;
    .locals 1

    const-class v0, LM0/u;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, LM0/u;

    return-object p0
.end method

.method public static values()[LM0/u;
    .locals 1

    sget-object v0, LM0/u;->M:[LM0/u;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [LM0/u;

    return-object v0
.end method


# virtual methods
.method public final a()Z
    .locals 3

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    if-eq v0, v1, :cond_1

    const/4 v2, 0x2

    if-eq v0, v2, :cond_2

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :cond_1
    :goto_0
    const/4 v1, 0x0

    :cond_2
    return v1
.end method
