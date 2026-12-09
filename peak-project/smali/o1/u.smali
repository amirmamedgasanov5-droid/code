.class public abstract Lo1/u;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lo1/w;

.field public static final b:Lo1/w;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lo1/w;

    sget-object v1, Lo1/s;->Y:Lo1/s;

    const-string v2, "TestTagsAsResourceId"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lo1/w;-><init>(Ljava/lang/String;ZLK4/e;)V

    sput-object v0, Lo1/u;->a:Lo1/w;

    sget-object v0, Lo1/s;->X:Lo1/s;

    new-instance v1, Lo1/w;

    const-string v2, "AccessibilityClassName"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3, v0}, Lo1/w;-><init>(Ljava/lang/String;ZLK4/e;)V

    sput-object v1, Lo1/u;->b:Lo1/w;

    return-void
.end method
