.class public final LJ/b;
.super Lx/X;
.source "SourceFile"


# instance fields
.field public final m:LJ/d;

.field public final n:LJ/f;

.field public o:LB/d;

.field public p:LH/r;

.field public q:LH/r;

.field public r:Lz/W;


# direct methods
.method public constructor <init>(Lz/s;Ljava/util/HashSet;Lq/N;)V
    .locals 3

    invoke-static {p2}, LJ/b;->A(Ljava/util/HashSet;)LJ/d;

    move-result-object v0

    invoke-direct {p0, v0}, Lx/X;-><init>(Lz/g0;)V

    invoke-static {p2}, LJ/b;->A(Ljava/util/HashSet;)LJ/d;

    move-result-object v0

    iput-object v0, p0, LJ/b;->m:LJ/d;

    new-instance v0, LJ/f;

    new-instance v1, LC/e;

    const/4 v2, 0x5

    invoke-direct {v1, v2, p0}, LC/e;-><init>(ILjava/lang/Object;)V

    invoke-direct {v0, p1, p2, p3, v1}, LJ/f;-><init>(Lz/s;Ljava/util/HashSet;Lq/N;LC/e;)V

    iput-object v0, p0, LJ/b;->n:LJ/f;

    return-void
.end method

.method public static A(Ljava/util/HashSet;)LJ/d;
    .locals 5

    new-instance v0, LJ/c;

    invoke-static {}, Lz/N;->j()Lz/N;

    move-result-object v1

    invoke-direct {v0, v1}, LJ/c;-><init>(Lz/N;)V

    sget-object v0, Lz/F;->m:Lz/c;

    const/16 v2, 0x22

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    sget-object v0, Lz/g0;->H:Lz/c;

    sget-object v2, Lz/i0;->M:Lz/i0;

    invoke-virtual {v1, v0, v2}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lx/X;

    iget-object v3, v2, Lx/X;->f:Lz/g0;

    sget-object v4, Lz/g0;->H:Lz/c;

    invoke-interface {v3, v4}, Lz/T;->f(Lz/c;)Z

    move-result v3

    if-eqz v3, :cond_0

    iget-object v2, v2, Lx/X;->f:Lz/g0;

    invoke-interface {v2}, Lz/g0;->l()Lz/i0;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    const-string v2, "StreamSharing"

    const-string v3, "A child does not have capture type."

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_1
    sget-object p0, LJ/d;->J:Lz/c;

    invoke-virtual {v1, p0, v0}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    sget-object p0, Lz/G;->r:Lz/c;

    const/4 v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, p0, v0}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    new-instance p0, LJ/d;

    invoke-static {v1}, Lz/P;->e(Lz/A;)Lz/P;

    move-result-object v0

    invoke-direct {p0, v0}, LJ/d;-><init>(Lz/P;)V

    return-object p0
.end method


# virtual methods
.method public final e(ZLz/j0;)Lz/g0;
    .locals 3

    iget-object v0, p0, LJ/b;->m:LJ/d;

    invoke-interface {v0}, Lz/g0;->l()Lz/i0;

    move-result-object v1

    const/4 v2, 0x1

    invoke-interface {p2, v1, v2}, Lz/j0;->a(Lz/i0;I)Lz/A;

    move-result-object p2

    if-eqz p1, :cond_0

    iget-object p1, v0, LJ/d;->I:Lz/P;

    invoke-static {p2, p1}, Lz/A;->y(Lz/A;Lz/A;)Lz/P;

    move-result-object p2

    :cond_0
    if-nez p2, :cond_1

    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {p0, p2}, LJ/b;->i(Lz/A;)Lz/f0;

    move-result-object p1

    check-cast p1, LJ/c;

    invoke-virtual {p1}, LJ/c;->s()Lz/g0;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public final h()Ljava/util/HashSet;
    .locals 2

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    const/4 v1, 0x3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public final i(Lz/A;)Lz/f0;
    .locals 1

    new-instance v0, LJ/c;

    invoke-static {p1}, Lz/N;->m(Lz/A;)Lz/N;

    move-result-object p1

    invoke-direct {v0, p1}, LJ/c;-><init>(Lz/N;)V

    return-object v0
.end method

.method public final n()V
    .locals 5

    iget-object v0, p0, LJ/b;->n:LJ/f;

    iget-object v1, v0, LJ/f;->I:Ljava/util/HashSet;

    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lx/X;

    const/4 v3, 0x1

    iget-object v4, v0, LJ/f;->L:Lq/N;

    invoke-virtual {v2, v3, v4}, Lx/X;->e(ZLz/j0;)Lz/g0;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v2, v0, v4, v3}, Lx/X;->a(Lz/s;Lz/g0;Lz/g0;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final p(Lz/q;Lz/f0;)Lz/g0;
    .locals 8

    invoke-interface {p2}, Lx/t;->n()Lz/M;

    move-result-object p1

    iget-object v0, p0, LJ/b;->n:LJ/f;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iget-object v2, v0, LJ/f;->I:Ljava/util/HashSet;

    invoke-virtual {v2}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    iget-object v5, v0, LJ/f;->M:Lz/s;

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lx/X;

    invoke-interface {v5}, Lz/s;->g()Lz/q;

    move-result-object v5

    const/4 v6, 0x1

    iget-object v7, v0, LJ/f;->L:Lq/N;

    invoke-virtual {v3, v6, v7}, Lx/X;->e(ZLz/j0;)Lz/g0;

    move-result-object v6

    invoke-virtual {v3, v5, v4, v6}, Lx/X;->k(Lz/q;Lz/g0;Lz/g0;)Lz/g0;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {v5}, Lz/s;->g()Lz/q;

    move-result-object v2

    const/16 v3, 0x22

    invoke-interface {v2, v3}, Lz/q;->d(I)Ljava/util/List;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-interface {v5}, Lz/s;->l()Lz/p;

    move-result-object v2

    invoke-interface {v2}, Lz/p;->c()Landroid/graphics/Rect;

    move-result-object v2

    sget-object v3, LA/r;->a:Landroid/graphics/RectF;

    new-instance v3, Landroid/util/Size;

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v5

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    invoke-direct {v3, v5, v2}, Landroid/util/Size;-><init>(II)V

    sget-object v2, Lz/G;->x:Lz/c;

    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lz/g0;

    sget-object v6, Lz/G;->x:Lz/c;

    invoke-interface {v5, v6, v4}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    if-eqz v5, :cond_1

    move-object v0, v5

    :cond_2
    check-cast p1, Lz/N;

    invoke-virtual {p1, v2, v0}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    sget-object v0, Lz/g0;->C:Lz/c;

    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lz/g0;

    sget-object v4, Lz/g0;->C:Lz/c;

    invoke-interface {v3, v4}, Lz/T;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    goto :goto_1

    :cond_3
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    invoke-interface {p2}, Lz/f0;->s()Lz/g0;

    move-result-object p1

    return-object p1
.end method

.method public final q()V
    .locals 2

    iget-object v0, p0, LJ/b;->n:LJ/f;

    iget-object v0, v0, LJ/f;->I:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lx/X;

    invoke-virtual {v1}, Lx/X;->q()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final r()V
    .locals 2

    iget-object v0, p0, LJ/b;->n:LJ/f;

    iget-object v0, v0, LJ/f;->I:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lx/X;

    invoke-virtual {v1}, Lx/X;->r()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final s(Lp/b;)Lz/f;
    .locals 1

    iget-object v0, p0, LJ/b;->r:Lz/W;

    invoke-virtual {v0, p1}, Lz/W;->a(Lp/b;)V

    iget-object v0, p0, LJ/b;->r:Lz/W;

    invoke-virtual {v0}, Lz/W;->b()Lz/Z;

    move-result-object v0

    invoke-virtual {p0, v0}, Lx/X;->x(Lz/Z;)V

    iget-object v0, p0, Lx/X;->g:Lz/f;

    invoke-virtual {v0}, Lz/f;->a()LI0/a;

    move-result-object v0

    iput-object p1, v0, LI0/a;->L:Ljava/lang/Object;

    invoke-virtual {v0}, LI0/a;->e()Lz/f;

    move-result-object p1

    return-object p1
.end method

.method public final t(Lz/f;)Lz/f;
    .locals 2

    invoke-virtual {p0}, Lx/X;->d()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lx/X;->f:Lz/g0;

    invoke-virtual {p0, v0, v1, p1}, LJ/b;->z(Ljava/lang/String;Lz/g0;Lz/f;)Lz/Z;

    move-result-object v0

    invoke-virtual {p0, v0}, Lx/X;->x(Lz/Z;)V

    const/4 v0, 0x1

    iput v0, p0, Lx/X;->c:I

    invoke-virtual {p0}, Lx/X;->m()V

    return-object p1
.end method

.method public final u()V
    .locals 3

    invoke-virtual {p0}, LJ/b;->y()V

    iget-object v0, p0, LJ/b;->n:LJ/f;

    iget-object v1, v0, LJ/f;->I:Ljava/util/HashSet;

    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lx/X;

    invoke-virtual {v2, v0}, Lx/X;->w(Lz/s;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final y()V
    .locals 6

    iget-object v0, p0, LJ/b;->p:LH/r;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-static {}, LE3/h;->a()V

    invoke-virtual {v0}, LH/r;->c()V

    iput-boolean v1, v0, LH/r;->n:Z

    iput-object v2, p0, LJ/b;->p:LH/r;

    :cond_0
    iget-object v0, p0, LJ/b;->q:LH/r;

    if-eqz v0, :cond_1

    invoke-static {}, LE3/h;->a()V

    invoke-virtual {v0}, LH/r;->c()V

    iput-boolean v1, v0, LH/r;->n:Z

    iput-object v2, p0, LJ/b;->q:LH/r;

    :cond_1
    iget-object v0, p0, LJ/b;->o:LB/d;

    if-eqz v0, :cond_3

    iget-object v1, v0, LB/d;->J:Ljava/lang/Object;

    check-cast v1, LH/k;

    iget-object v3, v1, LH/k;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_0

    :cond_2
    new-instance v3, LG1/a;

    const/4 v4, 0x4

    invoke-direct {v3, v4, v1}, LG1/a;-><init>(ILjava/lang/Object;)V

    new-instance v4, Lh1/l;

    const/4 v5, 0x1

    invoke-direct {v4, v5}, Lh1/l;-><init>(I)V

    invoke-virtual {v1, v3, v4}, LH/k;->b(Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    :goto_0
    invoke-static {}, LO3/m;->c()LB/f;

    move-result-object v1

    new-instance v3, LG1/a;

    const/16 v4, 0x8

    invoke-direct {v3, v4, v0}, LG1/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v1, v3}, LB/f;->execute(Ljava/lang/Runnable;)V

    iput-object v2, p0, LJ/b;->o:LB/d;

    :cond_3
    return-void
.end method

.method public final z(Ljava/lang/String;Lz/g0;Lz/f;)Lz/Z;
    .locals 25

    move-object/from16 v6, p0

    move-object/from16 v4, p3

    const/4 v1, 0x0

    invoke-static {}, LE3/h;->a()V

    invoke-virtual/range {p0 .. p0}, Lx/X;->b()Lz/s;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v5, LH/r;

    iget-object v11, v6, Lx/X;->j:Landroid/graphics/Matrix;

    invoke-interface {v3}, Lz/s;->e()Z

    move-result v12

    iget-object v7, v4, Lz/f;->a:Landroid/util/Size;

    iget-object v8, v6, Lx/X;->i:Landroid/graphics/Rect;

    if-eqz v8, :cond_0

    :goto_0
    move-object v13, v8

    goto :goto_1

    :cond_0
    new-instance v8, Landroid/graphics/Rect;

    invoke-virtual {v7}, Landroid/util/Size;->getWidth()I

    move-result v9

    invoke-virtual {v7}, Landroid/util/Size;->getHeight()I

    move-result v7

    invoke-direct {v8, v1, v1, v9, v7}, Landroid/graphics/Rect;-><init>(IIII)V

    goto :goto_0

    :goto_1
    invoke-virtual {v6, v3, v1}, Lx/X;->g(Lz/s;Z)I

    move-result v14

    invoke-virtual {v6, v3}, Lx/X;->j(Lz/s;)Z

    move-result v16

    const/4 v8, 0x3

    const/16 v9, 0x22

    const/4 v15, -0x1

    move-object v7, v5

    move-object/from16 v10, p3

    invoke-direct/range {v7 .. v16}, LH/r;-><init>(IILz/f;Landroid/graphics/Matrix;ZLandroid/graphics/Rect;IIZ)V

    iput-object v5, v6, LJ/b;->p:LH/r;

    iput-object v5, v6, LJ/b;->q:LH/r;

    new-instance v5, LB/d;

    new-instance v7, LH/k;

    iget-object v8, v4, Lz/f;->b:Lx/s;

    invoke-direct {v7, v8}, LH/k;-><init>(Lx/s;)V

    invoke-direct {v5, v3, v7}, LB/d;-><init>(Lz/s;LH/k;)V

    iput-object v5, v6, LJ/b;->o:LB/d;

    iget-object v3, v6, LJ/b;->q:LH/r;

    iget-object v5, v6, LJ/b;->n:LJ/f;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    iget-object v8, v5, LJ/f;->I:Ljava/util/HashSet;

    invoke-virtual {v8}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_5

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lx/X;

    instance-of v11, v9, Lx/J;

    if-eqz v11, :cond_1

    iget-object v12, v5, LJ/f;->M:Lz/s;

    invoke-interface {v12}, Lz/s;->g()Lz/q;

    move-result-object v12

    move-object v13, v9

    check-cast v13, Lx/J;

    iget-object v13, v13, Lx/X;->f:Lz/g0;

    check-cast v13, Lz/G;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    sget-object v15, Lz/G;->p:Lz/c;

    invoke-interface {v13, v15, v14}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Integer;

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    invoke-interface {v12, v13}, Lz/q;->h(I)I

    move-result v12

    goto :goto_3

    :cond_1
    move v12, v1

    :goto_3
    if-eqz v11, :cond_2

    const/4 v15, 0x1

    goto :goto_4

    :cond_2
    instance-of v10, v9, Lx/y;

    if-eqz v10, :cond_3

    const/4 v15, 0x4

    goto :goto_4

    :cond_3
    const/4 v15, 0x2

    :goto_4
    instance-of v10, v9, Lx/y;

    if-eqz v10, :cond_4

    const/16 v10, 0x100

    :goto_5
    move/from16 v16, v10

    goto :goto_6

    :cond_4
    const/16 v10, 0x22

    goto :goto_5

    :goto_6
    iget-object v10, v3, LH/r;->d:Landroid/graphics/Rect;

    sget-object v11, LA/r;->a:Landroid/graphics/RectF;

    new-instance v11, Landroid/util/Size;

    invoke-virtual {v10}, Landroid/graphics/Rect;->width()I

    move-result v13

    invoke-virtual {v10}, Landroid/graphics/Rect;->height()I

    move-result v14

    invoke-direct {v11, v13, v14}, Landroid/util/Size;-><init>(II)V

    invoke-static {v11, v12}, LA/r;->d(Landroid/util/Size;I)Landroid/util/Size;

    move-result-object v18

    invoke-virtual {v9, v5}, Lx/X;->j(Lz/s;)Z

    move-result v20

    new-instance v11, LH/d;

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v14

    move-object v13, v11

    move-object/from16 v17, v10

    move/from16 v19, v12

    invoke-direct/range {v13 .. v20}, LH/d;-><init>(Ljava/util/UUID;IILandroid/graphics/Rect;Landroid/util/Size;IZ)V

    invoke-virtual {v7, v9, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :cond_5
    iget-object v3, v6, LJ/b;->o:LB/d;

    iget-object v8, v6, LJ/b;->q:LH/r;

    new-instance v9, Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v11

    invoke-direct {v9, v11}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    if-eqz v8, :cond_d

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, LE3/h;->a()V

    new-instance v11, LH/t;

    invoke-direct {v11}, Ljava/util/HashMap;-><init>()V

    iput-object v11, v3, LB/d;->L:Ljava/lang/Object;

    invoke-virtual {v9}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_7
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_7

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, LH/d;

    iget-object v12, v3, LB/d;->L:Ljava/lang/Object;

    check-cast v12, LH/t;

    iget-object v13, v11, LH/d;->d:Landroid/graphics/Rect;

    new-instance v15, Landroid/graphics/Matrix;

    iget-object v14, v8, LH/r;->b:Landroid/graphics/Matrix;

    invoke-direct {v15, v14}, Landroid/graphics/Matrix;-><init>(Landroid/graphics/Matrix;)V

    new-instance v14, Landroid/graphics/RectF;

    invoke-direct {v14, v13}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    sget-object v16, LA/r;->a:Landroid/graphics/RectF;

    new-instance v10, Landroid/graphics/RectF;

    int-to-float v2, v1

    iget-object v0, v11, LH/d;->e:Landroid/util/Size;

    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v1

    int-to-float v1, v1

    move-object/from16 v24, v9

    invoke-virtual {v0}, Landroid/util/Size;->getHeight()I

    move-result v9

    int-to-float v9, v9

    invoke-direct {v10, v2, v2, v1, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget v1, v11, LH/d;->f:I

    iget-boolean v2, v11, LH/d;->g:Z

    invoke-static {v14, v10, v1, v2}, LA/r;->a(Landroid/graphics/RectF;Landroid/graphics/RectF;IZ)Landroid/graphics/Matrix;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroid/graphics/Matrix;->postConcat(Landroid/graphics/Matrix;)Z

    new-instance v9, Landroid/util/Size;

    invoke-virtual {v13}, Landroid/graphics/Rect;->width()I

    move-result v10

    invoke-virtual {v13}, Landroid/graphics/Rect;->height()I

    move-result v13

    invoke-direct {v9, v10, v13}, Landroid/util/Size;-><init>(II)V

    invoke-static {v9, v1}, LA/r;->d(Landroid/util/Size;I)Landroid/util/Size;

    move-result-object v9

    const/4 v10, 0x0

    invoke-static {v9, v10, v0}, LA/r;->c(Landroid/util/Size;ZLandroid/util/Size;)Z

    move-result v9

    invoke-static {v9}, LO3/S3;->b(Z)V

    iget-object v9, v8, LH/r;->f:Lz/f;

    invoke-virtual {v9}, Lz/f;->a()LI0/a;

    move-result-object v9

    iput-object v0, v9, LI0/a;->I:Ljava/lang/Object;

    invoke-virtual {v9}, LI0/a;->e()Lz/f;

    move-result-object v17

    new-instance v9, LH/r;

    new-instance v10, Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v13

    invoke-virtual {v0}, Landroid/util/Size;->getHeight()I

    move-result v0

    const/4 v14, 0x0

    invoke-direct {v10, v14, v14, v13, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    iget v0, v8, LH/r;->h:I

    sub-int v21, v0, v1

    iget-boolean v0, v8, LH/r;->e:Z

    if-eq v0, v2, :cond_6

    const/16 v23, 0x1

    goto :goto_8

    :cond_6
    const/16 v23, 0x0

    :goto_8
    const/16 v19, 0x0

    const/16 v22, -0x1

    iget v0, v11, LH/d;->b:I

    iget v1, v11, LH/d;->c:I

    move-object v14, v9

    move-object v2, v15

    move v15, v0

    move/from16 v16, v1

    move-object/from16 v18, v2

    move-object/from16 v20, v10

    invoke-direct/range {v14 .. v23}, LH/r;-><init>(IILz/f;Landroid/graphics/Matrix;ZLandroid/graphics/Rect;IIZ)V

    invoke-virtual {v12, v11, v9}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v9, v24

    const/4 v1, 0x0

    goto/16 :goto_7

    :cond_7
    iget-object v0, v3, LB/d;->L:Ljava/lang/Object;

    check-cast v0, LH/t;

    iget-object v1, v3, LB/d;->K:Ljava/lang/Object;

    check-cast v1, Lz/s;

    invoke-virtual {v8, v1}, LH/r;->b(Lz/s;)Lx/V;

    move-result-object v1

    invoke-static {}, LO3/m;->c()LB/f;

    move-result-object v2

    new-instance v9, LC/e;

    const/4 v10, 0x4

    invoke-direct {v9, v10, v0}, LC/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v1, v2, v9}, Lx/V;->b(Ljava/util/concurrent/Executor;Lx/U;)V

    iget-object v0, v3, LB/d;->J:Ljava/lang/Object;

    check-cast v0, LH/k;

    iget-object v2, v0, LH/k;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-virtual {v1}, Lx/V;->c()V

    goto :goto_9

    :cond_8
    new-instance v2, LH/e;

    const/4 v9, 0x2

    invoke-direct {v2, v0, v9, v1}, LH/e;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    new-instance v9, LH/g;

    const/4 v10, 0x0

    invoke-direct {v9, v1, v10}, LH/g;-><init>(Lx/V;I)V

    invoke-virtual {v0, v2, v9}, LH/k;->b(Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    :goto_9
    iget-object v0, v3, LB/d;->L:Ljava/lang/Object;

    check-cast v0, LH/t;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-virtual {v3, v8, v1}, LB/d;->e(LH/r;Ljava/util/Map$Entry;)V

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LH/r;

    new-instance v9, LH/i;

    const/4 v10, 0x2

    invoke-direct {v9, v3, v8, v1, v10}, LH/i;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, LE3/h;->a()V

    invoke-virtual {v2}, LH/r;->a()V

    iget-object v1, v2, LH/r;->m:Ljava/util/HashSet;

    invoke-virtual {v1, v9}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_a

    :cond_9
    iget-object v0, v3, LB/d;->L:Ljava/lang/Object;

    check-cast v0, LH/t;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {v7}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lx/X;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/AbstractMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LH/r;

    invoke-virtual {v1, v7, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_b

    :cond_a
    iget-object v0, v5, LJ/f;->J:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lx/X;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LH/r;

    iget-object v3, v1, LH/r;->d:Landroid/graphics/Rect;

    invoke-virtual {v2, v3}, Lx/X;->v(Landroid/graphics/Rect;)V

    iget-object v3, v1, LH/r;->b:Landroid/graphics/Matrix;

    new-instance v7, Landroid/graphics/Matrix;

    invoke-direct {v7, v3}, Landroid/graphics/Matrix;-><init>(Landroid/graphics/Matrix;)V

    iput-object v7, v2, Lx/X;->j:Landroid/graphics/Matrix;

    iget-object v1, v1, LH/r;->f:Lz/f;

    invoke-virtual {v2, v1}, Lx/X;->t(Lz/f;)Lz/f;

    move-result-object v1

    iput-object v1, v2, Lx/X;->g:Lz/f;

    invoke-virtual {v2}, Lx/X;->m()V

    goto :goto_c

    :cond_b
    iget-object v0, v4, Lz/f;->a:Landroid/util/Size;

    move-object/from16 v3, p2

    invoke-static {v3, v0}, Lz/W;->c(Lz/g0;Landroid/util/Size;)Lz/W;

    move-result-object v7

    iget-object v0, v6, LJ/b;->p:LH/r;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, LE3/h;->a()V

    invoke-virtual {v0}, LH/r;->a()V

    iget-boolean v1, v0, LH/r;->j:Z

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    const-string v8, "Consumer can only be linked once."

    invoke-static {v8, v1}, LO3/S3;->e(Ljava/lang/String;Z)V

    iput-boolean v2, v0, LH/r;->j:Z

    iget-object v0, v0, LH/r;->l:LH/q;

    sget-object v1, Lx/s;->d:Lx/s;

    invoke-static {v0}, Lz/e;->a(Lz/D;)LI0/a;

    move-result-object v2

    iput-object v1, v2, LI0/a;->L:Ljava/lang/Object;

    invoke-virtual {v2}, LI0/a;->d()Lz/e;

    move-result-object v1

    iget-object v2, v7, Lz/V;->a:Ljava/util/LinkedHashSet;

    invoke-interface {v2, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object v1, v7, Lz/V;->b:Lz/w;

    iget-object v2, v1, Lz/w;->a:Ljava/util/HashSet;

    invoke-virtual {v2, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    iget-object v0, v5, LJ/f;->N:LJ/e;

    invoke-virtual {v1, v0}, Lz/w;->b(Lz/i;)V

    iget-object v0, v4, Lz/f;->d:Lp/b;

    if-eqz v0, :cond_c

    invoke-virtual {v1, v0}, Lz/w;->c(Lz/A;)V

    :cond_c
    new-instance v8, LJ/a;

    const/4 v5, 0x0

    move-object v0, v8

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    invoke-direct/range {v0 .. v5}, LJ/a;-><init>(Lx/X;Ljava/lang/String;Lz/g0;Lz/f;I)V

    iget-object v0, v7, Lz/V;->e:Ljava/util/ArrayList;

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iput-object v7, v6, LJ/b;->r:Lz/W;

    invoke-virtual {v7}, Lz/W;->b()Lz/Z;

    move-result-object v0

    return-object v0

    :cond_d
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Null surfaceEdge"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
