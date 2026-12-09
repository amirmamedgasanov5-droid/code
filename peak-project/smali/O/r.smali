.class public abstract LO/r;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:[J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LO/C;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LO/C;-><init>(I)V

    new-array v0, v1, [J

    sput-object v0, LO/r;->a:[J

    return-void
.end method
