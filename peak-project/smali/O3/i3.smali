.class public final LO3/i3;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Ljava/lang/Object;

.field public b:Ljava/lang/Object;

.field public c:Ljava/lang/Object;

.field public d:Ljava/lang/Object;

.field public e:Ljava/io/Serializable;

.field public f:Ljava/lang/Object;

.field public g:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lz/b;Lx/m;)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, LO3/i3;->g:Ljava/lang/Object;

    iput-object p2, p0, LO3/i3;->c:Ljava/lang/Object;

    iget-object p2, p2, Lz/b;->b:Landroid/os/Handler;

    invoke-static {p1, p2}, Lr/w;->a(Landroid/content/Context;Landroid/os/Handler;)Lr/w;

    move-result-object p2

    iput-object p2, p0, LO3/i3;->b:Ljava/lang/Object;

    invoke-static {p1}, Lq/Y;->b(Landroid/content/Context;)Lq/Y;

    move-result-object p1

    iput-object p1, p0, LO3/i3;->f:Ljava/lang/Object;

    :try_start_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iget-object v0, p2, Lr/w;->a:Lk/t;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_0
    .catch Lr/f; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lx/n; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    iget-object v0, v0, Lk/t;->J:Ljava/lang/Object;

    check-cast v0, Landroid/hardware/camera2/CameraManager;

    invoke-virtual {v0}, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_1 .. :try_end_1} :catch_4
    .catch Lr/f; {:try_start_1 .. :try_end_1} :catch_1
    .catch Lx/n; {:try_start_1 .. :try_end_1} :catch_0

    :try_start_2
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    if-nez p3, :cond_0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Lr/f; {:try_start_2 .. :try_end_2} :catch_1
    .catch Lx/n; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    goto/16 :goto_8

    :catch_1
    move-exception p1

    goto/16 :goto_9

    :cond_0
    :try_start_3
    invoke-virtual {p3}, Lx/m;->c()Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p2, v1, v0}, LP3/i0;->a(Lr/w;Ljava/lang/Integer;Ljava/util/List;)Ljava/lang/String;

    move-result-object p2
    :try_end_3
    .catch Ljava/lang/IllegalStateException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Lr/f; {:try_start_3 .. :try_end_3} :catch_1
    .catch Lx/n; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_1

    :catch_2
    const/4 p2, 0x0

    :goto_1
    :try_start_4
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_2

    :cond_1
    invoke-virtual {p0, v2}, LO3/i3;->b(Ljava/lang/String;)Lq/v;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_2
    invoke-virtual {p3, v1}, Lx/m;->a(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_3
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lz/q;

    invoke-interface {p3}, Lz/q;->e()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_4
    .catch Lr/f; {:try_start_4 .. :try_end_4} :catch_1
    .catch Lx/n; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_3

    :cond_3
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    const-string v0, "0"

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    const-string v0, "1"

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_7

    :cond_4
    const-string v0, "robolectric"

    sget-object v1, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_6

    :cond_5
    :try_start_5
    iget-object v0, p0, LO3/i3;->b:Ljava/lang/Object;

    check-cast v0, Lr/w;

    invoke-virtual {v0, p3}, Lr/w;->b(Ljava/lang/String;)Lr/p;

    move-result-object v0

    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->REQUEST_AVAILABLE_CAPABILITIES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v0, v1}, Lr/p;->a(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I
    :try_end_5
    .catch Lr/f; {:try_start_5 .. :try_end_5} :catch_3

    if-eqz v0, :cond_7

    array-length v1, v0

    const/4 v2, 0x0

    :goto_5
    if-ge v2, v1, :cond_7

    aget v3, v0, v2

    if-nez v3, :cond_6

    :goto_6
    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_6
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Camera "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " is filtered out because its capabilities do not contain REQUEST_AVAILABLE_CAPABILITIES_BACKWARD_COMPATIBLE."

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v0, "Camera2CameraFactory"

    invoke-static {v0, p3}, LP3/c5;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    :catch_3
    move-exception p1

    new-instance p2, Lx/D;

    new-instance p3, Lx/n;

    invoke-direct {p3, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    invoke-direct {p2, p3}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    throw p2

    :cond_8
    :goto_7
    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_9
    iput-object p2, p0, LO3/i3;->e:Ljava/io/Serializable;

    new-instance p1, LX3/b;

    iget-object p2, p0, LO3/i3;->b:Ljava/lang/Object;

    check-cast p2, Lr/w;

    invoke-direct {p1, p2}, LX3/b;-><init>(Lr/w;)V

    iput-object p1, p0, LO3/i3;->a:Ljava/lang/Object;

    new-instance p2, Lz/u;

    invoke-direct {p2, p1}, Lz/u;-><init>(LX3/b;)V

    iput-object p2, p0, LO3/i3;->d:Ljava/lang/Object;

    iget-object p1, p1, LX3/b;->J:Ljava/lang/Object;

    check-cast p1, Ljava/util/ArrayList;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :catch_4
    move-exception p1

    :try_start_6
    new-instance p2, Lr/f;

    invoke-direct {p2, p1}, Lr/f;-><init>(Landroid/hardware/camera2/CameraAccessException;)V

    throw p2
    :try_end_6
    .catch Lr/f; {:try_start_6 .. :try_end_6} :catch_1
    .catch Lx/n; {:try_start_6 .. :try_end_6} :catch_0

    :goto_8
    new-instance p2, Lx/D;

    invoke-direct {p2, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    throw p2

    :goto_9
    new-instance p2, Lx/D;

    new-instance p3, Lx/n;

    invoke-direct {p3, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    invoke-direct {p2, p3}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method


# virtual methods
.method public a(Ljava/lang/String;)Lq/t;
    .locals 10

    iget-object v0, p0, LO3/i3;->e:Ljava/io/Serializable;

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lq/t;

    invoke-virtual {p0, p1}, LO3/i3;->b(Ljava/lang/String;)Lq/v;

    move-result-object v4

    iget-object v1, p0, LO3/i3;->c:Ljava/lang/Object;

    check-cast v1, Lz/b;

    iget-object v7, v1, Lz/b;->a:Ljava/util/concurrent/Executor;

    iget-object v2, p0, LO3/i3;->a:Ljava/lang/Object;

    move-object v5, v2

    check-cast v5, LX3/b;

    iget-object v2, p0, LO3/i3;->d:Ljava/lang/Object;

    move-object v6, v2

    check-cast v6, Lz/u;

    iget-object v2, p0, LO3/i3;->b:Ljava/lang/Object;

    check-cast v2, Lr/w;

    iget-object v8, v1, Lz/b;->b:Landroid/os/Handler;

    iget-object v1, p0, LO3/i3;->f:Ljava/lang/Object;

    move-object v9, v1

    check-cast v9, Lq/Y;

    move-object v1, v0

    move-object v3, p1

    invoke-direct/range {v1 .. v9}, Lq/t;-><init>(Lr/w;Ljava/lang/String;Lq/v;LX3/b;Lz/u;Ljava/util/concurrent/Executor;Landroid/os/Handler;Lq/Y;)V

    return-object v0

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "The given camera id is not on the available camera id list."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public b(Ljava/lang/String;)Lq/v;
    .locals 3

    iget-object v0, p0, LO3/i3;->g:Ljava/lang/Object;

    check-cast v0, Ljava/util/HashMap;

    :try_start_0
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lq/v;

    if-nez v1, :cond_0

    new-instance v1, Lq/v;

    iget-object v2, p0, LO3/i3;->b:Ljava/lang/Object;

    check-cast v2, Lr/w;

    invoke-direct {v1, p1, v2}, Lq/v;-><init>(Ljava/lang/String;Lr/w;)V

    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Lr/f; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    goto :goto_1

    :cond_0
    :goto_0
    return-object v1

    :goto_1
    new-instance v0, Lx/n;

    invoke-direct {v0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method
