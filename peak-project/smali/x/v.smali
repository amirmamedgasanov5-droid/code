.class public abstract Lx/v;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lx/B;


# instance fields
.field public final I:Ljava/lang/Object;

.field public final J:Lx/B;

.field public final K:Ljava/util/HashSet;


# direct methods
.method public constructor <init>(Lx/B;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lx/v;->I:Ljava/lang/Object;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lx/v;->K:Ljava/util/HashSet;

    iput-object p1, p0, Lx/v;->J:Lx/B;

    return-void
.end method


# virtual methods
.method public a()I
    .locals 1

    iget-object v0, p0, Lx/v;->J:Lx/B;

    invoke-interface {v0}, Lx/B;->a()I

    move-result v0

    return v0
.end method

.method public b()I
    .locals 1

    iget-object v0, p0, Lx/v;->J:Lx/B;

    invoke-interface {v0}, Lx/B;->b()I

    move-result v0

    return v0
.end method

.method public close()V
    .locals 3

    iget-object v0, p0, Lx/v;->J:Lx/B;

    invoke-interface {v0}, Ljava/lang/AutoCloseable;->close()V

    iget-object v0, p0, Lx/v;->I:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    new-instance v1, Ljava/util/HashSet;

    iget-object v2, p0, Lx/v;->K:Ljava/util/HashSet;

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lx/u;

    invoke-interface {v1, p0}, Lx/u;->h(Lx/v;)V

    goto :goto_0

    :cond_0
    return-void

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public final e()[Lq/p;
    .locals 1

    iget-object v0, p0, Lx/v;->J:Lx/B;

    invoke-interface {v0}, Lx/B;->e()[Lq/p;

    move-result-object v0

    return-object v0
.end method

.method public j()Lx/A;
    .locals 1

    iget-object v0, p0, Lx/v;->J:Lx/B;

    invoke-interface {v0}, Lx/B;->j()Lx/A;

    move-result-object v0

    return-object v0
.end method

.method public final v()Landroid/media/Image;
    .locals 1

    iget-object v0, p0, Lx/v;->J:Lx/B;

    invoke-interface {v0}, Lx/B;->v()Landroid/media/Image;

    move-result-object v0

    return-object v0
.end method

.method public final w()I
    .locals 1

    iget-object v0, p0, Lx/v;->J:Lx/B;

    invoke-interface {v0}, Lx/B;->w()I

    move-result v0

    return v0
.end method
