.class public abstract LO/P;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LO/D;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LO/D;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LO/D;-><init>(I)V

    sput-object v0, LO/P;->a:LO/D;

    return-void
.end method

.method public static final a()LO/D;
    .locals 1

    new-instance v0, LO/D;

    invoke-direct {v0}, LO/D;-><init>()V

    return-object v0
.end method
