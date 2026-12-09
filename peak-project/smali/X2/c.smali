.class public final LX2/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# instance fields
.field public a:LX2/Y;

.field public final b:LK4/e;

.field public final c:LK4/c;

.field public final d:LK4/c;

.field public final e:Landroid/hardware/SensorManager;

.field public final f:Landroid/hardware/Sensor;

.field public final g:Landroid/hardware/Sensor;

.field public final h:Landroid/hardware/Sensor;

.field public final i:Ljava/io/BufferedWriter;

.field public final j:Lv0/g0;

.field public k:J

.field public l:Z

.field public m:Z

.field public n:F

.field public o:F

.field public p:F

.field public q:J

.field public r:J

.field public s:F

.field public t:F

.field public u:F

.field public v:F


# direct methods
.method public constructor <init>(Landroid/content/Context;LX2/Y;LX2/f;LK4/c;LK4/c;I)V
    .locals 2

    and-int/lit8 v0, p6, 0x4

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move-object p3, v1

    :cond_0
    and-int/lit8 v0, p6, 0x8

    if-eqz v0, :cond_1

    move-object p4, v1

    :cond_1
    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_2

    move-object p5, v1

    :cond_2
    const-string p6, "context"

    invoke-static {p1, p6}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p6, "counter"

    invoke-static {p2, p6}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, LX2/c;->a:LX2/Y;

    iput-object p3, p0, LX2/c;->b:LK4/e;

    iput-object p4, p0, LX2/c;->c:LK4/c;

    iput-object p5, p0, LX2/c;->d:LK4/c;

    const-string p2, "sensor"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    const-string p3, "null cannot be cast to non-null type android.hardware.SensorManager"

    invoke-static {p2, p3}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/hardware/SensorManager;

    iput-object p2, p0, LX2/c;->e:Landroid/hardware/SensorManager;

    const/4 p3, 0x1

    invoke-virtual {p2, p3}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p3

    iput-object p3, p0, LX2/c;->f:Landroid/hardware/Sensor;

    const/4 p3, 0x4

    invoke-virtual {p2, p3}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p4

    iput-object p4, p0, LX2/c;->g:Landroid/hardware/Sensor;

    const/16 p4, 0x8

    invoke-virtual {p2, p4}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p2

    iput-object p2, p0, LX2/c;->h:Landroid/hardware/Sensor;

    :try_start_0
    invoke-static {p1}, LI2/a;->a(Landroid/content/Context;)Z

    move-result p2

    if-nez p2, :cond_3

    move-object p1, v1

    goto/16 :goto_4

    :cond_3
    invoke-virtual {p1, v1}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p2

    if-nez p2, :cond_4

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p2

    goto :goto_0

    :catchall_0
    move-exception p1

    goto/16 :goto_3

    :cond_4
    :goto_0
    new-instance p1, LX2/a;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p2, p1}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_6

    new-instance p4, LX2/b;

    invoke-direct {p4}, Ljava/lang/Object;-><init>()V

    array-length p5, p1

    if-nez p5, :cond_5

    goto :goto_1

    :cond_5
    array-length p5, p1

    invoke-static {p1, p5}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    const-string p5, "copyOf(...)"

    invoke-static {p1, p5}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, p4}, Ly4/k;->q([Ljava/lang/Object;Ljava/util/Comparator;)V

    :goto_1
    invoke-static {p1}, Ly4/k;->a([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-static {p3, p1}, Ly4/l;->p(ILjava/util/List;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/io/File;

    invoke-virtual {p3}, Ljava/io/File;->delete()Z

    goto :goto_2

    :cond_6
    new-instance p1, Ljava/io/File;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p3

    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    const-string p6, "autocount-"

    invoke-virtual {p5, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p3, ".csv"

    invoke-virtual {p5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p1, p2, p3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sget-object p2, LS4/a;->a:Ljava/nio/charset/Charset;

    new-instance p3, Ljava/io/OutputStreamWriter;

    new-instance p4, Ljava/io/FileOutputStream;

    invoke-direct {p4, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {p3, p4, p2}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    new-instance p1, Ljava/io/BufferedWriter;

    const/16 p2, 0x2000

    invoke-direct {p1, p3, p2}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;I)V

    const-string p2, "t_ns,x,y,z,signal,reps,gx,gy,gz,prox\n"

    invoke-virtual {p1, p2}, Ljava/io/Writer;->write(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_4

    :goto_3
    invoke-static {p1}, LP3/g5;->a(Ljava/lang/Throwable;)Lx4/h;

    move-result-object p1

    :goto_4
    instance-of p2, p1, Lx4/h;

    if-eqz p2, :cond_7

    goto :goto_5

    :cond_7
    move-object v1, p1

    :goto_5
    check-cast v1, Ljava/io/BufferedWriter;

    iput-object v1, p0, LX2/c;->i:Ljava/io/BufferedWriter;

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p1

    iput-object p1, p0, LX2/c;->j:Lv0/g0;

    const/high16 p1, -0x40800000    # -1.0f

    iput p1, p0, LX2/c;->v:F

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    const-wide/16 v0, 0x0

    iput-wide v0, p0, LX2/c;->k:J

    const/4 v0, 0x1

    iget-object v1, p0, LX2/c;->e:Landroid/hardware/SensorManager;

    iget-object v2, p0, LX2/c;->f:Landroid/hardware/Sensor;

    if-eqz v2, :cond_0

    invoke-virtual {v1, p0, v2, v0}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    :cond_0
    iget-object v2, p0, LX2/c;->g:Landroid/hardware/Sensor;

    if-eqz v2, :cond_1

    invoke-virtual {v1, p0, v2, v0}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    :cond_1
    iget-object v0, p0, LX2/c;->h:Landroid/hardware/Sensor;

    if-eqz v0, :cond_2

    const/4 v2, 0x3

    invoke-virtual {v1, p0, v0, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    :cond_2
    return-void
.end method

.method public final b()V
    .locals 1

    iget-object v0, p0, LX2/c;->e:Landroid/hardware/SensorManager;

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    :try_start_0
    iget-object v0, p0, LX2/c;->i:Ljava/io/BufferedWriter;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/BufferedWriter;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {v0}, LP3/g5;->a(Ljava/lang/Throwable;)Lx4/h;

    :cond_0
    :goto_0
    return-void
.end method

.method public final onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    return-void
.end method

.method public final onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 19

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, ","

    const-string v3, "e"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, v0, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v3}, Landroid/hardware/Sensor;->getType()I

    move-result v3

    const/4 v4, 0x2

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-eq v3, v8, :cond_6

    const/4 v2, 0x4

    if-eq v3, v2, :cond_5

    const/16 v2, 0x8

    if-eq v3, v2, :cond_0

    goto/16 :goto_9

    :cond_0
    iget-object v2, v0, Landroid/hardware/SensorEvent;->values:[F

    aget v2, v2, v7

    iput v2, v1, LX2/c;->v:F

    iget-object v3, v1, LX2/c;->h:Landroid/hardware/Sensor;

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Landroid/hardware/Sensor;->getMaximumRange()F

    move-result v3

    goto :goto_0

    :cond_1
    const/high16 v3, 0x40a00000    # 5.0f

    :goto_0
    cmpg-float v2, v2, v3

    if-gez v2, :cond_2

    move v7, v8

    :cond_2
    iget-object v2, v1, LX2/c;->j:Lv0/g0;

    const-wide v3, 0xb2d05e00L

    if-eqz v7, :cond_4

    invoke-virtual {v2}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    if-nez v9, :cond_4

    iget-wide v9, v1, LX2/c;->k:J

    cmp-long v11, v9, v5

    if-eqz v11, :cond_3

    iget-wide v11, v0, Landroid/hardware/SensorEvent;->timestamp:J

    sub-long/2addr v11, v9

    cmp-long v9, v11, v3

    if-gez v9, :cond_4

    :cond_3
    sget-object v9, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v2, v9}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    :cond_4
    invoke-virtual {v2}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_1c

    if-nez v7, :cond_1c

    iget-boolean v2, v1, LX2/c;->l:Z

    if-nez v2, :cond_1c

    iget-wide v9, v1, LX2/c;->k:J

    cmp-long v2, v9, v5

    if-eqz v2, :cond_1c

    iget-wide v5, v0, Landroid/hardware/SensorEvent;->timestamp:J

    sub-long v9, v5, v9

    cmp-long v0, v9, v3

    if-lez v0, :cond_1c

    iput-boolean v8, v1, LX2/c;->l:Z

    iget-object v0, v1, LX2/c;->c:LK4/c;

    if-eqz v0, :cond_1c

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v0, v2}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_9

    :cond_5
    iget-object v0, v0, Landroid/hardware/SensorEvent;->values:[F

    aget v2, v0, v7

    iput v2, v1, LX2/c;->s:F

    aget v2, v0, v8

    iput v2, v1, LX2/c;->t:F

    aget v0, v0, v4

    iput v0, v1, LX2/c;->u:F

    goto/16 :goto_9

    :cond_6
    iget-wide v9, v1, LX2/c;->k:J

    cmp-long v3, v9, v5

    if-nez v3, :cond_7

    iget-wide v9, v0, Landroid/hardware/SensorEvent;->timestamp:J

    iput-wide v9, v1, LX2/c;->k:J

    :cond_7
    iget-boolean v3, v1, LX2/c;->m:Z

    if-eqz v3, :cond_a

    iget-object v3, v1, LX2/c;->d:LK4/c;

    if-eqz v3, :cond_a

    iget-wide v9, v0, Landroid/hardware/SensorEvent;->timestamp:J

    iget-wide v11, v1, LX2/c;->k:J

    sub-long/2addr v9, v11

    const-wide/32 v11, 0x77359400

    cmp-long v9, v9, v11

    if-lez v9, :cond_a

    iget-object v9, v0, Landroid/hardware/SensorEvent;->values:[F

    aget v10, v9, v7

    iget v11, v1, LX2/c;->n:F

    sub-float/2addr v10, v11

    aget v11, v9, v8

    iget v12, v1, LX2/c;->o:F

    sub-float/2addr v11, v12

    aget v9, v9, v4

    iget v12, v1, LX2/c;->p:F

    sub-float/2addr v9, v12

    mul-float/2addr v10, v10

    mul-float/2addr v11, v11

    add-float/2addr v11, v10

    mul-float/2addr v9, v9

    add-float/2addr v9, v11

    float-to-double v9, v9

    invoke-static {v9, v10}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v9

    double-to-float v9, v9

    const/high16 v10, 0x40c00000    # 6.0f

    cmpl-float v9, v9, v10

    if-lez v9, :cond_a

    iget-wide v9, v0, Landroid/hardware/SensorEvent;->timestamp:J

    iget-wide v11, v1, LX2/c;->q:J

    sub-long v11, v9, v11

    const-wide/32 v13, 0x5f5e100

    cmp-long v11, v11, v13

    if-lez v11, :cond_9

    iget-wide v11, v1, LX2/c;->r:J

    cmp-long v13, v11, v5

    if-eqz v13, :cond_8

    sub-long v11, v9, v11

    const-wide/32 v13, 0x7270e00

    cmp-long v13, v13, v11

    if-gtz v13, :cond_8

    const-wide/32 v13, 0x35a4e901

    cmp-long v11, v11, v13

    if-gez v11, :cond_8

    iput-wide v5, v1, LX2/c;->r:J

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-interface {v3, v11}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_8
    iput-wide v9, v1, LX2/c;->r:J

    :cond_9
    :goto_1
    iput-wide v9, v1, LX2/c;->q:J

    :cond_a
    iget-object v3, v0, Landroid/hardware/SensorEvent;->values:[F

    aget v9, v3, v7

    iput v9, v1, LX2/c;->n:F

    aget v10, v3, v8

    iput v10, v1, LX2/c;->o:F

    aget v3, v3, v4

    iput v3, v1, LX2/c;->p:F

    iput-boolean v8, v1, LX2/c;->m:Z

    iget-object v11, v1, LX2/c;->a:LX2/Y;

    iget-wide v12, v0, Landroid/hardware/SensorEvent;->timestamp:J

    iget-wide v14, v11, LX2/Y;->h:J

    cmp-long v5, v14, v5

    const v6, 0x4e6e6b28    # 1.0E9f

    if-nez v5, :cond_b

    iput-wide v12, v11, LX2/Y;->h:J

    iput v9, v11, LX2/Y;->i:F

    iput v10, v11, LX2/Y;->j:F

    iput v3, v11, LX2/Y;->k:F

    goto/16 :goto_8

    :cond_b
    sub-long v14, v12, v14

    long-to-float v5, v14

    div-float/2addr v5, v6

    const v14, 0x3a83126f    # 0.001f

    const v15, 0x3dcccccd    # 0.1f

    invoke-static {v5, v14, v15}, LO3/y3;->d(FFF)F

    move-result v5

    iput-wide v12, v11, LX2/Y;->h:J

    const/high16 v14, 0x40000000    # 2.0f

    add-float/2addr v14, v5

    div-float v14, v5, v14

    iget v4, v11, LX2/Y;->i:F

    sub-float v16, v9, v4

    mul-float v16, v16, v14

    add-float v4, v16, v4

    iput v4, v11, LX2/Y;->i:F

    iget v8, v11, LX2/Y;->j:F

    sub-float v17, v10, v8

    mul-float v17, v17, v14

    add-float v8, v17, v8

    iput v8, v11, LX2/Y;->j:F

    iget v7, v11, LX2/Y;->k:F

    sub-float v18, v3, v7

    mul-float v18, v18, v14

    add-float v7, v18, v7

    iput v7, v11, LX2/Y;->k:F

    mul-float/2addr v4, v4

    mul-float/2addr v8, v8

    add-float/2addr v8, v4

    mul-float/2addr v7, v7

    add-float/2addr v7, v8

    float-to-double v7, v7

    invoke-static {v7, v8}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v7

    double-to-float v4, v7

    invoke-static {v4, v15}, LO3/y3;->a(FF)F

    move-result v4

    iget v7, v11, LX2/Y;->i:F

    mul-float/2addr v9, v7

    iget v7, v11, LX2/Y;->j:F

    mul-float/2addr v10, v7

    add-float/2addr v10, v9

    iget v7, v11, LX2/Y;->k:F

    mul-float/2addr v3, v7

    add-float/2addr v3, v10

    div-float/2addr v3, v4

    sub-float/2addr v3, v4

    iget v4, v11, LX2/Y;->l:F

    sub-float/2addr v3, v4

    const v7, 0x3df5c28f    # 0.12f

    add-float/2addr v7, v5

    div-float v7, v5, v7

    mul-float/2addr v7, v3

    add-float/2addr v7, v4

    iput v7, v11, LX2/Y;->l:F

    iget v3, v11, LX2/Y;->m:F

    sub-float v4, v7, v3

    const/high16 v8, 0x3fc00000    # 1.5f

    add-float v9, v5, v8

    div-float/2addr v5, v9

    mul-float/2addr v5, v4

    add-float/2addr v5, v3

    iput v5, v11, LX2/Y;->m:F

    sub-float/2addr v7, v5

    iput v7, v11, LX2/Y;->e:F

    long-to-float v3, v12

    div-float/2addr v3, v6

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v5

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    new-instance v7, Lx4/f;

    invoke-direct {v7, v4, v5}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v4, v11, LX2/Y;->n:Ly4/j;

    invoke-virtual {v4, v7}, Ly4/j;->addLast(Ljava/lang/Object;)V

    :goto_2
    invoke-virtual {v4}, Ly4/j;->first()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lx4/f;

    iget-object v5, v5, Lx4/f;->I:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->floatValue()F

    move-result v5

    const/high16 v7, 0x3f000000    # 0.5f

    sub-float v7, v3, v7

    cmpg-float v5, v5, v7

    if-gez v5, :cond_c

    invoke-virtual {v4}, Ly4/j;->removeFirst()Ljava/lang/Object;

    goto :goto_2

    :cond_c
    invoke-virtual {v4}, Ljava/util/AbstractList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1d

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lx4/f;

    iget-object v5, v5, Lx4/f;->J:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->floatValue()F

    move-result v5

    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_d

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lx4/f;

    iget-object v7, v7, Lx4/f;->J:Ljava/lang/Object;

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->floatValue()F

    move-result v7

    invoke-static {v5, v7}, Ljava/lang/Math;->max(FF)F

    move-result v5

    goto :goto_3

    :cond_d
    iput v5, v11, LX2/Y;->f:F

    iget v4, v11, LX2/Y;->q:F

    const/4 v5, 0x0

    cmpg-float v4, v4, v5

    if-gez v4, :cond_e

    iput v3, v11, LX2/Y;->q:F

    :cond_e
    iget v4, v11, LX2/Y;->q:F

    sub-float v4, v3, v4

    cmpg-float v4, v4, v8

    if-gez v4, :cond_f

    goto/16 :goto_8

    :cond_f
    iget v4, v11, LX2/Y;->g:F

    cmpl-float v7, v4, v5

    const v8, 0x3f4ccccd    # 0.8f

    if-lez v7, :cond_10

    const v7, 0x3ee66666    # 0.45f

    mul-float/2addr v4, v7

    invoke-static {v4, v8}, Ljava/lang/Math;->max(FF)F

    move-result v4

    goto :goto_4

    :cond_10
    const v4, 0x3f99999a    # 1.2f

    :goto_4
    iget-boolean v7, v11, LX2/Y;->o:Z

    const/high16 v9, -0x40800000    # -1.0f

    if-eqz v7, :cond_14

    iget v7, v11, LX2/Y;->f:F

    cmpl-float v4, v7, v4

    if-ltz v4, :cond_1a

    iget v4, v11, LX2/Y;->s:F

    sub-float v4, v3, v4

    iget v8, v11, LX2/Y;->a:F

    cmpl-float v4, v4, v8

    if-ltz v4, :cond_1a

    const/4 v4, 0x0

    iput-boolean v4, v11, LX2/Y;->o:Z

    iput v7, v11, LX2/Y;->p:F

    iput v9, v11, LX2/Y;->r:F

    iget v4, v11, LX2/Y;->c:I

    const/4 v7, 0x1

    add-int/2addr v4, v7

    iput v4, v11, LX2/Y;->c:I

    iget-object v4, v11, LX2/Y;->u:Ljava/util/ArrayList;

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget v4, v11, LX2/Y;->s:F

    cmpl-float v5, v4, v5

    iget-object v7, v11, LX2/Y;->t:Ljava/util/ArrayList;

    if-lez v5, :cond_11

    sub-float v4, v3, v4

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v7, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_11
    iput v3, v11, LX2/Y;->s:F

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x3

    if-lt v3, v4, :cond_13

    invoke-static {v7}, Ly4/l;->x(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    const/4 v4, 0x2

    invoke-static {v7, v4}, Ly4/l;->J(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v5

    invoke-static {v5}, Ly4/l;->n(Ljava/util/List;)D

    move-result-wide v4

    double-to-float v4, v4

    const v5, 0x3faccccd    # 1.35f

    mul-float/2addr v4, v5

    cmpl-float v3, v3, v4

    if-lez v3, :cond_12

    const/4 v3, 0x1

    goto :goto_5

    :cond_12
    const/4 v3, 0x0

    :goto_5
    iput-boolean v3, v11, LX2/Y;->d:Z

    :cond_13
    iget v3, v11, LX2/Y;->c:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object v4, v11, LX2/Y;->b:LK4/c;

    invoke-interface {v4, v3}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8

    :cond_14
    iget v4, v11, LX2/Y;->f:F

    iget v7, v11, LX2/Y;->p:F

    cmpl-float v7, v4, v7

    if-lez v7, :cond_15

    iput v4, v11, LX2/Y;->p:F

    :cond_15
    iget v7, v11, LX2/Y;->g:F

    cmpl-float v10, v7, v5

    if-lez v10, :cond_16

    move v10, v7

    goto :goto_6

    :cond_16
    iget v10, v11, LX2/Y;->p:F

    :goto_6
    const v12, 0x3ecccccd    # 0.4f

    mul-float/2addr v10, v12

    cmpg-float v4, v4, v10

    if-gez v4, :cond_19

    iget v4, v11, LX2/Y;->r:F

    cmpg-float v9, v4, v5

    if-gez v9, :cond_17

    iput v3, v11, LX2/Y;->r:F

    goto :goto_8

    :cond_17
    sub-float/2addr v3, v4

    cmpl-float v3, v3, v8

    if-ltz v3, :cond_1a

    const/4 v3, 0x1

    iput-boolean v3, v11, LX2/Y;->o:Z

    cmpg-float v3, v7, v5

    if-nez v3, :cond_18

    iget v3, v11, LX2/Y;->p:F

    goto :goto_7

    :cond_18
    const v3, 0x3f59999a    # 0.85f

    mul-float/2addr v7, v3

    iget v3, v11, LX2/Y;->p:F

    const v4, 0x3e19999a    # 0.15f

    mul-float/2addr v3, v4

    add-float/2addr v3, v7

    :goto_7
    iput v3, v11, LX2/Y;->g:F

    goto :goto_8

    :cond_19
    iput v9, v11, LX2/Y;->r:F

    :cond_1a
    :goto_8
    iget-object v3, v1, LX2/c;->b:LK4/e;

    if-eqz v3, :cond_1b

    iget-wide v4, v0, Landroid/hardware/SensorEvent;->timestamp:J

    long-to-float v4, v4

    div-float/2addr v4, v6

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    iget-object v5, v1, LX2/c;->a:LX2/Y;

    iget v5, v5, LX2/Y;->f:F

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-interface {v3, v4, v5}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1b
    :try_start_0
    iget-object v3, v1, LX2/c;->i:Ljava/io/BufferedWriter;

    if-eqz v3, :cond_1c

    iget-wide v4, v0, Landroid/hardware/SensorEvent;->timestamp:J

    iget-object v0, v0, Landroid/hardware/SensorEvent;->values:[F

    const/4 v6, 0x0

    aget v6, v0, v6

    const/4 v7, 0x1

    aget v7, v0, v7

    const/4 v8, 0x2

    aget v0, v0, v8

    iget-object v8, v1, LX2/c;->a:LX2/Y;

    iget v9, v8, LX2/Y;->e:F

    iget v8, v8, LX2/Y;->c:I

    iget v10, v1, LX2/c;->s:F

    iget v11, v1, LX2/c;->t:F

    iget v12, v1, LX2/c;->u:F

    iget v13, v1, LX2/c;->v:F

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, "\n"

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_9

    :catchall_0
    move-exception v0

    invoke-static {v0}, LP3/g5;->a(Ljava/lang/Throwable;)Lx4/h;

    :cond_1c
    :goto_9
    return-void

    :cond_1d
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method
