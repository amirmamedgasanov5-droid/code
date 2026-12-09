.class public final LJ/e;
.super Lz/i;
.source "SourceFile"


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, LJ/e;->a:I

    iput-object p2, p0, LJ/e;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final b(Lz/m;)V
    .locals 8

    iget v0, p0, LJ/e;->a:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LJ/e;->b:Ljava/lang/Object;

    check-cast v0, Lx/E;

    iget-object v1, v0, Lx/E;->I:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-boolean v2, v0, Lx/E;->M:Z

    if-eqz v2, :cond_0

    monitor-exit v1

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_0
    iget-object v2, v0, Lx/E;->Q:Landroid/util/LongSparseArray;

    invoke-interface {p1}, Lz/m;->c()J

    move-result-wide v3

    new-instance v5, LD/b;

    invoke-direct {v5, p1}, LD/b;-><init>(Lz/m;)V

    invoke-virtual {v2, v3, v4, v5}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    invoke-virtual {v0}, Lx/E;->n()V

    monitor-exit v1

    :goto_0
    return-void

    :goto_1
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :pswitch_0
    iget-object v0, p0, LJ/e;->b:Ljava/lang/Object;

    check-cast v0, LJ/f;

    iget-object v0, v0, LJ/f;->I:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lx/X;

    iget-object v1, v1, Lx/X;->l:Lz/Z;

    iget-object v2, v1, Lz/Z;->f:Lz/x;

    iget-object v2, v2, Lz/x;->e:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lz/i;

    new-instance v4, LJ/g;

    iget-object v5, v1, Lz/Z;->f:Lz/x;

    iget-object v5, v5, Lz/x;->g:Lz/d0;

    const-wide/16 v6, -0x1

    invoke-direct {v4, p1, v5, v6, v7}, LJ/g;-><init>(Lz/m;Lz/d0;J)V

    invoke-virtual {v3, v4}, Lz/i;->b(Lz/m;)V

    goto :goto_2

    :cond_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
