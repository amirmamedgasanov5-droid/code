.class public final Lp1/b;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LO/y;

.field public b:J

.field public c:J

.field public d:J

.field public e:J


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, LO/n;->a:LO/y;

    new-instance v0, LO/y;

    invoke-direct {v0}, LO/y;-><init>()V

    iput-object v0, p0, Lp1/b;->a:LO/y;

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lp1/b;->b:J

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lp1/b;->c:J

    iput-wide v0, p0, Lp1/b;->d:J

    return-void
.end method
