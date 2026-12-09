.class public abstract LT/k0;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lo1/w;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lo1/w;

    const-string v1, "MagnifierPositionInRoot"

    invoke-direct {v0, v1}, Lo1/w;-><init>(Ljava/lang/String;)V

    sput-object v0, LT/k0;->a:Lo1/w;

    return-void
.end method

.method public static a()Z
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
