.class public interface abstract Landroidx/lifecycle/Y;
.super Ljava/lang/Object;
.source "SourceFile"


# virtual methods
.method public a(Ljava/lang/Class;)Landroidx/lifecycle/W;
    .locals 1

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "`Factory.create(String, CreationExtras)` is not implemented. You may need to override the method and provide a custom implementation. Note that using `Factory.create(String)` is not supported and considered an error."

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public b(Lkotlin/jvm/internal/e;Ls2/c;)Landroidx/lifecycle/W;
    .locals 0

    invoke-static {p1}, LO3/I2;->a(LQ4/c;)Ljava/lang/Class;

    move-result-object p1

    invoke-interface {p0, p1, p2}, Landroidx/lifecycle/Y;->c(Ljava/lang/Class;Ls2/c;)Landroidx/lifecycle/W;

    move-result-object p1

    return-object p1
.end method

.method public c(Ljava/lang/Class;Ls2/c;)Landroidx/lifecycle/W;
    .locals 0

    invoke-interface {p0, p1}, Landroidx/lifecycle/Y;->a(Ljava/lang/Class;)Landroidx/lifecycle/W;

    move-result-object p1

    return-object p1
.end method
