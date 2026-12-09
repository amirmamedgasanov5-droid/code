.class public final Lx4/o;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lx4/d;
.implements Ljava/io/Serializable;


# instance fields
.field public I:LK4/a;

.field public J:Ljava/lang/Object;


# virtual methods
.method public final getValue()Ljava/lang/Object;
    .locals 2

    iget-object v0, p0, Lx4/o;->J:Ljava/lang/Object;

    sget-object v1, Lx4/m;->a:Lx4/m;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lx4/o;->I:LK4/a;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lx4/o;->J:Ljava/lang/Object;

    const/4 v0, 0x0

    iput-object v0, p0, Lx4/o;->I:LK4/a;

    :cond_0
    iget-object v0, p0, Lx4/o;->J:Ljava/lang/Object;

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lx4/o;->J:Ljava/lang/Object;

    sget-object v1, Lx4/m;->a:Lx4/m;

    if-eq v0, v1, :cond_0

    invoke-virtual {p0}, Lx4/o;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, "Lazy value not initialized yet."

    :goto_0
    return-object v0
.end method
