.class public final Ly/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LC/c;
.implements Lz/I;


# instance fields
.field public final synthetic I:I

.field public J:Ljava/lang/Object;

.field public K:Ljava/lang/Object;


# direct methods
.method public constructor <init>(I)V
    .locals 0

    iput p1, p0, Ly/h;->I:I

    packed-switch p1, :pswitch_data_0

    :pswitch_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void

    .line 5
    :pswitch_1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    new-instance p1, Landroidx/lifecycle/E;

    .line 7
    invoke-direct {p1}, Landroidx/lifecycle/C;-><init>()V

    .line 8
    iput-object p1, p0, Ly/h;->J:Ljava/lang/Object;

    .line 9
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Ly/h;->K:Ljava/lang/Object;

    return-void

    .line 10
    :pswitch_2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ly/h;->J:Ljava/lang/Object;

    .line 12
    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p1, p0, Ly/h;->K:Ljava/lang/Object;

    .line 13
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    return-void

    :pswitch_data_0
    .packed-switch 0x5
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public constructor <init>(LI1/i;Ljava/util/concurrent/ScheduledFuture;)V
    .locals 1

    const/4 v0, 0x6

    iput v0, p0, Ly/h;->I:I

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ly/h;->J:Ljava/lang/Object;

    iput-object p2, p0, Ly/h;->K:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(LT3/h;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Ly/h;->I:I

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-object p1, p0, Ly/h;->K:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p2, p0, Ly/h;->I:I

    iput-object p1, p0, Ly/h;->K:Ljava/lang/Object;

    iput-object p3, p0, Ly/h;->J:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const/16 v0, 0x8

    iput v0, p0, Ly/h;->I:I

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Ly/h;->K:Ljava/lang/Object;

    .line 4
    iput-object p1, p0, Ly/h;->J:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public a()I
    .locals 1

    iget-object v0, p0, Ly/h;->K:Ljava/lang/Object;

    check-cast v0, LT3/h;

    invoke-virtual {v0}, LT3/h;->a()I

    move-result v0

    return v0
.end method

.method public b()I
    .locals 1

    iget-object v0, p0, Ly/h;->K:Ljava/lang/Object;

    check-cast v0, LT3/h;

    invoke-virtual {v0}, LT3/h;->b()I

    move-result v0

    return v0
.end method

.method public c()Landroid/view/Surface;
    .locals 1

    iget-object v0, p0, Ly/h;->K:Ljava/lang/Object;

    check-cast v0, LT3/h;

    invoke-virtual {v0}, LT3/h;->c()Landroid/view/Surface;

    move-result-object v0

    return-object v0
.end method

.method public close()V
    .locals 1

    iget-object v0, p0, Ly/h;->K:Ljava/lang/Object;

    check-cast v0, LT3/h;

    invoke-virtual {v0}, LT3/h;->close()V

    return-void
.end method

.method public d()Lx/B;
    .locals 1

    iget-object v0, p0, Ly/h;->K:Ljava/lang/Object;

    check-cast v0, LT3/h;

    invoke-virtual {v0}, LT3/h;->d()Lx/B;

    move-result-object v0

    invoke-virtual {p0, v0}, Ly/h;->h(Lx/B;)Lx/M;

    move-result-object v0

    return-object v0
.end method

.method public e()I
    .locals 1

    iget-object v0, p0, Ly/h;->K:Ljava/lang/Object;

    check-cast v0, LT3/h;

    invoke-virtual {v0}, LT3/h;->e()I

    move-result v0

    return v0
.end method

.method public f()I
    .locals 1

    iget-object v0, p0, Ly/h;->K:Ljava/lang/Object;

    check-cast v0, LT3/h;

    invoke-virtual {v0}, LT3/h;->f()I

    move-result v0

    return v0
.end method

.method public g(Lz/H;Ljava/util/concurrent/Executor;)V
    .locals 2

    new-instance v0, LH/h;

    const/16 v1, 0x9

    invoke-direct {v0, p0, v1, p1}, LH/h;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iget-object p1, p0, Ly/h;->K:Ljava/lang/Object;

    check-cast p1, LT3/h;

    invoke-virtual {p1, v0, p2}, LT3/h;->g(Lz/H;Ljava/util/concurrent/Executor;)V

    return-void
.end method

.method public h(Lx/B;)Lx/M;
    .locals 8

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    iget-object v1, p0, Ly/h;->J:Ljava/lang/Object;

    check-cast v1, Ly/j;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    move v1, v2

    :goto_0
    const-string v3, "Pending request should not be null"

    invoke-static {v3, v1}, LO3/S3;->e(Ljava/lang/String;Z)V

    new-instance v1, Landroid/util/Pair;

    iget-object v3, p0, Ly/h;->J:Ljava/lang/Object;

    check-cast v3, Ly/j;

    iget-object v4, v3, Ly/j;->f:Ljava/lang/String;

    iget-object v3, v3, Ly/j;->g:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-direct {v1, v4, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v2, Lz/d0;->b:Lz/d0;

    new-instance v2, Landroid/util/ArrayMap;

    invoke-direct {v2}, Landroid/util/ArrayMap;-><init>()V

    iget-object v3, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    invoke-virtual {v2, v3, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lz/d0;

    invoke-direct {v1, v2}, Lz/d0;-><init>(Landroid/util/ArrayMap;)V

    iput-object v0, p0, Ly/h;->J:Ljava/lang/Object;

    new-instance v2, Lx/M;

    new-instance v3, Landroid/util/Size;

    invoke-interface {p1}, Lx/B;->a()I

    move-result v4

    invoke-interface {p1}, Lx/B;->b()I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/util/Size;-><init>(II)V

    new-instance v4, LD/b;

    new-instance v5, LJ/g;

    invoke-interface {p1}, Lx/B;->j()Lx/A;

    move-result-object v6

    invoke-interface {v6}, Lx/A;->c()J

    move-result-wide v6

    invoke-direct {v5, v0, v1, v6, v7}, LJ/g;-><init>(Lz/m;Lz/d0;J)V

    invoke-direct {v4, v5}, LD/b;-><init>(Lz/m;)V

    invoke-direct {v2, p1, v3, v4}, Lx/M;-><init>(Lx/B;Landroid/util/Size;Lx/A;)V

    return-object v2
.end method

.method public i()Lx/B;
    .locals 1

    iget-object v0, p0, Ly/h;->K:Ljava/lang/Object;

    check-cast v0, LT3/h;

    invoke-virtual {v0}, LT3/h;->i()Lx/B;

    move-result-object v0

    invoke-virtual {p0, v0}, Ly/h;->h(Lx/B;)Lx/M;

    move-result-object v0

    return-object v0
.end method

.method public j()V
    .locals 1

    iget-object v0, p0, Ly/h;->K:Ljava/lang/Object;

    check-cast v0, LT3/h;

    invoke-virtual {v0}, LT3/h;->j()V

    return-void
.end method

.method public k()Lz/Y;
    .locals 6

    new-instance v0, Lz/Y;

    invoke-direct {v0}, Lz/Y;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget-object v2, p0, Ly/h;->K:Ljava/lang/Object;

    check-cast v2, Ljava/util/LinkedHashMap;

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lz/e0;

    iget-boolean v5, v4, Lz/e0;->c:Z

    if-eqz v5, :cond_0

    iget-object v4, v4, Lz/e0;->a:Lz/Z;

    invoke-virtual {v0, v4}, Lz/Y;->a(Lz/Z;)V

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "All use case: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " for camera: "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ly/h;->J:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UseCaseAttachState"

    invoke-static {v2, v1}, LP3/c5;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public l()Ljava/util/Collection;
    .locals 4

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Ly/h;->K:Ljava/lang/Object;

    check-cast v1, Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lz/e0;

    iget-boolean v3, v3, Lz/e0;->c:Z

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lz/e0;

    iget-object v2, v2, Lz/e0;->a:Lz/Z;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableCollection(Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method public m()Ljava/util/Collection;
    .locals 4

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Ly/h;->K:Ljava/lang/Object;

    check-cast v1, Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lz/e0;

    iget-boolean v3, v3, Lz/e0;->c:Z

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lz/e0;

    iget-object v2, v2, Lz/e0;->b:Lz/g0;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableCollection(Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method public n(Ljava/lang/Throwable;)V
    .locals 4

    iget v0, p0, Ly/h;->I:I

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iget-object v0, p0, Ly/h;->J:Ljava/lang/Object;

    check-cast v0, LI1/i;

    invoke-virtual {v0, p1}, LI1/i;->a(Ljava/lang/Object;)Z

    iget-object p1, p0, Ly/h;->K:Ljava/lang/Object;

    check-cast p1, Ljava/util/concurrent/ScheduledFuture;

    const/4 v0, 0x1

    invoke-interface {p1, v0}, Ljava/util/concurrent/Future;->cancel(Z)Z

    return-void

    :pswitch_1
    iget-object v0, p0, Ly/h;->J:Ljava/lang/Object;

    check-cast v0, Lq/p;

    iget-object v0, v0, Lq/p;->I:Ljava/lang/Object;

    check-cast v0, Ly/l;

    iget-boolean v0, v0, Ly/l;->g:Z

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    instance-of v0, p1, Lx/z;

    iget-object v1, p0, Ly/h;->K:Ljava/lang/Object;

    check-cast v1, Ly/o;

    if-eqz v0, :cond_1

    iget-object v0, v1, Ly/o;->K:LP3/j5;

    check-cast p1, Lx/z;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, LE3/h;->a()V

    iget-object v0, v0, LP3/j5;->N:Ljava/lang/Object;

    check-cast v0, Ly/a;

    iget-object v0, v0, Ly/a;->h:LH/l;

    invoke-virtual {v0, p1}, LH/l;->a(Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    iget-object v0, v1, Ly/o;->K:LP3/j5;

    new-instance v2, Lx/z;

    const-string v3, "Failed to submit capture request"

    invoke-direct {v2, v3, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, LE3/h;->a()V

    iget-object p1, v0, LP3/j5;->N:Ljava/lang/Object;

    check-cast p1, Ly/a;

    iget-object p1, p1, Ly/a;->h:LH/l;

    invoke-virtual {p1, v2}, LH/l;->a(Ljava/lang/Object;)V

    :goto_0
    iget-object p1, v1, Ly/o;->J:Lx/w;

    invoke-virtual {p1}, Lx/w;->j()V

    :goto_1
    return-void

    :pswitch_2
    invoke-static {}, LE3/h;->a()V

    iget-object p1, p0, Ly/h;->K:Ljava/lang/Object;

    check-cast p1, Ly/h;

    iget-object v0, p1, Ly/h;->J:Ljava/lang/Object;

    check-cast v0, Ly/j;

    iget-object v1, p0, Ly/h;->J:Ljava/lang/Object;

    check-cast v1, Ly/j;

    if-ne v1, v0, :cond_2

    const/4 v0, 0x0

    iput-object v0, p1, Ly/h;->J:Ljava/lang/Object;

    :cond_2
    return-void

    :pswitch_3
    invoke-static {}, LE3/h;->a()V

    iget-object p1, p0, Ly/h;->K:Ljava/lang/Object;

    check-cast p1, LK/d;

    iget-object v0, p1, LK/d;->J:Ljava/lang/Object;

    check-cast v0, Ly/j;

    iget-object v1, p0, Ly/h;->J:Ljava/lang/Object;

    check-cast v1, Ly/j;

    if-ne v1, v0, :cond_3

    const/4 v0, 0x0

    iput-object v0, p1, LK/d;->J:Ljava/lang/Object;

    :cond_3
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public o()Ljava/util/LinkedHashSet;
    .locals 3

    iget-object v0, p0, Ly/h;->J:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    new-instance v1, Ljava/util/LinkedHashSet;

    iget-object v2, p0, Ly/h;->K:Ljava/lang/Object;

    check-cast v2, Ljava/util/LinkedHashMap;

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public onSuccess(Ljava/lang/Object;)V
    .locals 1

    iget v0, p0, Ly/h;->I:I

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    check-cast p1, Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-object p1, p0, Ly/h;->J:Ljava/lang/Object;

    check-cast p1, LI1/i;

    invoke-virtual {p1, v0}, LI1/i;->a(Ljava/lang/Object;)Z

    iget-object p1, p0, Ly/h;->K:Ljava/lang/Object;

    check-cast p1, Ljava/util/concurrent/ScheduledFuture;

    const/4 v0, 0x1

    invoke-interface {p1, v0}, Ljava/util/concurrent/Future;->cancel(Z)Z

    return-void

    :pswitch_1
    check-cast p1, Ljava/lang/Void;

    iget-object p1, p0, Ly/h;->K:Ljava/lang/Object;

    check-cast p1, Ly/o;

    iget-object p1, p1, Ly/o;->J:Lx/w;

    invoke-virtual {p1}, Lx/w;->j()V

    return-void

    :pswitch_2
    check-cast p1, Ljava/lang/Void;

    return-void

    :pswitch_3
    check-cast p1, Ljava/lang/Void;

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public p(LO3/i3;)V
    .locals 6

    iget-object v0, p0, Ly/h;->J:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Ljava/util/LinkedHashSet;

    iget-object v2, p1, LO3/i3;->e:Ljava/io/Serializable;

    check-cast v2, Ljava/util/ArrayList;

    invoke-direct {v1, v2}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v3, "CameraRepository"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Added camera: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, LP3/c5;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v3, p0, Ly/h;->K:Ljava/lang/Object;

    check-cast v3, Ljava/util/LinkedHashMap;

    invoke-virtual {p1, v2}, LO3/i3;->a(Ljava/lang/String;)Lq/t;

    move-result-object v4

    invoke-interface {v3, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Lx/n; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_2

    :catch_0
    move-exception p1

    goto :goto_1

    :cond_0
    :try_start_1
    monitor-exit v0

    return-void

    :goto_1
    new-instance v1, Lx/D;

    invoke-direct {v1, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :goto_2
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public q(Ljava/lang/String;)Z
    .locals 2

    iget-object v0, p0, Ly/h;->K:Ljava/lang/Object;

    check-cast v0, Ljava/util/LinkedHashMap;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lz/e0;

    iget-boolean p1, p1, Lz/e0;->c:Z

    return p1
.end method

.method public r(Ljava/lang/String;Lz/Z;Lz/g0;)V
    .locals 2

    iget-object v0, p0, Ly/h;->K:Ljava/lang/Object;

    check-cast v0, Ljava/util/LinkedHashMap;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    new-instance v1, Lz/e0;

    invoke-direct {v1, p2, p3}, Lz/e0;-><init>(Lz/Z;Lz/g0;)V

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lz/e0;

    iget-boolean p3, p2, Lz/e0;->c:Z

    iput-boolean p3, v1, Lz/e0;->c:Z

    iget-boolean p2, p2, Lz/e0;->d:Z

    iput-boolean p2, v1, Lz/e0;->d:Z

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
