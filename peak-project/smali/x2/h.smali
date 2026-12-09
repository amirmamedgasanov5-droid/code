.class public final Lx2/h;
.super Landroidx/lifecycle/a0;
.source "SourceFile"

# interfaces
.implements Landroidx/lifecycle/Y;


# instance fields
.field public a:Lo0/p;

.field public b:Landroidx/lifecycle/w;


# virtual methods
.method public final a(Ljava/lang/Class;)Landroidx/lifecycle/W;
    .locals 3

    invoke-virtual {p1}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object v0, p0, Lx2/h;->b:Landroidx/lifecycle/w;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lx2/h;->a:Lo0/p;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v1, p0, Lx2/h;->b:Landroidx/lifecycle/w;

    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    const/4 v2, 0x0

    invoke-static {v0, v1, p1, v2}, Landroidx/lifecycle/Q;->b(Lo0/p;Landroidx/lifecycle/w;Ljava/lang/String;Landroid/os/Bundle;)Landroidx/lifecycle/O;

    move-result-object p1

    iget-object v0, p1, Landroidx/lifecycle/O;->J:Landroidx/lifecycle/N;

    new-instance v1, Lx2/i;

    invoke-direct {v1, v0}, Lx2/i;-><init>(Landroidx/lifecycle/N;)V

    invoke-virtual {v1, p1}, Landroidx/lifecycle/W;->a(Landroidx/lifecycle/O;)V

    return-object v1

    :cond_0
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "AbstractSavedStateViewModelFactory constructed with empty constructor supports only calls to create(modelClass: Class<T>, extras: CreationExtras)."

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Local and anonymous classes can not be ViewModels"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final c(Ljava/lang/Class;Ls2/c;)Landroidx/lifecycle/W;
    .locals 2

    sget-object p1, Landroidx/lifecycle/b0;->b:LN3/v;

    iget-object v0, p2, Ls2/b;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-eqz p1, :cond_1

    iget-object v0, p0, Lx2/h;->a:Lo0/p;

    if-eqz v0, :cond_0

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object p2, p0, Lx2/h;->b:Landroidx/lifecycle/w;

    invoke-static {p2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    const/4 v1, 0x0

    invoke-static {v0, p2, p1, v1}, Landroidx/lifecycle/Q;->b(Lo0/p;Landroidx/lifecycle/w;Ljava/lang/String;Landroid/os/Bundle;)Landroidx/lifecycle/O;

    move-result-object p1

    iget-object p2, p1, Landroidx/lifecycle/O;->J:Landroidx/lifecycle/N;

    new-instance v0, Lx2/i;

    invoke-direct {v0, p2}, Lx2/i;-><init>(Landroidx/lifecycle/N;)V

    invoke-virtual {v0, p1}, Landroidx/lifecycle/W;->a(Landroidx/lifecycle/O;)V

    goto :goto_0

    :cond_0
    invoke-static {p2}, Landroidx/lifecycle/Q;->c(Ls2/c;)Landroidx/lifecycle/N;

    move-result-object p1

    new-instance v0, Lx2/i;

    invoke-direct {v0, p1}, Lx2/i;-><init>(Landroidx/lifecycle/N;)V

    :goto_0
    return-object v0

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "VIEW_MODEL_KEY must always be provided by ViewModelProvider"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final d(Landroidx/lifecycle/W;)V
    .locals 2

    iget-object v0, p0, Lx2/h;->a:Lo0/p;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lx2/h;->b:Landroidx/lifecycle/w;

    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-static {p1, v0, v1}, Landroidx/lifecycle/Q;->a(Landroidx/lifecycle/W;Lo0/p;Landroidx/lifecycle/w;)V

    :cond_0
    return-void
.end method
