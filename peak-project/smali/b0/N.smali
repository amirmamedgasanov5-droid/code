.class public final Lb0/N;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LF0/t;

.field public final b:LB/d;

.field public c:LD/j;

.field public d:I

.field public e:I

.field public f:I


# direct methods
.method public constructor <init>(LF0/t;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, LB/d;

    const/16 v1, 0xd

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, LB/d;-><init>(IB)V

    iput-object v0, p0, Lb0/N;->b:LB/d;

    const/4 v0, -0x1

    iput v0, p0, Lb0/N;->d:I

    iput v0, p0, Lb0/N;->e:I

    iput-object p1, p0, Lb0/N;->a:LF0/t;

    return-void
.end method
