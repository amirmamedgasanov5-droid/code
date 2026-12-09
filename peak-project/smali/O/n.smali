.class public abstract LO/n;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LO/y;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LO/y;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LO/y;-><init>(I)V

    sput-object v0, LO/n;->a:LO/y;

    return-void
.end method

.method public static final a()LO/y;
    .locals 1

    new-instance v0, LO/y;

    invoke-direct {v0}, LO/y;-><init>()V

    return-object v0
.end method
