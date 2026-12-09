.class public interface abstract LH0/q;
.super Ljava/lang/Object;
.source "SourceFile"


# virtual methods
.method public abstract a(LK4/c;)Z
.end method

.method public abstract b(LK4/e;Ljava/lang/Object;)Ljava/lang/Object;
.end method

.method public c(LH0/q;)LH0/q;
    .locals 1

    sget-object v0, LH0/n;->a:LH0/n;

    if-ne p1, v0, :cond_0

    move-object v0, p0

    goto :goto_0

    :cond_0
    new-instance v0, LH0/j;

    invoke-direct {v0, p0, p1}, LH0/j;-><init>(LH0/q;LH0/q;)V

    :goto_0
    return-object v0
.end method
