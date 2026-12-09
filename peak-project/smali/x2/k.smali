.class public final Lx2/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/lifecycle/u;
.implements Landroidx/lifecycle/d0;
.implements Landroidx/lifecycle/k;
.implements LA2/f;


# instance fields
.field public final I:Landroid/content/Context;

.field public J:Lx2/w;

.field public final K:Landroid/os/Bundle;

.field public L:Landroidx/lifecycle/p;

.field public final M:Lx2/p;

.field public final N:Ljava/lang/String;

.field public final O:Landroid/os/Bundle;

.field public final P:Landroidx/lifecycle/w;

.field public final Q:Lo0/p;

.field public R:Z

.field public final S:Lx4/k;

.field public T:Landroidx/lifecycle/p;

.field public final U:Landroidx/lifecycle/U;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lx2/w;Landroid/os/Bundle;Landroidx/lifecycle/p;Lx2/p;Ljava/lang/String;Landroid/os/Bundle;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lx2/k;->I:Landroid/content/Context;

    iput-object p2, p0, Lx2/k;->J:Lx2/w;

    iput-object p3, p0, Lx2/k;->K:Landroid/os/Bundle;

    iput-object p4, p0, Lx2/k;->L:Landroidx/lifecycle/p;

    iput-object p5, p0, Lx2/k;->M:Lx2/p;

    iput-object p6, p0, Lx2/k;->N:Ljava/lang/String;

    iput-object p7, p0, Lx2/k;->O:Landroid/os/Bundle;

    new-instance p1, Landroidx/lifecycle/w;

    const/4 p2, 0x1

    invoke-direct {p1, p0, p2}, Landroidx/lifecycle/w;-><init>(Landroidx/lifecycle/u;Z)V

    iput-object p1, p0, Lx2/k;->P:Landroidx/lifecycle/w;

    new-instance p1, LC2/b;

    new-instance p2, LA2/e;

    const/4 p3, 0x0

    invoke-direct {p2, p3, p0}, LA2/e;-><init>(ILjava/lang/Object;)V

    invoke-direct {p1, p0, p2}, LC2/b;-><init>(LA2/f;LA2/e;)V

    new-instance p2, Lo0/p;

    const/4 p3, 0x2

    invoke-direct {p2, p1, p3}, Lo0/p;-><init>(LC2/b;I)V

    iput-object p2, p0, Lx2/k;->Q:Lo0/p;

    new-instance p1, Lx2/j;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lx2/j;-><init>(Lx2/k;I)V

    invoke-static {p1}, LP3/f5;->b(LK4/a;)Lx4/k;

    move-result-object p1

    new-instance p2, Lx2/j;

    const/4 p3, 0x1

    invoke-direct {p2, p0, p3}, Lx2/j;-><init>(Lx2/k;I)V

    invoke-static {p2}, LP3/f5;->b(LK4/a;)Lx4/k;

    move-result-object p2

    iput-object p2, p0, Lx2/k;->S:Lx4/k;

    sget-object p2, Landroidx/lifecycle/p;->J:Landroidx/lifecycle/p;

    iput-object p2, p0, Lx2/k;->T:Landroidx/lifecycle/p;

    invoke-virtual {p1}, Lx4/k;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/lifecycle/U;

    iput-object p1, p0, Lx2/k;->U:Landroidx/lifecycle/U;

    return-void
.end method


# virtual methods
.method public final a()Ls2/c;
    .locals 4

    new-instance v0, Ls2/c;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ls2/c;-><init>(I)V

    const/4 v1, 0x0

    iget-object v2, p0, Lx2/k;->I:Landroid/content/Context;

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    goto :goto_0

    :cond_0
    move-object v2, v1

    :goto_0
    instance-of v3, v2, Landroid/app/Application;

    if-eqz v3, :cond_1

    move-object v1, v2

    check-cast v1, Landroid/app/Application;

    :cond_1
    iget-object v2, v0, Ls2/b;->a:Ljava/util/LinkedHashMap;

    if-eqz v1, :cond_2

    sget-object v3, Landroidx/lifecycle/X;->d:Li4/b;

    invoke-interface {v2, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    sget-object v1, Landroidx/lifecycle/Q;->a:Lj4/a;

    invoke-interface {v2, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Landroidx/lifecycle/Q;->b:LN3/v;

    invoke-interface {v2, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lx2/k;->b()Landroid/os/Bundle;

    move-result-object v1

    if-eqz v1, :cond_3

    sget-object v3, Landroidx/lifecycle/Q;->c:Lg4/a;

    invoke-interface {v2, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    return-object v0
.end method

.method public final b()Landroid/os/Bundle;
    .locals 2

    iget-object v0, p0, Lx2/k;->K:Landroid/os/Bundle;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1, v0}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    move-object v0, v1

    :goto_0
    return-object v0
.end method

.method public final d()Lo0/p;
    .locals 1

    iget-object v0, p0, Lx2/k;->Q:Lo0/p;

    iget-object v0, v0, Lo0/p;->K:Ljava/lang/Object;

    check-cast v0, Lo0/p;

    return-object v0
.end method

.method public final e(Landroidx/lifecycle/p;)V
    .locals 1

    const-string v0, "maxState"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lx2/k;->T:Landroidx/lifecycle/p;

    invoke-virtual {p0}, Lx2/k;->g()V

    return-void
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p1, :cond_5

    instance-of v1, p1, Lx2/k;

    if-nez v1, :cond_0

    goto/16 :goto_2

    :cond_0
    check-cast p1, Lx2/k;

    iget-object v1, p1, Lx2/k;->N:Ljava/lang/String;

    iget-object v2, p0, Lx2/k;->N:Ljava/lang/String;

    invoke-static {v2, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, p0, Lx2/k;->J:Lx2/w;

    iget-object v2, p1, Lx2/k;->J:Lx2/w;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, p0, Lx2/k;->P:Landroidx/lifecycle/w;

    iget-object v2, p1, Lx2/k;->P:Landroidx/lifecycle/w;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, p0, Lx2/k;->Q:Lo0/p;

    iget-object v1, v1, Lo0/p;->K:Ljava/lang/Object;

    check-cast v1, Lo0/p;

    iget-object v2, p1, Lx2/k;->Q:Lo0/p;

    iget-object v2, v2, Lo0/p;->K:Ljava/lang/Object;

    check-cast v2, Lo0/p;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, p0, Lx2/k;->K:Landroid/os/Bundle;

    iget-object p1, p1, Lx2/k;->K:Landroid/os/Bundle;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    if-eqz v1, :cond_5

    invoke-virtual {v1}, Landroid/os/BaseBundle;->keySet()Ljava/util/Set;

    move-result-object v2

    if-eqz v2, :cond_5

    check-cast v2, Ljava/lang/Iterable;

    instance-of v3, v2, Ljava/util/Collection;

    if-eqz v3, :cond_1

    move-object v3, v2

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v1, v3}, Landroid/os/BaseBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    if-eqz p1, :cond_3

    invoke-virtual {p1, v3}, Landroid/os/BaseBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    goto :goto_0

    :cond_3
    const/4 v3, 0x0

    :goto_0
    invoke-static {v4, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_2

    :cond_4
    :goto_1
    const/4 v0, 0x1

    :cond_5
    :goto_2
    return v0
.end method

.method public final f()Landroidx/lifecycle/c0;
    .locals 3

    iget-boolean v0, p0, Lx2/k;->R:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lx2/k;->P:Landroidx/lifecycle/w;

    iget-object v0, v0, Landroidx/lifecycle/w;->c:Landroidx/lifecycle/p;

    sget-object v1, Landroidx/lifecycle/p;->I:Landroidx/lifecycle/p;

    if-eq v0, v1, :cond_2

    iget-object v0, p0, Lx2/k;->M:Lx2/p;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lx2/k;->N:Ljava/lang/String;

    const-string v2, "backStackEntryId"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v0, Lx2/p;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/lifecycle/c0;

    if-nez v2, :cond_0

    new-instance v2, Landroidx/lifecycle/c0;

    invoke-direct {v2}, Landroidx/lifecycle/c0;-><init>()V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-object v2

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "You must call setViewModelStore() on your NavHostController before accessing the ViewModelStore of a navigation graph."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "You cannot access the NavBackStackEntry\'s ViewModels after the NavBackStackEntry is destroyed."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "You cannot access the NavBackStackEntry\'s ViewModels until it is added to the NavController\'s back stack (i.e., the Lifecycle of the NavBackStackEntry reaches the CREATED state)."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final g()V
    .locals 3

    iget-boolean v0, p0, Lx2/k;->R:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lx2/k;->Q:Lo0/p;

    iget-object v1, v0, Lo0/p;->J:Ljava/lang/Object;

    check-cast v1, LC2/b;

    invoke-virtual {v1}, LC2/b;->a()V

    const/4 v1, 0x1

    iput-boolean v1, p0, Lx2/k;->R:Z

    iget-object v1, p0, Lx2/k;->M:Lx2/p;

    if-eqz v1, :cond_0

    invoke-static {p0}, Landroidx/lifecycle/Q;->d(LA2/f;)V

    :cond_0
    iget-object v1, p0, Lx2/k;->O:Landroid/os/Bundle;

    invoke-virtual {v0, v1}, Lo0/p;->s(Landroid/os/Bundle;)V

    :cond_1
    iget-object v0, p0, Lx2/k;->L:Landroidx/lifecycle/p;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    iget-object v1, p0, Lx2/k;->T:Landroidx/lifecycle/p;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    iget-object v2, p0, Lx2/k;->P:Landroidx/lifecycle/w;

    if-ge v0, v1, :cond_2

    iget-object v0, p0, Lx2/k;->L:Landroidx/lifecycle/p;

    invoke-virtual {v2, v0}, Landroidx/lifecycle/w;->g(Landroidx/lifecycle/p;)V

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lx2/k;->T:Landroidx/lifecycle/p;

    invoke-virtual {v2, v0}, Landroidx/lifecycle/w;->g(Landroidx/lifecycle/p;)V

    :goto_0
    return-void
.end method

.method public final h()Landroidx/lifecycle/Y;
    .locals 1

    iget-object v0, p0, Lx2/k;->U:Landroidx/lifecycle/U;

    return-object v0
.end method

.method public final hashCode()I
    .locals 4

    iget-object v0, p0, Lx2/k;->N:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lx2/k;->J:Lx2/w;

    invoke-virtual {v1}, Lx2/w;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    iget-object v0, p0, Lx2/k;->K:Landroid/os/Bundle;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/os/BaseBundle;->keySet()Ljava/util/Set;

    move-result-object v2

    if-eqz v2, :cond_1

    check-cast v2, Ljava/lang/Iterable;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    mul-int/lit8 v1, v1, 0x1f

    invoke-virtual {v0, v3}, Landroid/os/BaseBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    goto :goto_1

    :cond_0
    const/4 v3, 0x0

    :goto_1
    add-int/2addr v1, v3

    goto :goto_0

    :cond_1
    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lx2/k;->P:Landroidx/lifecycle/w;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lx2/k;->Q:Lo0/p;

    iget-object v1, v1, Lo0/p;->K:Ljava/lang/Object;

    check-cast v1, Lo0/p;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

.method public final i()Landroidx/lifecycle/w;
    .locals 1

    iget-object v0, p0, Lx2/k;->P:Landroidx/lifecycle/w;

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lx2/k;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lx2/k;->N:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x29

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " destination="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lx2/k;->J:Lx2/w;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "sb.toString()"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method
