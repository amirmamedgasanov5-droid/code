.class public final Landroidx/lifecycle/U;
.super Landroidx/lifecycle/a0;
.source "SourceFile"

# interfaces
.implements Landroidx/lifecycle/Y;


# instance fields
.field public final a:Landroid/app/Application;

.field public final b:Landroidx/lifecycle/X;

.field public final c:Landroid/os/Bundle;

.field public final d:Landroidx/lifecycle/w;

.field public final e:Lo0/p;


# direct methods
.method public constructor <init>(Landroid/app/Application;LA2/f;Landroid/os/Bundle;)V
    .locals 1

    const-string v0, "owner"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-interface {p2}, LA2/f;->d()Lo0/p;

    move-result-object v0

    iput-object v0, p0, Landroidx/lifecycle/U;->e:Lo0/p;

    invoke-interface {p2}, Landroidx/lifecycle/u;->i()Landroidx/lifecycle/w;

    move-result-object p2

    iput-object p2, p0, Landroidx/lifecycle/U;->d:Landroidx/lifecycle/w;

    iput-object p3, p0, Landroidx/lifecycle/U;->c:Landroid/os/Bundle;

    iput-object p1, p0, Landroidx/lifecycle/U;->a:Landroid/app/Application;

    if-eqz p1, :cond_1

    sget-object p2, Landroidx/lifecycle/X;->c:Landroidx/lifecycle/X;

    if-nez p2, :cond_0

    new-instance p2, Landroidx/lifecycle/X;

    invoke-direct {p2, p1}, Landroidx/lifecycle/X;-><init>(Landroid/app/Application;)V

    sput-object p2, Landroidx/lifecycle/X;->c:Landroidx/lifecycle/X;

    :cond_0
    sget-object p1, Landroidx/lifecycle/X;->c:Landroidx/lifecycle/X;

    invoke-static {p1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    new-instance p1, Landroidx/lifecycle/X;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Landroidx/lifecycle/X;-><init>(Landroid/app/Application;)V

    :goto_0
    iput-object p1, p0, Landroidx/lifecycle/U;->b:Landroidx/lifecycle/X;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Class;)Landroidx/lifecycle/W;
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1, v0}, Landroidx/lifecycle/U;->e(Ljava/lang/Class;Ljava/lang/String;)Landroidx/lifecycle/W;

    move-result-object p1

    return-object p1

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Local and anonymous classes can not be ViewModels"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final b(Lkotlin/jvm/internal/e;Ls2/c;)Landroidx/lifecycle/W;
    .locals 0

    invoke-static {p1}, LO3/I2;->a(LQ4/c;)Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Landroidx/lifecycle/U;->c(Ljava/lang/Class;Ls2/c;)Landroidx/lifecycle/W;

    move-result-object p1

    return-object p1
.end method

.method public final c(Ljava/lang/Class;Ls2/c;)Landroidx/lifecycle/W;
    .locals 3

    sget-object v0, Landroidx/lifecycle/b0;->b:LN3/v;

    iget-object v1, p2, Ls2/b;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_5

    sget-object v2, Landroidx/lifecycle/Q;->a:Lj4/a;

    invoke-virtual {v1, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_3

    sget-object v2, Landroidx/lifecycle/Q;->b:LN3/v;

    invoke-virtual {v1, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_3

    sget-object v0, Landroidx/lifecycle/X;->d:Li4/b;

    invoke-virtual {v1, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Application;

    const-class v1, Landroidx/lifecycle/a;

    invoke-virtual {v1, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    sget-object v2, Landroidx/lifecycle/V;->a:Ljava/util/List;

    invoke-static {p1, v2}, Landroidx/lifecycle/V;->a(Ljava/lang/Class;Ljava/util/List;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    goto :goto_0

    :cond_0
    sget-object v2, Landroidx/lifecycle/V;->b:Ljava/util/List;

    invoke-static {p1, v2}, Landroidx/lifecycle/V;->a(Ljava/lang/Class;Ljava/util/List;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    :goto_0
    if-nez v2, :cond_1

    iget-object v0, p0, Landroidx/lifecycle/U;->b:Landroidx/lifecycle/X;

    invoke-virtual {v0, p1, p2}, Landroidx/lifecycle/X;->c(Ljava/lang/Class;Ls2/c;)Landroidx/lifecycle/W;

    move-result-object p1

    return-object p1

    :cond_1
    if-eqz v1, :cond_2

    if-eqz v0, :cond_2

    invoke-static {p2}, Landroidx/lifecycle/Q;->c(Ls2/c;)Landroidx/lifecycle/N;

    move-result-object p2

    filled-new-array {v0, p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, v2, p2}, Landroidx/lifecycle/V;->b(Ljava/lang/Class;Ljava/lang/reflect/Constructor;[Ljava/lang/Object;)Landroidx/lifecycle/W;

    move-result-object p1

    goto :goto_1

    :cond_2
    invoke-static {p2}, Landroidx/lifecycle/Q;->c(Ls2/c;)Landroidx/lifecycle/N;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, v2, p2}, Landroidx/lifecycle/V;->b(Ljava/lang/Class;Ljava/lang/reflect/Constructor;[Ljava/lang/Object;)Landroidx/lifecycle/W;

    move-result-object p1

    goto :goto_1

    :cond_3
    iget-object p2, p0, Landroidx/lifecycle/U;->d:Landroidx/lifecycle/w;

    if-eqz p2, :cond_4

    invoke-virtual {p0, p1, v0}, Landroidx/lifecycle/U;->e(Ljava/lang/Class;Ljava/lang/String;)Landroidx/lifecycle/W;

    move-result-object p1

    :goto_1
    return-object p1

    :cond_4
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "SAVED_STATE_REGISTRY_OWNER_KEY andVIEW_MODEL_STORE_OWNER_KEY must be provided in the creation extras tosuccessfully create a ViewModel."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_5
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "VIEW_MODEL_KEY must always be provided by ViewModelProvider"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final d(Landroidx/lifecycle/W;)V
    .locals 2

    iget-object v0, p0, Landroidx/lifecycle/U;->d:Landroidx/lifecycle/w;

    if-eqz v0, :cond_0

    iget-object v1, p0, Landroidx/lifecycle/U;->e:Lo0/p;

    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-static {p1, v1, v0}, Landroidx/lifecycle/Q;->a(Landroidx/lifecycle/W;Lo0/p;Landroidx/lifecycle/w;)V

    :cond_0
    return-void
.end method

.method public final e(Ljava/lang/Class;Ljava/lang/String;)Landroidx/lifecycle/W;
    .locals 6

    iget-object v0, p0, Landroidx/lifecycle/U;->d:Landroidx/lifecycle/w;

    if-eqz v0, :cond_5

    const-class v1, Landroidx/lifecycle/a;

    invoke-virtual {v1, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    iget-object v2, p0, Landroidx/lifecycle/U;->a:Landroid/app/Application;

    if-eqz v1, :cond_0

    if-eqz v2, :cond_0

    sget-object v3, Landroidx/lifecycle/V;->a:Ljava/util/List;

    invoke-static {p1, v3}, Landroidx/lifecycle/V;->a(Ljava/lang/Class;Ljava/util/List;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    goto :goto_0

    :cond_0
    sget-object v3, Landroidx/lifecycle/V;->b:Ljava/util/List;

    invoke-static {p1, v3}, Landroidx/lifecycle/V;->a(Ljava/lang/Class;Ljava/util/List;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    :goto_0
    if-nez v3, :cond_3

    if-eqz v2, :cond_1

    iget-object p2, p0, Landroidx/lifecycle/U;->b:Landroidx/lifecycle/X;

    invoke-virtual {p2, p1}, Landroidx/lifecycle/X;->a(Ljava/lang/Class;)Landroidx/lifecycle/W;

    move-result-object p1

    goto :goto_1

    :cond_1
    sget-object p2, Landroidx/lifecycle/Z;->a:Landroidx/lifecycle/Z;

    if-nez p2, :cond_2

    new-instance p2, Landroidx/lifecycle/Z;

    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    sput-object p2, Landroidx/lifecycle/Z;->a:Landroidx/lifecycle/Z;

    :cond_2
    sget-object p2, Landroidx/lifecycle/Z;->a:Landroidx/lifecycle/Z;

    invoke-static {p2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-static {p1}, LP3/I4;->a(Ljava/lang/Class;)Landroidx/lifecycle/W;

    move-result-object p1

    :goto_1
    return-object p1

    :cond_3
    iget-object v4, p0, Landroidx/lifecycle/U;->e:Lo0/p;

    invoke-static {v4}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v5, p0, Landroidx/lifecycle/U;->c:Landroid/os/Bundle;

    invoke-static {v4, v0, p2, v5}, Landroidx/lifecycle/Q;->b(Lo0/p;Landroidx/lifecycle/w;Ljava/lang/String;Landroid/os/Bundle;)Landroidx/lifecycle/O;

    move-result-object p2

    iget-object v0, p2, Landroidx/lifecycle/O;->J:Landroidx/lifecycle/N;

    if-eqz v1, :cond_4

    if-eqz v2, :cond_4

    filled-new-array {v2, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, v3, v0}, Landroidx/lifecycle/V;->b(Ljava/lang/Class;Ljava/lang/reflect/Constructor;[Ljava/lang/Object;)Landroidx/lifecycle/W;

    move-result-object p1

    goto :goto_2

    :cond_4
    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, v3, v0}, Landroidx/lifecycle/V;->b(Ljava/lang/Class;Ljava/lang/reflect/Constructor;[Ljava/lang/Object;)Landroidx/lifecycle/W;

    move-result-object p1

    :goto_2
    invoke-virtual {p1, p2}, Landroidx/lifecycle/W;->a(Landroidx/lifecycle/O;)V

    return-object p1

    :cond_5
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string p2, "SavedStateViewModelFactory constructed with empty constructor supports only calls to create(modelClass: Class<T>, extras: CreationExtras)."

    invoke-direct {p1, p2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
