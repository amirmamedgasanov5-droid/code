.class public abstract LP3/V;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(ILv0/r;I)LT0/b;
    .locals 66

    move/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v3, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x1

    sget-object v7, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    invoke-virtual {v1, v7}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/content/Context;

    sget-object v8, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->c:Lv0/B;

    invoke-virtual {v1, v8}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/content/res/Resources;

    sget-object v9, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->e:Lv0/U0;

    invoke-virtual {v1, v9}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lm1/d;

    monitor-enter v9

    :try_start_0
    iget-object v10, v9, Lm1/d;->a:LO/y;

    invoke-virtual {v10, v0}, LO/m;->b(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/util/TypedValue;

    if-nez v10, :cond_0

    new-instance v10, Landroid/util/TypedValue;

    invoke-direct {v10}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {v8, v0, v10, v6}, Landroid/content/res/Resources;->getValue(ILandroid/util/TypedValue;Z)V

    iget-object v11, v9, Lm1/d;->a:LO/y;

    invoke-virtual {v11, v0}, LO/y;->d(I)I

    move-result v12

    iget-object v13, v11, LO/m;->c:[Ljava/lang/Object;

    aget-object v14, v13, v12

    iget-object v11, v11, LO/m;->b:[I

    aput v0, v11, v12

    aput-object v10, v13, v12
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto/16 :goto_2d

    :cond_0
    :goto_0
    monitor-exit v9

    iget-object v9, v10, Landroid/util/TypedValue;->string:Ljava/lang/CharSequence;

    const/4 v15, 0x4

    if-eqz v9, :cond_3

    const-string v13, ".xml"

    instance-of v11, v9, Ljava/lang/String;

    if-eqz v11, :cond_1

    move-object v11, v9

    check-cast v11, Ljava/lang/String;

    invoke-virtual {v11, v13}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    move v4, v15

    goto :goto_1

    :cond_1
    invoke-interface {v9}, Ljava/lang/CharSequence;->length()I

    move-result v11

    add-int/lit8 v12, v11, -0x4

    const/16 v16, 0x4

    const/16 v17, 0x0

    const/4 v14, 0x0

    move-object v11, v9

    move v4, v15

    move/from16 v15, v16

    move/from16 v16, v17

    invoke-static/range {v11 .. v16}, LS4/j;->t(Ljava/lang/CharSequence;ILjava/lang/CharSequence;IIZ)Z

    move-result v11

    :goto_1
    if-ne v11, v6, :cond_2

    move v11, v6

    goto :goto_3

    :cond_2
    :goto_2
    move v11, v5

    goto :goto_3

    :cond_3
    move v4, v15

    goto :goto_2

    :goto_3
    if-eqz v11, :cond_3f

    const v9, -0x699b5122

    invoke-virtual {v1, v9}, Lv0/r;->Z(I)V

    invoke-virtual {v7}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v7

    iget v9, v10, Landroid/util/TypedValue;->changingConfigurations:I

    sget-object v10, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->d:Lv0/U0;

    invoke-virtual {v1, v10}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lm1/c;

    new-instance v11, Lm1/b;

    invoke-direct {v11, v7, v0}, Lm1/b;-><init>(Landroid/content/res/Resources$Theme;I)V

    iget-object v2, v10, Lm1/c;->a:Ljava/util/HashMap;

    invoke-virtual {v2, v11}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ref/WeakReference;

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lm1/a;

    goto :goto_4

    :cond_4
    const/4 v2, 0x0

    :goto_4
    if-nez v2, :cond_39

    invoke-virtual {v8, v0}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object v2

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v0

    :goto_5
    if-eq v0, v3, :cond_5

    if-eq v0, v6, :cond_5

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v0

    goto :goto_5

    :cond_5
    if-ne v0, v3, :cond_38

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v12, "vector"

    invoke-static {v0, v12}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_37

    invoke-static {v2}, Landroid/util/Xml;->asAttributeSet(Lorg/xmlpull/v1/XmlPullParser;)Landroid/util/AttributeSet;

    move-result-object v12

    new-instance v13, LV0/a;

    invoke-direct {v13, v2}, LV0/a;-><init>(Landroid/content/res/XmlResourceParser;)V

    sget-object v0, LV0/b;->a:[I

    invoke-static {v8, v7, v12, v0}, LM1/b;->f(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v14

    invoke-virtual {v14}, Landroid/content/res/TypedArray;->getChangingConfigurations()I

    move-result v0

    invoke-virtual {v13, v0}, LV0/a;->b(I)V

    const-string v0, "autoMirrored"

    invoke-static {v2, v0}, LM1/b;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v0

    const/4 v4, 0x5

    if-nez v0, :cond_6

    move/from16 v28, v5

    goto :goto_6

    :cond_6
    invoke-virtual {v14, v4, v5}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    move/from16 v28, v0

    :goto_6
    invoke-virtual {v14}, Landroid/content/res/TypedArray;->getChangingConfigurations()I

    move-result v0

    invoke-virtual {v13, v0}, LV0/a;->b(I)V

    const-string v0, "viewportWidth"

    const/4 v4, 0x7

    const/4 v15, 0x0

    invoke-virtual {v13, v14, v0, v4, v15}, LV0/a;->a(Landroid/content/res/TypedArray;Ljava/lang/String;IF)F

    move-result v22

    const-string v0, "viewportHeight"

    const/16 v4, 0x8

    invoke-virtual {v13, v14, v0, v4, v15}, LV0/a;->a(Landroid/content/res/TypedArray;Ljava/lang/String;IF)F

    move-result v23

    cmpg-float v0, v22, v15

    if-lez v0, :cond_36

    cmpg-float v0, v23, v15

    if-lez v0, :cond_35

    const/4 v4, 0x3

    invoke-virtual {v14, v4, v15}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v20

    invoke-virtual {v14}, Landroid/content/res/TypedArray;->getChangingConfigurations()I

    move-result v0

    invoke-virtual {v13, v0}, LV0/a;->b(I)V

    invoke-virtual {v14, v3, v15}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v21

    invoke-virtual {v14}, Landroid/content/res/TypedArray;->getChangingConfigurations()I

    move-result v0

    invoke-virtual {v13, v0}, LV0/a;->b(I)V

    invoke-virtual {v14, v6}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v0

    if-eqz v0, :cond_c

    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {v14, v6, v0}, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z

    iget v0, v0, Landroid/util/TypedValue;->type:I

    if-ne v0, v3, :cond_7

    sget-wide v24, LO0/u;->g:J

    move-wide/from16 v26, v24

    goto :goto_9

    :cond_7
    const-string v0, "tint"

    invoke-static {v2, v0}, LM1/b;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {v14, v6, v0}, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z

    iget v15, v0, Landroid/util/TypedValue;->type:I

    if-eq v15, v3, :cond_9

    const/16 v3, 0x1c

    if-lt v15, v3, :cond_8

    const/16 v3, 0x1f

    if-gt v15, v3, :cond_8

    iget v0, v0, Landroid/util/TypedValue;->data:I

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    goto :goto_8

    :cond_8
    invoke-virtual {v14}, Landroid/content/res/TypedArray;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v14, v6, v5}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v3

    sget-object v15, LM1/c;->a:Ljava/lang/ThreadLocal;

    :try_start_1
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object v3

    invoke-static {v0, v3, v7}, LM1/c;->a(Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;Landroid/content/res/Resources$Theme;)Landroid/content/res/ColorStateList;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_8

    :catch_0
    move-exception v0

    const-string v3, "CSLCompat"

    const-string v15, "Failed to inflate ColorStateList."

    invoke-static {v3, v15, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_7

    :cond_9
    new-instance v1, Ljava/lang/UnsupportedOperationException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed to resolve attribute at index 1: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_a
    :goto_7
    const/4 v0, 0x0

    :goto_8
    invoke-virtual {v14}, Landroid/content/res/TypedArray;->getChangingConfigurations()I

    move-result v3

    invoke-virtual {v13, v3}, LV0/a;->b(I)V

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v0

    invoke-static {v0}, LO0/q;->c(I)J

    move-result-wide v26

    goto :goto_9

    :cond_b
    sget-wide v26, LO0/u;->g:J

    goto :goto_9

    :cond_c
    sget-wide v26, LO0/u;->g:J

    :goto_9
    const/4 v0, -0x1

    const/4 v3, 0x6

    invoke-virtual {v14, v3, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v15

    invoke-virtual {v14}, Landroid/content/res/TypedArray;->getChangingConfigurations()I

    move-result v3

    invoke-virtual {v13, v3}, LV0/a;->b(I)V

    const/16 v3, 0x9

    if-eq v15, v0, :cond_d

    if-eq v15, v4, :cond_f

    const/4 v5, 0x5

    if-eq v15, v5, :cond_d

    if-eq v15, v3, :cond_e

    packed-switch v15, :pswitch_data_0

    :cond_d
    const/16 v16, 0x5

    goto :goto_a

    :pswitch_0
    const/16 v16, 0xc

    goto :goto_a

    :pswitch_1
    const/16 v16, 0xe

    goto :goto_a

    :pswitch_2
    const/16 v16, 0xd

    goto :goto_a

    :cond_e
    move/from16 v16, v3

    goto :goto_a

    :cond_f
    move/from16 v16, v4

    :goto_a
    invoke-virtual {v8}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->density:F

    div-float v20, v20, v5

    invoke-virtual {v8}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->density:F

    div-float v21, v21, v5

    invoke-virtual {v14}, Landroid/content/res/TypedArray;->recycle()V

    const-string v5, ""

    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    new-instance v15, LU0/d;

    const/16 v36, 0x0

    const/16 v39, 0x3ff

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    move-object/from16 v29, v15

    invoke-direct/range {v29 .. v39}, LU0/d;-><init>(Ljava/lang/String;FFFFFFFLjava/util/List;I)V

    invoke-virtual {v14, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/16 v29, 0x0

    :goto_b
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v3

    if-eq v3, v6, :cond_10

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v3

    if-ge v3, v6, :cond_11

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v3

    if-ne v3, v4, :cond_11

    :cond_10
    move-object/from16 v47, v5

    move/from16 v49, v9

    move-object/from16 v46, v10

    move-object/from16 v45, v11

    move-object v5, v14

    move-object/from16 v48, v15

    goto/16 :goto_26

    :cond_11
    iget-object v3, v13, LV0/a;->a:Landroid/content/res/XmlResourceParser;

    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    const-string v6, "group"

    const/4 v1, 0x2

    if-eq v0, v1, :cond_15

    if-eq v0, v4, :cond_12

    move-object/from16 v50, v2

    move-object/from16 v47, v5

    move-object v1, v7

    move/from16 v49, v9

    move-object/from16 v46, v10

    move-object/from16 v45, v11

    move-object v5, v14

    move-object/from16 v48, v15

    const/16 v3, 0xd

    const/4 v7, 0x7

    const/16 v11, 0x9

    const/4 v14, 0x0

    move v15, v4

    goto/16 :goto_25

    :cond_12
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 v1, 0x1

    add-int/lit8 v0, v29, 0x1

    const/4 v3, 0x0

    :goto_c
    if-ge v3, v0, :cond_13

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v6

    sub-int/2addr v6, v1

    invoke-virtual {v14, v6}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, LU0/d;

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v29

    add-int/lit8 v4, v29, -0x1

    invoke-virtual {v14, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LU0/d;

    iget-object v1, v1, LU0/d;->j:Ljava/util/List;

    new-instance v4, LU0/E;

    move/from16 v29, v0

    iget-object v0, v6, LU0/d;->a:Ljava/lang/String;

    move-object/from16 v45, v11

    iget v11, v6, LU0/d;->b:F

    move-object/from16 v46, v10

    iget v10, v6, LU0/d;->c:F

    move-object/from16 v47, v5

    iget v5, v6, LU0/d;->d:F

    move-object/from16 v48, v15

    iget v15, v6, LU0/d;->e:F

    move/from16 v49, v9

    iget v9, v6, LU0/d;->f:F

    move-object/from16 v50, v2

    iget v2, v6, LU0/d;->g:F

    move-object/from16 v51, v14

    iget v14, v6, LU0/d;->h:F

    move-object/from16 v52, v7

    iget-object v7, v6, LU0/d;->i:Ljava/util/List;

    iget-object v6, v6, LU0/d;->j:Ljava/util/List;

    move-object/from16 v34, v4

    move-object/from16 v35, v0

    move/from16 v36, v11

    move/from16 v37, v10

    move/from16 v38, v5

    move/from16 v39, v15

    move/from16 v40, v9

    move/from16 v41, v2

    move/from16 v42, v14

    move-object/from16 v43, v7

    move-object/from16 v44, v6

    invoke-direct/range {v34 .. v44}, LU0/E;-><init>(Ljava/lang/String;FFFFFFFLjava/util/List;Ljava/util/List;)V

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x1

    add-int/2addr v3, v1

    move/from16 v0, v29

    move-object/from16 v11, v45

    move-object/from16 v10, v46

    move-object/from16 v5, v47

    move-object/from16 v15, v48

    move/from16 v9, v49

    move-object/from16 v2, v50

    move-object/from16 v14, v51

    move-object/from16 v7, v52

    const/4 v4, 0x3

    goto :goto_c

    :cond_13
    move-object/from16 v50, v2

    move-object/from16 v47, v5

    move/from16 v49, v9

    move-object/from16 v46, v10

    move-object/from16 v45, v11

    move-object/from16 v48, v15

    move v15, v4

    move-object v1, v7

    move-object v5, v14

    const/16 v3, 0xd

    const/4 v7, 0x7

    const/16 v11, 0x9

    const/4 v14, 0x0

    const/16 v29, 0x0

    goto/16 :goto_25

    :cond_14
    move-object/from16 v50, v2

    move-object/from16 v47, v5

    move/from16 v49, v9

    move-object/from16 v46, v10

    move-object/from16 v45, v11

    move-object/from16 v48, v15

    move v15, v4

    move-object v1, v7

    move-object v5, v14

    const/16 v3, 0xd

    const/4 v7, 0x7

    const/16 v11, 0x9

    const/4 v14, 0x0

    goto/16 :goto_25

    :cond_15
    move-object/from16 v50, v2

    move-object/from16 v47, v5

    move-object/from16 v52, v7

    move/from16 v49, v9

    move-object/from16 v46, v10

    move-object/from16 v45, v11

    move-object/from16 v51, v14

    move-object/from16 v48, v15

    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_17

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sget-object v43, Ly4/s;->I:Ly4/s;

    const-string v2, ""

    iget-object v4, v13, LV0/a;->c:LR/t;

    const v5, -0x624e8b7e

    if-eq v1, v5, :cond_30

    const v5, 0x346425

    const/high16 v7, 0x3f800000    # 1.0f

    if-eq v1, v5, :cond_1a

    const v3, 0x5e0f67f

    if-eq v1, v3, :cond_16

    goto :goto_d

    :cond_16
    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    :cond_17
    :goto_d
    move-object/from16 v5, v51

    move-object/from16 v1, v52

    :goto_e
    const/16 v3, 0xd

    const/4 v7, 0x7

    const/16 v11, 0x9

    const/4 v14, 0x0

    const/4 v15, 0x3

    goto/16 :goto_25

    :cond_18
    sget-object v0, LV0/b;->b:[I

    move-object/from16 v1, v52

    invoke-static {v8, v1, v12, v0}, LM1/b;->f(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->getChangingConfigurations()I

    move-result v3

    invoke-virtual {v13, v3}, LV0/a;->b(I)V

    const-string v3, "rotation"

    const/4 v4, 0x5

    const/4 v5, 0x0

    invoke-virtual {v13, v0, v3, v4, v5}, LV0/a;->a(Landroid/content/res/TypedArray;Ljava/lang/String;IF)F

    move-result v36

    const/4 v3, 0x1

    invoke-virtual {v0, v3, v5}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v37

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->getChangingConfigurations()I

    move-result v3

    invoke-virtual {v13, v3}, LV0/a;->b(I)V

    const/4 v3, 0x2

    invoke-virtual {v0, v3, v5}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v38

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->getChangingConfigurations()I

    move-result v3

    invoke-virtual {v13, v3}, LV0/a;->b(I)V

    const-string v3, "scaleX"

    const/4 v4, 0x3

    invoke-virtual {v13, v0, v3, v4, v7}, LV0/a;->a(Landroid/content/res/TypedArray;Ljava/lang/String;IF)F

    move-result v39

    const-string v3, "scaleY"

    const/4 v4, 0x4

    invoke-virtual {v13, v0, v3, v4, v7}, LV0/a;->a(Landroid/content/res/TypedArray;Ljava/lang/String;IF)F

    move-result v40

    const-string v3, "translateX"

    const/4 v4, 0x6

    invoke-virtual {v13, v0, v3, v4, v5}, LV0/a;->a(Landroid/content/res/TypedArray;Ljava/lang/String;IF)F

    move-result v41

    const-string v3, "translateY"

    const/4 v4, 0x7

    invoke-virtual {v13, v0, v3, v4, v5}, LV0/a;->a(Landroid/content/res/TypedArray;Ljava/lang/String;IF)F

    move-result v42

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->getChangingConfigurations()I

    move-result v3

    invoke-virtual {v13, v3}, LV0/a;->b(I)V

    if-nez v4, :cond_19

    move-object/from16 v35, v2

    goto :goto_f

    :cond_19
    move-object/from16 v35, v4

    :goto_f
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    sget v0, LU0/F;->a:I

    new-instance v0, LU0/d;

    const/16 v44, 0x200

    move-object/from16 v34, v0

    invoke-direct/range {v34 .. v44}, LU0/d;-><init>(Ljava/lang/String;FFFFFFFLjava/util/List;I)V

    move-object/from16 v5, v51

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_e

    :cond_1a
    move-object/from16 v5, v51

    move-object/from16 v1, v52

    const-string v6, "path"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1b

    goto/16 :goto_e

    :cond_1b
    sget-object v0, LV0/b;->c:[I

    invoke-static {v8, v1, v12, v0}, LM1/b;->f(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->getChangingConfigurations()I

    move-result v6

    invoke-virtual {v13, v6}, LV0/a;->b(I)V

    const-string v6, "pathData"

    invoke-static {v3, v6}, LM1/b;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2f

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->getChangingConfigurations()I

    move-result v3

    invoke-virtual {v13, v3}, LV0/a;->b(I)V

    if-nez v6, :cond_1c

    move-object/from16 v52, v2

    :goto_10
    const/4 v2, 0x2

    goto :goto_11

    :cond_1c
    move-object/from16 v52, v6

    goto :goto_10

    :goto_11
    invoke-virtual {v0, v2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->getChangingConfigurations()I

    move-result v2

    invoke-virtual {v13, v2}, LV0/a;->b(I)V

    if-nez v3, :cond_1d

    sget v2, LU0/F;->a:I

    :goto_12
    move-object/from16 v53, v43

    goto :goto_13

    :cond_1d
    invoke-static {v4, v3}, LR/t;->a(LR/t;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v43

    goto :goto_12

    :goto_13
    const-string v2, "fillColor"

    iget-object v3, v13, LV0/a;->a:Landroid/content/res/XmlResourceParser;

    const/4 v4, 0x1

    invoke-static {v0, v3, v1, v2, v4}, LM1/b;->b(Landroid/content/res/TypedArray;Lorg/xmlpull/v1/XmlPullParser;Landroid/content/res/Resources$Theme;Ljava/lang/String;I)LA0/m;

    move-result-object v2

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->getChangingConfigurations()I

    move-result v3

    invoke-virtual {v13, v3}, LV0/a;->b(I)V

    const-string v3, "fillAlpha"

    const/16 v6, 0xc

    invoke-virtual {v13, v0, v3, v6, v7}, LV0/a;->a(Landroid/content/res/TypedArray;Ljava/lang/String;IF)F

    move-result v56

    const-string v3, "strokeLineCap"

    iget-object v4, v13, LV0/a;->a:Landroid/content/res/XmlResourceParser;

    invoke-static {v4, v3}, LM1/b;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1e

    const/16 v3, 0x8

    const/4 v4, -0x1

    goto :goto_14

    :cond_1e
    const/16 v3, 0x8

    const/4 v4, -0x1

    invoke-virtual {v0, v3, v4}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v9

    move v4, v9

    :goto_14
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->getChangingConfigurations()I

    move-result v9

    invoke-virtual {v13, v9}, LV0/a;->b(I)V

    if-eqz v4, :cond_21

    const/4 v9, 0x1

    if-eq v4, v9, :cond_20

    const/4 v9, 0x2

    if-eq v4, v9, :cond_1f

    :goto_15
    const/16 v60, 0x0

    goto :goto_16

    :cond_1f
    move/from16 v60, v9

    goto :goto_16

    :cond_20
    const/4 v9, 0x2

    const/16 v60, 0x1

    goto :goto_16

    :cond_21
    const/4 v9, 0x2

    goto :goto_15

    :goto_16
    const-string v4, "strokeLineJoin"

    iget-object v10, v13, LV0/a;->a:Landroid/content/res/XmlResourceParser;

    invoke-static {v10, v4}, LM1/b;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_22

    const/4 v4, -0x1

    const/4 v10, -0x1

    const/16 v11, 0x9

    goto :goto_17

    :cond_22
    const/4 v10, -0x1

    const/16 v11, 0x9

    invoke-virtual {v0, v11, v10}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v4

    :goto_17
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->getChangingConfigurations()I

    move-result v14

    invoke-virtual {v13, v14}, LV0/a;->b(I)V

    if-eqz v4, :cond_24

    const/4 v14, 0x1

    if-eq v4, v14, :cond_23

    move/from16 v61, v9

    goto :goto_18

    :cond_23
    const/16 v61, 0x1

    goto :goto_18

    :cond_24
    const/16 v61, 0x0

    :goto_18
    const-string v4, "strokeMiterLimit"

    const/16 v14, 0xa

    invoke-virtual {v13, v0, v4, v14, v7}, LV0/a;->a(Landroid/content/res/TypedArray;Ljava/lang/String;IF)F

    move-result v62

    const-string v4, "strokeColor"

    iget-object v14, v13, LV0/a;->a:Landroid/content/res/XmlResourceParser;

    const/4 v15, 0x3

    invoke-static {v0, v14, v1, v4, v15}, LM1/b;->b(Landroid/content/res/TypedArray;Lorg/xmlpull/v1/XmlPullParser;Landroid/content/res/Resources$Theme;Ljava/lang/String;I)LA0/m;

    move-result-object v4

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->getChangingConfigurations()I

    move-result v14

    invoke-virtual {v13, v14}, LV0/a;->b(I)V

    const-string v14, "strokeAlpha"

    const/16 v3, 0xb

    invoke-virtual {v13, v0, v14, v3, v7}, LV0/a;->a(Landroid/content/res/TypedArray;Ljava/lang/String;IF)F

    move-result v58

    const-string v3, "strokeWidth"

    const/4 v14, 0x4

    invoke-virtual {v13, v0, v3, v14, v7}, LV0/a;->a(Landroid/content/res/TypedArray;Ljava/lang/String;IF)F

    move-result v59

    const-string v3, "trimPathEnd"

    const/4 v14, 0x6

    invoke-virtual {v13, v0, v3, v14, v7}, LV0/a;->a(Landroid/content/res/TypedArray;Ljava/lang/String;IF)F

    move-result v64

    const-string v3, "trimPathOffset"

    const/4 v7, 0x7

    const/4 v14, 0x0

    invoke-virtual {v13, v0, v3, v7, v14}, LV0/a;->a(Landroid/content/res/TypedArray;Ljava/lang/String;IF)F

    move-result v65

    const-string v3, "trimPathStart"

    const/4 v6, 0x5

    invoke-virtual {v13, v0, v3, v6, v14}, LV0/a;->a(Landroid/content/res/TypedArray;Ljava/lang/String;IF)F

    move-result v63

    const-string v3, "fillType"

    iget-object v6, v13, LV0/a;->a:Landroid/content/res/XmlResourceParser;

    invoke-static {v6, v3}, LM1/b;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_25

    const/16 v3, 0xd

    const/16 v24, 0x0

    goto :goto_19

    :cond_25
    const/16 v3, 0xd

    const/4 v6, 0x0

    invoke-virtual {v0, v3, v6}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v24

    :goto_19
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->getChangingConfigurations()I

    move-result v6

    invoke-virtual {v13, v6}, LV0/a;->b(I)V

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    iget-object v0, v2, LA0/m;->b:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/Shader;

    if-eqz v0, :cond_26

    goto :goto_1a

    :cond_26
    iget v6, v2, LA0/m;->a:I

    if-eqz v6, :cond_27

    :goto_1a
    const/4 v6, 0x1

    goto :goto_1b

    :cond_27
    const/4 v6, 0x0

    :goto_1b
    if-eqz v6, :cond_29

    if-eqz v0, :cond_28

    new-instance v2, LO0/r;

    invoke-direct {v2, v0}, LO0/r;-><init>(Landroid/graphics/Shader;)V

    move-object/from16 v55, v2

    goto :goto_1c

    :cond_28
    new-instance v0, LO0/S;

    iget v2, v2, LA0/m;->a:I

    invoke-static {v2}, LO0/q;->c(I)J

    move-result-wide v9

    invoke-direct {v0, v9, v10}, LO0/S;-><init>(J)V

    move-object/from16 v55, v0

    goto :goto_1c

    :cond_29
    const/16 v55, 0x0

    :goto_1c
    iget-object v0, v4, LA0/m;->b:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/Shader;

    if-eqz v0, :cond_2a

    goto :goto_1d

    :cond_2a
    iget v2, v4, LA0/m;->a:I

    if-eqz v2, :cond_2b

    :goto_1d
    const/4 v2, 0x1

    goto :goto_1e

    :cond_2b
    const/4 v2, 0x0

    :goto_1e
    if-eqz v2, :cond_2d

    if-eqz v0, :cond_2c

    new-instance v2, LO0/r;

    invoke-direct {v2, v0}, LO0/r;-><init>(Landroid/graphics/Shader;)V

    move-object/from16 v57, v2

    goto :goto_1f

    :cond_2c
    new-instance v0, LO0/S;

    iget v2, v4, LA0/m;->a:I

    invoke-static {v2}, LO0/q;->c(I)J

    move-result-wide v9

    invoke-direct {v0, v9, v10}, LO0/S;-><init>(J)V

    move-object/from16 v57, v0

    goto :goto_1f

    :cond_2d
    const/16 v57, 0x0

    :goto_1f
    if-nez v24, :cond_2e

    const/16 v54, 0x0

    goto :goto_20

    :cond_2e
    const/16 v54, 0x1

    :goto_20
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x1

    sub-int/2addr v0, v2

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LU0/d;

    iget-object v0, v0, LU0/d;->j:Ljava/util/List;

    new-instance v2, LU0/I;

    move-object/from16 v51, v2

    invoke-direct/range {v51 .. v65}, LU0/I;-><init>(Ljava/lang/String;Ljava/util/List;ILO0/q;FLO0/q;FFIIFFFF)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_25

    :cond_2f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "No path data available"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_30
    move-object/from16 v5, v51

    move-object/from16 v1, v52

    const/16 v3, 0xd

    const/4 v7, 0x7

    const/16 v11, 0x9

    const/4 v14, 0x0

    const/4 v15, 0x3

    const-string v6, "clip-path"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_31

    goto :goto_25

    :cond_31
    sget-object v0, LV0/b;->d:[I

    invoke-static {v8, v1, v12, v0}, LM1/b;->f(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->getChangingConfigurations()I

    move-result v6

    invoke-virtual {v13, v6}, LV0/a;->b(I)V

    const/4 v6, 0x0

    invoke-virtual {v0, v6}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->getChangingConfigurations()I

    move-result v6

    invoke-virtual {v13, v6}, LV0/a;->b(I)V

    if-nez v9, :cond_32

    move-object/from16 v52, v2

    :goto_21
    const/4 v2, 0x1

    goto :goto_22

    :cond_32
    move-object/from16 v52, v9

    goto :goto_21

    :goto_22
    invoke-virtual {v0, v2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->getChangingConfigurations()I

    move-result v2

    invoke-virtual {v13, v2}, LV0/a;->b(I)V

    if-nez v6, :cond_33

    sget v2, LU0/F;->a:I

    :goto_23
    move-object/from16 v60, v43

    goto :goto_24

    :cond_33
    invoke-static {v4, v6}, LR/t;->a(LR/t;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v43

    goto :goto_23

    :goto_24
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    new-instance v0, LU0/d;

    const/16 v61, 0x200

    const/16 v53, 0x0

    const/16 v54, 0x0

    const/16 v55, 0x0

    const/high16 v56, 0x3f800000    # 1.0f

    const/high16 v57, 0x3f800000    # 1.0f

    const/16 v58, 0x0

    const/16 v59, 0x0

    move-object/from16 v51, v0

    invoke-direct/range {v51 .. v61}, LU0/d;-><init>(Ljava/lang/String;FFFFFFFLjava/util/List;I)V

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x1

    add-int/lit8 v29, v29, 0x1

    :goto_25
    invoke-interface/range {v50 .. v50}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-object v7, v1

    move-object v14, v5

    move v4, v15

    move-object/from16 v11, v45

    move-object/from16 v10, v46

    move-object/from16 v5, v47

    move-object/from16 v15, v48

    move/from16 v9, v49

    move-object/from16 v2, v50

    const/4 v0, -0x1

    const/4 v6, 0x1

    move-object/from16 v1, p1

    goto/16 :goto_b

    :goto_26
    iget v0, v13, LV0/a;->b:I

    or-int v0, v49, v0

    new-instance v2, Lm1/a;

    :goto_27
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v3, 0x1

    if-le v1, v3, :cond_34

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v1

    sub-int/2addr v1, v3

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LU0/d;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v4

    sub-int/2addr v4, v3

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LU0/d;

    iget-object v4, v4, LU0/d;->j:Ljava/util/List;

    new-instance v6, LU0/E;

    iget-object v7, v1, LU0/d;->a:Ljava/lang/String;

    iget v8, v1, LU0/d;->b:F

    iget v9, v1, LU0/d;->c:F

    iget v10, v1, LU0/d;->d:F

    iget v11, v1, LU0/d;->e:F

    iget v12, v1, LU0/d;->f:F

    iget v13, v1, LU0/d;->g:F

    iget v14, v1, LU0/d;->h:F

    iget-object v15, v1, LU0/d;->i:Ljava/util/List;

    iget-object v1, v1, LU0/d;->j:Ljava/util/List;

    move-object/from16 v29, v6

    move-object/from16 v30, v7

    move/from16 v31, v8

    move/from16 v32, v9

    move/from16 v33, v10

    move/from16 v34, v11

    move/from16 v35, v12

    move/from16 v36, v13

    move/from16 v37, v14

    move-object/from16 v38, v15

    move-object/from16 v39, v1

    invoke-direct/range {v29 .. v39}, LU0/E;-><init>(Ljava/lang/String;FFFFFFFLjava/util/List;Ljava/util/List;)V

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_27

    :cond_34
    new-instance v1, LU0/e;

    new-instance v24, LU0/E;

    move-object/from16 v3, v48

    iget-object v4, v3, LU0/d;->a:Ljava/lang/String;

    iget v5, v3, LU0/d;->b:F

    iget v6, v3, LU0/d;->c:F

    iget v7, v3, LU0/d;->d:F

    iget v8, v3, LU0/d;->e:F

    iget v9, v3, LU0/d;->f:F

    iget v10, v3, LU0/d;->g:F

    iget v11, v3, LU0/d;->h:F

    iget-object v12, v3, LU0/d;->i:Ljava/util/List;

    iget-object v13, v3, LU0/d;->j:Ljava/util/List;

    move-object/from16 v3, v24

    invoke-direct/range {v3 .. v13}, LU0/E;-><init>(Ljava/lang/String;FFFFFFFLjava/util/List;Ljava/util/List;)V

    move-object/from16 v18, v1

    move-object/from16 v19, v47

    move-wide/from16 v25, v26

    move/from16 v27, v16

    invoke-direct/range {v18 .. v28}, LU0/e;-><init>(Ljava/lang/String;FFFFLU0/E;JIZ)V

    invoke-direct {v2, v1, v0}, Lm1/a;-><init>(LU0/e;I)V

    move-object/from16 v10, v46

    iget-object v0, v10, Lm1/c;->a:Ljava/util/HashMap;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    move-object/from16 v3, v45

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_28

    :cond_35
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14}, Landroid/content/res/TypedArray;->getPositionDescription()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "<VectorGraphic> tag requires viewportHeight > 0"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_36
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14}, Landroid/content/res/TypedArray;->getPositionDescription()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "<VectorGraphic> tag requires viewportWidth > 0"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_37
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Only VectorDrawables and rasterized asset types are supported ex. PNG, JPG, WEBP"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_38
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v1, "No start tag found"

    invoke-direct {v0, v1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_39
    :goto_28
    iget-object v0, v2, Lm1/a;->a:LU0/e;

    sget-object v1, Lh1/n0;->h:Lv0/U0;

    move-object/from16 v2, p1

    invoke-virtual {v2, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LD1/c;

    iget v3, v0, LU0/e;->j:I

    int-to-float v3, v3

    invoke-interface {v1}, LD1/c;->j()F

    move-result v4

    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    int-to-long v5, v3

    invoke-static {v4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    int-to-long v3, v3

    const/16 v7, 0x20

    shl-long/2addr v5, v7

    const-wide v7, 0xffffffffL

    and-long/2addr v3, v7

    or-long/2addr v3, v5

    invoke-virtual {v2, v3, v4}, Lv0/r;->e(J)Z

    move-result v3

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v3, :cond_3a

    sget-object v3, Lv0/n;->a:Lv0/U;

    if-ne v4, v3, :cond_3e

    :cond_3a
    new-instance v3, LU0/c;

    invoke-direct {v3}, LU0/c;-><init>()V

    iget-object v4, v0, LU0/e;->f:LU0/E;

    invoke-static {v3, v4}, LU0/b;->a(LU0/c;LU0/E;)V

    iget v4, v0, LU0/e;->b:F

    invoke-interface {v1, v4}, LD1/c;->o0(F)F

    move-result v4

    iget v5, v0, LU0/e;->c:F

    invoke-interface {v1, v5}, LD1/c;->o0(F)F

    move-result v1

    invoke-static {v4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v4

    int-to-long v4, v4

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v6, v1

    const/16 v1, 0x20

    shl-long/2addr v4, v1

    const-wide v8, 0xffffffffL

    and-long/2addr v6, v8

    or-long/2addr v4, v6

    iget v6, v0, LU0/e;->d:F

    invoke-static {v6}, Ljava/lang/Float;->isNaN(F)Z

    move-result v7

    if-eqz v7, :cond_3b

    shr-long v6, v4, v1

    long-to-int v1, v6

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    :cond_3b
    iget v1, v0, LU0/e;->e:F

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v7

    if-eqz v7, :cond_3c

    const-wide v7, 0xffffffffL

    and-long v9, v4, v7

    long-to-int v1, v9

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    goto :goto_29

    :cond_3c
    const-wide v7, 0xffffffffL

    :goto_29
    invoke-static {v6}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v6

    int-to-long v9, v6

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v11, v1

    const/16 v1, 0x20

    shl-long/2addr v9, v1

    and-long v6, v11, v7

    or-long/2addr v6, v9

    new-instance v1, LU0/H;

    invoke-direct {v1, v3}, LU0/H;-><init>(LU0/c;)V

    iget-wide v8, v0, LU0/e;->g:J

    const-wide/16 v10, 0x10

    cmp-long v3, v8, v10

    if-eqz v3, :cond_3d

    new-instance v3, LO0/n;

    iget v10, v0, LU0/e;->h:I

    invoke-direct {v3, v10, v8, v9}, LO0/n;-><init>(IJ)V

    goto :goto_2a

    :cond_3d
    const/4 v3, 0x0

    :goto_2a
    iget-object v8, v1, LU0/H;->e:Lv0/g0;

    new-instance v9, LN0/e;

    invoke-direct {v9, v4, v5}, LN0/e;-><init>(J)V

    invoke-virtual {v8, v9}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iget-object v4, v1, LU0/H;->f:Lv0/g0;

    iget-boolean v5, v0, LU0/e;->i:Z

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-virtual {v4, v5}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iget-object v4, v1, LU0/H;->g:LU0/D;

    iget-object v5, v4, LU0/D;->g:Lv0/g0;

    invoke-virtual {v5, v3}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iget-object v3, v4, LU0/D;->i:Lv0/g0;

    new-instance v5, LN0/e;

    invoke-direct {v5, v6, v7}, LN0/e;-><init>(J)V

    invoke-virtual {v3, v5}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iget-object v0, v0, LU0/e;->a:Ljava/lang/String;

    iput-object v0, v4, LU0/D;->c:Ljava/lang/String;

    invoke-virtual {v2, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v4, v1

    :cond_3e
    check-cast v4, LU0/H;

    const/4 v1, 0x0

    invoke-virtual {v2, v1}, Lv0/r;->p(Z)V

    goto/16 :goto_2c

    :cond_3f
    move-object v2, v1

    move v3, v6

    const v1, -0x6998f1f8

    invoke-virtual {v2, v1}, Lv0/r;->Z(I)V

    invoke-virtual {v7}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    invoke-virtual {v2, v9}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    const/16 v5, 0xe

    and-int/lit8 v5, p2, 0xe

    const/4 v6, 0x6

    xor-int/2addr v5, v6

    const/4 v7, 0x4

    if-le v5, v7, :cond_40

    invoke-virtual {v2, v0}, Lv0/r;->d(I)Z

    move-result v5

    if-nez v5, :cond_41

    :cond_40
    and-int/lit8 v5, p2, 0x6

    if-ne v5, v7, :cond_42

    :cond_41
    move v6, v3

    goto :goto_2b

    :cond_42
    const/4 v6, 0x0

    :goto_2b
    or-int v3, v4, v6

    invoke-virtual {v2, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v1, v3

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v1, :cond_43

    sget-object v1, Lv0/n;->a:Lv0/U;

    if-ne v3, v1, :cond_44

    :cond_43
    const/4 v1, 0x0

    :try_start_2
    invoke-virtual {v8, v0, v1}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.graphics.drawable.BitmapDrawable"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    new-instance v3, LO0/g;

    invoke-direct {v3, v0}, LO0/g;-><init>(Landroid/graphics/Bitmap;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    invoke-virtual {v2, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_44
    move-object v5, v3

    check-cast v5, LO0/g;

    new-instance v0, LT0/a;

    iget-object v1, v5, LO0/g;->a:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    iget-object v3, v5, LO0/g;->a:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-long v6, v1

    const/16 v1, 0x20

    shl-long/2addr v6, v1

    int-to-long v3, v3

    const-wide v8, 0xffffffffL

    and-long/2addr v3, v8

    or-long v8, v6, v3

    const-wide/16 v6, 0x0

    move-object v4, v0

    invoke-direct/range {v4 .. v9}, LT0/a;-><init>(LO0/g;JJ)V

    const/4 v1, 0x0

    invoke-virtual {v2, v1}, Lv0/r;->p(Z)V

    move-object v4, v0

    :goto_2c
    return-object v4

    :catch_1
    move-exception v0

    new-instance v1, LD2/c;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Error attempting to load resource: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :goto_2d
    monitor-exit v9

    throw v0

    :pswitch_data_0
    .packed-switch 0xe
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
