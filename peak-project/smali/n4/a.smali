.class public final Ln4/a;
.super Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/B1;
.source "SourceFile"

# interfaces
.implements Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W3;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Ljava/lang/String;

.field public final c:Z

.field public final d:Ljava/lang/String;

.field public final e:Ljava/lang/String;

.field public f:Lq4/e;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 1

    const-string v0, "com.google.mlkit.vision.text.aidls.ITextRecognizer"

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/B1;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Ln4/a;->a:Landroid/content/Context;

    iput-object p2, p0, Ln4/a;->b:Ljava/lang/String;

    iput-object p3, p0, Ln4/a;->d:Ljava/lang/String;

    iput-object p4, p0, Ln4/a;->e:Ljava/lang/String;

    iput-boolean p5, p0, Ln4/a;->c:Z

    return-void
.end method


# virtual methods
.method public final c(ILandroid/os/Parcel;Landroid/os/Parcel;)Z
    .locals 32

    move-object/from16 v1, p0

    move/from16 v0, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    const/4 v5, 0x6

    const/4 v6, 0x4

    const/4 v7, 0x2

    const/4 v8, 0x1

    if-eq v0, v8, :cond_32

    const/4 v9, 0x0

    if-eq v0, v7, :cond_2b

    const/4 v11, 0x3

    if-eq v0, v11, :cond_2

    if-eq v0, v6, :cond_0

    return v9

    :cond_0
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, LD3/b;->k(Landroid/os/IBinder;)LD3/a;

    sget-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U3;->CREATOR:Landroid/os/Parcelable$Creator;

    sget v3, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/M1;->a:I

    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    if-nez v3, :cond_1

    const/4 v10, 0x0

    goto :goto_0

    :cond_1
    invoke-interface {v0, v2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Landroid/os/Parcelable;

    :goto_0
    check-cast v10, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U3;

    invoke-static/range {p2 .. p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/M1;->a(Landroid/os/Parcel;)V

    new-instance v0, Landroid/os/RemoteException;

    const-string v2, "#recognizeBitmap should not be triggered from text thick client."

    invoke-direct {v0, v2}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, LD3/b;->k(Landroid/os/IBinder;)LD3/a;

    move-result-object v0

    sget-object v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U3;->CREATOR:Landroid/os/Parcelable$Creator;

    sget v13, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/M1;->a:I

    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v13

    if-nez v13, :cond_3

    const/4 v12, 0x0

    goto :goto_1

    :cond_3
    invoke-interface {v12, v2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/os/Parcelable;

    :goto_1
    check-cast v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U3;

    invoke-static/range {p2 .. p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/M1;->a(Landroid/os/Parcel;)V

    iget-object v2, v1, Ln4/a;->f:Lq4/e;

    if-eqz v2, :cond_2a

    const-string v13, "Unsupported image format: "

    const-string v14, "Input bitmap is not ARGB_8888 config. Converting it to ARGB_8888 from "

    invoke-virtual {v2}, Lq4/e;->a()Lq4/b;

    move-result-object v15

    iget-object v10, v15, Lq4/b;->b:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i3;

    invoke-virtual {v10}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i3;->c()Z

    move-result v10

    if-eqz v10, :cond_4

    invoke-static {v15}, Lq4/a;->a(Lq4/b;)Lq4/a;

    move-result-object v0

    goto/16 :goto_1f

    :cond_4
    :try_start_0
    iget v10, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U3;->I:I
    :try_end_0
    .catch Le4/a; {:try_start_0 .. :try_end_0} :catch_0

    const-string v15, "PipelineManager"

    iget v4, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U3;->L:I

    const/4 v6, -0x1

    const-wide/16 v17, 0x3e8

    if-ne v10, v6, :cond_9

    :try_start_1
    const-string v6, "Start process bitmap"

    invoke-static {v15, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0}, LD3/b;->l(LD3/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-static {v0}, Lu3/s;->f(Ljava/lang/Object;)V

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v6

    sget-object v10, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    if-eq v6, v10, :cond_5

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v14, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v15, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isMutable()Z

    move-result v6

    invoke-virtual {v0, v10, v6}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_2

    :catch_0
    move-exception v0

    goto/16 :goto_1e

    :cond_5
    :goto_2
    iget-object v6, v2, Lq4/e;->c:Lq4/d;

    invoke-static {v6}, Lu3/s;->f(Ljava/lang/Object;)V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v13

    mul-long v13, v13, v17

    if-eq v4, v8, :cond_8

    if-eq v4, v7, :cond_7

    if-eq v4, v11, :cond_6

    move v10, v8

    goto :goto_3

    :cond_6
    move v10, v7

    goto :goto_3

    :cond_7
    move v10, v11

    goto :goto_3

    :cond_8
    const/4 v10, 0x4

    :goto_3
    invoke-virtual {v6, v13, v14, v0, v10}, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->b(JLandroid/graphics/Bitmap;I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i3;

    move-result-object v0

    goto/16 :goto_8

    :cond_9
    const/16 v6, 0x23

    if-ne v10, v6, :cond_d

    const-string v6, "Start process YUV"

    invoke-static {v15, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0}, LD3/b;->l(LD3/a;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lu3/s;->f(Ljava/lang/Object;)V

    check-cast v0, Landroid/media/Image;

    invoke-virtual {v0}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v0

    iget-object v6, v2, Lq4/e;->c:Lq4/d;

    invoke-static {v6}, Lu3/s;->f(Ljava/lang/Object;)V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v13

    mul-long v20, v13, v17

    aget-object v10, v0, v9

    invoke-static {v10}, Lu3/s;->f(Ljava/lang/Object;)V

    invoke-virtual {v10}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v22

    aget-object v10, v0, v8

    invoke-static {v10}, Lu3/s;->f(Ljava/lang/Object;)V

    invoke-virtual {v10}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v23

    aget-object v10, v0, v7

    invoke-static {v10}, Lu3/s;->f(Ljava/lang/Object;)V

    invoke-virtual {v10}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v24

    iget v10, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U3;->J:I

    iget v13, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U3;->K:I

    aget-object v14, v0, v9

    invoke-static {v14}, Lu3/s;->f(Ljava/lang/Object;)V

    invoke-virtual {v14}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v27

    aget-object v14, v0, v8

    invoke-static {v14}, Lu3/s;->f(Ljava/lang/Object;)V

    invoke-virtual {v14}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v28

    aget-object v0, v0, v8

    invoke-static {v0}, Lu3/s;->f(Ljava/lang/Object;)V

    invoke-virtual {v0}, Landroid/media/Image$Plane;->getPixelStride()I

    move-result v29

    if-eq v4, v8, :cond_c

    if-eq v4, v7, :cond_b

    if-eq v4, v11, :cond_a

    move/from16 v30, v8

    goto :goto_4

    :cond_a
    move/from16 v30, v7

    goto :goto_4

    :cond_b
    move/from16 v30, v11

    goto :goto_4

    :cond_c
    const/16 v30, 0x4

    :goto_4
    move-object/from16 v19, v6

    move/from16 v25, v10

    move/from16 v26, v13

    invoke-virtual/range {v19 .. v30}, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->c(JLjava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIIII)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i3;

    move-result-object v0

    goto/16 :goto_8

    :cond_d
    const/16 v6, 0x11

    if-ne v10, v6, :cond_f

    const-string v6, "Start process NV21"

    invoke-static {v15, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0}, LD3/b;->l(LD3/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    invoke-static {v0}, Lu3/s;->f(Ljava/lang/Object;)V

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->hasArray()Z

    move-result v6

    if-eqz v6, :cond_e

    goto :goto_5

    :cond_e
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    invoke-virtual {v0}, Ljava/nio/Buffer;->limit()I

    move-result v6

    new-array v6, v6, [B

    invoke-virtual {v0, v6}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    invoke-static {v6}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    :goto_5
    iget-object v6, v2, Lq4/e;->c:Lq4/d;

    invoke-static {v6}, Lu3/s;->f(Ljava/lang/Object;)V

    invoke-static {v0, v12}, LP3/t0;->a(Ljava/nio/ByteBuffer;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U3;)LV3/n;

    move-result-object v0

    invoke-virtual {v6, v0}, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->a(LV3/n;)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i3;

    move-result-object v0

    goto :goto_8

    :cond_f
    const v6, 0x32315659

    if-ne v10, v6, :cond_28

    const-string v6, "Start process YV12"

    invoke-static {v15, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0}, LD3/b;->l(LD3/a;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lu3/s;->f(Ljava/lang/Object;)V

    check-cast v0, Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    invoke-virtual {v0}, Ljava/nio/Buffer;->limit()I

    move-result v6

    div-int/lit8 v10, v6, 0x6

    invoke-static {v6}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v6

    move v13, v9

    :goto_6
    const/4 v14, 0x4

    mul-int/lit8 v5, v10, 0x4

    if-ge v13, v5, :cond_10

    invoke-virtual {v0, v13}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v5

    invoke-virtual {v6, v13, v5}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    add-int/2addr v13, v8

    goto :goto_6

    :cond_10
    move v13, v9

    :goto_7
    add-int v14, v10, v10

    if-ge v13, v14, :cond_11

    add-int v14, v5, v13

    rem-int/lit8 v18, v13, 0x2

    mul-int v18, v18, v10

    add-int v18, v18, v5

    div-int/lit8 v19, v13, 0x2

    add-int v9, v19, v18

    invoke-virtual {v0, v9}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v9

    invoke-virtual {v6, v14, v9}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    add-int/2addr v13, v8

    const/4 v9, 0x0

    goto :goto_7

    :cond_11
    iget-object v0, v2, Lq4/e;->c:Lq4/d;

    invoke-static {v0}, Lu3/s;->f(Ljava/lang/Object;)V

    invoke-static {v6, v12}, LP3/t0;->a(Ljava/nio/ByteBuffer;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U3;)LV3/n;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->a(LV3/n;)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i3;

    move-result-object v0
    :try_end_1
    .catch Le4/a; {:try_start_1 .. :try_end_1} :catch_0

    :goto_8
    invoke-virtual {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i3;->c()Z

    move-result v5

    if-nez v5, :cond_12

    new-instance v0, Landroid/os/RemoteException;

    const-string v2, "VisionKit pipeline returns empty result."

    invoke-direct {v0, v2}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    new-instance v2, Lq4/b;

    new-instance v4, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/j3;

    invoke-direct {v4, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/j3;-><init>(Ljava/lang/Object;)V

    invoke-direct {v2, v11, v4}, Lq4/b;-><init>(ILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i3;)V

    invoke-static {v2}, Lq4/a;->a(Lq4/b;)Lq4/a;

    move-result-object v0

    goto/16 :goto_1f

    :cond_12
    const-string v5, "OCR process succeeded via visionkit pipeline."

    invoke-static {v15, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i3;->a()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LV3/E;

    if-nez v4, :cond_13

    const/4 v10, 0x0

    goto :goto_a

    :cond_13
    new-instance v10, Landroid/graphics/Matrix;

    invoke-direct {v10}, Landroid/graphics/Matrix;-><init>()V

    iget v5, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U3;->J:I

    neg-int v6, v5

    iget v9, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U3;->K:I

    neg-int v12, v9

    int-to-float v12, v12

    int-to-float v6, v6

    const/high16 v13, 0x40000000    # 2.0f

    div-float/2addr v6, v13

    div-float/2addr v12, v13

    invoke-virtual {v10, v6, v12}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    mul-int/lit8 v6, v4, 0x5a

    int-to-float v6, v6

    invoke-virtual {v10, v6}, Landroid/graphics/Matrix;->postRotate(F)Z

    rem-int/2addr v4, v7

    if-eqz v4, :cond_14

    move v6, v9

    goto :goto_9

    :cond_14
    move v6, v5

    :goto_9
    if-nez v4, :cond_15

    move v5, v9

    :cond_15
    int-to-float v4, v6

    div-float/2addr v4, v13

    int-to-float v5, v5

    div-float/2addr v5, v13

    invoke-virtual {v10, v4, v5}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    :goto_a
    iget-boolean v4, v2, Lq4/e;->e:Z

    new-instance v5, Lq4/a;

    new-instance v6, Lq4/b;

    sget-object v7, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g3;->I:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/g3;

    const/4 v9, 0x0

    invoke-direct {v6, v9, v7}, Lq4/b;-><init>(ILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i3;)V

    invoke-virtual {v0}, LV3/E;->r()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p;->q()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    move-result-object v0

    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    new-instance v9, Ljava/util/HashMap;

    invoke-direct {v9}, Ljava/util/HashMap;-><init>()V

    new-instance v12, Ljava/util/HashMap;

    invoke-direct {v12}, Ljava/util/HashMap;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_b
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_18

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;

    invoke-virtual {v14}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->q()I

    move-result v15

    const/4 v11, 0x6

    if-ne v15, v11, :cond_17

    invoke-virtual {v14}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->t()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/e;

    move-result-object v15

    invoke-static {v15}, LP3/r0;->b(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/e;)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k4;

    move-result-object v15

    invoke-static {v15}, LP3/r0;->c(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k4;)Ljava/util/List;

    move-result-object v11

    new-instance v8, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/f4;

    invoke-virtual {v14}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->p()Ljava/lang/String;

    move-result-object v22

    invoke-static {v11, v10}, LP3/r0;->a(Ljava/util/List;Landroid/graphics/Matrix;)Landroid/graphics/Rect;

    move-result-object v23

    invoke-virtual {v14}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->r()F

    move-result v25

    invoke-virtual {v15}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k4;->o()F

    move-result v26

    move-object/from16 v21, v8

    move-object/from16 v24, v11

    invoke-direct/range {v21 .. v26}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/f4;-><init>(Ljava/lang/String;Landroid/graphics/Rect;Ljava/util/List;FF)V

    invoke-virtual {v14}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->s()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_16

    invoke-virtual {v9, v11}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/m3;

    goto :goto_c

    :cond_16
    new-instance v14, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/m3;

    invoke-direct {v14}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/m3;-><init>()V

    invoke-virtual {v9, v11, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v11, v14

    :goto_c
    invoke-static {v11}, Lu3/s;->f(Ljava/lang/Object;)V

    invoke-virtual {v11, v8}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/m3;->a(Lv3/a;)V

    const/4 v8, 0x1

    :cond_17
    const/4 v11, 0x3

    goto :goto_b

    :cond_18
    const/4 v8, 0x0

    :goto_d
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v11

    if-ge v8, v11, :cond_1c

    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;

    invoke-virtual {v11}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->q()I

    move-result v13

    const/4 v14, 0x1

    if-eq v13, v14, :cond_19

    move v11, v14

    goto/16 :goto_11

    :cond_19
    invoke-virtual {v11}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->t()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/e;

    move-result-object v13

    invoke-static {v13}, LP3/r0;->b(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/e;)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k4;

    move-result-object v13

    invoke-static {v13}, LP3/r0;->c(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k4;)Ljava/util/List;

    move-result-object v14

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v9, v15}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_1a

    invoke-virtual {v9, v15}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/m3;

    invoke-static {v15}, Lu3/s;->f(Ljava/lang/Object;)V

    invoke-virtual {v15}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/m3;->b()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r3;

    move-result-object v15

    :goto_e
    move-object/from16 v28, v15

    goto :goto_f

    :cond_1a
    sget-object v15, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p3;->J:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n3;

    sget-object v15, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r3;->M:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r3;

    goto :goto_e

    :goto_f
    new-instance v15, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/b4;

    invoke-virtual {v11}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->p()Ljava/lang/String;

    move-result-object v25

    invoke-static {v14, v10}, LP3/r0;->a(Ljava/util/List;Landroid/graphics/Matrix;)Landroid/graphics/Rect;

    move-result-object v24

    invoke-virtual {v11}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->u()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k;->p()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    move-result-object v16

    invoke-static/range {v16 .. v16}, LP3/s0;->a(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;)Ljava/lang/String;

    move-result-object v26

    invoke-virtual {v11}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->r()F

    move-result v22

    invoke-virtual {v13}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k4;->o()F

    move-result v23

    invoke-static/range {v28 .. v28}, Lu3/s;->f(Ljava/lang/Object;)V

    move-object/from16 v21, v15

    move-object/from16 v27, v14

    invoke-direct/range {v21 .. v28}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/b4;-><init>(FFLandroid/graphics/Rect;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    invoke-virtual {v11}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->s()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v7, v11}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_1b

    invoke-virtual {v7, v11}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/m3;

    goto :goto_10

    :cond_1b
    new-instance v13, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/m3;

    invoke-direct {v13}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/m3;-><init>()V

    invoke-virtual {v7, v11, v13}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v11, v13

    :goto_10
    invoke-static {v11}, Lu3/s;->f(Ljava/lang/Object;)V

    invoke-virtual {v11, v15}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/m3;->a(Lv3/a;)V

    const/4 v11, 0x1

    :goto_11
    add-int/2addr v8, v11

    goto/16 :goto_d

    :cond_1c
    const/4 v8, 0x0

    :goto_12
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v9

    if-ge v8, v9, :cond_20

    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;

    invoke-virtual {v9}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->q()I

    move-result v11

    const/4 v13, 0x3

    if-eq v11, v13, :cond_1d

    :goto_13
    const/4 v9, 0x1

    goto/16 :goto_17

    :cond_1d
    invoke-virtual {v9}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->t()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/e;

    move-result-object v11

    invoke-static {v11}, LP3/r0;->b(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/e;)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k4;

    move-result-object v11

    invoke-static {v11}, LP3/r0;->c(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k4;)Ljava/util/List;

    move-result-object v13

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v7, v14}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_1e

    invoke-virtual {v7, v14}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/m3;

    invoke-static {v14}, Lu3/s;->f(Ljava/lang/Object;)V

    invoke-virtual {v14}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/m3;->b()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r3;

    move-result-object v14

    :goto_14
    move-object/from16 v28, v14

    goto :goto_15

    :cond_1e
    sget-object v14, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p3;->J:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n3;

    sget-object v14, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r3;->M:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r3;

    goto :goto_14

    :goto_15
    new-instance v14, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c4;

    invoke-virtual {v9}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->p()Ljava/lang/String;

    move-result-object v25

    invoke-static {v13, v10}, LP3/r0;->a(Ljava/util/List;Landroid/graphics/Matrix;)Landroid/graphics/Rect;

    move-result-object v24

    invoke-virtual {v9}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->u()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k;

    move-result-object v15

    invoke-virtual {v15}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k;->p()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    move-result-object v15

    invoke-static {v15}, LP3/s0;->a(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;)Ljava/lang/String;

    move-result-object v26

    invoke-static/range {v28 .. v28}, Lu3/s;->f(Ljava/lang/Object;)V

    invoke-virtual {v9}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->r()F

    move-result v22

    invoke-virtual {v11}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k4;->o()F

    move-result v23

    move-object/from16 v21, v14

    move-object/from16 v27, v13

    invoke-direct/range {v21 .. v28}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c4;-><init>(FFLandroid/graphics/Rect;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    invoke-virtual {v9}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->s()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v12, v11}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_1f

    invoke-virtual {v12, v11}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/m3;

    goto :goto_16

    :cond_1f
    new-instance v11, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/m3;

    invoke-direct {v11}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/m3;-><init>()V

    invoke-virtual {v9}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->s()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v12, v9, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v9, v11

    :goto_16
    invoke-static {v9}, Lu3/s;->f(Ljava/lang/Object;)V

    invoke-virtual {v9, v14}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/m3;->a(Lv3/a;)V

    goto/16 :goto_13

    :goto_17
    add-int/2addr v8, v9

    goto/16 :goto_12

    :cond_20
    new-instance v7, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/m3;

    invoke-direct {v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/m3;-><init>()V

    const/4 v8, 0x0

    :goto_18
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v9

    if-ge v8, v9, :cond_24

    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;

    invoke-virtual {v9}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->q()I

    move-result v11

    const/4 v13, 0x4

    if-eq v11, v13, :cond_21

    move-object/from16 p1, v0

    :goto_19
    const/4 v9, 0x1

    goto :goto_1b

    :cond_21
    invoke-virtual {v9}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->t()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/e;

    move-result-object v11

    invoke-static {v11}, LP3/r0;->b(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/e;)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k4;

    move-result-object v11

    invoke-static {v11}, LP3/r0;->c(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k4;)Ljava/util/List;

    move-result-object v11

    sget-object v14, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p3;->J:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n3;

    sget-object v14, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r3;->M:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r3;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v12, v15}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_22

    invoke-virtual {v12, v15}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/m3;

    invoke-static {v14}, Lu3/s;->f(Ljava/lang/Object;)V

    invoke-virtual {v14}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/m3;->b()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r3;

    move-result-object v14

    invoke-virtual {v12, v15}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_22
    new-instance v15, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/a4;

    new-instance v13, Lg4/a;

    move-object/from16 p1, v0

    const/16 v0, 0x12

    invoke-direct {v13, v0}, Lg4/a;-><init>(I)V

    if-eqz v14, :cond_23

    new-instance v0, LP3/w;

    invoke-direct {v0, v14, v13}, LP3/w;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r3;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h3;)V

    goto :goto_1a

    :cond_23
    new-instance v0, LP3/x;

    invoke-direct {v0, v14, v13}, LP3/x;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r3;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h3;)V

    :goto_1a
    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->j(Ljava/util/AbstractList;)Ljava/lang/String;

    move-result-object v22

    invoke-static {v11, v10}, LP3/r0;->a(Ljava/util/List;Landroid/graphics/Matrix;)Landroid/graphics/Rect;

    move-result-object v23

    invoke-virtual {v9}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o;->u()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k;->p()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;

    move-result-object v0

    invoke-static {v0}, LP3/s0;->a(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/C5;)Ljava/lang/String;

    move-result-object v25

    invoke-static {v14}, Lu3/s;->f(Ljava/lang/Object;)V

    move-object/from16 v21, v15

    move-object/from16 v24, v11

    move-object/from16 v26, v14

    invoke-direct/range {v21 .. v26}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/a4;-><init>(Ljava/lang/String;Landroid/graphics/Rect;Ljava/util/List;Ljava/lang/String;Ljava/util/List;)V

    invoke-virtual {v7, v15}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/m3;->a(Lv3/a;)V

    goto :goto_19

    :goto_1b
    add-int/2addr v8, v9

    move-object/from16 v0, p1

    goto/16 :goto_18

    :cond_24
    invoke-virtual {v12}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_25
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_26

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/m3;

    invoke-virtual {v8}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/m3;->b()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r3;

    move-result-object v8

    iget v9, v8, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r3;->L:I

    const/4 v10, 0x0

    :goto_1c
    if-ge v10, v9, :cond_25

    invoke-virtual {v8, v10}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r3;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c4;

    new-instance v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/a4;

    filled-new-array {v11}, [Ljava/lang/Object;

    move-result-object v13

    new-instance v14, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r3;

    const/4 v15, 0x1

    invoke-direct {v14, v15, v13}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r3;-><init>(I[Ljava/lang/Object;)V

    iget-object v13, v11, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c4;->K:Ljava/util/List;

    iget-object v15, v11, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c4;->L:Ljava/lang/String;

    move-object/from16 p1, v0

    iget-object v0, v11, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c4;->I:Ljava/lang/String;

    iget-object v11, v11, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c4;->J:Landroid/graphics/Rect;

    move-object/from16 v21, v12

    move-object/from16 v22, v0

    move-object/from16 v23, v11

    move-object/from16 v24, v13

    move-object/from16 v25, v15

    move-object/from16 v26, v14

    invoke-direct/range {v21 .. v26}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/a4;-><init>(Ljava/lang/String;Landroid/graphics/Rect;Ljava/util/List;Ljava/lang/String;Ljava/util/List;)V

    invoke-virtual {v7, v12}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/m3;->a(Lv3/a;)V

    const/4 v11, 0x1

    add-int/2addr v10, v11

    move-object/from16 v0, p1

    goto :goto_1c

    :cond_26
    invoke-virtual {v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/m3;->b()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r3;

    move-result-object v0

    new-instance v7, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d4;

    new-instance v8, Li4/b;

    const/16 v9, 0x12

    invoke-direct {v8, v9}, Li4/b;-><init>(I)V

    if-eqz v0, :cond_27

    new-instance v9, LP3/w;

    invoke-direct {v9, v0, v8}, LP3/w;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r3;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h3;)V

    goto :goto_1d

    :cond_27
    new-instance v9, LP3/x;

    invoke-direct {v9, v0, v8}, LP3/x;-><init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r3;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h3;)V

    :goto_1d
    invoke-static {v9}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->j(Ljava/util/AbstractList;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d4;-><init>(Ljava/lang/String;Ljava/util/List;)V

    sget-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r3;->M:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r3;

    invoke-direct {v5, v6, v7, v0, v4}, Lq4/a;-><init>(Lq4/b;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d4;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r3;Z)V

    const/4 v0, 0x0

    iput-boolean v0, v2, Lq4/e;->e:Z

    move-object v0, v5

    goto :goto_1f

    :cond_28
    :try_start_2
    new-instance v0, Le4/a;

    iget v2, v12, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/U3;->I:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x3

    invoke-direct {v0, v4, v2}, Le4/a;-><init>(ILjava/lang/String;)V

    throw v0
    :try_end_2
    .catch Le4/a; {:try_start_2 .. :try_end_2} :catch_0

    :goto_1e
    new-instance v2, Landroid/os/RemoteException;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "Failed to process input image."

    invoke-virtual {v4, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    new-instance v0, Lq4/b;

    new-instance v4, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/j3;

    invoke-direct {v4, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/j3;-><init>(Ljava/lang/Object;)V

    invoke-direct {v0, v7, v4}, Lq4/b;-><init>(ILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i3;)V

    invoke-static {v0}, Lq4/a;->a(Lq4/b;)Lq4/a;

    move-result-object v0

    :goto_1f
    iget-object v2, v0, Lq4/a;->a:Lq4/b;

    iget-object v4, v2, Lq4/b;->b:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i3;

    invoke-virtual {v4}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i3;->c()Z

    move-result v4

    if-nez v4, :cond_29

    iget-object v0, v0, Lq4/a;->b:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d4;

    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    const/4 v2, 0x1

    invoke-virtual {v3, v2}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {v0, v3, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d4;->writeToParcel(Landroid/os/Parcel;I)V

    goto/16 :goto_26

    :cond_29
    iget-object v0, v2, Lq4/b;->b:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i3;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i3;->a()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/RemoteException;

    throw v0

    :cond_2a
    new-instance v0, Landroid/os/RemoteException;

    const-string v2, "Process is started without initiation."

    invoke-direct {v0, v2}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2b
    iget-object v0, v1, Ln4/a;->f:Lq4/e;

    if-eqz v0, :cond_31

    iget-object v2, v0, Lq4/e;->c:Lq4/d;

    if-eqz v2, :cond_30

    iget-boolean v4, v0, Lq4/e;->d:Z

    const-wide/16 v5, 0x0

    if-eqz v4, :cond_2e

    iget-wide v7, v2, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->c:J

    cmp-long v4, v7, v5

    if-eqz v4, :cond_2d

    iget-object v2, v2, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->b:Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;

    invoke-interface {v2, v7, v8}, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->stop(J)Z

    move-result v2

    if-eqz v2, :cond_2c

    goto :goto_20

    :cond_2c
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Pipeline did not stop successfully."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Pipeline has been closed or was not initialized"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2e
    :goto_20
    iget-object v2, v0, Lq4/e;->c:Lq4/d;

    monitor-enter v2

    :try_start_3
    iget-wide v7, v2, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->c:J

    cmp-long v4, v7, v5

    if-eqz v4, :cond_2f

    iget-object v4, v2, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->b:Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;

    invoke-interface {v4, v7, v8}, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->stop(J)Z

    iget-object v4, v2, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->b:Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;

    iget-wide v7, v2, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->c:J

    iget-wide v9, v2, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->d:J

    iget-wide v11, v2, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->e:J

    iget-wide v13, v2, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->f:J

    iget-wide v5, v2, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->g:J

    move-object/from16 v21, v4

    move-wide/from16 v22, v7

    move-wide/from16 v24, v9

    move-wide/from16 v26, v11

    move-wide/from16 v28, v13

    move-wide/from16 v30, v5

    invoke-interface/range {v21 .. v31}, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->close(JJJJJ)V

    const-wide/16 v4, 0x0

    iput-wide v4, v2, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->c:J

    iget-object v4, v2, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/b;->b:Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;

    invoke-interface {v4}, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->n()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :cond_2f
    monitor-exit v2

    const/4 v2, 0x0

    goto :goto_21

    :catchall_0
    move-exception v0

    goto :goto_22

    :goto_21
    iput-object v2, v0, Lq4/e;->c:Lq4/d;

    :cond_30
    const/4 v2, 0x0

    goto :goto_23

    :goto_22
    :try_start_4
    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v0

    :goto_23
    iput-boolean v2, v0, Lq4/e;->d:Z

    const/4 v2, 0x1

    iput-boolean v2, v0, Lq4/e;->e:Z

    const/4 v0, 0x0

    iput-object v0, v1, Ln4/a;->f:Lq4/e;

    :cond_31
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    :goto_24
    const/4 v2, 0x1

    goto :goto_26

    :cond_32
    iget-object v0, v1, Ln4/a;->f:Lq4/e;

    if-nez v0, :cond_38

    const-string v0, "mlkit_google_ocr_pipeline"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    iget-object v0, v1, Ln4/a;->e:Ljava/lang/String;

    if-eqz v0, :cond_33

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_34

    :cond_33
    const-string v0, ""

    :cond_34
    iget-object v2, v1, Ln4/a;->b:Ljava/lang/String;

    if-eqz v2, :cond_37

    iget-object v4, v1, Ln4/a;->d:Ljava/lang/String;

    if-nez v4, :cond_35

    const-string v4, "mlkit-google-ocr-models"

    :cond_35
    new-instance v5, Lq4/c;

    iget-boolean v6, v1, Ln4/a;->c:Z

    invoke-direct {v5, v2, v4, v0, v6}, Lq4/c;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    new-instance v0, Lq4/e;

    iget-object v2, v1, Ln4/a;->a:Landroid/content/Context;

    invoke-direct {v0, v2, v5}, Lq4/e;-><init>(Landroid/content/Context;Lq4/c;)V

    iput-object v0, v1, Ln4/a;->f:Lq4/e;

    invoke-virtual {v0}, Lq4/e;->a()Lq4/b;

    move-result-object v0

    iget-object v2, v0, Lq4/b;->b:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i3;

    invoke-virtual {v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i3;->c()Z

    move-result v2

    if-nez v2, :cond_36

    goto :goto_25

    :cond_36
    iget-object v0, v0, Lq4/b;->b:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i3;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i3;->a()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/RemoteException;

    throw v0

    :cond_37
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v2, "Null configLabel"

    invoke-direct {v0, v2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_38
    :goto_25
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_24

    :goto_26
    return v2
.end method
