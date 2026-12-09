.class public final LD0/n;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Ljava/lang/Object;

.field public b:Ljava/lang/Object;

.field public c:Ljava/lang/Object;

.field public d:Ljava/lang/Object;

.field public e:Ljava/util/RandomAccess;

.field public f:Ljava/lang/Object;

.field public g:Ljava/lang/Object;

.field public h:Ljava/lang/Object;

.field public i:Ljava/lang/Object;

.field public j:Ljava/lang/Object;

.field public k:Ljava/io/Serializable;


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lx0/b;

    const/16 v1, 0x10

    new-array v2, v1, [Lv0/y0;

    invoke-direct {v0, v2}, Lx0/b;-><init>([Ljava/lang/Object;)V

    iput-object v0, p0, LD0/n;->c:Ljava/lang/Object;

    sget-object v2, LO/U;->a:LO/M;

    new-instance v2, LO/M;

    invoke-direct {v2}, LO/M;-><init>()V

    iput-object v2, p0, LD0/n;->g:Ljava/lang/Object;

    iput-object v0, p0, LD0/n;->d:Ljava/lang/Object;

    new-instance v0, Lx0/b;

    new-array v2, v1, [Ljava/lang/Object;

    invoke-direct {v0, v2}, Lx0/b;-><init>([Ljava/lang/Object;)V

    iput-object v0, p0, LD0/n;->e:Ljava/util/RandomAccess;

    new-instance v0, Lx0/b;

    new-array v1, v1, [LK4/a;

    invoke-direct {v0, v1}, Lx0/b;-><init>([Ljava/lang/Object;)V

    iput-object v0, p0, LD0/n;->f:Ljava/lang/Object;

    return-void
.end method

.method public static final f(Lv0/y0;Lx0/b;)Z
    .locals 6

    iget-object v0, p1, Lx0/b;->I:[Ljava/lang/Object;

    iget p1, p1, Lx0/b;->K:I

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, p1, :cond_2

    aget-object v3, v0, v2

    check-cast v3, Lv0/y0;

    iget-object v3, v3, Lv0/y0;->a:Lv0/x0;

    instance-of v4, v3, LD0/i;

    if-eqz v4, :cond_1

    check-cast v3, LD0/i;

    iget-object v3, v3, LD0/i;->J:Lx0/b;

    invoke-virtual {v3, p0}, Lx0/b;->k(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_0

    return v5

    :cond_0
    invoke-static {p0, v3}, LD0/n;->f(Lv0/y0;Lx0/b;)Z

    move-result v3

    if-eqz v3, :cond_1

    return v5

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method


# virtual methods
.method public a()V
    .locals 3

    const/4 v0, 0x0

    iput-object v0, p0, LD0/n;->a:Ljava/lang/Object;

    iput-object v0, p0, LD0/n;->b:Ljava/lang/Object;

    iget-object v1, p0, LD0/n;->c:Ljava/lang/Object;

    check-cast v1, Lx0/b;

    invoke-virtual {v1}, Lx0/b;->h()V

    iget-object v2, p0, LD0/n;->g:Ljava/lang/Object;

    check-cast v2, LO/M;

    invoke-virtual {v2}, LO/M;->b()V

    iput-object v1, p0, LD0/n;->d:Ljava/lang/Object;

    iget-object v1, p0, LD0/n;->e:Ljava/util/RandomAccess;

    check-cast v1, Lx0/b;

    invoke-virtual {v1}, Lx0/b;->h()V

    iget-object v1, p0, LD0/n;->f:Ljava/lang/Object;

    check-cast v1, Lx0/b;

    invoke-virtual {v1}, Lx0/b;->h()V

    iput-object v0, p0, LD0/n;->h:Ljava/lang/Object;

    iput-object v0, p0, LD0/n;->j:Ljava/lang/Object;

    iput-object v0, p0, LD0/n;->k:Ljava/io/Serializable;

    return-void
.end method

.method public b()V
    .locals 2

    iget-object v0, p0, LD0/n;->a:Ljava/lang/Object;

    check-cast v0, Ljava/util/Set;

    if-nez v0, :cond_0

    return-void

    :cond_0
    move-object v1, v0

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "Compose:abandons"

    invoke-static {v1}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    :try_start_0
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lv0/x0;

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    invoke-interface {v1}, Lv0/x0;->e()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :cond_1
    invoke-static {}, Landroid/os/Trace;->endSection()V

    goto :goto_2

    :goto_1
    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0

    :cond_2
    :goto_2
    return-void
.end method

.method public c()V
    .locals 6

    iget-object v0, p0, LD0/n;->a:Ljava/lang/Object;

    check-cast v0, Ljava/util/Set;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    iput-object v1, p0, LD0/n;->i:Ljava/lang/Object;

    iget-object v1, p0, LD0/n;->e:Ljava/util/RandomAccess;

    check-cast v1, Lx0/b;

    iget v2, v1, Lx0/b;->K:I

    if-eqz v2, :cond_6

    const-string v2, "Compose:onForgotten"

    invoke-static {v2}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    :try_start_0
    iget-object v2, p0, LD0/n;->h:Ljava/lang/Object;

    check-cast v2, LO/M;

    iget v3, v1, Lx0/b;->K:I

    add-int/lit8 v3, v3, -0x1

    :goto_0
    const/4 v4, -0x1

    if-ge v4, v3, :cond_5

    iget-object v4, v1, Lx0/b;->I:[Ljava/lang/Object;

    aget-object v4, v4, v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    instance-of v5, v4, Lv0/y0;

    if-eqz v5, :cond_1

    move-object v5, v4

    check-cast v5, Lv0/y0;

    iget-object v5, v5, Lv0/y0;->a:Lv0/x0;

    invoke-interface {v0, v5}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    invoke-interface {v5}, Lv0/x0;->a()V

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_3

    :cond_1
    :goto_1
    instance-of v5, v4, Lv0/j;

    if-eqz v5, :cond_3

    if-eqz v2, :cond_2

    invoke-virtual {v2, v4}, LO/M;->c(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    move-object v5, v4

    check-cast v5, Lv0/j;

    invoke-interface {v5}, Lv0/j;->h()V

    goto :goto_2

    :cond_2
    move-object v5, v4

    check-cast v5, Lv0/j;

    invoke-interface {v5}, Lv0/j;->c()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_3
    :goto_2
    add-int/lit8 v3, v3, -0x1

    goto :goto_0

    :goto_3
    :try_start_2
    iget-object v1, p0, LD0/n;->b:Ljava/lang/Object;

    check-cast v1, LG0/d;

    if-eqz v1, :cond_4

    new-instance v2, LG0/c;

    const/4 v3, 0x0

    invoke-direct {v2, v1, v3, v4}, LG0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {v0, v2}, LO3/K;->a(Ljava/lang/Throwable;LK4/a;)Z

    :cond_4
    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception v0

    goto :goto_4

    :cond_5
    invoke-static {}, Landroid/os/Trace;->endSection()V

    goto :goto_5

    :goto_4
    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0

    :cond_6
    :goto_5
    iget-object v0, p0, LD0/n;->c:Ljava/lang/Object;

    check-cast v0, Lx0/b;

    iget v1, v0, Lx0/b;->K:I

    if-eqz v1, :cond_a

    const-string v1, "Compose:onRemembered"

    invoke-static {v1}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    :try_start_3
    iget-object v1, p0, LD0/n;->a:Ljava/lang/Object;

    check-cast v1, Ljava/util/Set;

    if-nez v1, :cond_7

    goto :goto_8

    :cond_7
    iget-object v2, v0, Lx0/b;->I:[Ljava/lang/Object;

    iget v0, v0, Lx0/b;->K:I

    const/4 v3, 0x0

    :goto_6
    if-ge v3, v0, :cond_9

    aget-object v4, v2, v3

    check-cast v4, Lv0/y0;

    iget-object v5, v4, Lv0/y0;->a:Lv0/x0;

    invoke-interface {v1, v5}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    :try_start_4
    invoke-interface {v5}, Lv0/x0;->b()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    :catchall_2
    move-exception v0

    :try_start_5
    iget-object v1, p0, LD0/n;->b:Ljava/lang/Object;

    check-cast v1, LG0/d;

    if-eqz v1, :cond_8

    new-instance v2, LG0/c;

    const/4 v3, 0x0

    invoke-direct {v2, v1, v3, v4}, LG0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {v0, v2}, LO3/K;->a(Ljava/lang/Throwable;LK4/a;)Z

    goto :goto_7

    :catchall_3
    move-exception v0

    goto :goto_9

    :cond_8
    :goto_7
    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    :cond_9
    :goto_8
    invoke-static {}, Landroid/os/Trace;->endSection()V

    goto :goto_a

    :goto_9
    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0

    :cond_a
    :goto_a
    return-void
.end method

.method public d()V
    .locals 5

    iget-object v0, p0, LD0/n;->f:Ljava/lang/Object;

    check-cast v0, Lx0/b;

    iget v1, v0, Lx0/b;->K:I

    if-eqz v1, :cond_1

    const-string v1, "Compose:sideeffects"

    invoke-static {v1}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    :try_start_0
    iget-object v1, v0, Lx0/b;->I:[Ljava/lang/Object;

    iget v2, v0, Lx0/b;->K:I

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, v1, v3

    check-cast v4, LK4/a;

    invoke-interface {v4}, LK4/a;->invoke()Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :cond_0
    invoke-virtual {v0}, Lx0/b;->h()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    goto :goto_2

    :goto_1
    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0

    :cond_1
    :goto_2
    return-void
.end method

.method public e(Lv0/y0;)V
    .locals 2

    iget-object v0, p0, LD0/n;->g:Ljava/lang/Object;

    check-cast v0, LO/M;

    invoke-virtual {v0, p1}, LO/M;->c(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, LD0/n;->g:Ljava/lang/Object;

    check-cast v0, LO/M;

    invoke-virtual {v0, p1}, LO/M;->l(Ljava/lang/Object;)Z

    iget-object v0, p0, LD0/n;->d:Ljava/lang/Object;

    check-cast v0, Lx0/b;

    invoke-virtual {v0, p1}, Lx0/b;->k(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, LD0/n;->c:Ljava/lang/Object;

    check-cast v0, Lx0/b;

    invoke-virtual {v0, p1}, Lx0/b;->k(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p1, v0}, LD0/n;->f(Lv0/y0;Lx0/b;)Z

    :cond_1
    :goto_0
    iget-object v0, p0, LD0/n;->a:Ljava/lang/Object;

    check-cast v0, Ljava/util/Set;

    if-nez v0, :cond_2

    return-void

    :cond_2
    iget-object v1, p1, Lv0/y0;->a:Lv0/x0;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_3
    iget-object v0, p0, LD0/n;->i:Ljava/lang/Object;

    check-cast v0, LO/M;

    if-eqz v0, :cond_4

    invoke-virtual {v0, p1}, LO/M;->c(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    :cond_4
    iget-object v0, p0, LD0/n;->e:Ljava/util/RandomAccess;

    check-cast v0, Lx0/b;

    invoke-virtual {v0, p1}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_5
    return-void
.end method

.method public g(Ljava/util/Set;LG0/d;)V
    .locals 0

    invoke-virtual {p0}, LD0/n;->a()V

    iput-object p1, p0, LD0/n;->a:Ljava/lang/Object;

    iput-object p2, p0, LD0/n;->b:Ljava/lang/Object;

    return-void
.end method
