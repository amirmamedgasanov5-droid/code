.class public final Lz/W;
.super Lz/V;
.source "SourceFile"


# direct methods
.method public static c(Lz/g0;Landroid/util/Size;)Lz/W;
    .locals 11

    sget-object v0, Lz/g0;->A:Lz/c;

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lq/M;

    if-eqz v0, :cond_b

    new-instance v0, Lz/W;

    invoke-direct {v0}, Lz/V;-><init>()V

    sget-object v2, Lz/g0;->y:Lz/c;

    invoke-interface {p0, v2, v1}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lz/Z;

    sget-object v3, Lz/P;->K:Lz/P;

    invoke-static {}, Lz/Z;->a()Lz/Z;

    move-result-object v4

    iget-object v4, v4, Lz/Z;->f:Lz/x;

    iget v4, v4, Lz/x;->c:I

    iget-object v5, v0, Lz/V;->d:Ljava/util/ArrayList;

    iget-object v6, v0, Lz/V;->c:Ljava/util/ArrayList;

    iget-object v7, v0, Lz/V;->b:Lz/w;

    if-eqz v2, :cond_4

    iget-object v3, v2, Lz/Z;->f:Lz/x;

    iget v4, v3, Lz/x;->c:I

    iget-object v8, v2, Lz/Z;->b:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_1

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/hardware/camera2/CameraDevice$StateCallback;

    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    iget-object v2, v2, Lz/Z;->c:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/hardware/camera2/CameraCaptureSession$StateCallback;

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    iget-object v2, v3, Lz/x;->e:Ljava/util/List;

    invoke-virtual {v7, v2}, Lz/w;->a(Ljava/util/Collection;)V

    iget-object v3, v3, Lz/x;->b:Lz/P;

    :cond_4
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3}, Lz/N;->m(Lz/A;)Lz/N;

    move-result-object v2

    iput-object v2, v7, Lz/w;->b:Lz/N;

    instance-of v2, p0, Lz/Q;

    if-eqz v2, :cond_7

    sget-object v2, Lu/b;->a:Landroid/util/Rational;

    sget-object v2, Lt/k;->a:Lq/p;

    const-class v3, Lt/A;

    invoke-virtual {v2, v3}, Lq/p;->B(Ljava/lang/Class;)Lz/S;

    move-result-object v2

    check-cast v2, Lt/A;

    if-nez v2, :cond_5

    goto :goto_2

    :cond_5
    new-instance v2, Landroid/util/Rational;

    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    move-result v3

    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result p1

    invoke-direct {v2, v3, p1}, Landroid/util/Rational;-><init>(II)V

    sget-object p1, Lu/b;->a:Landroid/util/Rational;

    invoke-virtual {p1, v2}, Landroid/util/Rational;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    goto :goto_2

    :cond_6
    invoke-static {}, Lz/N;->j()Lz/N;

    move-result-object p1

    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->TONEMAP_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v3, 0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2}, Lp/b;->F(Landroid/hardware/camera2/CaptureRequest$Key;)Lz/c;

    move-result-object v2

    invoke-virtual {p1, v2, v3}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    new-instance v2, Lp/b;

    invoke-static {p1}, Lz/P;->e(Lz/A;)Lz/P;

    move-result-object p1

    invoke-direct {v2, p1}, Lq/p;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v7, v2}, Lz/w;->c(Lz/A;)V

    :cond_7
    :goto_2
    new-instance p1, Lp/b;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    sget-object v2, Lp/b;->J:Lz/c;

    invoke-interface {p0, v2, p1}, Lz/A;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, v7, Lz/w;->c:I

    new-instance p1, Lq/S;

    invoke-direct {p1}, Landroid/hardware/camera2/CameraDevice$StateCallback;-><init>()V

    sget-object v2, Lp/b;->L:Lz/c;

    invoke-interface {p0, v2, p1}, Lz/A;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/camera2/CameraDevice$StateCallback;

    invoke-virtual {v6, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    goto :goto_3

    :cond_8
    invoke-virtual {v6, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_3
    new-instance p1, Lq/P;

    invoke-direct {p1}, Landroid/hardware/camera2/CameraCaptureSession$StateCallback;-><init>()V

    sget-object v2, Lp/b;->M:Lz/c;

    invoke-interface {p0, v2, p1}, Lz/A;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/camera2/CameraCaptureSession$StateCallback;

    invoke-virtual {v5, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    goto :goto_4

    :cond_9
    invoke-virtual {v5, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_4
    new-instance p1, Lq/x;

    invoke-direct {p1}, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;-><init>()V

    sget-object v2, Lp/b;->N:Lz/c;

    invoke-interface {p0, v2, p1}, Lz/A;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    new-instance v2, Lq/T;

    invoke-direct {v2, p1}, Lq/T;-><init>(Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;)V

    invoke-virtual {v7, v2}, Lz/w;->b(Lz/i;)V

    iget-object p1, v0, Lz/V;->f:Ljava/util/ArrayList;

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_a

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_a
    invoke-static {}, Lz/N;->j()Lz/N;

    move-result-object p1

    sget-object v2, Lp/b;->O:Lz/c;

    invoke-static {}, Lp/c;->a()Lp/c;

    move-result-object v3

    invoke-interface {p0, v2, v3}, Lz/A;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lp/c;

    invoke-virtual {p1, v2, v3}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    sget-object v2, Lp/b;->Q:Lz/c;

    invoke-interface {p0, v2, v1}, Lz/A;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p1, v2, v1}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    sget-object v1, Lp/b;->K:Lz/c;

    const-wide/16 v2, -0x1

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {p0, v1, v2}, Lz/A;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1, v1, v2}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    invoke-virtual {v7, p1}, Lz/w;->c(Lz/A;)V

    invoke-static {p0}, LJ/c;->a(Lz/A;)LJ/c;

    move-result-object p0

    new-instance p1, Lq/p;

    iget-object p0, p0, LJ/c;->J:Lz/N;

    invoke-static {p0}, Lz/P;->e(Lz/A;)Lz/P;

    move-result-object p0

    invoke-direct {p1, p0}, Lq/p;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v7, p1}, Lz/w;->c(Lz/A;)V

    return-object v0

    :cond_b
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Implementation is missing option unpacker for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, LD/l;->b:Lz/c;

    invoke-interface {p0, v2, v1}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final a(Lp/b;)V
    .locals 1

    iget-object v0, p0, Lz/V;->b:Lz/w;

    invoke-virtual {v0, p1}, Lz/w;->c(Lz/A;)V

    return-void
.end method

.method public final b()Lz/Z;
    .locals 9

    new-instance v8, Lz/Z;

    new-instance v1, Ljava/util/ArrayList;

    iget-object v0, p0, Lz/V;->a:Ljava/util/LinkedHashSet;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v2, Ljava/util/ArrayList;

    iget-object v0, p0, Lz/V;->c:Ljava/util/ArrayList;

    invoke-direct {v2, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v3, Ljava/util/ArrayList;

    iget-object v0, p0, Lz/V;->d:Ljava/util/ArrayList;

    invoke-direct {v3, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v4, Ljava/util/ArrayList;

    iget-object v0, p0, Lz/V;->f:Ljava/util/ArrayList;

    invoke-direct {v4, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v5, Ljava/util/ArrayList;

    iget-object v0, p0, Lz/V;->e:Ljava/util/ArrayList;

    invoke-direct {v5, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-object v0, p0, Lz/V;->b:Lz/w;

    invoke-virtual {v0}, Lz/w;->d()Lz/x;

    move-result-object v6

    iget-object v7, p0, Lz/V;->g:Landroid/hardware/camera2/params/InputConfiguration;

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Lz/Z;-><init>(Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Lz/x;Landroid/hardware/camera2/params/InputConfiguration;)V

    return-object v8
.end method
