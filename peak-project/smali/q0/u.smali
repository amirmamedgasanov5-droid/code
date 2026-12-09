.class public final enum Lq0/u;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum I:Lq0/u;

.field public static final synthetic J:[Lq0/u;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lq0/u;

    const-string v1, "EditableText"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lq0/u;->I:Lq0/u;

    new-instance v1, Lq0/u;

    const-string v2, "StaticText"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    filled-new-array {v0, v1}, [Lq0/u;

    move-result-object v0

    sput-object v0, Lq0/u;->J:[Lq0/u;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lq0/u;
    .locals 1

    const-class v0, Lq0/u;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lq0/u;

    return-object p0
.end method

.method public static values()[Lq0/u;
    .locals 1

    sget-object v0, Lq0/u;->J:[Lq0/u;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lq0/u;

    return-object v0
.end method
