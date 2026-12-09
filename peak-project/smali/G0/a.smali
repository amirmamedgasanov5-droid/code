.class public abstract LG0/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lz/p;


# instance fields
.field public I:Ljava/lang/Object;


# direct methods
.method public constructor <init>(I)V
    .locals 0

    packed-switch p1, :pswitch_data_0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, LG0/a;->I:Ljava/lang/Object;

    return-void

    .line 5
    :pswitch_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, LG0/a;->I:Ljava/lang/Object;

    return-void

    .line 6
    :pswitch_1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p1

    iput-object p1, p0, LG0/a;->I:Ljava/lang/Object;

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public constructor <init>(Lz/p;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, LG0/a;->I:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public a()Landroid/graphics/RenderEffect;
    .locals 1

    iget-object v0, p0, LG0/a;->I:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/RenderEffect;

    if-nez v0, :cond_0

    invoke-virtual {p0}, LG0/a;->h()Landroid/graphics/RenderEffect;

    move-result-object v0

    iput-object v0, p0, LG0/a;->I:Ljava/lang/Object;

    :cond_0
    return-object v0
.end method

.method public b()Lz/A;
    .locals 1

    iget-object v0, p0, LG0/a;->I:Ljava/lang/Object;

    check-cast v0, Lz/p;

    invoke-interface {v0}, Lz/p;->b()Lz/A;

    move-result-object v0

    return-object v0
.end method

.method public c()Landroid/graphics/Rect;
    .locals 1

    iget-object v0, p0, LG0/a;->I:Ljava/lang/Object;

    check-cast v0, Lz/p;

    invoke-interface {v0}, Lz/p;->c()Landroid/graphics/Rect;

    move-result-object v0

    return-object v0
.end method

.method public d(I)V
    .locals 1

    iget-object v0, p0, LG0/a;->I:Ljava/lang/Object;

    check-cast v0, Lz/p;

    invoke-interface {v0, p1}, Lz/p;->d(I)V

    return-void
.end method

.method public e(I)LW3/a;
    .locals 1

    iget-object v0, p0, LG0/a;->I:Ljava/lang/Object;

    check-cast v0, Lz/p;

    invoke-interface {v0, p1}, Lz/p;->e(I)LW3/a;

    move-result-object p1

    return-object p1
.end method

.method public abstract f(Ljava/lang/Object;)Ljava/lang/Object;
.end method

.method public g(Lz/W;)V
    .locals 1

    iget-object v0, p0, LG0/a;->I:Ljava/lang/Object;

    check-cast v0, Lz/p;

    invoke-interface {v0, p1}, Lz/p;->g(Lz/W;)V

    return-void
.end method

.method public abstract h()Landroid/graphics/RenderEffect;
.end method

.method public i(Lv0/M;Ljava/lang/Object;)Z
    .locals 6

    iget-object p1, p1, Lv0/M;->a:Ljava/util/ArrayList;

    const/4 v0, 0x1

    if-nez p1, :cond_0

    return v0

    :cond_0
    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_4

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    instance-of v5, v4, Lv0/a;

    if-eqz v5, :cond_1

    invoke-static {v4, p2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    return v0

    :cond_1
    instance-of v5, v4, Lv0/M;

    if-eqz v5, :cond_3

    check-cast v4, Lv0/M;

    invoke-virtual {p0, v4, p2}, LG0/a;->i(Lv0/M;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    return v0

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Unexpected child source info "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4
    return v2
.end method

.method public j(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    iget-object v0, p0, LG0/a;->I:Ljava/lang/Object;

    check-cast v0, Ljava/util/HashMap;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, LG0/a;->I:Ljava/lang/Object;

    check-cast v1, Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, LG0/a;->I:Ljava/lang/Object;

    check-cast v1, Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    monitor-exit v0

    return-object p1

    :catchall_0
    move-exception p1

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, LG0/a;->f(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iget-object v2, p0, LG0/a;->I:Ljava/lang/Object;

    check-cast v2, Ljava/util/HashMap;

    invoke-virtual {v2, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v0

    return-object v1

    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public k(Ljava/util/ArrayList;II)LW3/a;
    .locals 1

    iget-object v0, p0, LG0/a;->I:Ljava/lang/Object;

    check-cast v0, Lz/p;

    invoke-interface {v0, p1, p2, p3}, Lz/p;->k(Ljava/util/ArrayList;II)LW3/a;

    move-result-object p1

    return-object p1
.end method

.method public l()V
    .locals 1

    iget-object v0, p0, LG0/a;->I:Ljava/lang/Object;

    check-cast v0, Lz/p;

    invoke-interface {v0}, Lz/p;->l()V

    return-void
.end method

.method public m(Lo4/h;)LW3/a;
    .locals 1

    iget-object v0, p0, LG0/a;->I:Ljava/lang/Object;

    check-cast v0, Lz/p;

    invoke-interface {v0, p1}, Lz/p;->m(Lo4/h;)LW3/a;

    move-result-object p1

    return-object p1
.end method

.method public n(Lz/A;)V
    .locals 1

    iget-object v0, p0, LG0/a;->I:Ljava/lang/Object;

    check-cast v0, Lz/p;

    invoke-interface {v0, p1}, Lz/p;->n(Lz/A;)V

    return-void
.end method

.method public abstract o()Ljava/lang/Object;
.end method

.method public p(Lv0/M;Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public abstract q(Ljava/lang/Object;)V
.end method

.method public abstract r(LR/x0;)V
.end method

.method public abstract s()V
.end method
