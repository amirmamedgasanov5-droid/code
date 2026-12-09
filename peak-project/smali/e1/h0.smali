.class public final Le1/h0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Le1/j0;

.field public b:Le1/H;

.field public final c:Le1/g0;

.field public final d:Le1/g0;

.field public final e:Le1/g0;


# direct methods
.method public constructor <init>(Le1/j0;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le1/h0;->a:Le1/j0;

    new-instance p1, Le1/g0;

    const/4 v0, 0x2

    invoke-direct {p1, p0, v0}, Le1/g0;-><init>(Le1/h0;I)V

    iput-object p1, p0, Le1/h0;->c:Le1/g0;

    new-instance p1, Le1/g0;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Le1/g0;-><init>(Le1/h0;I)V

    iput-object p1, p0, Le1/h0;->d:Le1/g0;

    new-instance p1, Le1/g0;

    const/4 v0, 0x1

    invoke-direct {p1, p0, v0}, Le1/g0;-><init>(Le1/h0;I)V

    iput-object p1, p0, Le1/h0;->e:Le1/g0;

    return-void
.end method


# virtual methods
.method public final a()Le1/H;
    .locals 2

    iget-object v0, p0, Le1/h0;->b:Le1/H;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "SubcomposeLayoutState is not attached to SubcomposeLayout"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
