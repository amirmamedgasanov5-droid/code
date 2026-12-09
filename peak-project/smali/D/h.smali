.class public final LD/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lx/j;


# instance fields
.field public final I:Lz/s;

.field public final J:Lk/t;

.field public final K:Lq/N;

.field public final L:LD/f;

.field public final M:Ljava/util/ArrayList;

.field public final N:Ljava/util/ArrayList;

.field public final O:LX3/b;

.field public P:Ljava/util/List;

.field public Q:Lz/n;

.field public final R:Ljava/lang/Object;

.field public S:Z

.field public T:Lz/A;

.field public U:Lx/X;

.field public V:LJ/b;

.field public final W:LJ/h;

.field public final X:Lz/U;


# direct methods
.method public constructor <init>(Ljava/util/LinkedHashSet;LX3/b;Lk/t;Lq/N;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, LD/h;->M:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, LD/h;->N:Ljava/util/ArrayList;

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, LD/h;->P:Ljava/util/List;

    sget-object v0, Lz/o;->a:Lx/w;

    iput-object v0, p0, LD/h;->Q:Lz/n;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, LD/h;->R:Ljava/lang/Object;

    const/4 v0, 0x1

    iput-boolean v0, p0, LD/h;->S:Z

    const/4 v0, 0x0

    iput-object v0, p0, LD/h;->T:Lz/A;

    invoke-virtual {p1}, Ljava/util/AbstractCollection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lz/s;

    iput-object v0, p0, LD/h;->I:Lz/s;

    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1, p1}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    new-instance p1, LD/f;

    invoke-direct {p1, v1}, LD/f;-><init>(Ljava/util/LinkedHashSet;)V

    iput-object p1, p0, LD/h;->L:LD/f;

    iput-object p2, p0, LD/h;->O:LX3/b;

    iput-object p3, p0, LD/h;->J:Lk/t;

    iput-object p4, p0, LD/h;->K:Lq/N;

    new-instance p1, LJ/h;

    invoke-interface {v0}, Lz/s;->l()Lz/p;

    move-result-object p2

    invoke-direct {p1, p2}, LJ/h;-><init>(Lz/p;)V

    iput-object p1, p0, LD/h;->W:LJ/h;

    new-instance p2, Lz/U;

    invoke-interface {v0}, Lz/s;->g()Lz/q;

    move-result-object p3

    invoke-direct {p2, p3, p1}, Lz/U;-><init>(Lz/q;LJ/h;)V

    iput-object p2, p0, LD/h;->X:Lz/U;

    return-void
.end method

.method public static w(Lz/f;Lz/Z;)Z
    .locals 4

    iget-object v0, p1, Lz/Z;->f:Lz/x;

    iget-object v0, v0, Lz/x;->b:Lz/P;

    iget-object p0, p0, Lz/f;->d:Lp/b;

    invoke-interface {p0}, Lz/A;->d()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    iget-object p1, p1, Lz/Z;->f:Lz/x;

    iget-object p1, p1, Lz/x;->b:Lz/P;

    invoke-virtual {p1}, Lz/P;->d()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result p1

    const/4 v2, 0x1

    if-eq v1, p1, :cond_0

    return v2

    :cond_0
    invoke-interface {p0}, Lz/A;->d()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lz/c;

    iget-object v3, v0, Lz/P;->I:Ljava/util/TreeMap;

    invoke-virtual {v3, v1}, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v0, v1}, Lz/P;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {p0, v1}, Lz/A;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v3, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    :cond_2
    return v2

    :cond_3
    const/4 p0, 0x0

    return p0
.end method

.method public static y(Ljava/util/ArrayList;Ljava/util/List;)Ljava/util/ArrayList;
    .locals 3

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lx/X;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p0, Ljava/lang/ClassCastException;

    invoke-direct {p0}, Ljava/lang/ClassCastException;-><init>()V

    throw p0

    :cond_1
    return-object v0
.end method


# virtual methods
.method public final a()Lz/p;
    .locals 1

    iget-object v0, p0, LD/h;->W:LJ/h;

    return-object v0
.end method

.method public final b()Lz/q;
    .locals 1

    iget-object v0, p0, LD/h;->X:Lz/U;

    return-object v0
.end method

.method public final i()V
    .locals 4

    iget-object v0, p0, LD/h;->R:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, LD/h;->S:Z

    if-nez v1, :cond_2

    iget-object v1, p0, LD/h;->I:Lz/s;

    iget-object v2, p0, LD/h;->N:Ljava/util/ArrayList;

    invoke-interface {v1, v2}, Lz/s;->o(Ljava/util/ArrayList;)V

    iget-object v1, p0, LD/h;->R:Ljava/lang/Object;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v2, p0, LD/h;->T:Lz/A;

    if-eqz v2, :cond_0

    iget-object v2, p0, LD/h;->I:Lz/s;

    invoke-interface {v2}, Lz/s;->l()Lz/p;

    move-result-object v2

    iget-object v3, p0, LD/h;->T:Lz/A;

    invoke-interface {v2, v3}, Lz/p;->n(Lz/A;)V

    goto :goto_0

    :catchall_0
    move-exception v2

    goto :goto_2

    :cond_0
    :goto_0
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    iget-object v1, p0, LD/h;->N:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lx/X;

    invoke-virtual {v2}, Lx/X;->m()V

    goto :goto_1

    :catchall_1
    move-exception v1

    goto :goto_4

    :cond_1
    const/4 v1, 0x1

    iput-boolean v1, p0, LD/h;->S:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_3

    :goto_2
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v2

    :cond_2
    :goto_3
    monitor-exit v0

    return-void

    :goto_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v1
.end method

.method public final p(Ljava/util/LinkedHashSet;)Lx/X;
    .locals 8

    iget-object v0, p0, LD/h;->R:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, LD/h;->R:Ljava/lang/Object;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iget-object v2, p0, LD/h;->Q:Lz/n;

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    sget-object v5, Lz/n;->j:Lz/c;

    invoke-interface {v2, v5, v4}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v4, 0x1

    if-ne v2, v4, :cond_0

    move v2, v4

    goto :goto_0

    :cond_0
    move v2, v3

    :goto_0
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v2, :cond_a

    :try_start_2
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v2, v3

    move v5, v2

    :cond_1
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lx/X;

    instance-of v7, v6, Lx/J;

    if-eqz v7, :cond_2

    move v5, v4

    goto :goto_1

    :cond_2
    instance-of v6, v6, Lx/y;

    if-eqz v6, :cond_1

    move v2, v4

    goto :goto_1

    :cond_3
    if-eqz v2, :cond_5

    if-nez v5, :cond_5

    iget-object p1, p0, LD/h;->U:Lx/X;

    instance-of v1, p1, Lx/J;

    if-eqz v1, :cond_4

    goto/16 :goto_3

    :cond_4
    new-instance p1, Lp/a;

    const/4 v1, 0x2

    invoke-direct {p1, v1}, Lp/a;-><init>(I)V

    const-string v1, "Preview-Extra"

    sget-object v2, LD/l;->b:Lz/c;

    iget-object v3, p1, Lp/a;->J:Lz/N;

    invoke-virtual {v3, v2, v1}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    new-instance v1, Lz/Q;

    iget-object p1, p1, Lp/a;->J:Lz/N;

    invoke-static {p1}, Lz/P;->e(Lz/A;)Lz/P;

    move-result-object p1

    invoke-direct {v1, p1}, Lz/Q;-><init>(Lz/P;)V

    invoke-static {v1}, Lz/G;->q(Lz/G;)V

    new-instance p1, Lx/J;

    invoke-direct {p1, v1}, Lx/X;-><init>(Lz/g0;)V

    sget-object v1, Lx/J;->t:LB/f;

    iput-object v1, p1, Lx/J;->n:LB/f;

    new-instance v1, LD/c;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, LD/c;-><init>(I)V

    invoke-virtual {p1, v1}, Lx/J;->A(Lx/I;)V

    goto :goto_3

    :catchall_0
    move-exception p1

    goto :goto_4

    :cond_5
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move v1, v3

    :cond_6
    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lx/X;

    instance-of v5, v2, Lx/J;

    if-eqz v5, :cond_7

    move v3, v4

    goto :goto_2

    :cond_7
    instance-of v2, v2, Lx/y;

    if-eqz v2, :cond_6

    move v1, v4

    goto :goto_2

    :cond_8
    if-eqz v3, :cond_a

    if-nez v1, :cond_a

    iget-object p1, p0, LD/h;->U:Lx/X;

    instance-of v1, p1, Lx/y;

    if-eqz v1, :cond_9

    goto :goto_3

    :cond_9
    new-instance p1, Lq/p;

    const/16 v1, 0xc

    invoke-direct {p1, v1}, Lq/p;-><init>(I)V

    const-string v1, "ImageCapture-Extra"

    sget-object v2, LD/l;->b:Lz/c;

    iget-object v3, p1, Lq/p;->I:Ljava/lang/Object;

    check-cast v3, Lz/N;

    invoke-virtual {v3, v2, v1}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    invoke-virtual {p1}, Lq/p;->z()Lx/y;

    move-result-object p1

    goto :goto_3

    :cond_a
    const/4 p1, 0x0

    :goto_3
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    return-object p1

    :catchall_1
    move-exception p1

    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    throw p1

    :goto_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p1
.end method

.method public final q(ILz/q;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/HashMap;)Ljava/util/HashMap;
    .locals 22

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface/range {p2 .. p2}, Lz/q;->e()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    invoke-virtual/range {p4 .. p4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    iget-object v10, v0, LD/h;->J:Lk/t;

    if-eqz v8, :cond_5

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lx/X;

    iget-object v11, v8, Lx/X;->f:Lz/g0;

    invoke-interface {v11}, Lz/F;->v()I

    move-result v11

    iget-object v12, v8, Lx/X;->g:Lz/f;

    if-eqz v12, :cond_0

    iget-object v12, v12, Lz/f;->a:Landroid/util/Size;

    goto :goto_1

    :cond_0
    const/4 v12, 0x0

    :goto_1
    iget-object v10, v10, Lk/t;->J:Ljava/lang/Object;

    check-cast v10, Ljava/util/HashMap;

    invoke-virtual {v10, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lq/m0;

    if-eqz v10, :cond_1

    invoke-virtual {v10, v11}, Lq/m0;->h(I)Lz/h;

    move-result-object v10

    invoke-static {v1, v11, v12, v10}, Lz/g;->a(IILandroid/util/Size;Lz/h;)Lz/g;

    move-result-object v10

    move-object v12, v10

    goto :goto_2

    :cond_1
    const/4 v12, 0x0

    :goto_2
    iget-object v10, v8, Lx/X;->f:Lz/g0;

    invoke-interface {v10}, Lz/F;->v()I

    move-result v13

    iget-object v10, v8, Lx/X;->g:Lz/f;

    if-eqz v10, :cond_2

    iget-object v11, v10, Lz/f;->a:Landroid/util/Size;

    move-object v14, v11

    goto :goto_3

    :cond_2
    const/4 v14, 0x0

    :goto_3
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    instance-of v11, v8, LJ/b;

    if-eqz v11, :cond_3

    move-object v11, v8

    check-cast v11, LJ/b;

    iget-object v11, v11, LJ/b;->n:LJ/f;

    iget-object v11, v11, LJ/f;->I:Ljava/util/HashSet;

    invoke-virtual {v11}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_4
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_4

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v9, v16

    check-cast v9, Lx/X;

    iget-object v9, v9, Lx/X;->f:Lz/g0;

    invoke-interface {v9}, Lz/g0;->l()Lz/i0;

    move-result-object v9

    invoke-virtual {v15, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_3
    iget-object v9, v8, Lx/X;->f:Lz/g0;

    invoke-interface {v9}, Lz/g0;->l()Lz/i0;

    move-result-object v9

    invoke-virtual {v15, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_4
    iget-object v9, v8, Lx/X;->g:Lz/f;

    iget-object v9, v9, Lz/f;->d:Lp/b;

    iget-object v11, v8, Lx/X;->f:Lz/g0;

    move-object/from16 v19, v7

    sget-object v7, Lz/g0;->E:Lz/c;

    move-object/from16 v16, v15

    const/4 v15, 0x0

    invoke-interface {v11, v7, v15}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    move-object/from16 v18, v7

    check-cast v18, Landroid/util/Range;

    new-instance v7, Lz/a;

    iget-object v15, v10, Lz/f;->b:Lx/s;

    move-object v11, v7

    move-object/from16 v10, v16

    move-object/from16 v17, v9

    invoke-direct/range {v11 .. v18}, Lz/a;-><init>(Lz/g;ILandroid/util/Size;Lx/s;Ljava/util/ArrayList;Lp/b;Landroid/util/Range;)V

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v6, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v7, v8, Lx/X;->g:Lz/f;

    invoke-virtual {v5, v8, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v7, v19

    goto/16 :goto_0

    :cond_5
    invoke-virtual/range {p3 .. p3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_2c

    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    :try_start_0
    iget-object v9, v0, LD/h;->I:Lz/s;

    invoke-interface {v9}, Lz/s;->l()Lz/p;

    move-result-object v9

    invoke-interface {v9}, Lz/p;->c()Landroid/graphics/Rect;

    move-result-object v9
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_5

    :catch_0
    const/4 v9, 0x0

    :goto_5
    new-instance v11, LD/j;

    if-eqz v9, :cond_6

    sget-object v12, LA/r;->a:Landroid/graphics/RectF;

    new-instance v12, Landroid/util/Size;

    invoke-virtual {v9}, Landroid/graphics/Rect;->width()I

    move-result v13

    invoke-virtual {v9}, Landroid/graphics/Rect;->height()I

    move-result v9

    invoke-direct {v12, v13, v9}, Landroid/util/Size;-><init>(II)V

    goto :goto_6

    :cond_6
    const/4 v12, 0x0

    :goto_6
    invoke-direct {v11, v2, v12}, LD/j;-><init>(Lz/q;Landroid/util/Size;)V

    invoke-virtual/range {p3 .. p3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_7
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_29

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lx/X;

    move-object/from16 v13, p5

    invoke-virtual {v13, v12}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, LD/g;

    iget-object v15, v14, LD/g;->a:Lz/g0;

    iget-object v14, v14, LD/g;->b:Lz/g0;

    invoke-virtual {v12, v2, v15, v14}, Lx/X;->k(Lz/q;Lz/g0;Lz/g0;)Lz/g0;

    move-result-object v14

    invoke-virtual {v7, v14, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v12, v14

    check-cast v12, Lz/G;

    sget-object v15, Lz/G;->x:Lz/c;

    const/4 v0, 0x0

    invoke-interface {v12, v15, v0}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/util/List;

    if-eqz v15, :cond_7

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v15}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    if-eqz v0, :cond_8

    :goto_9
    move-object/from16 v19, v5

    move-object/from16 v18, v6

    move-object/from16 v20, v7

    move-object/from16 v17, v9

    :goto_a
    const/4 v7, 0x0

    goto/16 :goto_1b

    :cond_8
    sget-object v0, Lz/G;->w:Lz/c;

    const/4 v15, 0x0

    invoke-interface {v12, v0, v15}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, LI/b;

    if-nez v16, :cond_1b

    invoke-virtual {v11, v14}, LD/j;->d(Lz/g0;)Ljava/util/ArrayList;

    move-result-object v0

    iget-object v12, v11, LD/j;->e:Ljava/lang/Object;

    check-cast v12, LD/k;

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v16

    if-eqz v16, :cond_9

    goto :goto_9

    :cond_9
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v0, LA/d;

    const/4 v2, 0x1

    invoke-direct {v0, v2}, LA/d;-><init>(Z)V

    invoke-static {v15, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v2, v14

    check-cast v2, Lz/G;

    move-object/from16 v17, v9

    sget-object v9, Lz/G;->u:Lz/c;

    const/4 v13, 0x0

    invoke-interface {v2, v9, v13}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/util/Size;

    const/4 v13, 0x0

    invoke-virtual {v15, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/util/Size;

    move-object/from16 v18, v6

    if-eqz v9, :cond_b

    invoke-static {v13}, LG/b;->a(Landroid/util/Size;)I

    move-result v6

    invoke-virtual {v9}, Landroid/util/Size;->getWidth()I

    move-result v16

    invoke-virtual {v9}, Landroid/util/Size;->getHeight()I

    move-result v19

    move-object/from16 p3, v9

    mul-int v9, v19, v16

    if-ge v6, v9, :cond_a

    goto :goto_b

    :cond_a
    move-object/from16 v9, p3

    goto :goto_c

    :cond_b
    :goto_b
    move-object v9, v13

    :goto_c
    invoke-virtual {v12, v2}, LD/k;->a(Lz/G;)Landroid/util/Size;

    move-result-object v6

    sget-object v13, LG/b;->b:Landroid/util/Size;

    move-object/from16 v19, v5

    invoke-static {v13}, LG/b;->a(Landroid/util/Size;)I

    move-result v5

    move-object/from16 p3, v13

    invoke-static {v9}, LG/b;->a(Landroid/util/Size;)I

    move-result v13

    if-ge v13, v5, :cond_c

    sget-object v13, LG/b;->a:Landroid/util/Size;

    goto :goto_d

    :cond_c
    if-eqz v6, :cond_d

    invoke-virtual {v6}, Landroid/util/Size;->getWidth()I

    move-result v13

    invoke-virtual {v6}, Landroid/util/Size;->getHeight()I

    move-result v16

    mul-int v13, v13, v16

    if-ge v13, v5, :cond_d

    move-object v13, v6

    goto :goto_d

    :cond_d
    move-object/from16 v13, p3

    :goto_d
    invoke-virtual {v15}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_e
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_f

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 p3, v5

    move-object/from16 v5, v16

    check-cast v5, Landroid/util/Size;

    move-object/from16 v20, v7

    invoke-static {v5}, LG/b;->a(Landroid/util/Size;)I

    move-result v7

    invoke-virtual {v9}, Landroid/util/Size;->getWidth()I

    move-result v16

    invoke-virtual {v9}, Landroid/util/Size;->getHeight()I

    move-result v21

    mul-int v1, v21, v16

    if-gt v7, v1, :cond_e

    invoke-virtual {v5}, Landroid/util/Size;->getWidth()I

    move-result v1

    invoke-virtual {v5}, Landroid/util/Size;->getHeight()I

    move-result v7

    mul-int/2addr v7, v1

    invoke-static {v13}, LG/b;->a(Landroid/util/Size;)I

    move-result v1

    if-lt v7, v1, :cond_e

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_e

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_e
    move/from16 v1, p1

    move-object/from16 v5, p3

    move-object/from16 v7, v20

    goto :goto_e

    :cond_f
    move-object/from16 v20, v7

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1a

    sget-object v1, Lz/G;->o:Lz/c;

    invoke-interface {v2, v1}, Lz/T;->f(Lz/c;)Z

    move-result v5

    if-eqz v5, :cond_10

    invoke-interface {v2, v1}, Lz/T;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-boolean v5, v12, LD/k;->d:Z

    invoke-static {v1, v5}, LD/j;->f(IZ)Landroid/util/Rational;

    move-result-object v1

    goto :goto_10

    :cond_10
    invoke-virtual {v12, v2}, LD/k;->a(Lz/G;)Landroid/util/Size;

    move-result-object v1

    if-eqz v1, :cond_13

    invoke-static {v0}, LD/j;->e(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_11
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_12

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/util/Rational;

    invoke-static {v1, v7}, LA/b;->a(Landroid/util/Size;Landroid/util/Rational;)Z

    move-result v9

    if-eqz v9, :cond_11

    move-object v5, v7

    goto :goto_f

    :cond_12
    new-instance v5, Landroid/util/Rational;

    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v7

    invoke-virtual {v1}, Landroid/util/Size;->getHeight()I

    move-result v1

    invoke-direct {v5, v7, v1}, Landroid/util/Rational;-><init>(II)V

    :goto_f
    move-object v1, v5

    goto :goto_10

    :cond_13
    const/4 v1, 0x0

    :goto_10
    if-nez v6, :cond_14

    sget-object v5, Lz/G;->t:Lz/c;

    const/4 v6, 0x0

    invoke-interface {v2, v5, v6}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Landroid/util/Size;

    :cond_14
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    if-nez v1, :cond_15

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    if-eqz v6, :cond_19

    invoke-static {v2, v6}, LD/j;->h(Ljava/util/List;Landroid/util/Size;)V

    goto :goto_13

    :cond_15
    invoke-static {v0}, LD/j;->g(Ljava/util/ArrayList;)Ljava/util/HashMap;

    move-result-object v0

    if-eqz v6, :cond_16

    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_11
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_16

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/util/Rational;

    invoke-virtual {v0, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-static {v7, v6}, LD/j;->h(Ljava/util/List;Landroid/util/Size;)V

    goto :goto_11

    :cond_16
    new-instance v5, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v6, LA/a;

    iget-object v7, v12, LD/k;->c:Landroid/util/Rational;

    invoke-direct {v6, v1, v7}, LA/a;-><init>(Landroid/util/Rational;Landroid/util/Rational;)V

    invoke-static {v5, v6}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_17
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_19

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/util/Rational;

    invoke-virtual {v0, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_18
    :goto_12
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_17

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/util/Size;

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_18

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_12

    :cond_19
    :goto_13
    move-object v0, v2

    goto/16 :goto_a

    :cond_1a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "All supported output sizes are filtered out according to current resolution selection settings. \nminSize = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "\nmaxSize = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "\ninitial size list: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1b
    move-object/from16 v19, v5

    move-object/from16 v18, v6

    move-object/from16 v20, v7

    move-object/from16 v17, v9

    invoke-interface {v12, v0}, Lz/T;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LI/b;

    invoke-virtual {v11, v14}, LD/j;->d(Lz/g0;)Ljava/util/ArrayList;

    move-result-object v1

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    sget-object v5, Lz/g0;->G:Lz/c;

    invoke-interface {v14, v5, v2}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-nez v2, :cond_1c

    invoke-interface {v14}, Lz/F;->v()I

    move-result v2

    iget v5, v0, LI/b;->c:I

    const/4 v6, 0x1

    if-ne v5, v6, :cond_1c

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v1, v11, LD/j;->c:Ljava/lang/Object;

    check-cast v1, Lz/q;

    invoke-interface {v1, v2}, Lz/q;->g(I)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    new-instance v1, LA/d;

    invoke-direct {v1, v6}, LA/d;-><init>(Z)V

    invoke-static {v5, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    move-object v1, v5

    :cond_1c
    iget-object v2, v0, LI/b;->a:LI/a;

    invoke-static {v1}, LD/j;->g(Ljava/util/ArrayList;)Ljava/util/HashMap;

    move-result-object v1

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-boolean v2, v11, LD/j;->b:Z

    const/4 v5, 0x0

    invoke-static {v5, v2}, LD/j;->f(IZ)Landroid/util/Rational;

    move-result-object v2

    new-instance v5, Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v6, LA/a;

    iget-object v7, v11, LD/j;->d:Ljava/lang/Object;

    check-cast v7, Landroid/util/Rational;

    invoke-direct {v6, v2, v7}, LA/a;-><init>(Landroid/util/Rational;Landroid/util/Rational;)V

    invoke-static {v5, v6}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_14
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1d

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/util/Rational;

    invoke-virtual {v1, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-virtual {v2, v6, v7}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_14

    :cond_1d
    move-object v1, v14

    check-cast v1, Lz/G;

    sget-object v5, Lz/G;->u:Lz/c;

    const/4 v6, 0x0

    invoke-interface {v1, v5, v6}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/util/Size;

    if-eqz v5, :cond_20

    sget-object v6, LG/b;->a:Landroid/util/Size;

    invoke-virtual {v5}, Landroid/util/Size;->getWidth()I

    move-result v6

    invoke-virtual {v5}, Landroid/util/Size;->getHeight()I

    move-result v5

    mul-int/2addr v5, v6

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_15
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_20

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/util/Rational;

    invoke-virtual {v2, v7}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :cond_1e
    :goto_16
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_1f

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/util/Size;

    invoke-static {v13}, LG/b;->a(Landroid/util/Size;)I

    move-result v15

    if-gt v15, v5, :cond_1e

    invoke-virtual {v9, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_16

    :cond_1f
    invoke-interface {v7}, Ljava/util/List;->clear()V

    invoke-interface {v7, v9}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_15

    :cond_20
    iget-object v0, v0, LI/b;->b:LI/a;

    if-nez v0, :cond_22

    :cond_21
    const/4 v7, 0x0

    goto :goto_19

    :cond_22
    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_23
    :goto_17
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_21

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/util/Rational;

    invoke-virtual {v2, v6}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_24

    :goto_18
    const/4 v7, 0x0

    goto :goto_17

    :cond_24
    sget-object v7, LI/a;->b:LI/a;

    invoke-virtual {v0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_25

    goto :goto_18

    :cond_25
    const/4 v7, 0x0

    invoke-interface {v6, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v9

    invoke-interface {v6}, Ljava/util/List;->clear()V

    if-eqz v9, :cond_23

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_17

    :goto_19
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_26
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_28

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_27
    :goto_1a
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_26

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/util/Size;

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_27

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1a

    :cond_28
    const/4 v5, 0x0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    sget-object v5, Lz/G;->p:Lz/c;

    invoke-interface {v1, v5, v2}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :goto_1b
    invoke-virtual {v8, v14, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v9, v17

    move-object/from16 v6, v18

    move-object/from16 v5, v19

    move-object/from16 v7, v20

    goto/16 :goto_7

    :cond_29
    move v0, v1

    move-object/from16 v19, v5

    move-object/from16 v18, v6

    move-object/from16 v20, v7

    invoke-virtual {v10, v0, v4, v3, v8}, Lk/t;->Q(ILjava/lang/String;Ljava/util/ArrayList;Ljava/util/HashMap;)Landroid/util/Pair;

    move-result-object v0

    invoke-virtual/range {v20 .. v20}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lx/X;

    iget-object v4, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v4, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lz/f;

    move-object/from16 v4, v19

    invoke-virtual {v4, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1c

    :cond_2a
    move-object/from16 v4, v19

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v3, v18

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2b

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lx/X;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lz/f;

    invoke-virtual {v4, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2b
    move-object/from16 v18, v3

    goto :goto_1d

    :cond_2c
    move-object v4, v5

    :cond_2d
    return-object v4
.end method

.method public final r(Ljava/util/LinkedHashSet;Z)LJ/b;
    .locals 12

    iget-object v0, p0, LD/h;->R:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-virtual {p0, p1, p2}, LD/h;->u(Ljava/util/LinkedHashSet;Z)Ljava/util/HashSet;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/HashSet;->size()I

    move-result p2

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-ge p2, v2, :cond_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception p1

    goto/16 :goto_2

    :cond_0
    iget-object p2, p0, LD/h;->V:LJ/b;

    if-eqz p2, :cond_1

    iget-object p2, p2, LJ/b;->n:LJ/f;

    iget-object p2, p2, LJ/f;->I:Ljava/util/HashSet;

    invoke-interface {p2, p1}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    iget-object p1, p0, LD/h;->V:LJ/b;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v0

    return-object p1

    :cond_1
    const/4 p2, 0x4

    const/4 v3, 0x1

    filled-new-array {v3, v2, p2}, [I

    move-result-object p2

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    invoke-virtual {p1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lx/X;

    const/4 v6, 0x0

    move v7, v6

    :goto_0
    const/4 v8, 0x3

    if-ge v7, v8, :cond_2

    aget v8, p2, v7

    invoke-virtual {v5}, Lx/X;->h()Ljava/util/HashSet;

    move-result-object v9

    invoke-virtual {v9}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_3
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_4

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    and-int v11, v8, v10

    if-ne v11, v10, :cond_3

    move v9, v3

    goto :goto_1

    :cond_4
    move v9, v6

    :goto_1
    if-eqz v9, :cond_6

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v2, v9}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5

    monitor-exit v0

    return-object v1

    :cond_5
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_6
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_7
    new-instance p2, LJ/b;

    iget-object v1, p0, LD/h;->I:Lz/s;

    iget-object v2, p0, LD/h;->K:Lq/N;

    invoke-direct {p2, v1, p1, v2}, LJ/b;-><init>(Lz/s;Ljava/util/HashSet;Lq/N;)V

    monitor-exit v0

    return-object p2

    :goto_2
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public final s()V
    .locals 4

    iget-object v0, p0, LD/h;->R:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, LD/h;->S:Z

    if-eqz v1, :cond_0

    iget-object v1, p0, LD/h;->I:Lz/s;

    new-instance v2, Ljava/util/ArrayList;

    iget-object v3, p0, LD/h;->N:Ljava/util/ArrayList;

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-interface {v1, v2}, Lz/s;->n(Ljava/util/ArrayList;)V

    iget-object v1, p0, LD/h;->R:Ljava/lang/Object;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iget-object v2, p0, LD/h;->I:Lz/s;

    invoke-interface {v2}, Lz/s;->l()Lz/p;

    move-result-object v2

    invoke-interface {v2}, Lz/p;->b()Lz/A;

    move-result-object v3

    iput-object v3, p0, LD/h;->T:Lz/A;

    invoke-interface {v2}, Lz/p;->l()V

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/4 v1, 0x0

    :try_start_2
    iput-boolean v1, p0, LD/h;->S:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    :catchall_1
    move-exception v2

    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    throw v2

    :cond_0
    :goto_0
    monitor-exit v0

    return-void

    :goto_1
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v1
.end method

.method public final t()I
    .locals 3

    iget-object v0, p0, LD/h;->R:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, LD/h;->O:LX3/b;

    iget v1, v1, LX3/b;->I:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    monitor-exit v0

    const/4 v0, 0x1

    return v0

    :catchall_0
    move-exception v1

    goto :goto_0

    :cond_0
    monitor-exit v0

    const/4 v0, 0x0

    return v0

    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public final u(Ljava/util/LinkedHashSet;Z)Ljava/util/HashSet;
    .locals 5

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iget-object v1, p0, LD/h;->R:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v2, p0, LD/h;->P:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_4

    if-eqz p2, :cond_0

    const/4 p2, 0x3

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lx/X;

    instance-of v2, v1, LJ/b;

    xor-int/lit8 v2, v2, 0x1

    const-string v3, "Only support one level of sharing for now."

    invoke-static {v3, v2}, LO3/S3;->a(Ljava/lang/String;Z)V

    invoke-virtual {v1}, Lx/X;->h()Ljava/util/HashSet;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    and-int v4, p2, v3

    if-ne v4, v3, :cond_2

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    return-object v0

    :catchall_0
    move-exception p1

    goto :goto_2

    :cond_4
    :try_start_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_5

    const/4 p1, 0x0

    throw p1

    :cond_5
    new-instance p1, Ljava/lang/ClassCastException;

    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    throw p1

    :goto_2
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final v()Ljava/util/List;
    .locals 3

    iget-object v0, p0, LD/h;->R:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, LD/h;->M:Ljava/util/ArrayList;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public final x(Ljava/util/ArrayList;)V
    .locals 3

    iget-object v0, p0, LD/h;->R:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    new-instance v1, Ljava/util/LinkedHashSet;

    iget-object v2, p0, LD/h;->M:Ljava/util/ArrayList;

    invoke-direct {v1, v2}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    invoke-interface {v1, p1}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    const/4 p1, 0x0

    invoke-virtual {p0, v1, p1}, LD/h;->z(Ljava/util/LinkedHashSet;Z)V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public final z(Ljava/util/LinkedHashSet;Z)V
    .locals 18

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    iget-object v9, v7, LD/h;->R:Ljava/lang/Object;

    monitor-enter v9

    :try_start_0
    invoke-virtual/range {p0 .. p1}, LD/h;->p(Ljava/util/LinkedHashSet;)Lx/X;

    move-result-object v0

    invoke-virtual/range {p0 .. p2}, LD/h;->r(Ljava/util/LinkedHashSet;Z)LJ/b;

    move-result-object v10

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11, v8}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    if-eqz v0, :cond_0

    invoke-virtual {v11, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    if-eqz v10, :cond_1

    invoke-virtual {v11, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v1, v10, LJ/b;->n:LJ/f;

    iget-object v1, v1, LJ/f;->I:Ljava/util/HashSet;

    invoke-virtual {v11, v1}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    :cond_1
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12, v11}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-object v1, v7, LD/h;->N:Ljava/util/ArrayList;

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13, v11}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-object v1, v7, LD/h;->N:Ljava/util/ArrayList;

    invoke-virtual {v13, v1}, Ljava/util/ArrayList;->retainAll(Ljava/util/Collection;)Z

    new-instance v14, Ljava/util/ArrayList;

    iget-object v1, v7, LD/h;->N:Ljava/util/ArrayList;

    invoke-direct {v14, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v14, v11}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    iget-object v1, v7, LD/h;->Q:Lz/n;

    sget-object v2, Lz/j0;->a:Lz/h0;

    sget-object v3, Lz/n;->i:Lz/c;

    invoke-interface {v1, v3, v2}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lz/j0;

    iget-object v2, v7, LD/h;->K:Lq/N;

    new-instance v15, Ljava/util/HashMap;

    invoke-direct {v15}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {v12}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v6, 0x0

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lx/X;

    new-instance v5, LD/g;

    invoke-virtual {v4, v6, v1}, Lx/X;->e(ZLz/j0;)Lz/g0;

    move-result-object v6

    move-object/from16 v17, v10

    const/4 v10, 0x1

    invoke-virtual {v4, v10, v2}, Lx/X;->e(ZLz/j0;)Lz/g0;

    move-result-object v10

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    iput-object v6, v5, LD/g;->a:Lz/g0;

    iput-object v10, v5, LD/g;->b:Lz/g0;

    invoke-virtual {v15, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object/from16 v10, v17

    goto :goto_0

    :cond_2
    move-object/from16 v17, v10

    const/4 v10, 0x1

    :try_start_1
    invoke-virtual/range {p0 .. p0}, LD/h;->t()I

    move-result v2

    iget-object v1, v7, LD/h;->I:Lz/s;

    invoke-interface {v1}, Lz/s;->g()Lz/q;

    move-result-object v3
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object/from16 v1, p0

    move-object v4, v12

    move-object v5, v13

    move/from16 v16, v6

    move-object v6, v15

    :try_start_2
    invoke-virtual/range {v1 .. v6}, LD/h;->q(ILz/q;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/HashMap;)Ljava/util/HashMap;

    move-result-object v1
    :try_end_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    iget-object v2, v7, LD/h;->R:Ljava/lang/Object;

    monitor-enter v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :try_start_5
    iget-object v2, v7, LD/h;->P:Ljava/util/List;

    invoke-static {v11, v2}, LD/h;->y(Ljava/util/ArrayList;Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v8}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v3, v11}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    invoke-static {v3, v2}, LD/h;->y(Ljava/util/ArrayList;Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lez v3, :cond_3

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Unused effects: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "CameraUseCaseAdapter"

    invoke-static {v3, v2}, LP3/c5;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    invoke-virtual {v14}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lx/X;

    iget-object v4, v7, LD/h;->I:Lz/s;

    invoke-virtual {v3, v4}, Lx/X;->w(Lz/s;)V

    goto :goto_1

    :catchall_0
    move-exception v0

    goto/16 :goto_7

    :cond_4
    iget-object v2, v7, LD/h;->I:Lz/s;

    invoke-interface {v2, v14}, Lz/s;->n(Ljava/util/ArrayList;)V

    invoke-virtual {v14}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_6

    invoke-virtual {v13}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_5
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lx/X;

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lz/f;

    iget-object v5, v4, Lz/f;->d:Lp/b;

    if-eqz v5, :cond_5

    iget-object v6, v3, Lx/X;->l:Lz/Z;

    invoke-static {v4, v6}, LD/h;->w(Lz/f;Lz/Z;)Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-virtual {v3, v5}, Lx/X;->s(Lp/b;)Lz/f;

    move-result-object v4

    iput-object v4, v3, Lx/X;->g:Lz/f;

    goto :goto_2

    :cond_6
    invoke-virtual {v12}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lx/X;

    invoke-virtual {v15, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LD/g;

    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v5, v7, LD/h;->I:Lz/s;

    iget-object v6, v4, LD/g;->a:Lz/g0;

    iget-object v4, v4, LD/g;->b:Lz/g0;

    invoke-virtual {v3, v5, v6, v4}, Lx/X;->a(Lz/s;Lz/g0;Lz/g0;)V

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lz/f;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v3, v4}, Lx/X;->t(Lz/f;)Lz/f;

    move-result-object v4

    iput-object v4, v3, Lx/X;->g:Lz/f;

    goto :goto_3

    :cond_7
    iget-boolean v1, v7, LD/h;->S:Z

    if-eqz v1, :cond_8

    iget-object v1, v7, LD/h;->I:Lz/s;

    invoke-interface {v1, v12}, Lz/s;->o(Ljava/util/ArrayList;)V

    :cond_8
    invoke-virtual {v12}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lx/X;

    invoke-virtual {v2}, Lx/X;->m()V

    goto :goto_4

    :cond_9
    iget-object v1, v7, LD/h;->M:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    iget-object v1, v7, LD/h;->M:Ljava/util/ArrayList;

    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v1, v7, LD/h;->N:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    iget-object v1, v7, LD/h;->N:Ljava/util/ArrayList;

    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iput-object v0, v7, LD/h;->U:Lx/X;

    move-object/from16 v0, v17

    iput-object v0, v7, LD/h;->V:LJ/b;

    monitor-exit v9
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    return-void

    :catchall_1
    move-exception v0

    :try_start_6
    monitor-exit v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :try_start_7
    throw v0

    :catch_0
    move-exception v0

    goto :goto_5

    :catch_1
    move-exception v0

    move/from16 v16, v6

    :goto_5
    if-nez p2, :cond_b

    iget-object v1, v7, LD/h;->R:Ljava/lang/Object;

    monitor-enter v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    :try_start_8
    iget-object v2, v7, LD/h;->Q:Lz/n;

    sget-object v3, Lz/o;->a:Lx/w;

    if-ne v2, v3, :cond_a

    move v6, v10

    goto :goto_6

    :cond_a
    move/from16 v6, v16

    :goto_6
    monitor-exit v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    if-eqz v6, :cond_b

    :try_start_9
    iget-object v1, v7, LD/h;->O:LX3/b;

    iget v1, v1, LX3/b;->I:I

    const/4 v2, 0x2

    if-eq v1, v2, :cond_b

    invoke-virtual {v7, v8, v10}, LD/h;->z(Ljava/util/LinkedHashSet;Z)V

    monitor-exit v9
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    return-void

    :catchall_2
    move-exception v0

    :try_start_a
    monitor-exit v1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    :try_start_b
    throw v0

    :cond_b
    throw v0

    :goto_7
    monitor-exit v9
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    throw v0
.end method
