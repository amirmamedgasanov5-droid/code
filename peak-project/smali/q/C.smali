.class public final synthetic Lq/C;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LC/a;


# instance fields
.field public final synthetic I:Lq/F;

.field public final synthetic J:Ljava/util/ArrayList;

.field public final synthetic K:I


# direct methods
.method public synthetic constructor <init>(Lq/F;Ljava/util/ArrayList;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq/C;->I:Lq/F;

    iput-object p2, p0, Lq/C;->J:Ljava/util/ArrayList;

    iput p3, p0, Lq/C;->K:I

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)LW3/a;
    .locals 11

    check-cast p1, Landroid/hardware/camera2/TotalCaptureResult;

    iget-object p1, p0, Lq/C;->I:Lq/F;

    const-string v0, "ZslControlImpl"

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget-object v3, p0, Lq/C;->J:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    iget-object v5, p1, Lq/F;->c:Lq/j;

    if-eqz v4, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lz/x;

    new-instance v6, Lz/w;

    invoke-direct {v6, v4}, Lz/w;-><init>(Lz/x;)V

    const/4 v7, 0x0

    const/4 v8, 0x5

    iget v4, v4, Lz/x;->c:I

    if-ne v4, v8, :cond_0

    iget-object v9, v5, Lq/j;->S:Lq/x0;

    iget-boolean v10, v9, Lq/x0;->d:Z

    if-nez v10, :cond_0

    iget-boolean v10, v9, Lq/x0;->c:Z

    if-nez v10, :cond_0

    :try_start_0
    iget-object v9, v9, Lq/x0;->b:LB/d;

    invoke-virtual {v9}, LB/d;->g()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lx/B;
    :try_end_0
    .catch Ljava/util/NoSuchElementException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    const-string v9, "dequeueImageFromBuffer no such element"

    invoke-static {v0, v9}, LP3/c5;->b(Ljava/lang/String;Ljava/lang/String;)V

    move-object v9, v7

    :goto_1
    if-eqz v9, :cond_0

    iget-object v5, v5, Lq/j;->S:Lq/x0;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v9}, Lx/B;->v()Landroid/media/Image;

    move-result-object v10

    iget-object v5, v5, Lq/x0;->j:Landroid/media/ImageWriter;

    if-eqz v5, :cond_0

    if-eqz v10, :cond_0

    :try_start_1
    invoke-virtual {v5, v10}, Landroid/media/ImageWriter;->queueInputImage(Landroid/media/Image;)V
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_1

    invoke-interface {v9}, Lx/B;->j()Lx/A;

    move-result-object v5

    instance-of v9, v5, LD/b;

    if-eqz v9, :cond_0

    check-cast v5, LD/b;

    iget-object v7, v5, LD/b;->a:Lz/m;

    goto :goto_2

    :catch_1
    move-exception v5

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "enqueueImageToImageWriter throws IllegalStateException = "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, LP3/c5;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_2
    const/4 v5, 0x3

    if-eqz v7, :cond_1

    iput-object v7, v6, Lz/w;->h:Lz/m;

    goto :goto_5

    :cond_1
    iget v7, p1, Lq/F;->a:I

    const/4 v9, -0x1

    if-ne v7, v5, :cond_2

    iget-boolean v7, p1, Lq/F;->e:Z

    if-nez v7, :cond_2

    const/4 v4, 0x4

    goto :goto_4

    :cond_2
    if-eq v4, v9, :cond_4

    if-ne v4, v8, :cond_3

    goto :goto_3

    :cond_3
    move v4, v9

    goto :goto_4

    :cond_4
    :goto_3
    const/4 v4, 0x2

    :goto_4
    if-eq v4, v9, :cond_5

    iput v4, v6, Lz/w;->c:I

    :cond_5
    :goto_5
    iget-object v4, p1, Lq/F;->d:LY/B;

    iget-boolean v7, v4, LY/B;->b:Z

    if-eqz v7, :cond_6

    iget v7, p0, Lq/C;->K:I

    if-nez v7, :cond_6

    iget-boolean v4, v4, LY/B;->a:Z

    if-eqz v4, :cond_6

    invoke-static {}, Lz/N;->j()Lz/N;

    move-result-object v4

    sget-object v7, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v7}, Lp/b;->F(Landroid/hardware/camera2/CaptureRequest$Key;)Lz/c;

    move-result-object v7

    invoke-virtual {v4, v7, v5}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    new-instance v5, Lp/b;

    invoke-static {v4}, Lz/P;->e(Lz/A;)Lz/P;

    move-result-object v4

    invoke-direct {v5, v4}, Lq/p;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v6, v5}, Lz/w;->c(Lz/A;)V

    :cond_6
    new-instance v4, LC/e;

    invoke-direct {v4, p1, v6}, LC/e;-><init>(Lq/F;Lz/w;)V

    invoke-static {v4}, LO3/D2;->a(LI1/j;)LI1/l;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v6}, Lz/w;->d()Lz/x;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_7
    invoke-virtual {v5, v2}, Lq/j;->t(Ljava/util/List;)V

    new-instance p1, LC/l;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object v1

    const/4 v2, 0x1

    invoke-direct {p1, v0, v2, v1}, LC/l;-><init>(Ljava/util/ArrayList;ZLB/a;)V

    return-object p1
.end method
