.class public final Lq4/e;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lq4/c;

.field public c:Lq4/d;

.field public d:Z

.field public e:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lq4/c;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lq4/e;->e:Z

    iput-object p1, p0, Lq4/e;->a:Landroid/content/Context;

    iput-object p2, p0, Lq4/e;->b:Lq4/c;

    return-void
.end method


# virtual methods
.method public final a()Lq4/b;
    .locals 13

    iget-boolean v0, p0, Lq4/e;->d:Z

    sget-object v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g3;->I:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g3;

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    new-instance v0, Lq4/b;

    invoke-direct {v0, v2, v1}, Lq4/b;-><init>(ILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i3;)V

    return-object v0

    :cond_0
    iget-object v0, p0, Lq4/e;->c:Lq4/d;

    const/4 v3, 0x1

    if-nez v0, :cond_9

    iget-object v0, p0, Lq4/e;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/google/android/libraries/vision/visionkit/pipeline/AndroidAssetUtil;->a(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "PipelineManager"

    const-string v4, "Failed to initiate native asset manager."

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    new-instance v0, Lq4/d;

    iget-object v4, p0, Lq4/e;->b:Lq4/c;

    invoke-static {}, LV3/u;->p()LV3/t;

    move-result-object v5

    iget-boolean v6, v4, Lq4/c;->d:Z

    const/4 v7, 0x4

    if-eqz v6, :cond_2

    move v6, v7

    goto :goto_0

    :cond_2
    move v6, v2

    :goto_0
    invoke-static {}, LV3/K;->p()LV3/J;

    move-result-object v8

    invoke-static {}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/E1;->o()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C1;

    move-result-object v9

    invoke-virtual {v9}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->d()V

    iget-object v10, v9, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->J:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    check-cast v10, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/E1;

    iget-object v11, v4, Lq4/c;->b:Ljava/lang/String;

    invoke-static {v10, v11}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/E1;->p(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/E1;Ljava/lang/String;)V

    invoke-virtual {v9}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->d()V

    iget-object v10, v9, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->J:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    check-cast v10, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/E1;

    iget-object v11, v4, Lq4/c;->a:Ljava/lang/String;

    invoke-static {v10, v11}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/E1;->q(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/E1;Ljava/lang/String;)V

    invoke-virtual {v9}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->d()V

    iget-object v10, v9, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->J:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    check-cast v10, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/E1;

    invoke-static {v10}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/E1;->r(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/E1;)V

    invoke-virtual {v9}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->d()V

    iget-object v10, v9, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->J:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    check-cast v10, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/E1;

    invoke-static {v10}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/E1;->t(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/E1;)V

    iget-object v4, v4, Lq4/c;->c:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_3

    invoke-static {}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/m4;->o()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l4;

    move-result-object v10

    invoke-static {}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p4;->o()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n4;

    move-result-object v11

    invoke-virtual {v11}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->d()V

    iget-object v12, v11, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->J:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    check-cast v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p4;

    invoke-static {v12, v4}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p4;->p(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p4;Ljava/lang/String;)V

    invoke-virtual {v10}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->d()V

    iget-object v4, v10, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->J:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    check-cast v4, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/m4;

    invoke-virtual {v11}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->a()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    move-result-object v11

    check-cast v11, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p4;

    invoke-static {v4, v11}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/m4;->p(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/m4;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p4;)V

    invoke-virtual {v9}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->d()V

    iget-object v4, v9, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->J:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    check-cast v4, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/E1;

    invoke-virtual {v10}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->a()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    move-result-object v10

    check-cast v10, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/m4;

    invoke-static {v4, v10}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/E1;->s(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/E1;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/m4;)V

    :cond_3
    invoke-virtual {v8}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->d()V

    iget-object v4, v8, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->J:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    check-cast v4, LV3/K;

    invoke-virtual {v9}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->a()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    move-result-object v9

    check-cast v9, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/E1;

    invoke-static {v4, v9}, LV3/K;->q(LV3/K;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/E1;)V

    if-eqz v6, :cond_7

    const/4 v4, 0x2

    if-eq v6, v3, :cond_6

    const/4 v9, 0x3

    if-eq v6, v4, :cond_5

    if-eq v6, v9, :cond_8

    if-eq v6, v7, :cond_4

    move v7, v2

    goto :goto_1

    :cond_4
    const/4 v7, 0x5

    goto :goto_1

    :cond_5
    move v7, v9

    goto :goto_1

    :cond_6
    move v7, v4

    goto :goto_1

    :cond_7
    move v7, v3

    :cond_8
    :goto_1
    invoke-static {}, LV3/C;->o()LV3/B;

    move-result-object v4

    invoke-virtual {v4}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->d()V

    iget-object v6, v4, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->J:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    check-cast v6, LV3/C;

    invoke-static {v6, v7}, LV3/C;->p(LV3/C;I)V

    invoke-virtual {v8}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->d()V

    iget-object v6, v8, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->J:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    check-cast v6, LV3/K;

    invoke-virtual {v4}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->a()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    move-result-object v4

    check-cast v4, LV3/C;

    invoke-static {v6, v4}, LV3/K;->s(LV3/K;LV3/C;)V

    invoke-static {}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/X2;->o()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V2;

    move-result-object v4

    invoke-virtual {v4}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->d()V

    iget-object v6, v4, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->J:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    check-cast v6, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/X2;

    invoke-static {v6}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/X2;->p(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/X2;)V

    invoke-virtual {v8}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->d()V

    iget-object v6, v8, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->J:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    check-cast v6, LV3/K;

    invoke-virtual {v4}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->a()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    move-result-object v4

    check-cast v4, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/X2;

    invoke-static {v6, v4}, LV3/K;->r(LV3/K;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/X2;)V

    invoke-virtual {v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->d()V

    iget-object v4, v5, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->J:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    check-cast v4, LV3/u;

    invoke-virtual {v8}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->a()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    move-result-object v6

    check-cast v6, LV3/K;

    invoke-static {v4, v6}, LV3/u;->r(LV3/u;LV3/K;)V

    invoke-static {}, LV3/b0;->o()LV3/a0;

    move-result-object v4

    invoke-virtual {v4}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->d()V

    iget-object v6, v4, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->J:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    check-cast v6, LV3/b0;

    invoke-static {v6}, LV3/b0;->p(LV3/b0;)V

    invoke-virtual {v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->d()V

    iget-object v6, v5, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->J:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    check-cast v6, LV3/u;

    invoke-virtual {v4}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->a()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    move-result-object v4

    check-cast v4, LV3/b0;

    invoke-static {v6, v4}, LV3/u;->q(LV3/u;LV3/b0;)V

    invoke-virtual {v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->a()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    move-result-object v4

    check-cast v4, LV3/u;

    invoke-direct {v0, v4}, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;-><init>(LV3/u;)V

    iput-object v0, p0, Lq4/e;->c:Lq4/d;

    :cond_9
    :try_start_0
    iget-object v0, p0, Lq4/e;->c:Lq4/d;

    invoke-static {v0}, Lu3/s;->f(Ljava/lang/Object;)V

    iget-object v4, v0, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->b:Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;

    iget-wide v5, v0, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->c:J
    :try_end_0
    .catch Lcom/google/android/libraries/vision/visionkit/pipeline/alt/PipelineException; {:try_start_0 .. :try_end_0} :catch_1

    const-wide/16 v7, 0x0

    cmp-long v7, v5, v7

    if-eqz v7, :cond_a

    :try_start_1
    invoke-interface {v4, v5, v6}, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->start(J)V

    iget-wide v5, v0, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->c:J

    invoke-interface {v4, v5, v6}, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->waitUntilIdle(J)V
    :try_end_1
    .catch Lcom/google/android/libraries/vision/visionkit/pipeline/alt/PipelineException; {:try_start_1 .. :try_end_1} :catch_0

    iput-boolean v3, p0, Lq4/e;->d:Z

    new-instance v0, Lq4/b;

    invoke-direct {v0, v2, v1}, Lq4/b;-><init>(ILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i3;)V

    return-object v0

    :catch_0
    move-exception v1

    :try_start_2
    iget-wide v5, v0, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->c:J

    invoke-interface {v4, v5, v6}, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->stop(J)Z

    throw v1

    :cond_a
    new-instance v0, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/PipelineException;

    const-string v1, "Pipeline has been closed or was not initialized"

    const/16 v2, 0x9

    invoke-direct {v0, v2, v1}, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/PipelineException;-><init>(ILjava/lang/String;)V

    throw v0
    :try_end_2
    .catch Lcom/google/android/libraries/vision/visionkit/pipeline/alt/PipelineException; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    move-exception v0

    new-instance v1, Landroid/os/RemoteException;

    invoke-virtual {v0}, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/PipelineException;->getRootCauseMessage()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i3;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i3;->b()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v2, "Failed to initialize detector. "

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    new-instance v0, Lq4/b;

    new-instance v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/j3;

    invoke-direct {v2, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/j3;-><init>(Ljava/lang/Object;)V

    invoke-direct {v0, v3, v2}, Lq4/b;-><init>(ILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i3;)V

    return-object v0
.end method
