.class public final LX4/I;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LX4/J;

.field public static final b:LX4/J;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LX4/J;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LX4/J;-><init>(I)V

    sput-object v0, LX4/I;->a:LX4/J;

    new-instance v0, LX4/J;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, LX4/J;-><init>(I)V

    sput-object v0, LX4/I;->b:LX4/J;

    return-void
.end method
