.class public final enum LC1/j;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum I:LC1/j;

.field public static final enum J:LC1/j;

.field public static final synthetic K:[LC1/j;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, LC1/j;

    const-string v1, "Ltr"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, LC1/j;->I:LC1/j;

    new-instance v1, LC1/j;

    const-string v2, "Rtl"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, LC1/j;->J:LC1/j;

    filled-new-array {v0, v1}, [LC1/j;

    move-result-object v0

    sput-object v0, LC1/j;->K:[LC1/j;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)LC1/j;
    .locals 1

    const-class v0, LC1/j;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, LC1/j;

    return-object p0
.end method

.method public static values()[LC1/j;
    .locals 1

    sget-object v0, LC1/j;->K:[LC1/j;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [LC1/j;

    return-object v0
.end method
