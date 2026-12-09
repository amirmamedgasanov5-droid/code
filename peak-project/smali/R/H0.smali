.class public abstract LR/H0;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final synthetic a:I


# direct methods
.method static constructor <clinit>()V
    .locals 22

    const/4 v0, 0x2

    new-array v1, v0, [I

    new-array v2, v0, [F

    new-array v3, v0, [F

    filled-new-array {v2, v3}, [[F

    move-result-object v2

    const/4 v3, 0x0

    aget v1, v1, v3

    const/4 v4, 0x1

    const/4 v5, 0x3

    if-eqz v1, :cond_2

    if-eq v1, v4, :cond_0

    if-eq v1, v0, :cond_1

    if-eq v1, v5, :cond_1

    const/4 v5, 0x4

    if-eq v1, v5, :cond_2

    const/4 v5, 0x5

    if-eq v1, v5, :cond_2

    :cond_0
    move v5, v4

    goto :goto_0

    :cond_1
    move v5, v0

    :cond_2
    :goto_0
    aget-object v1, v2, v3

    aget-object v2, v2, v4

    array-length v4, v1

    div-int/2addr v4, v0

    array-length v6, v1

    rem-int/2addr v6, v0

    add-int/2addr v6, v4

    new-array v0, v6, [LR/t;

    :goto_1
    if-ge v3, v6, :cond_c

    mul-int/lit8 v4, v3, 0x2

    new-instance v7, LR/t;

    aget v8, v1, v4

    add-int/lit8 v9, v4, 0x1

    aget v10, v1, v9

    aget v4, v2, v4

    aget v9, v2, v9

    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    sub-float/2addr v4, v8

    sub-float v8, v9, v10

    const/4 v11, 0x1

    if-eq v5, v11, :cond_3

    const/4 v12, 0x4

    if-eq v5, v12, :cond_3

    const/4 v12, 0x5

    :cond_3
    const/16 v12, 0x65

    new-array v12, v12, [F

    iput-object v12, v7, LR/t;->a:[F

    const/4 v12, 0x3

    if-ne v5, v12, :cond_5

    :cond_4
    :goto_2
    move-object/from16 v17, v1

    move-object/from16 v21, v2

    goto/16 :goto_8

    :cond_5
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v12

    const v13, 0x3a83126f    # 0.001f

    cmpg-float v12, v12, v13

    if-ltz v12, :cond_4

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v12

    cmpg-float v12, v12, v13

    if-gez v12, :cond_6

    goto :goto_2

    :cond_6
    sub-float/2addr v10, v9

    sget-object v8, LR/d;->i:[F

    const/16 v9, 0x5a

    int-to-float v12, v9

    move/from16 v17, v10

    move v14, v11

    const/4 v15, 0x0

    const/16 v16, 0x0

    :goto_3
    const-wide v18, 0x4056800000000000L    # 90.0

    move/from16 v20, v12

    int-to-double v11, v14

    mul-double v11, v11, v18

    move/from16 v19, v14

    int-to-double v13, v9

    div-double/2addr v11, v13

    invoke-static {v11, v12}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v11

    double-to-float v11, v11

    float-to-double v11, v11

    invoke-static {v11, v12}, Ljava/lang/Math;->sin(D)D

    move-result-wide v13

    double-to-float v13, v13

    invoke-static {v11, v12}, Ljava/lang/Math;->cos(D)D

    move-result-wide v11

    double-to-float v11, v11

    mul-float/2addr v13, v4

    mul-float/2addr v11, v10

    sub-float v12, v13, v16

    move v14, v10

    float-to-double v9, v12

    sub-float v12, v11, v17

    move-object/from16 v17, v1

    move-object/from16 v21, v2

    float-to-double v1, v12

    invoke-static {v9, v10, v1, v2}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v1

    double-to-float v1, v1

    add-float/2addr v15, v1

    aput v15, v8, v19

    move/from16 v2, v19

    const/16 v1, 0x5a

    if-eq v2, v1, :cond_7

    add-int/lit8 v2, v2, 0x1

    move v9, v1

    move/from16 v16, v13

    move v10, v14

    move-object/from16 v1, v17

    move/from16 v12, v20

    move v14, v2

    move/from16 v17, v11

    move-object/from16 v2, v21

    const/4 v11, 0x1

    goto :goto_3

    :cond_7
    const/4 v2, 0x1

    :goto_4
    aget v4, v8, v2

    div-float/2addr v4, v15

    aput v4, v8, v2

    if-eq v2, v1, :cond_8

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_8
    iget-object v1, v7, LR/t;->a:[F

    array-length v2, v1

    const/4 v4, 0x0

    move v9, v4

    :goto_5
    if-ge v9, v2, :cond_b

    int-to-float v10, v9

    const/high16 v11, 0x42c80000    # 100.0f

    div-float/2addr v10, v11

    const/16 v11, 0x5b

    invoke-static {v8, v4, v11, v10}, Ljava/util/Arrays;->binarySearch([FIIF)I

    move-result v11

    if-ltz v11, :cond_9

    int-to-float v10, v11

    div-float v10, v10, v20

    aput v10, v1, v9

    const/4 v12, 0x0

    :goto_6
    const/4 v14, 0x1

    goto :goto_7

    :cond_9
    const/4 v12, -0x1

    if-ne v11, v12, :cond_a

    const/4 v12, 0x0

    aput v12, v1, v9

    goto :goto_6

    :cond_a
    const/4 v12, 0x0

    neg-int v11, v11

    add-int/lit8 v13, v11, -0x2

    const/4 v14, 0x1

    sub-int/2addr v11, v14

    int-to-float v15, v13

    aget v13, v8, v13

    sub-float/2addr v10, v13

    aget v11, v8, v11

    sub-float/2addr v11, v13

    div-float/2addr v10, v11

    add-float/2addr v10, v15

    div-float v10, v10, v20

    aput v10, v1, v9

    :goto_7
    add-int/lit8 v9, v9, 0x1

    goto :goto_5

    :goto_8
    float-to-double v1, v8

    float-to-double v8, v4

    invoke-static {v1, v2, v8, v9}, Ljava/lang/Math;->hypot(DD)D

    :cond_b
    aput-object v7, v0, v3

    add-int/lit8 v3, v3, 0x1

    move-object/from16 v1, v17

    move-object/from16 v2, v21

    goto/16 :goto_1

    :cond_c
    return-void
.end method
