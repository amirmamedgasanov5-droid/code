.class public final Lq/D;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lq/G;


# instance fields
.field public final synthetic a:Lq/F;


# direct methods
.method public constructor <init>(Lq/F;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq/D;->a:Lq/F;

    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 2

    iget-object v0, p0, Lq/D;->a:Lq/F;

    iget-object v0, v0, Lq/F;->g:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lq/G;

    invoke-interface {v1}, Lq/G;->a()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public final b()V
    .locals 2

    iget-object v0, p0, Lq/D;->a:Lq/F;

    iget-object v0, v0, Lq/F;->g:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lq/G;

    invoke-interface {v1}, Lq/G;->b()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final c(Landroid/hardware/camera2/TotalCaptureResult;)LW3/a;
    .locals 4

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lq/D;->a:Lq/F;

    iget-object v1, v1, Lq/F;->g:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lq/G;

    invoke-interface {v2, p1}, Lq/G;->c(Landroid/hardware/camera2/TotalCaptureResult;)LW3/a;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    new-instance p1, LC/l;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object v0

    const/4 v2, 0x1

    invoke-direct {p1, v1, v2, v0}, LC/l;-><init>(Ljava/util/ArrayList;ZLB/a;)V

    new-instance v0, LD/c;

    const/16 v1, 0xf

    invoke-direct {v0, v1}, LD/c;-><init>(I)V

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object v1

    new-instance v2, Lq3/i;

    const/4 v3, 0x1

    invoke-direct {v2, v3, v0}, Lq3/i;-><init>(ILjava/lang/Object;)V

    invoke-static {p1, v2, v1}, LC/h;->f(LW3/a;LC/a;Ljava/util/concurrent/Executor;)LC/b;

    move-result-object p1

    return-object p1
.end method
