.class public abstract Lc5/e;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LZ4/u;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, LZ4/u;

    const-string v1, "NO_OWNER"

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, LZ4/u;-><init>(ILjava/lang/String;)V

    sput-object v0, Lc5/e;->a:LZ4/u;

    return-void
.end method

.method public static a()Lc5/d;
    .locals 2

    new-instance v0, Lc5/d;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lc5/d;-><init>(Z)V

    return-object v0
.end method
