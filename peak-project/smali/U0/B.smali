.class public abstract LU0/B;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:LG1/e;


# virtual methods
.method public abstract a(LQ0/d;)V
.end method

.method public b()LK4/c;
    .locals 1

    iget-object v0, p0, LU0/B;->a:LG1/e;

    return-object v0
.end method

.method public final c()V
    .locals 1

    invoke-virtual {p0}, LU0/B;->b()LK4/c;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0, p0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public d(LG1/e;)V
    .locals 0

    iput-object p1, p0, LU0/B;->a:LG1/e;

    return-void
.end method
