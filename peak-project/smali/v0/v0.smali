.class public final Lv0/v0;
.super Lv0/u;
.source "SourceFile"


# static fields
.field public static final y:LX4/P;

.field public static final z:Ljava/util/concurrent/atomic/AtomicReference;


# instance fields
.field public final a:Lv0/f;

.field public final b:Ljava/lang/Object;

.field public c:LU4/Y;

.field public d:Ljava/lang/Throwable;

.field public final e:Ljava/util/ArrayList;

.field public f:Ljava/lang/Object;

.field public g:LO/M;

.field public final h:Lx0/b;

.field public final i:Ljava/util/ArrayList;

.field public final j:Ljava/util/ArrayList;

.field public final k:LO/L;

.field public final l:Lk/t;

.field public final m:LO/L;

.field public final n:LO/L;

.field public o:Ljava/util/ArrayList;

.field public p:Ljava/util/LinkedHashSet;

.field public q:LU4/g;

.field public r:Lr/l;

.field public s:Z

.field public final t:LX4/P;

.field public final u:LB/d;

.field public final v:LU4/b0;

.field public final w:LB4/i;

.field public final x:Lv0/U;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    sget-object v0, LB0/b;->L:LB0/b;

    invoke-static {v0}, LX4/F;->b(Ljava/lang/Object;)LX4/P;

    move-result-object v0

    sput-object v0, Lv0/v0;->y:LX4/P;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lv0/v0;->z:Ljava/util/concurrent/atomic/AtomicReference;

    return-void
.end method

.method public constructor <init>(LB4/i;)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lv0/f;

    new-instance v1, Lr4/d;

    const/4 v2, 0x1

    invoke-direct {v1, v2, p0}, Lr4/d;-><init>(ILjava/lang/Object;)V

    invoke-direct {v0, v1}, Lv0/f;-><init>(Lr4/d;)V

    iput-object v0, p0, Lv0/v0;->a:Lv0/f;

    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lv0/v0;->b:Ljava/lang/Object;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lv0/v0;->e:Ljava/util/ArrayList;

    new-instance v1, LO/M;

    invoke-direct {v1}, LO/M;-><init>()V

    iput-object v1, p0, Lv0/v0;->g:LO/M;

    new-instance v1, Lx0/b;

    const/16 v2, 0x10

    new-array v2, v2, [Lv0/x;

    invoke-direct {v1, v2}, Lx0/b;-><init>([Ljava/lang/Object;)V

    iput-object v1, p0, Lv0/v0;->h:Lx0/b;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lv0/v0;->i:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lv0/v0;->j:Ljava/util/ArrayList;

    new-instance v1, LO/L;

    invoke-direct {v1}, LO/L;-><init>()V

    iput-object v1, p0, Lv0/v0;->k:LO/L;

    new-instance v1, Lk/t;

    const/16 v2, 0x17

    invoke-direct {v1, v2}, Lk/t;-><init>(I)V

    iput-object v1, p0, Lv0/v0;->l:Lk/t;

    new-instance v1, LO/L;

    invoke-direct {v1}, LO/L;-><init>()V

    iput-object v1, p0, Lv0/v0;->m:LO/L;

    new-instance v1, LO/L;

    invoke-direct {v1}, LO/L;-><init>()V

    iput-object v1, p0, Lv0/v0;->n:LO/L;

    sget-object v1, Lv0/q0;->K:Lv0/q0;

    invoke-static {v1}, LX4/F;->b(Ljava/lang/Object;)LX4/P;

    move-result-object v1

    iput-object v1, p0, Lv0/v0;->t:LX4/P;

    new-instance v1, LB/d;

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, LB/d;-><init>(IB)V

    iput-object v1, p0, Lv0/v0;->u:LB/d;

    sget-object v1, LU4/t;->J:LU4/t;

    invoke-interface {p1, v1}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object v1

    check-cast v1, LU4/Y;

    new-instance v2, LU4/b0;

    invoke-direct {v2, v1}, LU4/b0;-><init>(LU4/Y;)V

    new-instance v1, Lf0/a;

    const/16 v3, 0x9

    invoke-direct {v1, v3, p0}, Lf0/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v2, v1}, LU4/h0;->p(LK4/c;)LU4/G;

    iput-object v2, p0, Lv0/v0;->v:LU4/b0;

    invoke-interface {p1, v0}, LB4/i;->u(LB4/i;)LB4/i;

    move-result-object p1

    invoke-interface {p1, v2}, LB4/i;->u(LB4/i;)LB4/i;

    move-result-object p1

    iput-object p1, p0, Lv0/v0;->w:LB4/i;

    new-instance p1, Lv0/U;

    const/16 v0, 0x8

    invoke-direct {p1, v0}, Lv0/U;-><init>(I)V

    iput-object p1, p0, Lv0/v0;->x:Lv0/U;

    return-void
.end method

.method public static final B(Ljava/util/ArrayList;Lv0/v0;Lv0/x;)V
    .locals 3

    invoke-virtual {p0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p1, Lv0/v0;->b:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object p1, p1, Lv0/v0;->j:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lv0/X;

    const/4 v2, 0x0

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, p2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-interface {p1}, Ljava/util/Iterator;->remove()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :cond_1
    monitor-exit v0

    return-void

    :goto_1
    monitor-exit v0

    throw p0
.end method

.method public static synthetic F(Lv0/v0;Ljava/lang/Throwable;ZI)V
    .locals 0

    and-int/lit8 p3, p3, 0x4

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    :cond_0
    const/4 p3, 0x0

    invoke-virtual {p0, p1, p3, p2}, Lv0/v0;->E(Ljava/lang/Throwable;Lv0/x;Z)V

    return-void
.end method

.method public static u(LF0/d;)V
    .locals 2

    :try_start_0
    invoke-virtual {p0}, LF0/d;->w()LF0/w;

    move-result-object v0

    instance-of v0, v0, LF0/j;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    invoke-virtual {p0}, LF0/d;->c()V

    return-void

    :cond_0
    :try_start_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Unsupported concurrent change during composition. A state object was modified by composition as well as being modified outside composition."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v0

    invoke-virtual {p0}, LF0/d;->c()V

    throw v0
.end method


# virtual methods
.method public final A(Lv0/x;)V
    .locals 6

    iget-object v0, p0, Lv0/v0;->b:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lv0/v0;->j:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lv0/X;

    const/4 v5, 0x0

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v5, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v4, :cond_1

    monitor-exit v0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0, p0, p1}, Lv0/v0;->B(Ljava/util/ArrayList;Lv0/v0;Lv0/x;)V

    :goto_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lv0/v0;->C(Ljava/util/List;LO/M;)Ljava/util/List;

    invoke-static {v0, p0, p1}, Lv0/v0;->B(Ljava/util/ArrayList;Lv0/v0;Lv0/x;)V

    goto :goto_1

    :cond_0
    return-void

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_2

    :cond_2
    monitor-exit v0

    return-void

    :goto_2
    monitor-exit v0

    throw p1
.end method

.method public final C(Ljava/util/List;LO/M;)Ljava/util/List;
    .locals 17

    move-object/from16 v1, p0

    new-instance v0, Ljava/util/HashMap;

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v0, v2}, Ljava/util/HashMap;-><init>(I)V

    invoke-interface/range {p1 .. p1}, Ljava/util/Collection;->size()I

    move-result v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_1

    move-object/from16 v5, p1

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Lv0/X;

    const/4 v8, 0x0

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-nez v7, :cond_0

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0, v8, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    check-cast v7, Ljava/util/ArrayList;

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_11

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lv0/x;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    iget-object v6, v5, Lv0/x;->d0:Lv0/r;

    iget-boolean v6, v6, Lv0/r;->F:Z

    if-eqz v6, :cond_2

    const-string v6, "Check failed"

    invoke-static {v6}, Lv0/s;->c(Ljava/lang/String;)V

    :cond_2
    new-instance v6, Lf0/a;

    const/16 v7, 0x8

    invoke-direct {v6, v7, v5}, Lf0/a;-><init>(ILjava/lang/Object;)V

    new-instance v7, LZ2/d;

    const/16 v8, 0x9

    move-object/from16 v9, p2

    invoke-direct {v7, v5, v8, v9}, LZ2/d;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {}, LF0/q;->k()LF0/h;

    move-result-object v8

    instance-of v10, v8, LF0/d;

    const/4 v11, 0x0

    if-eqz v10, :cond_3

    check-cast v8, LF0/d;

    goto :goto_2

    :cond_3
    move-object v8, v11

    :goto_2
    if-eqz v8, :cond_10

    invoke-virtual {v8, v6, v7}, LF0/d;->C(LK4/c;LK4/c;)LF0/d;

    move-result-object v6

    if-eqz v6, :cond_10

    :try_start_0
    invoke-virtual {v6}, LF0/h;->j()LF0/h;

    move-result-object v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    :try_start_1
    iget-object v8, v1, Lv0/v0;->b:Ljava/lang/Object;

    monitor-enter v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    new-instance v10, Ljava/util/ArrayList;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v12

    invoke-direct {v10, v12}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v4}, Ljava/util/Collection;->size()I

    move-result v12

    const/4 v13, 0x0

    :goto_3
    if-ge v13, v12, :cond_4

    invoke-interface {v4, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lv0/X;

    iget-object v15, v1, Lv0/v0;->k:LO/L;

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v15}, Lx0/a;->a(LO/L;)Ljava/lang/Object;

    move-result-object v15

    move-object/from16 v16, v15

    check-cast v16, Lv0/X;

    new-instance v3, Lx4/f;

    invoke-direct {v3, v14, v15}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v10, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v13, v13, 0x1

    goto :goto_3

    :catchall_0
    move-exception v0

    goto/16 :goto_d

    :cond_4
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    :goto_4
    if-ge v4, v3, :cond_8

    invoke-virtual {v10, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lx4/f;

    iget-object v13, v12, Lx4/f;->J:Ljava/lang/Object;

    if-nez v13, :cond_7

    iget-object v13, v1, Lv0/v0;->l:Lk/t;

    iget-object v12, v12, Lx4/f;->I:Ljava/lang/Object;

    check-cast v12, Lv0/X;

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v12, v13, Lk/t;->J:Ljava/lang/Object;

    check-cast v12, LO/L;

    invoke-virtual {v12, v11}, LO/L;->b(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_7

    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v10, v4}, Ly4/m;->k(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v10}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_5
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lx4/f;

    iget-object v11, v10, Lx4/f;->J:Ljava/lang/Object;

    if-nez v11, :cond_5

    iget-object v11, v1, Lv0/v0;->l:Lk/t;

    iget-object v12, v10, Lx4/f;->I:Ljava/lang/Object;

    check-cast v12, Lv0/X;

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v12, v11, Lk/t;->J:Ljava/lang/Object;

    check-cast v12, LO/L;

    invoke-static {v12}, Lx0/a;->a(LO/L;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lv0/Z;

    invoke-virtual {v12}, LO/L;->i()Z

    move-result v12

    if-eqz v12, :cond_5

    iget-object v11, v11, Lk/t;->K:Ljava/lang/Object;

    check-cast v11, LO/L;

    invoke-virtual {v11}, LO/L;->a()V

    :cond_5
    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_5

    :cond_6
    move-object v10, v3

    goto :goto_6

    :cond_7
    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    :cond_8
    :goto_6
    :try_start_3
    monitor-exit v8

    invoke-interface {v10}, Ljava/util/Collection;->size()I

    move-result v3

    const/4 v4, 0x0

    :goto_7
    if-ge v4, v3, :cond_f

    invoke-interface {v10, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lx4/f;

    iget-object v8, v8, Lx4/f;->J:Ljava/lang/Object;

    if-nez v8, :cond_9

    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    :cond_9
    invoke-interface {v10}, Ljava/util/Collection;->size()I

    move-result v3

    const/4 v4, 0x0

    :goto_8
    if-ge v4, v3, :cond_f

    invoke-interface {v10, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lx4/f;

    iget-object v8, v8, Lx4/f;->J:Ljava/lang/Object;

    if-eqz v8, :cond_a

    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    :cond_a
    new-instance v3, Ljava/util/ArrayList;

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v10}, Ljava/util/Collection;->size()I

    move-result v4

    const/4 v8, 0x0

    :goto_9
    if-ge v8, v4, :cond_c

    invoke-interface {v10, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lx4/f;

    iget-object v12, v11, Lx4/f;->J:Ljava/lang/Object;

    if-nez v12, :cond_b

    iget-object v11, v11, Lx4/f;->I:Ljava/lang/Object;

    check-cast v11, Lv0/X;

    goto :goto_a

    :catchall_1
    move-exception v0

    goto :goto_e

    :cond_b
    :goto_a
    add-int/lit8 v8, v8, 0x1

    goto :goto_9

    :cond_c
    iget-object v4, v1, Lv0/v0;->b:Ljava/lang/Object;

    monitor-enter v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    iget-object v8, v1, Lv0/v0;->j:Ljava/util/ArrayList;

    invoke-static {v8, v3}, Ly4/q;->m(Ljava/util/ArrayList;Ljava/util/List;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :try_start_5
    monitor-exit v4

    new-instance v3, Ljava/util/ArrayList;

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v10}, Ljava/util/Collection;->size()I

    move-result v4

    const/4 v8, 0x0

    :goto_b
    if-ge v8, v4, :cond_e

    invoke-interface {v10, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    move-object v12, v11

    check-cast v12, Lx4/f;

    iget-object v12, v12, Lx4/f;->J:Ljava/lang/Object;

    if-eqz v12, :cond_d

    invoke-virtual {v3, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_d
    add-int/lit8 v8, v8, 0x1

    goto :goto_b

    :cond_e
    move-object v10, v3

    goto :goto_c

    :catchall_2
    move-exception v0

    monitor-exit v4

    throw v0

    :cond_f
    :goto_c
    invoke-virtual {v5, v10}, Lv0/x;->r(Ljava/util/ArrayList;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :try_start_6
    invoke-static {v7}, LF0/h;->q(LF0/h;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    invoke-static {v6}, Lv0/v0;->u(LF0/d;)V

    goto/16 :goto_1

    :goto_d
    :try_start_7
    monitor-exit v8

    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    :goto_e
    :try_start_8
    invoke-static {v7}, LF0/h;->q(LF0/h;)V

    throw v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    :catchall_3
    move-exception v0

    invoke-static {v6}, Lv0/v0;->u(LF0/d;)V

    throw v0

    :cond_10
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Cannot create a mutable snapshot of an read-only snapshot"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_11
    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Ly4/l;->M(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public final D(Lv0/x;LO/M;)Lv0/x;
    .locals 6

    iget-object v0, p1, Lv0/x;->d0:Lv0/r;

    iget-boolean v0, v0, Lv0/r;->F:Z

    const/4 v1, 0x0

    if-nez v0, :cond_7

    iget v0, p1, Lv0/x;->e0:I

    const/4 v2, 0x3

    if-ne v0, v2, :cond_0

    goto/16 :goto_4

    :cond_0
    iget-object v0, p0, Lv0/v0;->p:Ljava/util/LinkedHashSet;

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-ne v0, v2, :cond_1

    goto/16 :goto_4

    :cond_1
    new-instance v0, Lf0/a;

    const/16 v3, 0x8

    invoke-direct {v0, v3, p1}, Lf0/a;-><init>(ILjava/lang/Object;)V

    new-instance v3, LZ2/d;

    const/16 v4, 0x9

    invoke-direct {v3, p1, v4, p2}, LZ2/d;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {}, LF0/q;->k()LF0/h;

    move-result-object v4

    instance-of v5, v4, LF0/d;

    if-eqz v5, :cond_2

    check-cast v4, LF0/d;

    goto :goto_0

    :cond_2
    move-object v4, v1

    :goto_0
    if-eqz v4, :cond_6

    invoke-virtual {v4, v0, v3}, LF0/d;->C(LK4/c;LK4/c;)LF0/d;

    move-result-object v0

    if-eqz v0, :cond_6

    :try_start_0
    invoke-virtual {v0}, LF0/h;->j()LF0/h;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz p2, :cond_4

    :try_start_1
    invoke-virtual {p2}, LO/M;->h()Z

    move-result v4

    if-ne v4, v2, :cond_4

    new-instance v4, LG0/c;

    const/16 v5, 0x1d

    invoke-direct {v4, p2, v5, p1}, LG0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iget-object p2, p1, Lv0/x;->d0:Lv0/r;

    iget-boolean v5, p2, Lv0/r;->F:Z

    if-eqz v5, :cond_3

    const-string v5, "Preparing a composition while composing is not supported"

    invoke-static {v5}, Lv0/s;->c(Ljava/lang/String;)V

    :cond_3
    iput-boolean v2, p2, Lv0/r;->F:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/4 v2, 0x0

    :try_start_2
    invoke-virtual {v4}, LG0/c;->invoke()Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    iput-boolean v2, p2, Lv0/r;->F:Z

    goto :goto_1

    :catchall_0
    move-exception p1

    iput-boolean v2, p2, Lv0/r;->F:Z

    throw p1

    :catchall_1
    move-exception p1

    goto :goto_3

    :cond_4
    :goto_1
    invoke-virtual {p1}, Lv0/x;->x()Z

    move-result p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    invoke-static {v3}, LF0/h;->q(LF0/h;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    invoke-static {v0}, Lv0/v0;->u(LF0/d;)V

    if-eqz p2, :cond_5

    goto :goto_2

    :cond_5
    move-object p1, v1

    :goto_2
    return-object p1

    :goto_3
    :try_start_5
    invoke-static {v3}, LF0/h;->q(LF0/h;)V

    throw p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    move-exception p1

    invoke-static {v0}, Lv0/v0;->u(LF0/d;)V

    throw p1

    :cond_6
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Cannot create a mutable snapshot of an read-only snapshot"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_7
    :goto_4
    return-object v1
.end method

.method public final E(Ljava/lang/Throwable;Lv0/x;Z)V
    .locals 2

    sget-object p3, Lv0/v0;->z:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    if-eqz p3, :cond_1

    instance-of p3, p1, Lv0/m;

    if-nez p3, :cond_1

    iget-object p3, p0, Lv0/v0;->b:Ljava/lang/Object;

    monitor-enter p3

    :try_start_0
    const-string v0, "Error was captured in composition while live edit was enabled."

    const-string v1, "ComposeInternal"

    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    iget-object v0, p0, Lv0/v0;->i:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lv0/v0;->h:Lx0/b;

    invoke-virtual {v0}, Lx0/b;->h()V

    new-instance v0, LO/M;

    invoke-direct {v0}, LO/M;-><init>()V

    iput-object v0, p0, Lv0/v0;->g:LO/M;

    iget-object v0, p0, Lv0/v0;->j:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lv0/v0;->k:LO/L;

    invoke-virtual {v0}, LO/L;->a()V

    iget-object v0, p0, Lv0/v0;->m:LO/L;

    invoke-virtual {v0}, LO/L;->a()V

    new-instance v0, Lr/l;

    invoke-direct {v0, p1}, Lr/l;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lv0/v0;->r:Lr/l;

    if-eqz p2, :cond_0

    invoke-virtual {p0, p2}, Lv0/v0;->H(Lv0/x;)V

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_0
    :goto_0
    invoke-virtual {p0}, Lv0/v0;->w()LU4/f;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p3

    return-void

    :goto_1
    monitor-exit p3

    throw p1

    :cond_1
    iget-object p2, p0, Lv0/v0;->b:Ljava/lang/Object;

    monitor-enter p2

    :try_start_1
    iget-object p3, p0, Lv0/v0;->r:Lr/l;

    if-nez p3, :cond_2

    new-instance p3, Lr/l;

    invoke-direct {p3, p1}, Lr/l;-><init>(Ljava/lang/Object;)V

    iput-object p3, p0, Lv0/v0;->r:Lr/l;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    monitor-exit p2

    throw p1

    :catchall_1
    move-exception p1

    goto :goto_2

    :cond_2
    :try_start_2
    iget-object p1, p3, Lr/l;->I:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Throwable;

    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :goto_2
    monitor-exit p2

    throw p1
.end method

.method public final G()Z
    .locals 8

    iget-object v0, p0, Lv0/v0;->b:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lv0/v0;->g:LO/M;

    invoke-virtual {v1}, LO/M;->g()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_3

    iget-object v1, p0, Lv0/v0;->h:Lx0/b;

    iget v1, v1, Lx0/b;->K:I

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lv0/v0;->x()Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lv0/v0;->k:LO/L;

    invoke-virtual {v1}, LO/L;->j()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    move v2, v3

    :cond_2
    :goto_0
    monitor-exit v0

    return v2

    :cond_3
    :try_start_1
    invoke-virtual {p0}, Lv0/v0;->z()Ljava/util/List;

    move-result-object v1

    iget-object v4, p0, Lv0/v0;->g:LO/M;

    new-instance v5, Lx0/e;

    invoke-direct {v5, v4}, Lx0/e;-><init>(LO/M;)V

    new-instance v4, LO/M;

    invoke-direct {v4}, LO/M;-><init>()V

    iput-object v4, p0, Lv0/v0;->g:LO/M;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    monitor-exit v0

    :try_start_2
    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v0

    move v4, v3

    :goto_1
    if-ge v4, v0, :cond_4

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lv0/x;

    invoke-virtual {v6, v5}, Lv0/x;->y(Lx0/e;)V

    iget-object v6, p0, Lv0/v0;->t:LX4/P;

    invoke-virtual {v6}, LX4/P;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lv0/q0;

    sget-object v7, Lv0/q0;->J:Lv0/q0;

    invoke-virtual {v6, v7}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-lez v6, :cond_4

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_3

    :cond_4
    iget-object v0, p0, Lv0/v0;->b:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lv0/v0;->w()LU4/f;

    move-result-object v1

    if-nez v1, :cond_8

    iget-object v1, p0, Lv0/v0;->h:Lx0/b;

    iget v1, v1, Lx0/b;->K:I

    if-eqz v1, :cond_5

    goto :goto_2

    :cond_5
    invoke-virtual {p0}, Lv0/v0;->x()Z

    move-result v1

    if-nez v1, :cond_7

    iget-object v1, p0, Lv0/v0;->k:LO/L;

    invoke-virtual {v1}, LO/L;->j()Z

    move-result v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v1, :cond_6

    goto :goto_2

    :cond_6
    move v2, v3

    :cond_7
    :goto_2
    monitor-exit v0

    return v2

    :cond_8
    :try_start_4
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "called outside of runRecomposeAndApplyChanges"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v1

    monitor-exit v0

    throw v1

    :goto_3
    iget-object v1, p0, Lv0/v0;->b:Ljava/lang/Object;

    monitor-enter v1

    :try_start_5
    iget-object v2, p0, Lv0/v0;->g:LO/M;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_9

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v4}, LO/M;->k(Ljava/lang/Object;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_4

    :cond_9
    monitor-exit v1

    throw v0

    :catchall_2
    move-exception v0

    monitor-exit v1

    throw v0

    :catchall_3
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public final H(Lv0/x;)V
    .locals 2

    iget-object v0, p0, Lv0/v0;->o:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lv0/v0;->o:Ljava/util/ArrayList;

    :cond_0
    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-interface {v0, p1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_1
    iget-object v0, p0, Lv0/v0;->e:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x0

    iput-object p1, p0, Lv0/v0;->f:Ljava/lang/Object;

    :cond_2
    return-void
.end method

.method public final a(Lv0/x;LK4/e;)V
    .locals 9

    iget-object v0, p1, Lv0/x;->d0:Lv0/r;

    iget-boolean v0, v0, Lv0/r;->F:Z

    iget-object v1, p0, Lv0/v0;->b:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v2, p0, Lv0/v0;->t:LX4/P;

    invoke-virtual {v2}, LX4/P;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lv0/q0;

    sget-object v3, Lv0/q0;->J:Lv0/q0;

    invoke-virtual {v2, v3}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v2

    const/4 v4, 0x1

    if-lez v2, :cond_0

    invoke-virtual {p0}, Lv0/v0;->z()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    xor-int/2addr v2, v4

    goto :goto_0

    :catchall_0
    move-exception p1

    goto/16 :goto_5

    :cond_0
    move v2, v4

    :goto_0
    monitor-exit v1

    :try_start_1
    new-instance v1, Lf0/a;

    const/16 v5, 0x8

    invoke-direct {v1, v5, p1}, Lf0/a;-><init>(ILjava/lang/Object;)V

    new-instance v5, LZ2/d;

    const/4 v6, 0x0

    const/16 v7, 0x9

    invoke-direct {v5, p1, v7, v6}, LZ2/d;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {}, LF0/q;->k()LF0/h;

    move-result-object v7

    instance-of v8, v7, LF0/d;

    if-eqz v8, :cond_1

    check-cast v7, LF0/d;

    goto :goto_1

    :cond_1
    move-object v7, v6

    :goto_1
    if-eqz v7, :cond_5

    invoke-virtual {v7, v1, v5}, LF0/d;->C(LK4/c;LK4/c;)LF0/d;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    if-eqz v1, :cond_5

    :try_start_2
    invoke-virtual {v1}, LF0/h;->j()LF0/h;

    move-result-object v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_6

    :try_start_3
    invoke-virtual {p1, p2}, Lv0/x;->j(LK4/e;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_5

    :try_start_4
    invoke-static {v5}, LF0/h;->q(LF0/h;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_6

    :try_start_5
    invoke-static {v1}, Lv0/v0;->u(LF0/d;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    iget-object p2, p0, Lv0/v0;->b:Ljava/lang/Object;

    monitor-enter p2

    :try_start_6
    iget-object v1, p0, Lv0/v0;->t:LX4/P;

    invoke-virtual {v1}, LX4/P;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lv0/q0;

    invoke-virtual {v1, v3}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v1

    if-lez v1, :cond_2

    invoke-virtual {p0}, Lv0/v0;->z()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lv0/v0;->e:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iput-object v6, p0, Lv0/v0;->f:Ljava/lang/Object;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    goto :goto_3

    :cond_2
    :goto_2
    monitor-exit p2

    if-nez v0, :cond_3

    invoke-static {}, LF0/q;->k()LF0/h;

    move-result-object p2

    invoke-virtual {p2}, LF0/h;->m()V

    :cond_3
    :try_start_7
    invoke-virtual {p0, p1}, Lv0/v0;->A(Lv0/x;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    :try_start_8
    invoke-virtual {p1}, Lv0/x;->d()V

    invoke-virtual {p1}, Lv0/x;->f()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    if-nez v0, :cond_4

    invoke-static {}, LF0/q;->k()LF0/h;

    move-result-object p1

    invoke-virtual {p1}, LF0/h;->m()V

    :cond_4
    return-void

    :catchall_2
    move-exception p1

    const/4 p2, 0x6

    const/4 v0, 0x0

    invoke-static {p0, p1, v0, p2}, Lv0/v0;->F(Lv0/v0;Ljava/lang/Throwable;ZI)V

    return-void

    :catchall_3
    move-exception p2

    invoke-virtual {p0, p2, p1, v4}, Lv0/v0;->E(Ljava/lang/Throwable;Lv0/x;Z)V

    return-void

    :goto_3
    monitor-exit p2

    throw p1

    :catchall_4
    move-exception p2

    goto :goto_4

    :catchall_5
    move-exception p2

    :try_start_9
    invoke-static {v5}, LF0/h;->q(LF0/h;)V

    throw p2
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    :catchall_6
    move-exception p2

    :try_start_a
    invoke-static {v1}, Lv0/v0;->u(LF0/d;)V

    throw p2

    :cond_5
    new-instance p2, Ljava/lang/IllegalStateException;

    const-string v0, "Cannot create a mutable snapshot of an read-only snapshot"

    invoke-direct {p2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    :goto_4
    if-eqz v2, :cond_6

    iget-object v0, p0, Lv0/v0;->b:Ljava/lang/Object;

    monitor-enter v0

    monitor-exit v0

    :cond_6
    invoke-virtual {p0, p2, p1, v4}, Lv0/v0;->E(Ljava/lang/Throwable;Lv0/x;Z)V

    return-void

    :goto_5
    monitor-exit v1

    throw p1
.end method

.method public final b(Lv0/x;LD/c;LK4/e;)LO/M;
    .locals 3

    iget-object v0, p0, Lv0/v0;->u:LB/d;

    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p1, Lv0/x;->X:LD/c;

    iput-object p2, p1, Lv0/x;->X:LD/c;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-virtual {p0, p1, p3}, Lv0/v0;->a(Lv0/x;LK4/e;)V

    invoke-virtual {v0}, LB/d;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, LO/M;

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    const-string p2, "null cannot be cast to non-null type androidx.collection.ScatterSet<E of androidx.collection.ScatterSetKt.emptyScatterSet>"

    sget-object p3, LO/U;->a:LO/M;

    invoke-static {p3, p2}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object p2, p3

    :goto_0
    :try_start_2
    iput-object v2, p1, Lv0/x;->X:LD/c;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    invoke-virtual {v0, v1}, LB/d;->B(Ljava/lang/Object;)V

    return-object p2

    :catchall_0
    move-exception p2

    :try_start_3
    iput-object v2, p1, Lv0/x;->X:LD/c;

    throw p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception p1

    invoke-virtual {v0, v1}, LB/d;->B(Ljava/lang/Object;)V

    throw p1
.end method

.method public final d()Z
    .locals 1

    sget-object v0, Lv0/v0;->z:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public final e()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final f()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final g()J
    .locals 2

    const/16 v0, 0x3e8

    int-to-long v0, v0

    return-wide v0
.end method

.method public final h()Lv0/t;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public final j()LB4/i;
    .locals 1

    iget-object v0, p0, Lv0/v0;->w:LB4/i;

    return-object v0
.end method

.method public final k(Lv0/x;)V
    .locals 2

    iget-object v0, p0, Lv0/v0;->b:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lv0/v0;->h:Lx0/b;

    invoke-virtual {v1, p1}, Lx0/b;->i(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lv0/v0;->h:Lx0/b;

    invoke-virtual {v1, p1}, Lx0/b;->b(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lv0/v0;->w()LU4/f;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_0
    const/4 p1, 0x0

    :goto_0
    monitor-exit v0

    if-eqz p1, :cond_1

    sget-object v0, Lx4/n;->a:Lx4/n;

    check-cast p1, LU4/g;

    invoke-virtual {p1, v0}, LU4/g;->y(Ljava/lang/Object;)V

    :cond_1
    return-void

    :goto_1
    monitor-exit v0

    throw p1
.end method

.method public final l(Lv0/X;)Lv0/W;
    .locals 2

    iget-object v0, p0, Lv0/v0;->b:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lv0/v0;->m:LO/L;

    invoke-virtual {v1, p1}, LO/L;->k(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lv0/W;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit v0

    throw p1
.end method

.method public final m(Lv0/x;LD/c;LO/M;)LO/M;
    .locals 3

    iget-object v0, p0, Lv0/v0;->u:LB/d;

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Lv0/v0;->G()Z

    new-instance v2, Lx0/e;

    invoke-direct {v2, p3}, Lx0/e;-><init>(LO/M;)V

    invoke-virtual {p1, v2}, Lv0/x;->y(Lx0/e;)V

    iget-object p3, p1, Lv0/x;->X:LD/c;

    iput-object p2, p1, Lv0/x;->X:LD/c;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-virtual {p0, p1, v1}, Lv0/v0;->D(Lv0/x;LO/M;)Lv0/x;

    move-result-object p2

    if-eqz p2, :cond_0

    invoke-virtual {p0, p1}, Lv0/v0;->A(Lv0/x;)V

    invoke-virtual {p2}, Lv0/x;->d()V

    invoke-virtual {p2}, Lv0/x;->f()V

    goto :goto_0

    :catchall_0
    move-exception p2

    goto :goto_2

    :cond_0
    :goto_0
    invoke-virtual {v0}, LB/d;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, LO/M;

    if-eqz p2, :cond_1

    goto :goto_1

    :cond_1
    const-string p2, "null cannot be cast to non-null type androidx.collection.ScatterSet<E of androidx.collection.ScatterSetKt.emptyScatterSet>"

    sget-object v2, LO/U;->a:LO/M;

    invoke-static {v2, p2}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object p2, v2

    :goto_1
    :try_start_2
    iput-object p3, p1, Lv0/x;->X:LD/c;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    invoke-virtual {v0, v1}, LB/d;->B(Ljava/lang/Object;)V

    return-object p2

    :goto_2
    :try_start_3
    iput-object p3, p1, Lv0/x;->X:LD/c;

    throw p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception p1

    invoke-virtual {v0, v1}, LB/d;->B(Ljava/lang/Object;)V

    throw p1
.end method

.method public final n(Ljava/util/Set;)V
    .locals 0

    return-void
.end method

.method public final p(Lv0/p0;)V
    .locals 2

    iget-object v0, p0, Lv0/v0;->u:LB/d;

    invoke-virtual {v0}, LB/d;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LO/M;

    if-nez v1, :cond_0

    sget-object v1, LO/U;->a:LO/M;

    new-instance v1, LO/M;

    invoke-direct {v1}, LO/M;-><init>()V

    invoke-virtual {v0, v1}, LB/d;->B(Ljava/lang/Object;)V

    :cond_0
    invoke-virtual {v1, p1}, LO/M;->a(Ljava/lang/Object;)Z

    return-void
.end method

.method public final q(Lv0/x;)V
    .locals 2

    iget-object v0, p0, Lv0/v0;->b:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lv0/v0;->p:Ljava/util/LinkedHashSet;

    if-nez v1, :cond_0

    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v1, p0, Lv0/v0;->p:Ljava/util/LinkedHashSet;

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_0
    :goto_0
    invoke-interface {v1, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :goto_1
    monitor-exit v0

    throw p1
.end method

.method public final t(Lv0/x;)V
    .locals 2

    iget-object v0, p0, Lv0/v0;->b:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lv0/v0;->e:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    iput-object v1, p0, Lv0/v0;->f:Ljava/lang/Object;

    :cond_0
    iget-object v1, p0, Lv0/v0;->h:Lx0/b;

    invoke-virtual {v1, p1}, Lx0/b;->k(Ljava/lang/Object;)Z

    iget-object v1, p0, Lv0/v0;->i:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0

    throw p1
.end method

.method public final v()V
    .locals 4

    iget-object v0, p0, Lv0/v0;->b:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lv0/v0;->t:LX4/P;

    invoke-virtual {v1}, LX4/P;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lv0/q0;

    sget-object v2, Lv0/q0;->M:Lv0/q0;

    invoke-virtual {v1, v2}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v1

    const/4 v2, 0x0

    if-ltz v1, :cond_0

    iget-object v1, p0, Lv0/v0;->t:LX4/P;

    sget-object v3, Lv0/q0;->J:Lv0/q0;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, LX4/P;->j(Ljava/lang/Object;Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    :cond_0
    :goto_0
    monitor-exit v0

    iget-object v0, p0, Lv0/v0;->v:LU4/b0;

    invoke-virtual {v0, v2}, LU4/h0;->c(Ljava/util/concurrent/CancellationException;)V

    return-void

    :goto_1
    monitor-exit v0

    throw v1
.end method

.method public final w()LU4/f;
    .locals 8

    iget-object v0, p0, Lv0/v0;->t:LX4/P;

    invoke-virtual {v0}, LX4/P;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lv0/q0;

    sget-object v2, Lv0/q0;->J:Lv0/q0;

    invoke-virtual {v1, v2}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v1

    iget-object v2, p0, Lv0/v0;->j:Ljava/util/ArrayList;

    iget-object v3, p0, Lv0/v0;->i:Ljava/util/ArrayList;

    iget-object v4, p0, Lv0/v0;->h:Lx0/b;

    const/4 v5, 0x0

    if-gtz v1, :cond_2

    invoke-virtual {p0}, Lv0/v0;->z()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lv0/x;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lv0/v0;->e:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    sget-object v0, Ly4/s;->I:Ly4/s;

    iput-object v0, p0, Lv0/v0;->f:Ljava/lang/Object;

    new-instance v0, LO/M;

    invoke-direct {v0}, LO/M;-><init>()V

    iput-object v0, p0, Lv0/v0;->g:LO/M;

    invoke-virtual {v4}, Lx0/b;->h()V

    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    iput-object v5, p0, Lv0/v0;->o:Ljava/util/ArrayList;

    iget-object v0, p0, Lv0/v0;->q:LU4/g;

    if-eqz v0, :cond_1

    invoke-virtual {v0, v5}, LU4/g;->H(Ljava/lang/Throwable;)Z

    :cond_1
    iput-object v5, p0, Lv0/v0;->q:LU4/g;

    iput-object v5, p0, Lv0/v0;->r:Lr/l;

    return-object v5

    :cond_2
    iget-object v1, p0, Lv0/v0;->r:Lr/l;

    sget-object v6, Lv0/q0;->N:Lv0/q0;

    sget-object v7, Lv0/q0;->K:Lv0/q0;

    if-eqz v1, :cond_3

    goto :goto_2

    :cond_3
    iget-object v1, p0, Lv0/v0;->c:LU4/Y;

    if-nez v1, :cond_4

    new-instance v1, LO/M;

    invoke-direct {v1}, LO/M;-><init>()V

    iput-object v1, p0, Lv0/v0;->g:LO/M;

    invoke-virtual {v4}, Lx0/b;->h()V

    invoke-virtual {p0}, Lv0/v0;->x()Z

    move-result v1

    if-eqz v1, :cond_8

    sget-object v7, Lv0/q0;->L:Lv0/q0;

    goto :goto_2

    :cond_4
    iget v1, v4, Lx0/b;->K:I

    if-eqz v1, :cond_5

    goto :goto_1

    :cond_5
    iget-object v1, p0, Lv0/v0;->g:LO/M;

    invoke-virtual {v1}, LO/M;->h()Z

    move-result v1

    if-nez v1, :cond_7

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-virtual {p0}, Lv0/v0;->x()Z

    move-result v1

    if-nez v1, :cond_7

    iget-object v1, p0, Lv0/v0;->k:LO/L;

    invoke-virtual {v1}, LO/L;->j()Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_1

    :cond_6
    sget-object v7, Lv0/q0;->M:Lv0/q0;

    goto :goto_2

    :cond_7
    :goto_1
    move-object v7, v6

    :cond_8
    :goto_2
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0, v5, v7}, LX4/P;->j(Ljava/lang/Object;Ljava/lang/Object;)Z

    if-ne v7, v6, :cond_9

    iget-object v0, p0, Lv0/v0;->q:LU4/g;

    iput-object v5, p0, Lv0/v0;->q:LU4/g;

    move-object v5, v0

    :cond_9
    return-object v5
.end method

.method public final x()Z
    .locals 2

    iget-boolean v0, p0, Lv0/v0;->s:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lv0/v0;->a:Lv0/f;

    iget-object v0, v0, Lv0/f;->L:LD0/a;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    const v1, 0x7ffffff

    and-int/2addr v0, v1

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final y()Z
    .locals 2

    iget-object v0, p0, Lv0/v0;->b:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lv0/v0;->g:LO/M;

    invoke-virtual {v1}, LO/M;->h()Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lv0/v0;->h:Lx0/b;

    iget v1, v1, Lx0/b;->K:I

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lv0/v0;->x()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    goto :goto_1

    :catchall_0
    move-exception v1

    goto :goto_2

    :cond_2
    :goto_0
    const/4 v1, 0x1

    :goto_1
    monitor-exit v0

    return v1

    :goto_2
    monitor-exit v0

    throw v1
.end method

.method public final z()Ljava/util/List;
    .locals 2

    iget-object v0, p0, Lv0/v0;->f:Ljava/lang/Object;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    iget-object v0, p0, Lv0/v0;->e:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object v0, Ly4/s;->I:Ly4/s;

    goto :goto_0

    :cond_1
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object v0, v1

    :goto_0
    iput-object v0, p0, Lv0/v0;->f:Ljava/lang/Object;

    return-object v0
.end method
