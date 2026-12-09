.class public final LV2/y0;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LV2/y0;

.field public static final b:Lx4/k;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LV2/y0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, LV2/y0;->a:LV2/y0;

    new-instance v0, LU2/b;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, LU2/b;-><init>(I)V

    invoke-static {v0}, LP3/f5;->b(LK4/a;)Lx4/k;

    move-result-object v0

    sput-object v0, LV2/y0;->b:Lx4/k;

    return-void
.end method

.method public static b([BIIZ)[B
    .locals 19

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    add-int/lit8 v3, v1, 0x1

    add-int/lit8 v4, v2, 0x1

    mul-int/2addr v4, v3

    new-array v4, v4, [J

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    if-ge v6, v2, :cond_1

    const-wide/16 v7, 0x0

    move v9, v5

    :goto_1
    if-ge v9, v1, :cond_0

    mul-int v10, v6, v1

    add-int/2addr v10, v9

    aget-byte v10, v0, v10

    and-int/lit16 v10, v10, 0xff

    int-to-long v10, v10

    add-long/2addr v7, v10

    add-int/lit8 v10, v6, 0x1

    mul-int/2addr v10, v3

    add-int/2addr v10, v9

    add-int/lit8 v10, v10, 0x1

    mul-int v11, v6, v3

    add-int/2addr v11, v9

    add-int/lit8 v11, v11, 0x1

    aget-wide v11, v4, v11

    add-long/2addr v11, v7

    aput-wide v11, v4, v10

    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_1
    array-length v6, v0

    new-array v6, v6, [B

    move v7, v5

    :goto_2
    if-ge v7, v2, :cond_5

    add-int/lit8 v8, v7, -0x1e

    invoke-static {v5, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    add-int/lit8 v9, v7, 0x1f

    invoke-static {v2, v9}, Ljava/lang/Math;->min(II)I

    move-result v9

    move v10, v5

    :goto_3
    if-ge v10, v1, :cond_4

    add-int/lit8 v11, v10, -0x1e

    invoke-static {v5, v11}, Ljava/lang/Math;->max(II)I

    move-result v11

    add-int/lit8 v12, v10, 0x1f

    invoke-static {v1, v12}, Ljava/lang/Math;->min(II)I

    move-result v12

    mul-int v13, v9, v3

    add-int v14, v13, v12

    aget-wide v14, v4, v14

    mul-int v16, v8, v3

    add-int v17, v16, v12

    aget-wide v17, v4, v17

    sub-long v14, v14, v17

    add-int/2addr v13, v11

    aget-wide v17, v4, v13

    sub-long v14, v14, v17

    add-int v16, v16, v11

    aget-wide v16, v4, v16

    add-long v14, v14, v16

    long-to-double v13, v14

    sub-int/2addr v12, v11

    sub-int v11, v9, v8

    mul-int/2addr v11, v12

    int-to-double v11, v11

    div-double/2addr v13, v11

    mul-int v11, v7, v1

    add-int/2addr v11, v10

    aget-byte v12, v0, v11

    and-int/lit16 v12, v12, 0xff

    const/16 v15, 0x19

    move-object/from16 v17, v6

    int-to-double v5, v12

    if-eqz p3, :cond_2

    sub-double/2addr v5, v13

    int-to-double v12, v15

    cmpl-double v5, v5, v12

    if-lez v5, :cond_3

    goto :goto_4

    :cond_2
    sub-double/2addr v13, v5

    int-to-double v5, v15

    cmpl-double v5, v13, v5

    if-lez v5, :cond_3

    :goto_4
    const/4 v5, 0x0

    goto :goto_5

    :cond_3
    const/4 v5, -0x1

    :goto_5
    aput-byte v5, v17, v11

    add-int/lit8 v10, v10, 0x1

    move-object/from16 v6, v17

    const/4 v5, 0x0

    goto :goto_3

    :cond_4
    move-object/from16 v17, v6

    add-int/lit8 v7, v7, 0x1

    const/4 v5, 0x0

    goto :goto_2

    :cond_5
    move-object/from16 v17, v6

    return-object v17
.end method

.method public static d([BIII)[B
    .locals 9

    array-length v0, p0

    new-array v0, v0, [B

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/16 v3, 0xff

    if-ge v2, p2, :cond_3

    move v4, v1

    :goto_1
    if-ge v4, p1, :cond_2

    neg-int v5, p3

    move v6, v3

    if-gt v5, p3, :cond_1

    :goto_2
    add-int v7, v4, v5

    if-ltz v7, :cond_0

    if-ge v7, p1, :cond_0

    mul-int v8, v2, p1

    add-int/2addr v8, v7

    aget-byte v7, p0, v8

    and-int/2addr v7, v3

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    :cond_0
    if-eq v5, p3, :cond_1

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_1
    mul-int v5, v2, p1

    add-int/2addr v5, v4

    int-to-byte v6, v6

    aput-byte v6, v0, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    array-length p0, p0

    new-array p0, p0, [B

    move v2, v1

    :goto_3
    if-ge v2, p2, :cond_7

    move v4, v1

    :goto_4
    if-ge v4, p1, :cond_6

    neg-int v5, p3

    move v6, v3

    if-gt v5, p3, :cond_5

    :goto_5
    add-int v7, v2, v5

    if-ltz v7, :cond_4

    if-ge v7, p2, :cond_4

    mul-int/2addr v7, p1

    add-int/2addr v7, v4

    aget-byte v7, v0, v7

    and-int/2addr v7, v3

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    :cond_4
    if-eq v5, p3, :cond_5

    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    :cond_5
    mul-int v5, v2, p1

    add-int/2addr v5, v4

    int-to-byte v6, v6

    aput-byte v6, p0, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    :cond_6
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_7
    return-object p0
.end method


# virtual methods
.method public final a(Landroid/content/Context;Lx/y;FFFLD4/c;)Ljava/lang/Object;
    .locals 26

    move-object/from16 v0, p6

    const/4 v1, 0x2

    const/4 v4, 0x1

    instance-of v5, v0, LV2/u0;

    if-eqz v5, :cond_0

    move-object v5, v0

    check-cast v5, LV2/u0;

    iget v6, v5, LV2/u0;->V:I

    const/high16 v7, -0x80000000

    and-int v8, v6, v7

    if-eqz v8, :cond_0

    sub-int/2addr v6, v7

    iput v6, v5, LV2/u0;->V:I

    move-object/from16 v6, p0

    goto :goto_0

    :cond_0
    new-instance v5, LV2/u0;

    move-object/from16 v6, p0

    invoke-direct {v5, v6, v0}, LV2/u0;-><init>(LV2/y0;LD4/c;)V

    :goto_0
    iget-object v0, v5, LV2/u0;->T:Ljava/lang/Object;

    sget-object v7, LC4/a;->I:LC4/a;

    iget v8, v5, LV2/u0;->V:I

    const/4 v9, 0x0

    if-eqz v8, :cond_2

    if-ne v8, v4, :cond_1

    iget v8, v5, LV2/u0;->S:I

    iget v10, v5, LV2/u0;->R:I

    iget v11, v5, LV2/u0;->Q:F

    iget v12, v5, LV2/u0;->P:F

    iget v13, v5, LV2/u0;->O:F

    iget-object v14, v5, LV2/u0;->N:Ljava/util/ArrayList;

    iget-object v15, v5, LV2/u0;->M:Lx/y;

    iget-object v3, v5, LV2/u0;->L:Landroid/content/Context;

    invoke-static {v0}, LP3/g5;->b(Ljava/lang/Object;)V

    move/from16 v24, v11

    move-object v11, v5

    move v5, v13

    move v13, v10

    move/from16 v10, v24

    move/from16 v25, v12

    move v12, v8

    move/from16 v8, v25

    goto :goto_3

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v0}, LP3/g5;->b(Ljava/lang/Object;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v3, p2

    move/from16 v8, p4

    move/from16 v10, p5

    move-object v14, v0

    move-object v11, v5

    const/4 v12, 0x0

    const/4 v13, 0x5

    move-object/from16 v0, p1

    move/from16 v5, p3

    :goto_1
    if-ge v12, v13, :cond_a

    sget-object v16, LV2/y0;->a:LV2/y0;

    if-nez v12, :cond_3

    move/from16 v22, v4

    goto :goto_2

    :cond_3
    const/16 v22, 0x0

    :goto_2
    iput-object v0, v11, LV2/u0;->L:Landroid/content/Context;

    iput-object v3, v11, LV2/u0;->M:Lx/y;

    iput-object v14, v11, LV2/u0;->N:Ljava/util/ArrayList;

    iput v5, v11, LV2/u0;->O:F

    iput v8, v11, LV2/u0;->P:F

    iput v10, v11, LV2/u0;->Q:F

    iput v13, v11, LV2/u0;->R:I

    iput v12, v11, LV2/u0;->S:I

    iput v4, v11, LV2/u0;->V:I

    move-object/from16 v17, v0

    move-object/from16 v18, v3

    move/from16 v19, v5

    move/from16 v20, v8

    move/from16 v21, v10

    move-object/from16 v23, v11

    invoke-virtual/range {v16 .. v23}, LV2/y0;->c(Landroid/content/Context;Lx/y;FFFZLD4/c;)Ljava/io/Serializable;

    move-result-object v15

    if-ne v15, v7, :cond_4

    return-object v7

    :cond_4
    move-object/from16 v24, v3

    move-object v3, v0

    move-object v0, v15

    move-object/from16 v15, v24

    :goto_3
    check-cast v0, Lx4/f;

    if-eqz v0, :cond_9

    invoke-interface {v14, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    invoke-interface {v14}, Ljava/util/Collection;->isEmpty()Z

    move-result v16

    iget-object v0, v0, Lx4/f;->I:Ljava/lang/Object;

    if-eqz v16, :cond_5

    const/4 v2, 0x0

    goto :goto_5

    :cond_5
    invoke-interface {v14}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v16

    const/16 v17, 0x0

    :cond_6
    :goto_4
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_8

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    move-object/from16 v2, v18

    check-cast v2, Lx4/f;

    iget-object v2, v2, Lx4/f;->I:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    move-object/from16 v18, v0

    check-cast v18, Ljava/lang/Number;

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Number;->floatValue()F

    move-result v18

    cmpg-float v2, v2, v18

    if-nez v2, :cond_6

    add-int/lit8 v17, v17, 0x1

    if-ltz v17, :cond_7

    goto :goto_4

    :cond_7
    invoke-static {}, LP3/v5;->i()V

    throw v9

    :cond_8
    move/from16 v2, v17

    :goto_5
    if-lt v2, v1, :cond_9

    return-object v0

    :cond_9
    add-int/2addr v12, v4

    move-object v0, v3

    move-object v3, v15

    goto/16 :goto_1

    :cond_a
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-interface {v14}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Lx4/f;

    iget-object v5, v5, Lx4/f;->I:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->floatValue()F

    move-result v5

    new-instance v7, Ljava/lang/Float;

    invoke-direct {v7, v5}, Ljava/lang/Float;-><init>(F)V

    invoke-virtual {v0, v7}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_b

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_b
    check-cast v5, Ljava/util/List;

    invoke-interface {v5, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_c
    new-instance v2, LV2/n;

    const/4 v3, 0x5

    invoke-direct {v2, v3}, LV2/n;-><init>(I)V

    new-instance v3, LV2/n;

    const/4 v5, 0x6

    invoke-direct {v3, v5}, LV2/n;-><init>(I)V

    new-array v1, v1, [LK4/c;

    const/4 v5, 0x0

    aput-object v2, v1, v5

    aput-object v3, v1, v4

    invoke-static {v1}, LO3/l;->a([LK4/c;)LA4/a;

    move-result-object v1

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0, v1}, Ly4/l;->B(Ljava/lang/Iterable;LA4/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    if-eqz v0, :cond_d

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Ljava/lang/Float;

    :cond_d
    return-object v9
.end method

.method public final c(Landroid/content/Context;Lx/y;FFFZLD4/c;)Ljava/io/Serializable;
    .locals 29

    move/from16 v0, p3

    move/from16 v1, p4

    move-object/from16 v2, p7

    const/4 v4, 0x2

    const/4 v6, 0x1

    instance-of v7, v2, LV2/v0;

    if-eqz v7, :cond_0

    move-object v7, v2

    check-cast v7, LV2/v0;

    iget v8, v7, LV2/v0;->Y:I

    const/high16 v9, -0x80000000

    and-int v10, v8, v9

    if-eqz v10, :cond_0

    sub-int/2addr v8, v9

    iput v8, v7, LV2/v0;->Y:I

    move-object/from16 v8, p0

    goto :goto_0

    :cond_0
    new-instance v7, LV2/v0;

    move-object/from16 v8, p0

    invoke-direct {v7, v8, v2}, LV2/v0;-><init>(LV2/y0;LD4/c;)V

    :goto_0
    iget-object v2, v7, LV2/v0;->W:Ljava/lang/Object;

    sget-object v9, LC4/a;->I:LC4/a;

    iget v10, v7, LV2/v0;->Y:I

    if-eqz v10, :cond_3

    if-eq v10, v6, :cond_2

    if-ne v10, v4, :cond_1

    iget v0, v7, LV2/v0;->V:I

    iget v1, v7, LV2/v0;->U:I

    iget-boolean v10, v7, LV2/v0;->T:Z

    iget v14, v7, LV2/v0;->S:F

    iget v15, v7, LV2/v0;->R:F

    iget v3, v7, LV2/v0;->Q:F

    iget-object v12, v7, LV2/v0;->P:Ljava/lang/String;

    iget-object v4, v7, LV2/v0;->O:Ljava/util/Iterator;

    iget-object v5, v7, LV2/v0;->N:Ljava/util/HashMap;

    iget-object v11, v7, LV2/v0;->M:Ljava/util/HashMap;

    iget-object v13, v7, LV2/v0;->L:Ljava/util/HashMap;

    invoke-static {v2}, LP3/g5;->b(Ljava/lang/Object;)V

    move/from16 v23, v0

    move/from16 v25, v3

    move-object v0, v9

    const/16 v3, 0xe

    goto/16 :goto_d

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-boolean v0, v7, LV2/v0;->T:Z

    iget v1, v7, LV2/v0;->S:F

    iget v3, v7, LV2/v0;->R:F

    iget v4, v7, LV2/v0;->Q:F

    invoke-static {v2}, LP3/g5;->b(Ljava/lang/Object;)V

    move/from16 v28, v3

    move v3, v0

    move v0, v4

    move-object v4, v2

    move v2, v1

    move/from16 v1, v28

    goto :goto_1

    :cond_3
    invoke-static {v2}, LP3/g5;->b(Ljava/lang/Object;)V

    const-string v2, "ScaleOCR"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "capture start focus=("

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v4, ", "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iput v0, v7, LV2/v0;->Q:F

    iput v1, v7, LV2/v0;->R:F

    move/from16 v2, p5

    iput v2, v7, LV2/v0;->S:F

    move/from16 v3, p6

    iput-boolean v3, v7, LV2/v0;->T:Z

    iput v6, v7, LV2/v0;->Y:I

    new-instance v4, LU4/g;

    invoke-static {v7}, LO3/v;->b(LB4/d;)LB4/d;

    move-result-object v5

    invoke-direct {v4, v6, v5}, LU4/g;-><init>(ILB4/d;)V

    invoke-virtual {v4}, LU4/g;->p()V

    invoke-static/range {p1 .. p1}, LO3/O2;->b(Landroid/content/Context;)Ljava/util/concurrent/Executor;

    move-result-object v5

    new-instance v10, LV2/x0;

    invoke-direct {v10, v4}, LV2/x0;-><init>(LU4/g;)V

    move-object/from16 v11, p2

    invoke-virtual {v11, v5, v10}, Lx/y;->D(Ljava/util/concurrent/Executor;LV2/x0;)V

    invoke-virtual {v4}, LU4/g;->o()Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v9, :cond_4

    return-object v9

    :cond_4
    :goto_1
    check-cast v4, Landroid/graphics/Bitmap;

    if-nez v4, :cond_5

    const-string v0, "ScaleOCR"

    const-string v1, "takePicture failed: no bitmap"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2
    const/4 v0, 0x0

    return-object v0

    :cond_5
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    int-to-float v10, v10

    div-float v11, v5, v10

    cmpl-float v11, v11, v2

    if-lez v11, :cond_6

    mul-float v11, v10, v2

    move v12, v10

    goto :goto_3

    :cond_6
    div-float v11, v5, v2

    move v12, v11

    move v11, v5

    :goto_3
    sub-float v13, v5, v11

    const/high16 v14, 0x40000000    # 2.0f

    div-float/2addr v13, v14

    sub-float v15, v10, v12

    div-float/2addr v15, v14

    const/4 v6, 0x0

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-static {v0, v6, v14}, LO3/y3;->d(FFF)F

    move-result v17

    mul-float v17, v17, v11

    add-float v17, v17, v13

    invoke-static {v1, v6, v14}, LO3/y3;->d(FFF)F

    move-result v13

    mul-float/2addr v13, v12

    add-float/2addr v13, v15

    const v14, 0x3f333333    # 0.7f

    mul-float/2addr v11, v14

    const v14, 0x3e8f5c29    # 0.28f

    mul-float/2addr v12, v14

    const/high16 v14, 0x40000000    # 2.0f

    div-float v15, v11, v14

    sub-float v15, v17, v15

    sub-float/2addr v5, v11

    invoke-static {v15, v6, v5}, LO3/y3;->d(FFF)F

    move-result v5

    invoke-static {v5}, LM4/a;->f(F)I

    move-result v5

    div-float v14, v12, v14

    sub-float/2addr v13, v14

    sub-float/2addr v10, v12

    invoke-static {v13, v6, v10}, LO3/y3;->d(FFF)F

    move-result v6

    invoke-static {v6}, LM4/a;->f(F)I

    move-result v6

    invoke-static {v11}, LM4/a;->f(F)I

    move-result v10

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v11

    sub-int/2addr v11, v5

    invoke-static {v10, v11}, Ljava/lang/Math;->min(II)I

    move-result v10

    invoke-static {v12}, LM4/a;->f(F)I

    move-result v11

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v12

    sub-int/2addr v12, v6

    invoke-static {v11, v12}, Ljava/lang/Math;->min(II)I

    move-result v11

    invoke-static {v4, v5, v6, v10, v11}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v4

    const-string v5, "createBitmap(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    const/16 v6, 0x3e8

    if-ne v5, v6, :cond_7

    goto :goto_4

    :cond_7
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    int-to-float v10, v6

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v11

    int-to-float v11, v11

    div-float/2addr v10, v11

    mul-float/2addr v10, v5

    invoke-static {v10}, LM4/a;->f(F)I

    move-result v5

    const/4 v10, 0x1

    if-ge v5, v10, :cond_8

    move v5, v10

    :cond_8
    invoke-static {v4, v6, v5, v10}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v4

    const-string v5, "createScaledBitmap(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_4
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    mul-int/2addr v6, v5

    new-array v5, v6, [I

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v20

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v23

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v24

    const/16 v22, 0x0

    const/16 v19, 0x0

    const/16 v21, 0x0

    move-object/from16 v17, v4

    move-object/from16 v18, v5

    invoke-virtual/range {v17 .. v24}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    new-array v10, v6, [B

    const/4 v11, 0x0

    :goto_5
    if-ge v11, v6, :cond_9

    aget v12, v5, v11

    shr-int/lit8 v13, v12, 0x10

    const/16 v14, 0xff

    and-int/2addr v13, v14

    shr-int/lit8 v15, v12, 0x8

    and-int/2addr v15, v14

    and-int/2addr v12, v14

    const v14, 0x3e991687    # 0.299f

    move/from16 v17, v0

    int-to-float v0, v13

    mul-float/2addr v0, v14

    const v14, 0x3f1645a2    # 0.587f

    move/from16 v18, v1

    int-to-float v1, v15

    mul-float/2addr v1, v14

    add-float/2addr v1, v0

    const v0, 0x3de978d5    # 0.114f

    int-to-float v14, v12

    mul-float/2addr v14, v0

    add-float/2addr v14, v1

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr v14, v0

    invoke-static {v15, v12}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v13, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v0

    add-float/2addr v1, v14

    invoke-static {v1}, LM4/a;->f(F)I

    move-result v0

    const/16 v1, 0xff

    const/4 v12, 0x0

    invoke-static {v0, v12, v1}, LO3/y3;->e(III)I

    move-result v0

    int-to-byte v0, v0

    aput-byte v0, v10, v11

    const/4 v0, 0x1

    add-int/2addr v11, v0

    move/from16 v0, v17

    move/from16 v1, v18

    goto :goto_5

    :cond_9
    move/from16 v17, v0

    move/from16 v18, v1

    const/4 v0, 0x1

    const/4 v12, 0x0

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    invoke-static {v10, v1, v4, v0}, LV2/y0;->b([BIIZ)[B

    move-result-object v5

    invoke-static {v10, v1, v4, v12}, LV2/y0;->b([BIIZ)[B

    move-result-object v6

    const-string v11, "bright-thin"

    invoke-static {v5, v1, v4, v0}, LV2/y0;->d([BIII)[B

    move-result-object v12

    new-instance v0, Lx4/f;

    invoke-direct {v0, v11, v12}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-string v11, "bright-mid"

    const/4 v12, 0x2

    invoke-static {v5, v1, v4, v12}, LV2/y0;->d([BIII)[B

    move-result-object v13

    new-instance v12, Lx4/f;

    invoke-direct {v12, v11, v13}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-string v11, "bright-thick"

    const/4 v13, 0x3

    invoke-static {v5, v1, v4, v13}, LV2/y0;->d([BIII)[B

    move-result-object v5

    new-instance v13, Lx4/f;

    invoke-direct {v13, v11, v5}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-string v5, "dark-thin"

    const/4 v11, 0x1

    invoke-static {v6, v1, v4, v11}, LV2/y0;->d([BIII)[B

    move-result-object v6

    new-instance v11, Lx4/f;

    invoke-direct {v11, v5, v6}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-string v5, "contrast"

    new-instance v6, Lx4/f;

    invoke-direct {v6, v5, v10}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    filled-new-array {v0, v12, v13, v11, v6}, [Lx4/f;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    new-instance v10, Ljava/util/HashMap;

    invoke-direct {v10}, Ljava/util/HashMap;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v14, v2

    move-object v13, v5

    move-object v11, v6

    move-object v5, v10

    move/from16 v15, v18

    move v10, v3

    move/from16 v3, v17

    move/from16 v28, v4

    move-object v4, v0

    move/from16 v0, v28

    :goto_6
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2e

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lx4/f;

    iget-object v6, v2, Lx4/f;->I:Ljava/lang/Object;

    move-object v12, v6

    check-cast v12, Ljava/lang/String;

    iget-object v2, v2, Lx4/f;->J:Ljava/lang/Object;

    check-cast v2, [B

    array-length v6, v2

    new-array v8, v6, [I

    move-object/from16 v17, v9

    const/4 v9, 0x0

    :goto_7
    if-ge v9, v6, :cond_a

    move/from16 v18, v6

    aget-byte v6, v2, v9

    move-object/from16 p1, v2

    const/16 v2, 0xff

    and-int/2addr v6, v2

    shl-int/lit8 v16, v6, 0x10

    const/high16 v19, -0x1000000

    or-int v16, v16, v19

    shl-int/lit8 v19, v6, 0x8

    or-int v16, v16, v19

    or-int v6, v16, v6

    aput v6, v8, v9

    const/4 v6, 0x1

    add-int/2addr v9, v6

    move-object/from16 v2, p1

    move/from16 v6, v18

    goto :goto_7

    :cond_a
    const/16 v2, 0xff

    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v8, v1, v0, v6}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v6

    const-string v8, "createBitmap(...)"

    invoke-static {v6, v8}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v13, v7, LV2/v0;->L:Ljava/util/HashMap;

    iput-object v11, v7, LV2/v0;->M:Ljava/util/HashMap;

    iput-object v5, v7, LV2/v0;->N:Ljava/util/HashMap;

    iput-object v4, v7, LV2/v0;->O:Ljava/util/Iterator;

    iput-object v12, v7, LV2/v0;->P:Ljava/lang/String;

    iput v3, v7, LV2/v0;->Q:F

    iput v15, v7, LV2/v0;->R:F

    iput v14, v7, LV2/v0;->S:F

    iput-boolean v10, v7, LV2/v0;->T:Z

    iput v1, v7, LV2/v0;->U:I

    iput v0, v7, LV2/v0;->V:I

    const/4 v8, 0x2

    iput v8, v7, LV2/v0;->Y:I

    new-instance v8, LU4/g;

    invoke-static {v7}, LO3/v;->b(LB4/d;)LB4/d;

    move-result-object v9

    const/4 v2, 0x1

    invoke-direct {v8, v2, v9}, LU4/g;-><init>(ILB4/d;)V

    invoke-virtual {v8}, LU4/g;->p()V

    sget-object v2, LV2/y0;->b:Lx4/k;

    invoke-virtual {v2}, Lx4/k;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lm4/e;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v18

    new-instance v9, Lk4/a;

    invoke-direct {v9, v6}, Lk4/a;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v20

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v21

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getAllocationByteCount()I

    move-result v6

    const-class v22, LO3/U4;

    monitor-enter v22

    move/from16 v23, v0

    move/from16 v24, v1

    const/4 v0, 0x1

    int-to-byte v1, v0

    const/4 v0, 0x2

    or-int/2addr v1, v0

    int-to-byte v0, v1

    const/4 v1, 0x3

    if-ne v0, v1, :cond_2b

    :try_start_0
    new-instance v0, LO3/N4;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const-class v1, LO3/U4;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    :try_start_1
    sget-object v25, LO3/U4;->a:LN3/s;

    if-nez v25, :cond_b

    move/from16 v25, v3

    new-instance v3, LN3/s;

    move-object/from16 p1, v4

    const/4 v4, 0x1

    invoke-direct {v3, v4}, LN3/s;-><init>(I)V

    sput-object v3, LO3/U4;->a:LN3/s;

    goto :goto_8

    :catchall_0
    move-exception v0

    goto/16 :goto_1f

    :cond_b
    move/from16 v25, v3

    move-object/from16 p1, v4

    :goto_8
    sget-object v3, LO3/U4;->a:LN3/s;

    invoke-virtual {v3, v0}, LG0/a;->j(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LO3/R4;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    monitor-exit v22

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    sub-long v3, v3, v18

    sget-object v1, LO3/p3;->J:LO3/p3;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v18

    move-object/from16 p2, v7

    iget-object v7, v0, LO3/R4;->i:Ljava/util/HashMap;

    invoke-virtual {v7, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v22

    if-nez v22, :cond_c

    move/from16 p3, v10

    move/from16 p4, v14

    move/from16 p5, v15

    goto :goto_9

    :cond_c
    invoke-virtual {v7, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v22

    check-cast v22, Ljava/lang/Long;

    invoke-virtual/range {v22 .. v22}, Ljava/lang/Long;->longValue()J

    move-result-wide v26

    sub-long v26, v18, v26

    move/from16 p3, v10

    sget-object v10, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    move/from16 p4, v14

    move/from16 p5, v15

    const-wide/16 v14, 0x1e

    invoke-virtual {v10, v14, v15}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v14

    cmp-long v10, v26, v14

    if-gtz v10, :cond_d

    goto :goto_b

    :cond_d
    :goto_9
    invoke-static/range {v18 .. v19}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-virtual {v7, v1, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, LO3/i3;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    sget-object v7, LO3/d3;->J:LO3/d3;

    iput-object v7, v1, LO3/i3;->d:Ljava/lang/Object;

    sget-object v7, LO3/j3;->J:LO3/j3;

    iput-object v7, v1, LO3/i3;->c:Ljava/lang/Object;

    const v7, 0x7fffffff

    and-int/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iput-object v6, v1, LO3/i3;->b:Ljava/lang/Object;

    and-int v6, v20, v7

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iput-object v6, v1, LO3/i3;->f:Ljava/lang/Object;

    and-int v6, v21, v7

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iput-object v6, v1, LO3/i3;->e:Ljava/io/Serializable;

    const-wide v6, 0x7fffffffffffffffL

    and-long/2addr v3, v6

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    iput-object v3, v1, LO3/i3;->a:Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iput-object v4, v1, LO3/i3;->g:Ljava/lang/Object;

    new-instance v4, LO3/k3;

    invoke-direct {v4, v1}, LO3/k3;-><init>(LO3/i3;)V

    new-instance v1, LB/d;

    const/16 v6, 0x9

    invoke-direct {v1, v3, v6}, LB/d;-><init>(CI)V

    iput-object v4, v1, LB/d;->L:Ljava/lang/Object;

    new-instance v3, Lo0/p;

    invoke-direct {v3, v1}, Lo0/p;-><init>(LB/d;)V

    iget-object v1, v0, LO3/R4;->e:LT3/j;

    invoke-virtual {v1}, LT3/j;->e()Z

    move-result v4

    if-eqz v4, :cond_e

    invoke-virtual {v1}, LT3/j;->c()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    goto :goto_a

    :cond_e
    sget-object v1, Lu3/f;->c:Lu3/f;

    iget-object v4, v0, LO3/R4;->g:Ljava/lang/String;

    invoke-virtual {v1, v4}, Lu3/f;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_a
    sget-object v4, Li4/l;->I:Li4/l;

    new-instance v6, LO3/Q4;

    invoke-direct {v6, v0, v3, v1}, LO3/Q4;-><init>(LO3/R4;Lo0/p;Ljava/lang/String;)V

    invoke-virtual {v4, v6}, Li4/l;->execute(Ljava/lang/Runnable;)V

    :goto_b
    check-cast v2, Lo4/e;

    monitor-enter v2

    :try_start_3
    iget-object v0, v2, Ll4/a;->I:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_f

    new-instance v0, Le4/a;

    const-string v1, "This detector is already closed!"

    const/16 v3, 0xe

    invoke-direct {v0, v3, v1}, Le4/a;-><init>(ILjava/lang/String;)V

    new-instance v1, LT3/j;

    invoke-direct {v1}, LT3/j;-><init>()V

    invoke-virtual {v1, v0}, LT3/j;->f(Ljava/lang/Exception;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    monitor-exit v2

    goto :goto_c

    :catchall_1
    move-exception v0

    goto/16 :goto_1e

    :cond_f
    :try_start_4
    iget v0, v9, Lk4/a;->b:I

    const/16 v1, 0x20

    if-lt v0, v1, :cond_10

    iget v0, v9, Lk4/a;->c:I

    if-lt v0, v1, :cond_10

    iget-object v0, v2, Ll4/a;->J:Lo4/a;

    iget-object v1, v2, Ll4/a;->L:Ljava/util/concurrent/Executor;

    new-instance v3, Ll4/d;

    invoke-direct {v3, v2, v9}, Ll4/d;-><init>(Lo4/e;Lk4/a;)V

    iget-object v4, v2, Ll4/a;->K:Lq3/i;

    iget-object v4, v4, Lq3/i;->J:Ljava/lang/Object;

    check-cast v4, Lh4/c;

    invoke-virtual {v0, v1, v3, v4}, Li4/e;->a(Ljava/util/concurrent/Executor;Ljava/util/concurrent/Callable;Lh4/c;)LT3/j;

    move-result-object v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    monitor-exit v2

    goto :goto_c

    :cond_10
    :try_start_5
    new-instance v0, Le4/a;

    const-string v1, "InputImage width and height should be at least 32!"

    const/4 v3, 0x3

    invoke-direct {v0, v3, v1}, Le4/a;-><init>(ILjava/lang/String;)V

    new-instance v1, LT3/j;

    invoke-direct {v1}, LT3/j;-><init>()V

    invoke-virtual {v1, v0}, LT3/j;->f(Ljava/lang/Exception;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    monitor-exit v2

    :goto_c
    new-instance v0, LV2/w0;

    const/4 v2, 0x0

    invoke-direct {v0, v2, v8}, LV2/w0;-><init>(ILjava/lang/Object;)V

    new-instance v2, Lh4/c;

    const/16 v3, 0xd

    invoke-direct {v2, v3, v0}, Lh4/c;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, LT3/f;->a:LT3/i;

    invoke-virtual {v1, v0, v2}, LT3/j;->b(Ljava/util/concurrent/Executor;LT3/d;)V

    new-instance v2, LC/f;

    const/16 v3, 0xe

    invoke-direct {v2, v3, v8}, LC/f;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v1, v0, v2}, LT3/j;->a(Ljava/util/concurrent/Executor;LT3/c;)V

    invoke-virtual {v8}, LU4/g;->o()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v0, v17

    if-ne v2, v0, :cond_11

    return-object v0

    :cond_11
    move-object/from16 v4, p1

    move-object/from16 v7, p2

    move/from16 v10, p3

    move/from16 v14, p4

    move/from16 v15, p5

    move/from16 v1, v24

    :goto_d
    check-cast v2, Lm4/d;

    if-nez v2, :cond_12

    const-string v2, "ScaleOCR"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ": recognizer failed"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-object/from16 v17, v0

    move/from16 p2, v1

    goto/16 :goto_1d

    :cond_12
    const-string v6, "ScaleOCR"

    iget-object v8, v2, Lm4/d;->b:Ljava/lang/String;

    const-string v9, "getText(...)"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v9, 0xa

    const/16 v3, 0x7c

    invoke-static {v8, v9, v3}, LS4/q;->g(Ljava/lang/String;CC)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, ": "

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v2, v2, Lm4/d;->a:Ljava/util/ArrayList;

    invoke-static {v2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    const-string v6, "getTextBlocks(...)"

    invoke-static {v2, v6}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_13

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lm4/c;

    monitor-enter v8

    :try_start_6
    iget-object v9, v8, Lm4/c;->d:Ljava/util/AbstractList;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    monitor-exit v8

    const-string v8, "getLines(...)"

    invoke-static {v9, v8}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v6, v9}, Ly4/q;->m(Ljava/util/ArrayList;Ljava/util/List;)V

    goto :goto_e

    :catchall_2
    move-exception v0

    :try_start_7
    monitor-exit v8
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    throw v0

    :cond_13
    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v6, 0x0

    :goto_f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_26

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lm4/b;

    iget-object v9, v8, Li4/e;->b:Ljava/lang/Object;

    check-cast v9, Landroid/graphics/Rect;

    if-eqz v9, :cond_14

    invoke-virtual {v9}, Landroid/graphics/Rect;->height()I

    move-result v9

    move v12, v9

    goto :goto_10

    :cond_14
    const/4 v12, 0x0

    :goto_10
    new-instance v9, LS4/i;

    const-string v3, "\\d+(?:[.,]\\d+)?"

    invoke-direct {v9, v3}, LS4/i;-><init>(Ljava/lang/String;)V

    iget-object v3, v8, Li4/e;->a:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    if-nez v3, :cond_15

    const-string v3, ""

    :cond_15
    const/16 v8, 0x4f

    move-object/from16 v17, v0

    const/16 v0, 0x30

    invoke-static {v3, v8, v0}, LS4/q;->g(Ljava/lang/String;CC)Ljava/lang/String;

    move-result-object v3

    const/16 v8, 0x6f

    invoke-static {v3, v8, v0}, LS4/q;->g(Ljava/lang/String;CC)Ljava/lang/String;

    move-result-object v3

    const/16 v8, 0x44

    invoke-static {v3, v8, v0}, LS4/q;->g(Ljava/lang/String;CC)Ljava/lang/String;

    move-result-object v3

    const/16 v8, 0x51

    invoke-static {v3, v8, v0}, LS4/q;->g(Ljava/lang/String;CC)Ljava/lang/String;

    move-result-object v0

    const/16 v3, 0x49

    const/16 v8, 0x31

    invoke-static {v0, v3, v8}, LS4/q;->g(Ljava/lang/String;CC)Ljava/lang/String;

    move-result-object v0

    const/16 v3, 0x6c

    invoke-static {v0, v3, v8}, LS4/q;->g(Ljava/lang/String;CC)Ljava/lang/String;

    move-result-object v0

    const/16 v3, 0x7c

    invoke-static {v0, v3, v8}, LS4/q;->g(Ljava/lang/String;CC)Ljava/lang/String;

    move-result-object v0

    const/16 v3, 0x69

    invoke-static {v0, v3, v8}, LS4/q;->g(Ljava/lang/String;CC)Ljava/lang/String;

    move-result-object v0

    const/16 v3, 0x53

    const/16 v8, 0x35

    invoke-static {v0, v3, v8}, LS4/q;->g(Ljava/lang/String;CC)Ljava/lang/String;

    move-result-object v0

    const/16 v3, 0x73

    invoke-static {v0, v3, v8}, LS4/q;->g(Ljava/lang/String;CC)Ljava/lang/String;

    move-result-object v0

    const/16 v3, 0x42

    const/16 v8, 0x38

    invoke-static {v0, v3, v8}, LS4/q;->g(Ljava/lang/String;CC)Ljava/lang/String;

    move-result-object v0

    const/16 v3, 0x5a

    const/16 v8, 0x32

    invoke-static {v0, v3, v8}, LS4/q;->g(Ljava/lang/String;CC)Ljava/lang/String;

    move-result-object v0

    const/16 v3, 0x7a

    invoke-static {v0, v3, v8}, LS4/q;->g(Ljava/lang/String;CC)Ljava/lang/String;

    move-result-object v0

    const/16 v3, 0x47

    const/16 v8, 0x36

    invoke-static {v0, v3, v8}, LS4/q;->g(Ljava/lang/String;CC)Ljava/lang/String;

    move-result-object v0

    const/16 v3, 0x62

    invoke-static {v0, v3, v8}, LS4/q;->g(Ljava/lang/String;CC)Ljava/lang/String;

    move-result-object v0

    const/16 v3, 0x54

    const/16 v8, 0x37

    invoke-static {v0, v3, v8}, LS4/q;->g(Ljava/lang/String;CC)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-ltz v3, :cond_25

    new-instance v3, LS4/g;

    const/4 v8, 0x0

    invoke-direct {v3, v9, v0, v8}, LS4/g;-><init>(LS4/i;Ljava/lang/String;I)V

    sget-object v0, LS4/h;->I:LS4/h;

    new-instance v9, LR4/f;

    invoke-direct {v9, v3, v8, v0}, LR4/f;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    new-instance v0, LB0/c;

    invoke-direct {v0, v9}, LB0/c;-><init>(LR4/f;)V

    :goto_11
    invoke-virtual {v0}, LB0/c;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_24

    invoke-virtual {v0}, LB0/c;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LS4/f;

    iget-object v8, v3, LS4/f;->a:Ljava/util/regex/Matcher;

    invoke-virtual {v8}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v8

    const-string v9, "group(...)"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v9, 0x2e

    invoke-static {v8, v9}, LS4/j;->k(Ljava/lang/CharSequence;C)Z

    move-result v18

    const/16 v9, 0x2c

    const/high16 v19, 0x43960000    # 300.0f

    const/high16 v20, 0x41a00000    # 20.0f

    if-nez v18, :cond_16

    invoke-static {v8, v9}, LS4/j;->k(Ljava/lang/CharSequence;C)Z

    move-result v18

    if-eqz v18, :cond_17

    :cond_16
    move-object/from16 p3, v0

    const/16 v0, 0x2e

    goto :goto_14

    :cond_17
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    move-object/from16 p3, v0

    const/4 v0, 0x2

    if-eq v9, v0, :cond_1d

    const/4 v0, 0x3

    if-eq v9, v0, :cond_1c

    const/4 v0, 0x4

    if-eq v9, v0, :cond_19

    const/4 v0, 0x5

    if-eq v9, v0, :cond_19

    :cond_18
    const/4 v0, 0x0

    goto :goto_15

    :cond_19
    invoke-static {v8}, LS4/q;->j(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_18

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    int-to-float v0, v0

    const/high16 v8, 0x42c80000    # 100.0f

    div-float v8, v0, v8

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    cmpg-float v18, v20, v8

    if-gtz v18, :cond_1a

    cmpg-float v8, v8, v19

    if-gtz v8, :cond_1a

    goto :goto_12

    :cond_1a
    const/4 v9, 0x0

    :goto_12
    if-eqz v9, :cond_1b

    invoke-virtual {v9}, Ljava/lang/Float;->floatValue()F

    move-result v0

    goto :goto_13

    :cond_1b
    const/high16 v9, 0x41200000    # 10.0f

    div-float/2addr v0, v9

    :goto_13
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto :goto_15

    :cond_1c
    const/high16 v9, 0x41200000    # 10.0f

    invoke-static {v8}, LS4/q;->j(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_18

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v9

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto :goto_15

    :cond_1d
    invoke-static {v8}, LS4/p;->d(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v0

    goto :goto_15

    :goto_14
    invoke-static {v8, v9, v0}, LS4/q;->g(Ljava/lang/String;CC)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LS4/p;->d(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v0

    :goto_15
    if-eqz v0, :cond_1e

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v8

    cmpg-float v9, v20, v8

    if-gtz v9, :cond_1e

    cmpg-float v8, v8, v19

    if-gtz v8, :cond_1e

    goto :goto_16

    :cond_1e
    const/4 v0, 0x0

    :goto_16
    if-eqz v0, :cond_22

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    iget-object v3, v3, LS4/f;->a:Ljava/util/regex/Matcher;

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v3

    const-string v8, "group(...)"

    invoke-static {v3, v8}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    move/from16 p2, v1

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_17
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v8, v1, :cond_20

    invoke-virtual {v3, v8}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->isDigit(C)Z

    move-result v1

    if-eqz v1, :cond_1f

    const/4 v1, 0x1

    add-int/2addr v9, v1

    goto :goto_18

    :cond_1f
    const/4 v1, 0x1

    :goto_18
    add-int/2addr v8, v1

    goto :goto_17

    :cond_20
    new-instance v1, LV2/t0;

    invoke-direct {v1, v0, v9, v12}, LV2/t0;-><init>(FII)V

    if-eqz v6, :cond_21

    iget v0, v6, LV2/t0;->b:I

    if-gt v9, v0, :cond_21

    if-ne v9, v0, :cond_23

    iget v0, v6, LV2/t0;->c:I

    if-le v12, v0, :cond_23

    :cond_21
    move-object v6, v1

    goto :goto_19

    :cond_22
    move/from16 p2, v1

    :cond_23
    :goto_19
    move/from16 v1, p2

    move-object/from16 v0, p3

    goto/16 :goto_11

    :cond_24
    move-object/from16 v0, v17

    const/16 v3, 0x7c

    goto/16 :goto_f

    :cond_25
    new-instance v1, Ljava/lang/IndexOutOfBoundsException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Start index out of bounds: 0, input length: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_26
    move-object/from16 v17, v0

    move/from16 p2, v1

    if-eqz v6, :cond_2a

    iget v0, v6, LV2/t0;->a:F

    new-instance v1, Ljava/lang/Float;

    invoke-direct {v1, v0}, Ljava/lang/Float;-><init>(F)V

    iget v0, v6, LV2/t0;->a:F

    new-instance v2, Ljava/lang/Float;

    invoke-direct {v2, v0}, Ljava/lang/Float;-><init>(F)V

    invoke-virtual {v13, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_27

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v12

    const/4 v0, 0x1

    goto :goto_1a

    :cond_27
    const/4 v0, 0x1

    const/4 v12, 0x0

    :goto_1a
    add-int/2addr v12, v0

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, v12}, Ljava/lang/Integer;-><init>(I)V

    invoke-interface {v13, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget v0, v6, LV2/t0;->a:F

    new-instance v1, Ljava/lang/Float;

    invoke-direct {v1, v0}, Ljava/lang/Float;-><init>(F)V

    iget v0, v6, LV2/t0;->a:F

    new-instance v2, Ljava/lang/Float;

    invoke-direct {v2, v0}, Ljava/lang/Float;-><init>(F)V

    invoke-virtual {v11, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_28

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v12

    goto :goto_1b

    :cond_28
    const/4 v12, 0x0

    :goto_1b
    iget v0, v6, LV2/t0;->b:I

    invoke-static {v12, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    new-instance v2, Ljava/lang/Integer;

    invoke-direct {v2, v0}, Ljava/lang/Integer;-><init>(I)V

    invoke-interface {v11, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget v0, v6, LV2/t0;->a:F

    new-instance v1, Ljava/lang/Float;

    invoke-direct {v1, v0}, Ljava/lang/Float;-><init>(F)V

    iget v0, v6, LV2/t0;->a:F

    new-instance v2, Ljava/lang/Float;

    invoke-direct {v2, v0}, Ljava/lang/Float;-><init>(F)V

    invoke-virtual {v5, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_29

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v12

    goto :goto_1c

    :cond_29
    const/4 v12, 0x0

    :goto_1c
    iget v0, v6, LV2/t0;->c:I

    invoke-static {v12, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    new-instance v2, Ljava/lang/Integer;

    invoke-direct {v2, v0}, Ljava/lang/Integer;-><init>(I)V

    invoke-interface {v5, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2a
    :goto_1d
    move-object/from16 v8, p0

    move/from16 v1, p2

    move-object/from16 v9, v17

    move/from16 v0, v23

    move/from16 v3, v25

    goto/16 :goto_6

    :goto_1e
    :try_start_8
    monitor-exit v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    throw v0

    :goto_1f
    :try_start_9
    monitor-exit v1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    :try_start_a
    throw v0

    :cond_2b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x1

    and-int/2addr v2, v0

    if-nez v2, :cond_2c

    const-string v2, " enableFirelog"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2c
    const/4 v2, 0x2

    and-int/2addr v0, v2

    if-nez v0, :cond_2d

    const-string v0, " firelogEventType"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2d
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Missing required properties:"

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :goto_20
    monitor-exit v22
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    throw v0

    :catchall_3
    move-exception v0

    goto :goto_20

    :cond_2e
    invoke-virtual {v13}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    const-string v1, "<get-entries>(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Iterable;

    new-instance v1, LV2/s0;

    const/4 v2, 0x0

    invoke-direct {v1, v11, v2}, LV2/s0;-><init>(Ljava/util/HashMap;I)V

    new-instance v3, LV2/s0;

    const/4 v4, 0x1

    invoke-direct {v3, v5, v4}, LV2/s0;-><init>(Ljava/util/HashMap;I)V

    const/4 v5, 0x2

    new-array v5, v5, [LK4/c;

    aput-object v1, v5, v2

    aput-object v3, v5, v4

    invoke-static {v5}, LO3/l;->a([LK4/c;)LA4/a;

    move-result-object v1

    invoke-static {v0, v1}, Ly4/l;->B(Ljava/lang/Iterable;LA4/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    if-nez v0, :cond_2f

    const-string v0, "ScaleOCR"

    const-string v1, "no number found"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_2

    :cond_2f
    const-string v1, "ScaleOCR"

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v11, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "result "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " votes="

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " digits="

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    const-string v3, "<get-key>(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_30

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v5

    goto :goto_21

    :cond_30
    move v5, v2

    :goto_21
    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, v5}, Ljava/lang/Integer;-><init>(I)V

    new-instance v2, Lx4/f;

    invoke-direct {v2, v1, v0}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v2
.end method
