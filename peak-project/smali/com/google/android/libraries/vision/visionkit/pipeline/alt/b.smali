.class public abstract Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LA0/m;

.field public final b:Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;

.field public c:J

.field public final d:J

.field public final e:J

.field public final f:J

.field public final g:J

.field public final h:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k5;


# direct methods
.method public constructor <init>(LV3/u;)V
    .locals 16

    move-object/from16 v1, p0

    sget-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k5;->b:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k5;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-class v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k5;

    monitor-enter v2

    :try_start_0
    sget-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k5;->b:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k5;

    if-eqz v0, :cond_1

    monitor-exit v2

    goto :goto_0

    :catchall_0
    move-exception v0

    goto/16 :goto_3

    :cond_1
    sget-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/S5;->c:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/S5;

    invoke-static {}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->i()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k5;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k5;->b:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k5;

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    if-nez v0, :cond_2

    sget-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/S5;->c:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/S5;

    sget-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k5;->c:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k5;

    :cond_2
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual/range {p1 .. p1}, LV3/u;->t()Z

    move-result v2

    if-eqz v2, :cond_3

    new-instance v2, Lg4/a;

    const/16 v3, 0x9

    invoke-direct {v2, v3}, Lg4/a;-><init>(I)V

    iput-object v2, v1, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->b:Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;

    goto :goto_1

    :cond_3
    invoke-virtual/range {p1 .. p1}, LV3/u;->s()Z

    move-result v2

    if-eqz v2, :cond_4

    new-instance v2, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/NativePipelineImpl;

    invoke-direct {v2, v1, v1, v1, v0}, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/NativePipelineImpl;-><init>(Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k5;)V

    iput-object v2, v1, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->b:Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;

    goto :goto_1

    :cond_4
    new-instance v2, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/NativePipelineImpl;

    invoke-direct {v2, v1, v1, v1, v0}, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/NativePipelineImpl;-><init>(Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k5;)V

    const-string v3, "mlkit_google_ocr_pipeline"

    invoke-static {v3}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    iput-object v2, v1, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->b:Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;

    :goto_1
    invoke-virtual/range {p1 .. p1}, LV3/u;->u()Z

    move-result v2

    if-eqz v2, :cond_5

    new-instance v2, LA0/m;

    invoke-virtual/range {p1 .. p1}, LV3/u;->o()I

    move-result v3

    invoke-direct {v2, v3}, LA0/m;-><init>(I)V

    iput-object v2, v1, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->a:LA0/m;

    goto :goto_2

    :cond_5
    new-instance v2, LA0/m;

    const/16 v3, 0xa

    invoke-direct {v2, v3}, LA0/m;-><init>(I)V

    iput-object v2, v1, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->a:LA0/m;

    :goto_2
    iput-object v0, v1, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->h:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k5;

    iget-object v0, v1, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->b:Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;

    invoke-interface {v0}, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->initializeFrameManager()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->d:J

    iget-object v0, v1, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->b:Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;

    invoke-interface {v0, v2, v3}, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->initializeFrameBufferReleaseCallback(J)J

    move-result-wide v6

    iput-wide v6, v1, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->e:J

    iget-object v0, v1, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->b:Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;

    invoke-interface {v0}, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->initializeResultsCallback()J

    move-result-wide v8

    iput-wide v8, v1, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->f:J

    iget-object v0, v1, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->b:Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;

    invoke-interface {v0}, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->initializeIsolationCallback()J

    move-result-wide v10

    iput-wide v10, v1, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->g:J

    iget-object v4, v1, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->b:Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;

    invoke-virtual/range {p1 .. p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;->b()[B

    move-result-object v5

    const-wide/16 v12, 0x0

    const-wide/16 v14, 0x0

    invoke-interface/range {v4 .. v15}, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->initialize([BJJJJJ)J

    move-result-wide v2

    iput-wide v2, v1, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->c:J

    return-void

    :goto_3
    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method


# virtual methods
.method public final a(LV3/n;)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i3;
    .locals 18

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    iget-wide v2, v1, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->c:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_3

    iget-object v2, v1, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->a:LA0/m;

    iget-wide v3, v0, LV3/n;->b:J

    const-string v5, "Buffer is full. Drop frame "

    monitor-enter v2

    :try_start_0
    iget-object v6, v2, LA0/m;->b:Ljava/lang/Object;

    check-cast v6, Ljava/util/HashMap;

    invoke-virtual {v6}, Ljava/util/HashMap;->size()I

    move-result v6

    iget v7, v2, LA0/m;->a:I

    if-ne v6, v7, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "VisionKit"

    const/4 v4, 0x5

    invoke-static {v3, v4}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "VisionKit"

    invoke-static {v2, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->q(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit v2

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :cond_1
    :try_start_1
    iget-object v5, v2, LA0/m;->b:Ljava/lang/Object;

    check-cast v5, Ljava/util/HashMap;

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v5, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v2

    iget-object v6, v1, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->b:Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;

    iget-wide v7, v1, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->c:J

    iget-wide v9, v1, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->d:J

    iget-wide v11, v0, LV3/n;->b:J

    iget-object v13, v0, LV3/n;->a:[B

    iget-object v2, v0, LV3/n;->c:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/S1;

    iget v14, v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/S1;->a:I

    iget v15, v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/S1;->b:I

    iget v0, v0, LV3/n;->d:I

    add-int/lit8 v17, v0, -0x1

    const/16 v16, 0x1

    invoke-interface/range {v6 .. v17}, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->process(JJJ[BIIII)[B

    move-result-object v0

    if-nez v0, :cond_2

    :goto_0
    sget-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g3;->I:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g3;

    return-object v0

    :cond_2
    :try_start_2
    iget-object v2, v1, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->h:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k5;

    invoke-static {v0, v2}, LV3/E;->q([BLcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k5;)LV3/E;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i3;->d(Ljava/lang/Object;)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/j3;

    move-result-object v0
    :try_end_2
    .catch Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5; {:try_start_2 .. :try_end_2} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Could not parse results"

    invoke-direct {v2, v3, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    :goto_1
    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0

    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Pipeline has been closed or was not initialized"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final b(JLandroid/graphics/Bitmap;I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i3;
    .locals 13

    move-object v1, p0

    iget-wide v2, v1, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->c:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-eqz v0, :cond_2

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v0

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    if-ne v0, v2, :cond_1

    iget-wide v4, v1, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->c:J

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    add-int/lit8 v12, p4, -0x1

    iget-object v3, v1, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->b:Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;

    const/4 v11, 0x0

    move-wide v6, p1

    move-object/from16 v8, p3

    invoke-interface/range {v3 .. v12}, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->processBitmap(JJLandroid/graphics/Bitmap;IIII)[B

    move-result-object v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g3;->I:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g3;

    return-object v0

    :cond_0
    :try_start_0
    iget-object v2, v1, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->h:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k5;

    invoke-static {v0, v2}, LV3/E;->q([BLcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k5;)LV3/E;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i3;->d(Ljava/lang/Object;)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/j3;

    move-result-object v0
    :try_end_0
    .catch Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Could not parse results"

    invoke-direct {v2, v3, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "Unsupported bitmap config "

    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Pipeline has been closed or was not initialized"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final c(JLjava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIIII)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i3;
    .locals 16

    move-object/from16 v1, p0

    iget-wide v2, v1, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->c:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-eqz v0, :cond_2

    invoke-virtual/range {p3 .. p3}, Ljava/nio/ByteBuffer;->isDirect()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual/range {p4 .. p4}, Ljava/nio/ByteBuffer;->isDirect()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual/range {p5 .. p5}, Ljava/nio/ByteBuffer;->isDirect()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-wide v3, v1, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->c:J

    add-int/lit8 v15, p11, -0x1

    iget-object v2, v1, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->b:Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;

    move-wide/from16 v5, p1

    move-object/from16 v7, p3

    move-object/from16 v8, p4

    move-object/from16 v9, p5

    move/from16 v10, p6

    move/from16 v11, p7

    move/from16 v12, p8

    move/from16 v13, p9

    move/from16 v14, p10

    invoke-interface/range {v2 .. v15}, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->processYuvFrame(JJLjava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIIII)[B

    move-result-object v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g3;->I:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g3;

    return-object v0

    :cond_0
    :try_start_0
    iget-object v2, v1, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->h:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k5;

    invoke-static {v0, v2}, LV3/E;->q([BLcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k5;)LV3/E;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i3;->d(Ljava/lang/Object;)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/j3;

    move-result-object v0
    :try_end_0
    .catch Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Could not parse results"

    invoke-direct {v2, v3, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Byte buffers are not direct."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Pipeline has been closed or was not initialized"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
