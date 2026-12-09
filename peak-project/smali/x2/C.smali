.class public final Lx2/C;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public A:I

.field public final B:Ljava/util/ArrayList;

.field public final C:LX4/E;

.field public final a:Landroid/content/Context;

.field public final b:Landroid/app/Activity;

.field public c:Lx2/z;

.field public d:Landroid/os/Bundle;

.field public e:[Landroid/os/Parcelable;

.field public f:Z

.field public final g:Ly4/j;

.field public final h:LX4/P;

.field public final i:LX4/P;

.field public final j:LX4/A;

.field public final k:Ljava/util/LinkedHashMap;

.field public final l:Ljava/util/LinkedHashMap;

.field public final m:Ljava/util/LinkedHashMap;

.field public final n:Ljava/util/LinkedHashMap;

.field public o:Landroidx/lifecycle/u;

.field public p:Lx2/p;

.field public final q:Ljava/util/concurrent/CopyOnWriteArrayList;

.field public r:Landroidx/lifecycle/p;

.field public final s:LC2/a;

.field public final t:Lb/E;

.field public final u:Z

.field public final v:Lx2/N;

.field public final w:Ljava/util/LinkedHashMap;

.field public x:Lkotlin/jvm/internal/l;

.field public y:Lx2/n;

.field public final z:Ljava/util/LinkedHashMap;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lx2/C;->a:Landroid/content/Context;

    sget-object v0, Lx2/b;->K:Lx2/b;

    invoke-static {v0, p1}, LR4/i;->c(LK4/c;Ljava/lang/Object;)LR4/g;

    move-result-object p1

    invoke-interface {p1}, LR4/g;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/content/Context;

    instance-of v1, v1, Landroid/app/Activity;

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    check-cast v0, Landroid/app/Activity;

    iput-object v0, p0, Lx2/C;->b:Landroid/app/Activity;

    new-instance p1, Ly4/j;

    invoke-direct {p1}, Ly4/j;-><init>()V

    iput-object p1, p0, Lx2/C;->g:Ly4/j;

    sget-object p1, Ly4/s;->I:Ly4/s;

    invoke-static {p1}, LX4/F;->b(Ljava/lang/Object;)LX4/P;

    move-result-object v0

    iput-object v0, p0, Lx2/C;->h:LX4/P;

    invoke-static {p1}, LX4/F;->b(Ljava/lang/Object;)LX4/P;

    move-result-object p1

    iput-object p1, p0, Lx2/C;->i:LX4/P;

    new-instance v0, LX4/A;

    invoke-direct {v0, p1}, LX4/A;-><init>(LX4/z;)V

    iput-object v0, p0, Lx2/C;->j:LX4/A;

    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p1, p0, Lx2/C;->k:Ljava/util/LinkedHashMap;

    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p1, p0, Lx2/C;->l:Ljava/util/LinkedHashMap;

    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p1, p0, Lx2/C;->m:Ljava/util/LinkedHashMap;

    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p1, p0, Lx2/C;->n:Ljava/util/LinkedHashMap;

    new-instance p1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object p1, p0, Lx2/C;->q:Ljava/util/concurrent/CopyOnWriteArrayList;

    sget-object p1, Landroidx/lifecycle/p;->J:Landroidx/lifecycle/p;

    iput-object p1, p0, Lx2/C;->r:Landroidx/lifecycle/p;

    new-instance p1, LC2/a;

    const/4 v0, 0x1

    invoke-direct {p1, v0, p0}, LC2/a;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Lx2/C;->s:LC2/a;

    new-instance p1, Lb/E;

    const/4 v0, 0x2

    invoke-direct {p1, v0, p0}, Lb/E;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Lx2/C;->t:Lb/E;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lx2/C;->u:Z

    new-instance v0, Lx2/N;

    invoke-direct {v0}, Lx2/N;-><init>()V

    iput-object v0, p0, Lx2/C;->v:Lx2/N;

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v1, p0, Lx2/C;->w:Ljava/util/LinkedHashMap;

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v1, p0, Lx2/C;->z:Ljava/util/LinkedHashMap;

    new-instance v1, Lx2/B;

    invoke-direct {v1, v0}, Lx2/B;-><init>(Lx2/N;)V

    invoke-virtual {v0, v1}, Lx2/N;->a(Lx2/M;)V

    new-instance v1, Lx2/c;

    iget-object v2, p0, Lx2/C;->a:Landroid/content/Context;

    invoke-direct {v1, v2}, Lx2/c;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lx2/N;->a(Lx2/M;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lx2/C;->B:Ljava/util/ArrayList;

    new-instance v0, LH1/G;

    const/16 v1, 0x14

    invoke-direct {v0, v1, p0}, LH1/G;-><init>(ILjava/lang/Object;)V

    invoke-static {v0}, LP3/f5;->b(LK4/a;)Lx4/k;

    sget-object v0, LW4/a;->J:LW4/a;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v1}, LX4/F;->a(IILW4/a;I)LX4/E;

    move-result-object p1

    iput-object p1, p0, Lx2/C;->C:LX4/E;

    return-void
.end method

.method public static e(Lx2/w;IZLx2/w;)Lx2/w;
    .locals 2

    iget v0, p0, Lx2/w;->N:I

    if-ne v0, p1, :cond_1

    if-eqz p3, :cond_0

    invoke-virtual {p0, p3}, Lx2/w;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lx2/w;->J:Lx2/z;

    iget-object v1, p3, Lx2/w;->J:Lx2/z;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    return-object p0

    :cond_1
    instance-of v0, p0, Lx2/z;

    if-eqz v0, :cond_2

    check-cast p0, Lx2/z;

    goto :goto_0

    :cond_2
    iget-object p0, p0, Lx2/w;->J:Lx2/z;

    invoke-static {p0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    :goto_0
    invoke-virtual {p0, p1, p0, p2, p3}, Lx2/z;->h(ILx2/z;ZLx2/w;)Lx2/w;

    move-result-object p0

    return-object p0
.end method

.method public static m(Lx2/C;Ljava/lang/String;Lx2/F;I)V
    .locals 4

    and-int/lit8 p3, p3, 0x2

    const/4 v0, 0x0

    if-eqz p3, :cond_0

    move-object p2, v0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p3, "route"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p3, p0, Lx2/C;->c:Lx2/z;

    if-eqz p3, :cond_4

    iget-object p3, p0, Lx2/C;->g:Ly4/j;

    invoke-virtual {p0, p3}, Lx2/C;->i(Ly4/j;)Lx2/z;

    move-result-object p3

    const/4 v1, 0x1

    invoke-virtual {p3, p1, v1, p3}, Lx2/z;->j(Ljava/lang/String;ZLx2/z;)Lx2/u;

    move-result-object p3

    if-eqz p3, :cond_3

    iget-object p1, p3, Lx2/u;->I:Lx2/w;

    iget-object p3, p3, Lx2/u;->J:Landroid/os/Bundle;

    invoke-virtual {p1, p3}, Lx2/w;->b(Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p3

    if-nez p3, :cond_1

    new-instance p3, Landroid/os/Bundle;

    invoke-direct {p3}, Landroid/os/Bundle;-><init>()V

    :cond_1
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    sget v2, Lx2/w;->Q:I

    iget-object v2, p1, Lx2/w;->O:Ljava/lang/String;

    if-eqz v2, :cond_2

    const-string v3, "android-app://androidx.navigation/"

    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_2
    const-string v2, ""

    :goto_0
    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-static {v2}, Lkotlin/jvm/internal/k;->c(Landroid/net/Uri;)V

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v1, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "android-support-nav:controller:deepLinkIntent"

    invoke-virtual {p3, v0, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    invoke-virtual {p0, p1, p3, p2}, Lx2/C;->l(Lx2/w;Landroid/os/Bundle;Lx2/F;)V

    return-void

    :cond_3
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Navigation destination that matches route "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " cannot be found in the navigation graph "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lx2/C;->c:Lx2/z;

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_4
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Cannot navigate to "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ". Navigation graph has not been set for NavController "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p0, 0x2e

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static synthetic q(Lx2/C;Lx2/k;)V
    .locals 2

    new-instance v0, Ly4/j;

    invoke-direct {v0}, Ly4/j;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1, v0}, Lx2/C;->p(Lx2/k;ZLy4/j;)V

    return-void
.end method


# virtual methods
.method public final a(Lx2/w;Landroid/os/Bundle;Lx2/k;Ljava/util/List;)V
    .locals 11

    iget-object v0, p3, Lx2/k;->J:Lx2/w;

    instance-of v1, v0, Lx2/d;

    const/4 v2, 0x1

    iget-object v3, p0, Lx2/C;->g:Ly4/j;

    if-nez v1, :cond_1

    :cond_0
    invoke-virtual {v3}, Ly4/j;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v3}, Ly4/j;->last()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lx2/k;

    iget-object v1, v1, Lx2/k;->J:Lx2/w;

    instance-of v1, v1, Lx2/d;

    if-eqz v1, :cond_1

    invoke-virtual {v3}, Ly4/j;->last()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lx2/k;

    iget-object v1, v1, Lx2/k;->J:Lx2/w;

    iget v1, v1, Lx2/w;->N:I

    const/4 v4, 0x0

    invoke-virtual {p0, v1, v2, v4}, Lx2/C;->o(IZZ)Z

    move-result v1

    if-nez v1, :cond_0

    :cond_1
    new-instance v1, Ly4/j;

    invoke-direct {v1}, Ly4/j;-><init>()V

    instance-of v4, p1, Lx2/z;

    iget-object v5, p0, Lx2/C;->a:Landroid/content/Context;

    const/4 v6, 0x0

    if-eqz v4, :cond_7

    move-object v4, v0

    :cond_2
    invoke-static {v4}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v4, v4, Lx2/w;->J:Lx2/z;

    if-eqz v4, :cond_6

    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result v7

    invoke-interface {p4, v7}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v7

    :cond_3
    invoke-interface {v7}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-interface {v7}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v8

    move-object v9, v8

    check-cast v9, Lx2/k;

    iget-object v9, v9, Lx2/k;->J:Lx2/w;

    invoke-static {v9, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3

    goto :goto_0

    :cond_4
    move-object v8, v6

    :goto_0
    check-cast v8, Lx2/k;

    if-nez v8, :cond_5

    invoke-virtual {p0}, Lx2/C;->h()Landroidx/lifecycle/p;

    move-result-object v7

    iget-object v8, p0, Lx2/C;->p:Lx2/p;

    invoke-static {v5, v4, p2, v7, v8}, Lg4/a;->p(Landroid/content/Context;Lx2/w;Landroid/os/Bundle;Landroidx/lifecycle/p;Lx2/p;)Lx2/k;

    move-result-object v8

    :cond_5
    invoke-virtual {v1, v8}, Ly4/j;->addFirst(Ljava/lang/Object;)V

    invoke-virtual {v3}, Ly4/j;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_6

    invoke-virtual {v3}, Ly4/j;->last()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lx2/k;

    iget-object v7, v7, Lx2/k;->J:Lx2/w;

    if-ne v7, v4, :cond_6

    invoke-virtual {v3}, Ly4/j;->last()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lx2/k;

    invoke-static {p0, v7}, Lx2/C;->q(Lx2/C;Lx2/k;)V

    :cond_6
    if-eqz v4, :cond_7

    if-ne v4, p1, :cond_2

    :cond_7
    invoke-virtual {v1}, Ly4/j;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_8

    move-object v4, v0

    goto :goto_1

    :cond_8
    invoke-virtual {v1}, Ly4/j;->first()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lx2/k;

    iget-object v4, v4, Lx2/k;->J:Lx2/w;

    :cond_9
    :goto_1
    if-eqz v4, :cond_e

    iget v7, v4, Lx2/w;->N:I

    invoke-virtual {p0, v7, v4}, Lx2/C;->d(ILx2/w;)Lx2/w;

    move-result-object v7

    if-eq v7, v4, :cond_e

    iget-object v4, v4, Lx2/w;->J:Lx2/z;

    if-eqz v4, :cond_9

    if-eqz p2, :cond_a

    invoke-virtual {p2}, Landroid/os/BaseBundle;->isEmpty()Z

    move-result v7

    if-ne v7, v2, :cond_a

    move-object v7, v6

    goto :goto_2

    :cond_a
    move-object v7, p2

    :goto_2
    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result v8

    invoke-interface {p4, v8}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v8

    :cond_b
    invoke-interface {v8}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v9

    if-eqz v9, :cond_c

    invoke-interface {v8}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v9

    move-object v10, v9

    check-cast v10, Lx2/k;

    iget-object v10, v10, Lx2/k;->J:Lx2/w;

    invoke-static {v10, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_b

    goto :goto_3

    :cond_c
    move-object v9, v6

    :goto_3
    check-cast v9, Lx2/k;

    if-nez v9, :cond_d

    invoke-virtual {v4, v7}, Lx2/w;->b(Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v7

    invoke-virtual {p0}, Lx2/C;->h()Landroidx/lifecycle/p;

    move-result-object v8

    iget-object v9, p0, Lx2/C;->p:Lx2/p;

    invoke-static {v5, v4, v7, v8, v9}, Lg4/a;->p(Landroid/content/Context;Lx2/w;Landroid/os/Bundle;Landroidx/lifecycle/p;Lx2/p;)Lx2/k;

    move-result-object v9

    :cond_d
    invoke-virtual {v1, v9}, Ly4/j;->addFirst(Ljava/lang/Object;)V

    goto :goto_1

    :cond_e
    invoke-virtual {v1}, Ly4/j;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_f

    goto :goto_4

    :cond_f
    invoke-virtual {v1}, Ly4/j;->first()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lx2/k;

    iget-object v0, v0, Lx2/k;->J:Lx2/w;

    :goto_4
    invoke-virtual {v3}, Ly4/j;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_10

    invoke-virtual {v3}, Ly4/j;->last()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lx2/k;

    iget-object v2, v2, Lx2/k;->J:Lx2/w;

    instance-of v2, v2, Lx2/z;

    if-eqz v2, :cond_10

    invoke-virtual {v3}, Ly4/j;->last()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lx2/k;

    iget-object v2, v2, Lx2/k;->J:Lx2/w;

    const-string v4, "null cannot be cast to non-null type androidx.navigation.NavGraph"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lx2/z;

    iget v4, v0, Lx2/w;->N:I

    iget-object v2, v2, Lx2/z;->R:LO/W;

    invoke-virtual {v2, v4}, LO/W;->c(I)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_10

    invoke-virtual {v3}, Ly4/j;->last()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lx2/k;

    invoke-static {p0, v2}, Lx2/C;->q(Lx2/C;Lx2/k;)V

    goto :goto_4

    :cond_10
    invoke-virtual {v3}, Ly4/j;->h()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lx2/k;

    if-nez v0, :cond_11

    invoke-virtual {v1}, Ly4/j;->h()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lx2/k;

    :cond_11
    if-eqz v0, :cond_12

    iget-object v0, v0, Lx2/k;->J:Lx2/w;

    goto :goto_5

    :cond_12
    move-object v0, v6

    :goto_5
    iget-object v2, p0, Lx2/C;->c:Lx2/z;

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16

    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {p4, v0}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object p4

    :cond_13
    invoke-interface {p4}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-interface {p4}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lx2/k;

    iget-object v2, v2, Lx2/k;->J:Lx2/w;

    iget-object v4, p0, Lx2/C;->c:Lx2/z;

    invoke-static {v4}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-static {v2, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_13

    move-object v6, v0

    :cond_14
    check-cast v6, Lx2/k;

    if-nez v6, :cond_15

    iget-object p4, p0, Lx2/C;->c:Lx2/z;

    invoke-static {p4}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v0, p0, Lx2/C;->c:Lx2/z;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v0, p2}, Lx2/w;->b(Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p2

    invoke-virtual {p0}, Lx2/C;->h()Landroidx/lifecycle/p;

    move-result-object v0

    iget-object v2, p0, Lx2/C;->p:Lx2/p;

    invoke-static {v5, p4, p2, v0, v2}, Lg4/a;->p(Landroid/content/Context;Lx2/w;Landroid/os/Bundle;Landroidx/lifecycle/p;Lx2/p;)Lx2/k;

    move-result-object v6

    :cond_15
    invoke-virtual {v1, v6}, Ly4/j;->addFirst(Ljava/lang/Object;)V

    :cond_16
    invoke-virtual {v1}, Ljava/util/AbstractList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_6
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_18

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lx2/k;

    iget-object v0, p4, Lx2/k;->J:Lx2/w;

    iget-object v0, v0, Lx2/w;->I:Ljava/lang/String;

    iget-object v2, p0, Lx2/C;->v:Lx2/N;

    invoke-virtual {v2, v0}, Lx2/N;->b(Ljava/lang/String;)Lx2/M;

    move-result-object v0

    iget-object v2, p0, Lx2/C;->w:Ljava/util/LinkedHashMap;

    invoke-virtual {v2, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_17

    check-cast v0, Lx2/m;

    invoke-virtual {v0, p4}, Lx2/m;->a(Lx2/k;)V

    goto :goto_6

    :cond_17
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "NavigatorBackStack for "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Lx2/w;->I:Ljava/lang/String;

    const-string p3, " should already be created"

    invoke-static {p2, p1, p3}, LA/f;->o(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_18
    invoke-virtual {v3, v1}, Ly4/j;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v3, p3}, Ly4/j;->addLast(Ljava/lang/Object;)V

    invoke-static {v1, p3}, Ly4/l;->D(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_19
    :goto_7
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lx2/k;

    iget-object p3, p2, Lx2/k;->J:Lx2/w;

    iget-object p3, p3, Lx2/w;->J:Lx2/z;

    if-eqz p3, :cond_19

    iget p3, p3, Lx2/w;->N:I

    invoke-virtual {p0, p3}, Lx2/C;->f(I)Lx2/k;

    move-result-object p3

    invoke-virtual {p0, p2, p3}, Lx2/C;->j(Lx2/k;Lx2/k;)V

    goto :goto_7

    :cond_1a
    return-void
.end method

.method public final b()Z
    .locals 8

    :goto_0
    iget-object v0, p0, Lx2/C;->g:Ly4/j;

    invoke-virtual {v0}, Ly4/j;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ly4/j;->last()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lx2/k;

    iget-object v1, v1, Lx2/k;->J:Lx2/w;

    instance-of v1, v1, Lx2/z;

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ly4/j;->last()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lx2/k;

    invoke-static {p0, v0}, Lx2/C;->q(Lx2/C;Lx2/k;)V

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ly4/j;->j()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lx2/k;

    iget-object v2, p0, Lx2/C;->B:Ljava/util/ArrayList;

    if-eqz v1, :cond_1

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    iget v3, p0, Lx2/C;->A:I

    const/4 v4, 0x1

    add-int/2addr v3, v4

    iput v3, p0, Lx2/C;->A:I

    invoke-virtual {p0}, Lx2/C;->u()V

    iget v3, p0, Lx2/C;->A:I

    add-int/lit8 v3, v3, -0x1

    iput v3, p0, Lx2/C;->A:I

    if-nez v3, :cond_5

    invoke-static {v2}, Ly4/l;->N(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v5, 0x0

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lx2/k;

    iget-object v6, p0, Lx2/C;->q:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v6}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_2

    iget-object v5, p0, Lx2/C;->C:LX4/E;

    invoke-virtual {v5, v3}, LX4/E;->q(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_3

    iget-object v0, v3, Lx2/k;->J:Lx2/w;

    invoke-virtual {v3}, Lx2/k;->b()Landroid/os/Bundle;

    throw v5

    :cond_3
    new-instance v0, Ljava/lang/ClassCastException;

    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    throw v0

    :cond_4
    invoke-static {v0}, Ly4/l;->N(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v0

    iget-object v2, p0, Lx2/C;->h:LX4/P;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2, v5, v0}, LX4/P;->j(Ljava/lang/Object;Ljava/lang/Object;)Z

    invoke-virtual {p0}, Lx2/C;->r()Ljava/util/ArrayList;

    move-result-object v0

    iget-object v2, p0, Lx2/C;->i:LX4/P;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2, v5, v0}, LX4/P;->j(Ljava/lang/Object;Ljava/lang/Object;)Z

    :cond_5
    if-eqz v1, :cond_6

    goto :goto_2

    :cond_6
    const/4 v4, 0x0

    :goto_2
    return v4
.end method

.method public final c(Ljava/util/ArrayList;Lx2/w;ZZ)Z
    .locals 16

    move-object/from16 v6, p0

    move/from16 v7, p4

    new-instance v8, Lkotlin/jvm/internal/q;

    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    new-instance v9, Ly4/j;

    invoke-direct {v9}, Ly4/j;-><init>()V

    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v11, 0x0

    if-eqz v0, :cond_1

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Lx2/M;

    new-instance v13, Lkotlin/jvm/internal/q;

    invoke-direct {v13}, Ljava/lang/Object;-><init>()V

    iget-object v0, v6, Lx2/C;->g:Ly4/j;

    invoke-virtual {v0}, Ly4/j;->last()Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Lx2/k;

    new-instance v15, Lx2/n;

    move-object v0, v15

    move-object v1, v13

    move-object v2, v8

    move-object/from16 v3, p0

    move/from16 v4, p4

    move-object v5, v9

    invoke-direct/range {v0 .. v5}, Lx2/n;-><init>(Lkotlin/jvm/internal/q;Lkotlin/jvm/internal/q;Lx2/C;ZLy4/j;)V

    iput-object v15, v6, Lx2/C;->y:Lx2/n;

    invoke-virtual {v12, v14, v7}, Lx2/M;->e(Lx2/k;Z)V

    iput-object v11, v6, Lx2/C;->y:Lx2/n;

    iget-boolean v0, v13, Lkotlin/jvm/internal/q;->I:Z

    if-nez v0, :cond_0

    :cond_1
    if-eqz v7, :cond_5

    iget-object v0, v6, Lx2/C;->m:Ljava/util/LinkedHashMap;

    if-nez p3, :cond_3

    sget-object v1, Lx2/b;->M:Lx2/b;

    move-object/from16 v2, p2

    invoke-static {v1, v2}, LR4/i;->c(LK4/c;Ljava/lang/Object;)LR4/g;

    move-result-object v1

    new-instance v2, Lx2/o;

    const/4 v3, 0x0

    invoke-direct {v2, v6, v3}, Lx2/o;-><init>(Lx2/C;I)V

    new-instance v3, LR4/f;

    invoke-direct {v3, v1, v2}, LR4/f;-><init>(LR4/g;LK4/c;)V

    new-instance v1, LR4/d;

    invoke-direct {v1, v3}, LR4/d;-><init>(LR4/f;)V

    :goto_0
    invoke-virtual {v1}, LR4/d;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {v1}, LR4/d;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lx2/w;

    iget v2, v2, Lx2/w;->N:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v9}, Ly4/j;->h()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lx2/l;

    if-eqz v3, :cond_2

    iget-object v3, v3, Lx2/l;->I:Ljava/lang/String;

    goto :goto_1

    :cond_2
    move-object v3, v11

    :goto_1
    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_3
    invoke-virtual {v9}, Ly4/j;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    invoke-virtual {v9}, Ly4/j;->first()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lx2/l;

    iget v2, v1, Lx2/l;->J:I

    invoke-virtual {v6, v2, v11}, Lx2/C;->d(ILx2/w;)Lx2/w;

    move-result-object v2

    sget-object v3, Lx2/b;->N:Lx2/b;

    invoke-static {v3, v2}, LR4/i;->c(LK4/c;Ljava/lang/Object;)LR4/g;

    move-result-object v2

    new-instance v3, Lx2/o;

    const/4 v4, 0x1

    invoke-direct {v3, v6, v4}, Lx2/o;-><init>(Lx2/C;I)V

    new-instance v4, LR4/f;

    invoke-direct {v4, v2, v3}, LR4/f;-><init>(LR4/g;LK4/c;)V

    new-instance v2, LR4/d;

    invoke-direct {v2, v4}, LR4/d;-><init>(LR4/f;)V

    :goto_2
    invoke-virtual {v2}, LR4/d;->hasNext()Z

    move-result v3

    iget-object v4, v1, Lx2/l;->I:Ljava/lang/String;

    if-eqz v3, :cond_4

    invoke-virtual {v2}, LR4/d;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lx2/w;

    iget v3, v3, Lx2/w;->N:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :cond_4
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0, v4}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, v6, Lx2/C;->n:Ljava/util/LinkedHashMap;

    invoke-interface {v0, v4, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    invoke-virtual/range {p0 .. p0}, Lx2/C;->v()V

    iget-boolean v0, v8, Lkotlin/jvm/internal/q;->I:Z

    return v0
.end method

.method public final d(ILx2/w;)Lx2/w;
    .locals 2

    iget-object v0, p0, Lx2/C;->c:Lx2/z;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    iget v1, v0, Lx2/w;->N:I

    if-ne v1, p1, :cond_2

    if-eqz p2, :cond_1

    invoke-static {v0, p2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p2, Lx2/w;->J:Lx2/z;

    if-nez v0, :cond_2

    iget-object p1, p0, Lx2/C;->c:Lx2/z;

    return-object p1

    :cond_1
    return-object v0

    :cond_2
    iget-object v0, p0, Lx2/C;->g:Ly4/j;

    invoke-virtual {v0}, Ly4/j;->j()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lx2/k;

    if-eqz v0, :cond_3

    iget-object v0, v0, Lx2/k;->J:Lx2/w;

    if-nez v0, :cond_4

    :cond_3
    iget-object v0, p0, Lx2/C;->c:Lx2/z;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    :cond_4
    const/4 v1, 0x0

    invoke-static {v0, p1, v1, p2}, Lx2/C;->e(Lx2/w;IZLx2/w;)Lx2/w;

    move-result-object p1

    return-object p1
.end method

.method public final f(I)Lx2/k;
    .locals 5

    iget-object v0, p0, Lx2/C;->g:Ly4/j;

    invoke-virtual {v0}, Ly4/j;->b()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/AbstractList;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lx2/k;

    iget-object v4, v4, Lx2/k;->J:Lx2/w;

    iget v4, v4, Lx2/w;->N:I

    if-ne v4, p1, :cond_0

    goto :goto_0

    :cond_1
    move-object v2, v3

    :goto_0
    check-cast v2, Lx2/k;

    if-eqz v2, :cond_2

    return-object v2

    :cond_2
    const-string v1, "No destination with ID "

    const-string v2, " is on the NavController\'s back stack. The current destination is "

    invoke-static {v1, p1, v2}, Lk/A;->f(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v0}, Ly4/j;->j()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lx2/k;

    if-eqz v0, :cond_3

    iget-object v3, v0, Lx2/k;->J:Lx2/w;

    :cond_3
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final g()Lx2/z;
    .locals 2

    iget-object v0, p0, Lx2/C;->c:Lx2/z;

    if-eqz v0, :cond_0

    const-string v1, "null cannot be cast to non-null type androidx.navigation.NavGraph"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "You must call setGraph() before calling getGraph()"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final h()Landroidx/lifecycle/p;
    .locals 1

    iget-object v0, p0, Lx2/C;->o:Landroidx/lifecycle/u;

    if-nez v0, :cond_0

    sget-object v0, Landroidx/lifecycle/p;->K:Landroidx/lifecycle/p;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lx2/C;->r:Landroidx/lifecycle/p;

    :goto_0
    return-object v0
.end method

.method public final i(Ly4/j;)Lx2/z;
    .locals 1

    invoke-virtual {p1}, Ly4/j;->j()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lx2/k;

    if-eqz p1, :cond_0

    iget-object p1, p1, Lx2/k;->J:Lx2/w;

    if-nez p1, :cond_1

    :cond_0
    iget-object p1, p0, Lx2/C;->c:Lx2/z;

    invoke-static {p1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    :cond_1
    instance-of v0, p1, Lx2/z;

    if-eqz v0, :cond_2

    check-cast p1, Lx2/z;

    goto :goto_0

    :cond_2
    iget-object p1, p1, Lx2/w;->J:Lx2/z;

    invoke-static {p1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    :goto_0
    return-object p1
.end method

.method public final j(Lx2/k;Lx2/k;)V
    .locals 2

    iget-object v0, p0, Lx2/C;->k:Ljava/util/LinkedHashMap;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lx2/C;->l:Ljava/util/LinkedHashMap;

    invoke-virtual {p1, p2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    invoke-interface {p1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    invoke-virtual {p1, p2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    check-cast p1, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    return-void
.end method

.method public final k(Ljava/lang/String;LK4/c;)V
    .locals 1

    invoke-static {p2}, Lx2/g;->e(LK4/c;)Lx2/F;

    move-result-object p2

    const/4 v0, 0x4

    invoke-static {p0, p1, p2, v0}, Lx2/C;->m(Lx2/C;Ljava/lang/String;Lx2/F;I)V

    return-void
.end method

.method public final l(Lx2/w;Landroid/os/Bundle;Lx2/F;)V
    .locals 29

    move-object/from16 v7, p0

    move-object/from16 v0, p1

    move-object/from16 v8, p3

    iget-object v1, v7, Lx2/C;->v:Lx2/N;

    iget-object v2, v7, Lx2/C;->g:Ly4/j;

    const/4 v3, 0x1

    iget-object v11, v7, Lx2/C;->w:Ljava/util/LinkedHashMap;

    invoke-virtual {v11}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lx2/m;

    iput-boolean v3, v5, Lx2/m;->d:Z

    goto :goto_0

    :cond_0
    new-instance v12, Lkotlin/jvm/internal/q;

    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    if-eqz v8, :cond_14

    iget-object v5, v8, Lx2/F;->h:Ljava/lang/String;

    iget-boolean v6, v8, Lx2/F;->e:Z

    iget-boolean v13, v8, Lx2/F;->d:Z

    if-eqz v5, :cond_13

    invoke-virtual {v2}, Ly4/j;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_1

    move-object/from16 v21, v2

    move-object/from16 v19, v11

    :goto_1
    const/4 v2, 0x0

    goto/16 :goto_e

    :cond_1
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2}, Ly4/j;->b()I

    move-result v15

    invoke-virtual {v2, v15}, Ljava/util/AbstractList;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v15

    :goto_2
    invoke-interface {v15}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v16

    if-eqz v16, :cond_10

    invoke-interface {v15}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v10, v16

    check-cast v10, Lx2/k;

    iget-object v9, v10, Lx2/k;->J:Lx2/w;

    invoke-virtual {v10}, Lx2/k;->b()Landroid/os/Bundle;

    move-result-object v3

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v4, "route"

    invoke-static {v5, v4}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v4, v9, Lx2/w;->O:Ljava/lang/String;

    invoke-static {v4, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    move-object/from16 v21, v2

    move-object/from16 v19, v11

    move-object/from16 v18, v15

    :goto_3
    const/4 v2, 0x1

    goto/16 :goto_b

    :cond_2
    invoke-virtual {v9, v5}, Lx2/w;->e(Ljava/lang/String;)Lx2/u;

    move-result-object v4

    move-object/from16 v18, v15

    if-eqz v4, :cond_3

    iget-object v15, v4, Lx2/u;->I:Lx2/w;

    goto :goto_4

    :cond_3
    const/4 v15, 0x0

    :goto_4
    invoke-virtual {v9, v15}, Lx2/w;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_4

    :goto_5
    move-object/from16 v21, v2

    move-object/from16 v19, v11

    :goto_6
    const/4 v2, 0x0

    goto/16 :goto_b

    :cond_4
    if-eqz v3, :cond_c

    iget-object v9, v4, Lx2/u;->J:Landroid/os/Bundle;

    if-nez v9, :cond_5

    goto :goto_5

    :cond_5
    invoke-virtual {v9}, Landroid/os/BaseBundle;->keySet()Ljava/util/Set;

    move-result-object v15

    move-object/from16 v19, v11

    const-string v11, "matchingArgs.keySet()"

    invoke-static {v15, v11}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v15, Ljava/lang/Iterable;

    invoke-interface {v15}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_7
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_b

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    invoke-virtual {v3, v15}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    move-result v20

    if-nez v20, :cond_6

    move-object/from16 v21, v2

    goto :goto_6

    :cond_6
    move-object/from16 v20, v11

    iget-object v11, v4, Lx2/u;->I:Lx2/w;

    iget-object v11, v11, Lx2/w;->M:Ljava/util/LinkedHashMap;

    invoke-virtual {v11, v15}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lx2/f;

    if-eqz v11, :cond_7

    iget-object v11, v11, Lx2/f;->a:Lx2/K;

    move-object/from16 v21, v2

    goto :goto_8

    :cond_7
    move-object/from16 v21, v2

    const/4 v11, 0x0

    :goto_8
    const-string v2, "key"

    if-eqz v11, :cond_8

    invoke-static {v15, v2}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v11, v15, v9}, Lx2/K;->a(Ljava/lang/String;Landroid/os/Bundle;)Ljava/lang/Object;

    move-result-object v22

    move-object/from16 v28, v22

    move-object/from16 v22, v9

    move-object/from16 v9, v28

    goto :goto_9

    :cond_8
    move-object/from16 v22, v9

    const/4 v9, 0x0

    :goto_9
    if-eqz v11, :cond_9

    invoke-static {v15, v2}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v11, v15, v3}, Lx2/K;->a(Ljava/lang/String;Landroid/os/Bundle;)Ljava/lang/Object;

    move-result-object v2

    goto :goto_a

    :cond_9
    const/4 v2, 0x0

    :goto_a
    if-eqz v11, :cond_a

    invoke-virtual {v11, v9, v2}, Lx2/K;->f(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_a

    goto :goto_6

    :cond_a
    move-object/from16 v11, v20

    move-object/from16 v2, v21

    move-object/from16 v9, v22

    goto :goto_7

    :cond_b
    move-object/from16 v21, v2

    goto/16 :goto_3

    :cond_c
    move-object/from16 v21, v2

    move-object/from16 v19, v11

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto/16 :goto_6

    :goto_b
    if-nez v13, :cond_d

    if-nez v2, :cond_e

    :cond_d
    iget-object v3, v10, Lx2/k;->J:Lx2/w;

    iget-object v3, v3, Lx2/w;->I:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lx2/N;->b(Ljava/lang/String;)Lx2/M;

    move-result-object v3

    invoke-virtual {v14, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_e
    if-eqz v2, :cond_f

    goto :goto_c

    :cond_f
    move-object/from16 v15, v18

    move-object/from16 v11, v19

    move-object/from16 v2, v21

    const/4 v3, 0x1

    goto/16 :goto_2

    :cond_10
    move-object/from16 v21, v2

    move-object/from16 v19, v11

    const/16 v16, 0x0

    :goto_c
    move-object/from16 v2, v16

    check-cast v2, Lx2/k;

    if-eqz v2, :cond_11

    iget-object v2, v2, Lx2/k;->J:Lx2/w;

    goto :goto_d

    :cond_11
    const/4 v2, 0x0

    :goto_d
    if-nez v2, :cond_12

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Ignoring popBackStack to route "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " as it was not found on the current back stack"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "NavController"

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1

    :cond_12
    invoke-virtual {v7, v14, v2, v13, v6}, Lx2/C;->c(Ljava/util/ArrayList;Lx2/w;ZZ)Z

    move-result v2

    :goto_e
    move v9, v2

    goto :goto_f

    :cond_13
    move-object/from16 v21, v2

    move-object/from16 v19, v11

    iget v2, v8, Lx2/F;->c:I

    const/4 v3, -0x1

    if-eq v2, v3, :cond_15

    invoke-virtual {v7, v2, v13, v6}, Lx2/C;->o(IZZ)Z

    move-result v2

    goto :goto_e

    :cond_14
    move-object/from16 v21, v2

    move-object/from16 v19, v11

    :cond_15
    const/4 v9, 0x0

    :goto_f
    invoke-virtual/range {p1 .. p2}, Lx2/w;->b(Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v5

    if-eqz v8, :cond_16

    iget-boolean v2, v8, Lx2/F;->b:Z

    const/4 v3, 0x1

    if-ne v2, v3, :cond_16

    iget-object v2, v7, Lx2/C;->m:Ljava/util/LinkedHashMap;

    iget v3, v0, Lx2/w;->N:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    iget v0, v0, Lx2/w;->N:I

    invoke-virtual {v7, v0, v5, v8}, Lx2/C;->s(ILandroid/os/Bundle;Lx2/F;)Z

    move-result v0

    iput-boolean v0, v12, Lkotlin/jvm/internal/q;->I:Z

    move/from16 v18, v9

    const/16 v17, 0x0

    goto/16 :goto_1a

    :cond_16
    if-eqz v8, :cond_27

    iget-boolean v2, v8, Lx2/F;->a:Z

    const/4 v3, 0x1

    if-ne v2, v3, :cond_27

    invoke-virtual/range {v21 .. v21}, Ly4/j;->j()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lx2/k;

    invoke-virtual/range {v21 .. v21}, Ly4/j;->b()I

    move-result v4

    move-object/from16 v6, v21

    invoke-virtual {v6, v4}, Ljava/util/AbstractList;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v4

    :cond_17
    invoke-interface {v4}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v10

    if-eqz v10, :cond_18

    invoke-interface {v4}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lx2/k;

    iget-object v10, v10, Lx2/k;->J:Lx2/w;

    if-ne v10, v0, :cond_17

    invoke-interface {v4}, Ljava/util/ListIterator;->nextIndex()I

    move-result v4

    move v10, v4

    const/4 v4, -0x1

    goto :goto_10

    :cond_18
    const/4 v4, -0x1

    const/4 v10, -0x1

    :goto_10
    if-ne v10, v4, :cond_19

    goto/16 :goto_18

    :cond_19
    instance-of v11, v0, Lx2/z;

    if-eqz v11, :cond_1c

    sget v2, Lx2/z;->V:I

    move-object v2, v0

    check-cast v2, Lx2/z;

    sget-object v11, Lx2/b;->Q:Lx2/b;

    invoke-static {v11, v2}, LR4/i;->c(LK4/c;Ljava/lang/Object;)LR4/g;

    move-result-object v2

    sget-object v11, Lx2/b;->O:Lx2/b;

    new-instance v13, LR4/f;

    const/4 v14, 0x3

    invoke-direct {v13, v2, v14, v11}, LR4/f;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {v13}, LR4/i;->d(LR4/g;)Ljava/util/List;

    move-result-object v2

    iget v11, v6, Ly4/j;->K:I

    sub-int/2addr v11, v10

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v13

    if-eq v11, v13, :cond_1a

    goto/16 :goto_18

    :cond_1a
    iget v11, v6, Ly4/j;->K:I

    invoke-virtual {v6, v10, v11}, Ljava/util/AbstractList;->subList(II)Ljava/util/List;

    move-result-object v11

    new-instance v13, Ljava/util/ArrayList;

    const/16 v14, 0xa

    invoke-static {v11, v14}, Ly4/m;->k(Ljava/lang/Iterable;I)I

    move-result v14

    invoke-direct {v13, v14}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_11
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_1b

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lx2/k;

    iget-object v14, v14, Lx2/k;->J:Lx2/w;

    iget v14, v14, Lx2/w;->N:I

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_11

    :cond_1b
    invoke-virtual {v13, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1d

    goto/16 :goto_18

    :cond_1c
    if-eqz v2, :cond_27

    iget-object v2, v2, Lx2/k;->J:Lx2/w;

    if-eqz v2, :cond_27

    iget v11, v0, Lx2/w;->N:I

    iget v2, v2, Lx2/w;->N:I

    if-ne v11, v2, :cond_27

    :cond_1d
    new-instance v2, Ly4/j;

    invoke-direct {v2}, Ly4/j;-><init>()V

    :goto_12
    invoke-static {v6}, LP3/v5;->c(Ljava/util/List;)I

    move-result v11

    if-lt v11, v10, :cond_1f

    invoke-virtual {v6}, Ly4/j;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_1e

    invoke-static {v6}, LP3/v5;->c(Ljava/util/List;)I

    move-result v11

    invoke-virtual {v6, v11}, Ly4/f;->remove(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lx2/k;

    invoke-virtual {v7, v11}, Lx2/C;->t(Lx2/k;)V

    new-instance v13, Lx2/k;

    iget-object v14, v11, Lx2/k;->J:Lx2/w;

    move-object/from16 v15, p2

    invoke-virtual {v14, v15}, Lx2/w;->b(Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v23

    iget-object v14, v11, Lx2/k;->J:Lx2/w;

    iget-object v3, v11, Lx2/k;->L:Landroidx/lifecycle/p;

    iget-object v4, v11, Lx2/k;->N:Ljava/lang/String;

    move/from16 v16, v10

    iget-object v10, v11, Lx2/k;->O:Landroid/os/Bundle;

    iget-object v15, v11, Lx2/k;->I:Landroid/content/Context;

    move/from16 v18, v9

    iget-object v9, v11, Lx2/k;->M:Lx2/p;

    move-object/from16 v20, v13

    move-object/from16 v21, v15

    move-object/from16 v22, v14

    move-object/from16 v24, v3

    move-object/from16 v25, v9

    move-object/from16 v26, v4

    move-object/from16 v27, v10

    invoke-direct/range {v20 .. v27}, Lx2/k;-><init>(Landroid/content/Context;Lx2/w;Landroid/os/Bundle;Landroidx/lifecycle/p;Lx2/p;Ljava/lang/String;Landroid/os/Bundle;)V

    iget-object v3, v11, Lx2/k;->L:Landroidx/lifecycle/p;

    iput-object v3, v13, Lx2/k;->L:Landroidx/lifecycle/p;

    iget-object v3, v11, Lx2/k;->T:Landroidx/lifecycle/p;

    invoke-virtual {v13, v3}, Lx2/k;->e(Landroidx/lifecycle/p;)V

    invoke-virtual {v2, v13}, Ly4/j;->addFirst(Ljava/lang/Object;)V

    move/from16 v10, v16

    move/from16 v9, v18

    const/4 v3, 0x1

    const/4 v4, -0x1

    goto :goto_12

    :cond_1e
    new-instance v0, Ljava/util/NoSuchElementException;

    const-string v1, "List is empty."

    invoke-direct {v0, v1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1f
    move/from16 v18, v9

    invoke-virtual {v2}, Ljava/util/AbstractList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_13
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_21

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lx2/k;

    iget-object v9, v4, Lx2/k;->J:Lx2/w;

    iget-object v9, v9, Lx2/w;->J:Lx2/z;

    if-eqz v9, :cond_20

    iget v9, v9, Lx2/w;->N:I

    invoke-virtual {v7, v9}, Lx2/C;->f(I)Lx2/k;

    move-result-object v9

    invoke-virtual {v7, v4, v9}, Lx2/C;->j(Lx2/k;Lx2/k;)V

    :cond_20
    invoke-virtual {v6, v4}, Ly4/j;->addLast(Ljava/lang/Object;)V

    goto :goto_13

    :cond_21
    invoke-virtual {v2}, Ljava/util/AbstractList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_14
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_26

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lx2/k;

    iget-object v4, v3, Lx2/k;->J:Lx2/w;

    iget-object v4, v4, Lx2/w;->I:Ljava/lang/String;

    invoke-virtual {v1, v4}, Lx2/N;->b(Ljava/lang/String;)Lx2/M;

    move-result-object v4

    iget-object v6, v3, Lx2/k;->J:Lx2/w;

    if-eqz v6, :cond_22

    goto :goto_15

    :cond_22
    const/4 v6, 0x0

    :goto_15
    if-nez v6, :cond_23

    goto :goto_14

    :cond_23
    sget-object v9, Lx2/b;->R:Lx2/b;

    invoke-static {v9}, Lx2/g;->e(LK4/c;)Lx2/F;

    invoke-virtual {v4, v6}, Lx2/M;->c(Lx2/w;)Lx2/w;

    invoke-virtual {v4}, Lx2/M;->b()Lx2/m;

    move-result-object v4

    iget-object v6, v4, Lx2/m;->a:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v6}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    :try_start_0
    iget-object v9, v4, Lx2/m;->e:LX4/A;

    iget-object v9, v9, LX4/A;->I:LX4/z;

    check-cast v9, LX4/P;

    invoke-virtual {v9}, LX4/P;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Collection;

    invoke-static {v9}, Ly4/l;->N(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v9

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v10

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v10

    :cond_24
    invoke-interface {v10}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v11

    if-eqz v11, :cond_25

    invoke-interface {v10}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lx2/k;

    iget-object v11, v11, Lx2/k;->N:Ljava/lang/String;

    iget-object v13, v3, Lx2/k;->N:Ljava/lang/String;

    invoke-static {v11, v13}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_24

    invoke-interface {v10}, Ljava/util/ListIterator;->nextIndex()I

    move-result v10

    goto :goto_16

    :catchall_0
    move-exception v0

    goto :goto_17

    :cond_25
    const/4 v10, -0x1

    :goto_16
    invoke-virtual {v9, v10, v3}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    iget-object v3, v4, Lx2/m;->b:LX4/P;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v4, 0x0

    invoke-virtual {v3, v4, v9}, LX4/P;->j(Ljava/lang/Object;Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v6}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    goto :goto_14

    :goto_17
    invoke-virtual {v6}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v0

    :cond_26
    const/16 v17, 0x1

    goto :goto_19

    :cond_27
    :goto_18
    move/from16 v18, v9

    const/16 v17, 0x0

    :goto_19
    if-nez v17, :cond_28

    invoke-virtual/range {p0 .. p0}, Lx2/C;->h()Landroidx/lifecycle/p;

    move-result-object v2

    iget-object v3, v7, Lx2/C;->p:Lx2/p;

    iget-object v4, v7, Lx2/C;->a:Landroid/content/Context;

    invoke-static {v4, v0, v5, v2, v3}, Lg4/a;->p(Landroid/content/Context;Lx2/w;Landroid/os/Bundle;Landroidx/lifecycle/p;Lx2/p;)Lx2/k;

    move-result-object v2

    iget-object v3, v0, Lx2/w;->I:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lx2/N;->b(Ljava/lang/String;)Lx2/M;

    move-result-object v9

    invoke-static {v2}, LP3/v5;->d(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v10

    new-instance v11, Ly2/B;

    const/4 v6, 0x2

    move-object v1, v11

    move-object v2, v12

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    invoke-direct/range {v1 .. v6}, Ly2/B;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    iput-object v11, v7, Lx2/C;->x:Lkotlin/jvm/internal/l;

    invoke-virtual {v9, v10, v8}, Lx2/M;->d(Ljava/util/List;Lx2/F;)V

    const/4 v0, 0x0

    iput-object v0, v7, Lx2/C;->x:Lkotlin/jvm/internal/l;

    :cond_28
    :goto_1a
    invoke-virtual/range {p0 .. p0}, Lx2/C;->v()V

    invoke-virtual/range {v19 .. v19}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_29

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lx2/m;

    const/4 v2, 0x0

    iput-boolean v2, v1, Lx2/m;->d:Z

    goto :goto_1b

    :cond_29
    if-nez v18, :cond_2b

    iget-boolean v0, v12, Lkotlin/jvm/internal/q;->I:Z

    if-nez v0, :cond_2b

    if-eqz v17, :cond_2a

    goto :goto_1c

    :cond_2a
    invoke-virtual/range {p0 .. p0}, Lx2/C;->u()V

    goto :goto_1d

    :cond_2b
    :goto_1c
    invoke-virtual/range {p0 .. p0}, Lx2/C;->b()Z

    :goto_1d
    return-void
.end method

.method public final n()V
    .locals 3

    iget-object v0, p0, Lx2/C;->g:Ly4/j;

    invoke-virtual {v0}, Ly4/j;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {v0}, Ly4/j;->j()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lx2/k;

    if-eqz v0, :cond_1

    iget-object v0, v0, Lx2/k;->J:Lx2/w;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget v0, v0, Lx2/w;->N:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lx2/C;->o(IZZ)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lx2/C;->b()Z

    :cond_2
    :goto_1
    return-void
.end method

.method public final o(IZZ)Z
    .locals 6

    iget-object v0, p0, Lx2/C;->g:Ly4/j;

    invoke-virtual {v0}, Ly4/j;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return v2

    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0}, Ly4/l;->G(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lx2/k;

    iget-object v3, v3, Lx2/k;->J:Lx2/w;

    iget-object v4, v3, Lx2/w;->I:Ljava/lang/String;

    iget-object v5, p0, Lx2/C;->v:Lx2/N;

    invoke-virtual {v5, v4}, Lx2/N;->b(Ljava/lang/String;)Lx2/M;

    move-result-object v4

    if-nez p2, :cond_2

    iget v5, v3, Lx2/w;->N:I

    if-eq v5, p1, :cond_3

    :cond_2
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3
    iget v4, v3, Lx2/w;->N:I

    if-ne v4, p1, :cond_1

    goto :goto_0

    :cond_4
    const/4 v3, 0x0

    :goto_0
    if-nez v3, :cond_5

    sget p2, Lx2/w;->Q:I

    iget-object p2, p0, Lx2/C;->a:Landroid/content/Context;

    invoke-static {p2, p1}, Lx2/g;->a(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Ignoring popBackStack to destination "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " as it was not found on the current back stack"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "NavController"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_5
    invoke-virtual {p0, v1, v3, p2, p3}, Lx2/C;->c(Ljava/util/ArrayList;Lx2/w;ZZ)Z

    move-result p1

    return p1
.end method

.method public final p(Lx2/k;ZLy4/j;)V
    .locals 3

    iget-object v0, p0, Lx2/C;->g:Ly4/j;

    invoke-virtual {v0}, Ly4/j;->last()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lx2/k;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-virtual {v0}, Ly4/j;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_6

    invoke-static {v0}, LP3/v5;->c(Ljava/util/List;)I

    move-result p1

    invoke-virtual {v0, p1}, Ly4/f;->remove(I)Ljava/lang/Object;

    iget-object p1, v1, Lx2/k;->J:Lx2/w;

    iget-object p1, p1, Lx2/w;->I:Ljava/lang/String;

    iget-object v0, p0, Lx2/C;->v:Lx2/N;

    invoke-virtual {v0, p1}, Lx2/N;->b(Ljava/lang/String;)Lx2/M;

    move-result-object p1

    iget-object v0, p0, Lx2/C;->w:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lx2/m;

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    iget-object p1, p1, Lx2/m;->f:LX4/A;

    if-eqz p1, :cond_0

    iget-object p1, p1, LX4/A;->I:LX4/z;

    check-cast p1, LX4/P;

    invoke-virtual {p1}, LX4/P;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    if-eqz p1, :cond_0

    invoke-interface {p1, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lx2/C;->l:Ljava/util/LinkedHashMap;

    invoke-interface {p1, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    iget-object p1, v1, Lx2/k;->P:Landroidx/lifecycle/w;

    iget-object p1, p1, Landroidx/lifecycle/w;->c:Landroidx/lifecycle/p;

    sget-object v2, Landroidx/lifecycle/p;->K:Landroidx/lifecycle/p;

    invoke-virtual {p1, v2}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result p1

    if-ltz p1, :cond_4

    if-eqz p2, :cond_2

    invoke-virtual {v1, v2}, Lx2/k;->e(Landroidx/lifecycle/p;)V

    new-instance p1, Lx2/l;

    invoke-direct {p1, v1}, Lx2/l;-><init>(Lx2/k;)V

    invoke-virtual {p3, p1}, Ly4/j;->addFirst(Ljava/lang/Object;)V

    :cond_2
    if-nez v0, :cond_3

    sget-object p1, Landroidx/lifecycle/p;->I:Landroidx/lifecycle/p;

    invoke-virtual {v1, p1}, Lx2/k;->e(Landroidx/lifecycle/p;)V

    invoke-virtual {p0, v1}, Lx2/C;->t(Lx2/k;)V

    goto :goto_1

    :cond_3
    invoke-virtual {v1, v2}, Lx2/k;->e(Landroidx/lifecycle/p;)V

    :cond_4
    :goto_1
    if-nez p2, :cond_5

    if-nez v0, :cond_5

    iget-object p1, p0, Lx2/C;->p:Lx2/p;

    if-eqz p1, :cond_5

    const-string p2, "backStackEntryId"

    iget-object p3, v1, Lx2/k;->N:Ljava/lang/String;

    invoke-static {p3, p2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p1, Lx2/p;->b:Ljava/util/LinkedHashMap;

    invoke-interface {p1, p3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/lifecycle/c0;

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Landroidx/lifecycle/c0;->a()V

    :cond_5
    return-void

    :cond_6
    new-instance p1, Ljava/util/NoSuchElementException;

    const-string p2, "List is empty."

    invoke-direct {p1, p2}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_7
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Attempted to pop "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Lx2/k;->J:Lx2/w;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", which is not the top of the back stack ("

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, v1, Lx2/k;->J:Lx2/w;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p1, 0x29

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public final r()Ljava/util/ArrayList;
    .locals 8

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lx2/C;->w:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    sget-object v3, Landroidx/lifecycle/p;->L:Landroidx/lifecycle/p;

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lx2/m;

    iget-object v2, v2, Lx2/m;->f:LX4/A;

    iget-object v2, v2, LX4/A;->I:LX4/z;

    check-cast v2, LX4/P;

    invoke-virtual {v2}, LX4/P;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lx2/k;

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_0

    iget-object v6, v6, Lx2/k;->T:Landroidx/lifecycle/p;

    invoke-virtual {v6, v3}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v6

    if-ltz v6, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    invoke-static {v0, v4}, Ly4/q;->m(Ljava/util/ArrayList;Ljava/util/List;)V

    goto :goto_0

    :cond_3
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget-object v2, p0, Lx2/C;->g:Ly4/j;

    invoke-virtual {v2}, Ljava/util/AbstractList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_4
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lx2/k;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_4

    iget-object v5, v5, Lx2/k;->T:Landroidx/lifecycle/p;

    invoke-virtual {v5, v3}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v5

    if-ltz v5, :cond_4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_5
    invoke-static {v0, v1}, Ly4/q;->m(Ljava/util/ArrayList;Ljava/util/List;)V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lx2/k;

    iget-object v3, v3, Lx2/k;->J:Lx2/w;

    instance-of v3, v3, Lx2/z;

    if-nez v3, :cond_6

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_7
    return-object v1
.end method

.method public final s(ILandroid/os/Bundle;Lx2/F;)Z
    .locals 15

    move-object v7, p0

    iget-object v0, v7, Lx2/C;->m:Ljava/util/LinkedHashMap;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    new-instance v2, Lo1/m;

    const/4 v3, 0x2

    invoke-direct {v2, v3, v1}, Lo1/m;-><init>(ILjava/lang/String;)V

    const-string v3, "<this>"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Lo1/m;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-ne v3, v4, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_2
    iget-object v0, v7, Lx2/C;->n:Ljava/util/LinkedHashMap;

    invoke-static {v0}, Lkotlin/jvm/internal/x;->b(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ly4/j;

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, v7, Lx2/C;->g:Ly4/j;

    invoke-virtual {v1}, Ly4/j;->j()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lx2/k;

    if-eqz v1, :cond_3

    iget-object v1, v1, Lx2/k;->J:Lx2/w;

    if-nez v1, :cond_4

    :cond_3
    invoke-virtual {p0}, Lx2/C;->g()Lx2/z;

    move-result-object v1

    :cond_4
    const/4 v9, 0x0

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/util/AbstractList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lx2/l;

    iget v3, v2, Lx2/l;->J:I

    invoke-static {v1, v3, v4, v9}, Lx2/C;->e(Lx2/w;IZLx2/w;)Lx2/w;

    move-result-object v3

    iget-object v5, v7, Lx2/C;->a:Landroid/content/Context;

    if-eqz v3, :cond_5

    invoke-virtual {p0}, Lx2/C;->h()Landroidx/lifecycle/p;

    move-result-object v1

    iget-object v6, v7, Lx2/C;->p:Lx2/p;

    invoke-virtual {v2, v5, v3, v1, v6}, Lx2/l;->a(Landroid/content/Context;Lx2/w;Landroidx/lifecycle/p;Lx2/p;)Lx2/k;

    move-result-object v1

    invoke-virtual {v8, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object v1, v3

    goto :goto_1

    :cond_5
    sget v0, Lx2/w;->Q:I

    iget v0, v2, Lx2/l;->J:I

    invoke-static {v5, v0}, Lx2/g;->a(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Restore State failed: destination "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " cannot be found from the current destination "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_6
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_7
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lx2/k;

    iget-object v4, v4, Lx2/k;->J:Lx2/w;

    instance-of v4, v4, Lx2/z;

    if-nez v4, :cond_7

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_8
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lx2/k;

    invoke-static {v0}, Ly4/l;->y(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    if-eqz v3, :cond_9

    invoke-static {v3}, Ly4/l;->x(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lx2/k;

    if-eqz v4, :cond_9

    iget-object v4, v4, Lx2/k;->J:Lx2/w;

    if-eqz v4, :cond_9

    iget-object v4, v4, Lx2/w;->I:Ljava/lang/String;

    goto :goto_4

    :cond_9
    move-object v4, v9

    :goto_4
    iget-object v5, v2, Lx2/k;->J:Lx2/w;

    iget-object v5, v5, Lx2/w;->I:Ljava/lang/String;

    invoke-static {v4, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a

    invoke-interface {v3, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_a
    filled-new-array {v2}, [Lx2/k;

    move-result-object v2

    invoke-static {v2}, LP3/v5;->f([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_b
    new-instance v10, Lkotlin/jvm/internal/q;

    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_5
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Ljava/util/List;

    invoke-static {v12}, Ly4/l;->q(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lx2/k;

    iget-object v0, v0, Lx2/k;->J:Lx2/w;

    iget-object v0, v0, Lx2/w;->I:Ljava/lang/String;

    iget-object v1, v7, Lx2/C;->v:Lx2/N;

    invoke-virtual {v1, v0}, Lx2/N;->b(Ljava/lang/String;)Lx2/M;

    move-result-object v13

    new-instance v3, Lkotlin/jvm/internal/s;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    new-instance v14, LH1/k;

    const/4 v6, 0x2

    move-object v0, v14

    move-object v1, v10

    move-object v2, v8

    move-object v4, p0

    move-object/from16 v5, p2

    invoke-direct/range {v0 .. v6}, LH1/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    iput-object v14, v7, Lx2/C;->x:Lkotlin/jvm/internal/l;

    move-object/from16 v0, p3

    invoke-virtual {v13, v12, v0}, Lx2/M;->d(Ljava/util/List;Lx2/F;)V

    iput-object v9, v7, Lx2/C;->x:Lkotlin/jvm/internal/l;

    goto :goto_5

    :cond_c
    iget-boolean v0, v10, Lkotlin/jvm/internal/q;->I:Z

    return v0
.end method

.method public final t(Lx2/k;)V
    .locals 3

    const-string v0, "child"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lx2/C;->k:Ljava/util/LinkedHashMap;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lx2/k;

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lx2/C;->l:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/concurrent/atomic/AtomicInteger;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-nez v1, :cond_4

    iget-object v1, p1, Lx2/k;->J:Lx2/w;

    iget-object v1, v1, Lx2/w;->I:Ljava/lang/String;

    iget-object v2, p0, Lx2/C;->v:Lx2/N;

    invoke-virtual {v2, v1}, Lx2/N;->b(Ljava/lang/String;)Lx2/M;

    move-result-object v1

    iget-object v2, p0, Lx2/C;->w:Ljava/util/LinkedHashMap;

    invoke-virtual {v2, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lx2/m;

    if-eqz v1, :cond_3

    invoke-virtual {v1, p1}, Lx2/m;->b(Lx2/k;)V

    :cond_3
    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    :goto_1
    return-void
.end method

.method public final u()V
    .locals 14

    iget-object v0, p0, Lx2/C;->g:Ly4/j;

    invoke-static {v0}, Ly4/l;->N(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    invoke-static {v0}, Ly4/l;->x(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lx2/k;

    iget-object v1, v1, Lx2/k;->J:Lx2/w;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    instance-of v3, v1, Lx2/d;

    if-eqz v3, :cond_2

    invoke-static {v0}, Ly4/l;->G(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lx2/k;

    iget-object v4, v4, Lx2/k;->J:Lx2/w;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    instance-of v5, v4, Lx2/d;

    if-nez v5, :cond_1

    instance-of v4, v4, Lx2/z;

    if-nez v4, :cond_1

    :cond_2
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    invoke-static {v0}, Ly4/l;->G(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_3
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_f

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lx2/k;

    iget-object v6, v5, Lx2/k;->T:Landroidx/lifecycle/p;

    iget-object v7, v5, Lx2/k;->J:Lx2/w;

    const-string v8, "List is empty."

    const/4 v9, 0x0

    sget-object v10, Landroidx/lifecycle/p;->M:Landroidx/lifecycle/p;

    sget-object v11, Landroidx/lifecycle/p;->L:Landroidx/lifecycle/p;

    if-eqz v1, :cond_a

    iget v12, v7, Lx2/w;->N:I

    iget v13, v1, Lx2/w;->N:I

    if-ne v12, v13, :cond_a

    if-eq v6, v10, :cond_7

    iget-object v6, p0, Lx2/C;->v:Lx2/N;

    iget-object v12, v7, Lx2/w;->I:Ljava/lang/String;

    invoke-virtual {v6, v12}, Lx2/N;->b(Ljava/lang/String;)Lx2/M;

    move-result-object v6

    iget-object v12, p0, Lx2/C;->w:Ljava/util/LinkedHashMap;

    invoke-virtual {v12, v6}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lx2/m;

    if-eqz v6, :cond_4

    iget-object v6, v6, Lx2/m;->f:LX4/A;

    if-eqz v6, :cond_4

    iget-object v6, v6, LX4/A;->I:LX4/z;

    check-cast v6, LX4/P;

    invoke-virtual {v6}, LX4/P;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Set;

    if-eqz v6, :cond_4

    invoke-interface {v6, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    goto :goto_1

    :cond_4
    const/4 v6, 0x0

    :goto_1
    sget-object v12, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v6, v12}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6

    iget-object v6, p0, Lx2/C;->l:Ljava/util/LinkedHashMap;

    invoke-virtual {v6, v5}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/concurrent/atomic/AtomicInteger;

    if-eqz v6, :cond_5

    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v6

    if-nez v6, :cond_5

    goto :goto_2

    :cond_5
    invoke-virtual {v3, v5, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :cond_6
    :goto_2
    invoke-virtual {v3, v5, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7
    :goto_3
    invoke-static {v2}, Ly4/l;->r(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lx2/w;

    if-eqz v5, :cond_9

    iget v5, v5, Lx2/w;->N:I

    iget v6, v7, Lx2/w;->N:I

    if-ne v5, v6, :cond_9

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_8

    invoke-virtual {v2, v9}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_4

    :cond_8
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0, v8}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_9
    :goto_4
    iget-object v1, v1, Lx2/w;->J:Lx2/z;

    goto/16 :goto_0

    :cond_a
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_e

    iget v7, v7, Lx2/w;->N:I

    invoke-static {v2}, Ly4/l;->q(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lx2/w;

    iget v12, v12, Lx2/w;->N:I

    if-ne v7, v12, :cond_e

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_d

    invoke-virtual {v2, v9}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lx2/w;

    if-ne v6, v10, :cond_b

    invoke-virtual {v5, v11}, Lx2/k;->e(Landroidx/lifecycle/p;)V

    goto :goto_5

    :cond_b
    if-eq v6, v11, :cond_c

    invoke-virtual {v3, v5, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_c
    :goto_5
    iget-object v5, v7, Lx2/w;->J:Lx2/z;

    if-eqz v5, :cond_3

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_d
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0, v8}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_e
    sget-object v6, Landroidx/lifecycle/p;->K:Landroidx/lifecycle/p;

    invoke-virtual {v5, v6}, Lx2/k;->e(Landroidx/lifecycle/p;)V

    goto/16 :goto_0

    :cond_f
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_11

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lx2/k;

    invoke-virtual {v3, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/lifecycle/p;

    if-eqz v2, :cond_10

    invoke-virtual {v1, v2}, Lx2/k;->e(Landroidx/lifecycle/p;)V

    goto :goto_6

    :cond_10
    invoke-virtual {v1}, Lx2/k;->g()V

    goto :goto_6

    :cond_11
    return-void
.end method

.method public final v()V
    .locals 4

    iget-boolean v0, p0, Lx2/C;->u:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lx2/C;->g:Ly4/j;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ly4/j;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    move v2, v1

    goto :goto_1

    :cond_0
    invoke-virtual {v0}, Ljava/util/AbstractList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v2, v1

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lx2/k;

    iget-object v3, v3, Lx2/k;->J:Lx2/w;

    instance-of v3, v3, Lx2/z;

    if-nez v3, :cond_1

    add-int/lit8 v2, v2, 0x1

    if-ltz v2, :cond_2

    goto :goto_0

    :cond_2
    invoke-static {}, LP3/v5;->i()V

    const/4 v0, 0x0

    throw v0

    :cond_3
    :goto_1
    const/4 v0, 0x1

    if-le v2, v0, :cond_4

    move v1, v0

    :cond_4
    iget-object v0, p0, Lx2/C;->t:Lb/E;

    iput-boolean v1, v0, Lb/v;->a:Z

    iget-object v0, v0, Lb/v;->c:Lkotlin/jvm/internal/i;

    if-eqz v0, :cond_5

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    :cond_5
    return-void
.end method
