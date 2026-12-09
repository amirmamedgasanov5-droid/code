.class public final synthetic LL2/n;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(LR/c;Lv0/T0;)V
    .locals 1

    .line 1
    const/16 v0, 0x17

    iput v0, p0, LL2/n;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LL2/n;->K:Ljava/lang/Object;

    iput-object p2, p0, LL2/n;->J:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    .line 2
    iput p2, p0, LL2/n;->I:I

    iput-object p1, p0, LL2/n;->J:Ljava/lang/Object;

    iput-object p3, p0, LL2/n;->K:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 22

    move-object/from16 v1, p0

    sget-object v2, LU4/x;->L:LU4/x;

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    const-string v6, "$this$graphicsLayer"

    const/16 v7, 0x20

    const-wide v8, 0xffffffffL

    const/4 v10, 0x0

    const/4 v11, 0x2

    const/4 v12, 0x1

    sget-object v13, Lx4/n;->a:Lx4/n;

    iget-object v14, v1, LL2/n;->J:Ljava/lang/Object;

    iget-object v15, v1, LL2/n;->K:Ljava/lang/Object;

    iget v0, v1, LL2/n;->I:I

    packed-switch v0, :pswitch_data_0

    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    check-cast v15, Lv0/Y;

    invoke-interface {v15, v2}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    check-cast v14, Lx2/C;

    iget-object v2, v14, Lx2/C;->g:Ly4/j;

    invoke-static {v2}, Ly4/l;->G(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    :cond_0
    invoke-static {v2}, LR4/i;->b(Ljava/util/Iterator;)LR4/g;

    move-result-object v2

    check-cast v2, LR4/a;

    invoke-virtual {v2}, LR4/a;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lx2/k;

    iget-object v4, v4, Lx2/k;->J:Lx2/w;

    instance-of v4, v4, Lx2/z;

    if-nez v4, :cond_1

    move-object v10, v3

    :cond_2
    check-cast v10, Lx2/k;

    if-eqz v10, :cond_3

    iget-object v2, v10, Lx2/k;->S:Lx4/k;

    invoke-virtual {v2}, Lx4/k;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/lifecycle/N;

    if-eqz v2, :cond_3

    const-string v3, "tab"

    invoke-virtual {v2, v0, v3}, Landroidx/lifecycle/N;->a(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_3
    invoke-virtual {v14}, Lx2/C;->n()V

    return-object v13

    :pswitch_0
    move-object/from16 v0, p1

    check-cast v0, Lv0/H;

    check-cast v14, LY/q0;

    iget v0, v14, LY/q0;->s:I

    check-cast v15, Landroid/view/View;

    if-nez v0, :cond_5

    sget-object v0, LV1/x;->a:Ljava/lang/reflect/Field;

    iget-object v0, v14, LY/q0;->t:LY/O;

    invoke-static {v15, v0}, LV1/r;->g(Landroid/view/View;LV1/h;)V

    invoke-virtual {v15}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-virtual {v15}, Landroid/view/View;->requestApplyInsets()V

    :cond_4
    invoke-virtual {v15, v0}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    invoke-static {v15, v0}, LV1/x;->f(Landroid/view/View;LV1/z;)V

    :cond_5
    iget v0, v14, LY/q0;->s:I

    add-int/2addr v0, v12

    iput v0, v14, LY/q0;->s:I

    new-instance v0, LR/K;

    const/4 v2, 0x6

    invoke-direct {v0, v14, v2, v15}, LR/K;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    return-object v0

    :pswitch_1
    move-object/from16 v0, p1

    check-cast v0, Le1/W;

    check-cast v14, LY/a0;

    iget-boolean v2, v14, LY/a0;->a0:Z

    check-cast v15, Le1/X;

    if-eqz v2, :cond_6

    iget v2, v14, LY/a0;->W:F

    invoke-interface {v0, v2}, LD1/c;->A(F)I

    move-result v2

    iget v3, v14, LY/a0;->X:F

    invoke-interface {v0, v3}, LD1/c;->A(F)I

    move-result v3

    invoke-static {v0, v15, v2, v3}, Le1/W;->G(Le1/W;Le1/X;II)V

    goto :goto_0

    :cond_6
    iget v2, v14, LY/a0;->W:F

    invoke-interface {v0, v2}, LD1/c;->A(F)I

    move-result v2

    iget v3, v14, LY/a0;->X:F

    invoke-interface {v0, v3}, LD1/c;->A(F)I

    move-result v3

    invoke-static {v0, v15, v2, v3}, Le1/W;->B(Le1/W;Le1/X;II)V

    :goto_0
    return-object v13

    :pswitch_2
    move-object/from16 v4, p1

    check-cast v4, Le1/W;

    check-cast v14, LY/Z;

    iget-object v0, v14, LY/Z;->W:LK4/c;

    invoke-interface {v0, v4}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LD1/j;

    iget-wide v2, v0, LD1/j;->a:J

    iget-boolean v0, v14, LY/Z;->X:Z

    move-object v5, v15

    check-cast v5, Le1/X;

    if-eqz v0, :cond_7

    shr-long v6, v2, v7

    long-to-int v0, v6

    and-long/2addr v2, v8

    long-to-int v2, v2

    invoke-static {v4, v5, v0, v2}, Le1/W;->H(Le1/W;Le1/X;II)V

    goto :goto_1

    :cond_7
    shr-long v6, v2, v7

    long-to-int v6, v6

    and-long/2addr v2, v8

    long-to-int v7, v2

    const/16 v9, 0xc

    const/4 v8, 0x0

    invoke-static/range {v4 .. v9}, Le1/W;->M(Le1/W;Le1/X;IILK4/c;I)V

    :goto_1
    return-object v13

    :pswitch_3
    move-object/from16 v0, p1

    check-cast v0, Le1/W;

    check-cast v14, LY/Y;

    iget-boolean v2, v14, LY/Y;->Y:Z

    check-cast v15, Le1/X;

    if-eqz v2, :cond_8

    iget v2, v14, LY/Y;->W:F

    invoke-interface {v0, v2}, LD1/c;->A(F)I

    move-result v2

    iget v3, v14, LY/Y;->X:F

    invoke-interface {v0, v3}, LD1/c;->A(F)I

    move-result v3

    invoke-static {v0, v15, v2, v3}, Le1/W;->G(Le1/W;Le1/X;II)V

    goto :goto_2

    :cond_8
    iget v2, v14, LY/Y;->W:F

    invoke-interface {v0, v2}, LD1/c;->A(F)I

    move-result v2

    iget v3, v14, LY/Y;->X:F

    invoke-interface {v0, v3}, LD1/c;->A(F)I

    move-result v3

    invoke-static {v0, v15, v2, v3}, Le1/W;->B(Le1/W;Le1/X;II)V

    :goto_2
    return-object v13

    :pswitch_4
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/String;

    const-string v2, "name"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v14, LY2/i;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-object v4, v14, LY2/i;->d:Lv0/e0;

    invoke-virtual {v4}, Lv0/e0;->h()J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long v5, v5, v7

    if-nez v5, :cond_9

    invoke-virtual {v4, v2, v3}, Lv0/e0;->i(J)V

    :cond_9
    new-instance v4, LY2/g;

    iget-wide v5, v14, LY2/i;->g:J

    const-wide/16 v7, 0x1

    add-long/2addr v5, v7

    iput-wide v5, v14, LY2/i;->g:J

    invoke-static {v0}, LS4/j;->y(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v9, LY2/h;

    iget-wide v10, v14, LY2/i;->g:J

    add-long/2addr v7, v10

    iput-wide v7, v14, LY2/i;->g:J

    const/16 v21, 0x0

    const/high16 v17, 0x41a00000    # 20.0f

    const/16 v18, 0xa

    move-object/from16 v16, v9

    move-wide/from16 v19, v7

    invoke-direct/range {v16 .. v21}, LY2/h;-><init>(FIJZ)V

    invoke-static {v9}, LP3/v5;->d(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    invoke-direct {v4, v5, v6, v0, v7}, LY2/g;-><init>(JLjava/lang/String;Ljava/util/List;)V

    invoke-virtual {v14}, LY2/i;->c()Ljava/util/List;

    move-result-object v0

    invoke-static {v0, v4}, Ly4/l;->D(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v14, v0}, LY2/i;->h(Ljava/util/List;)V

    invoke-virtual {v14, v5, v6}, LY2/i;->g(J)V

    invoke-virtual {v14, v2, v3}, LY2/i;->i(J)V

    invoke-virtual {v14}, LY2/i;->e()V

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    check-cast v15, Lv0/Y;

    invoke-interface {v15, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    return-object v13

    :pswitch_5
    move-object/from16 v0, p1

    check-cast v0, LO0/B;

    invoke-static {v0, v6}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v15, LR/c;

    invoke-virtual {v15}, LR/c;->d()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    invoke-interface {v0, v2}, LO0/B;->d(F)V

    check-cast v14, Lv0/T0;

    invoke-interface {v14}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    invoke-interface {v0, v2}, LO0/B;->s(F)V

    invoke-interface {v14}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    invoke-interface {v0, v2}, LO0/B;->h(F)V

    return-object v13

    :pswitch_6
    move-object/from16 v3, p1

    check-cast v3, LQ0/d;

    const-string v0, "$this$drawBehind"

    invoke-static {v3, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v15, Lv0/Y;

    invoke-interface {v15}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LN0/b;

    if-eqz v0, :cond_a

    const/16 v2, 0x34

    int-to-float v2, v2

    invoke-interface {v3, v2}, LD1/c;->o0(F)F

    move-result v2

    check-cast v14, LR/c;

    invoke-virtual {v14}, LR/c;->d()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->floatValue()F

    move-result v5

    const v6, 0x3ecccccd    # 0.4f

    mul-float/2addr v5, v6

    sub-float v5, v4, v5

    mul-float v6, v5, v2

    sget-wide v7, LO2/a;->g:J

    invoke-virtual {v14}, LR/c;->d()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    sub-float/2addr v4, v2

    invoke-static {v7, v8, v4}, LO0/u;->b(JF)J

    move-result-wide v4

    new-instance v9, LQ0/g;

    int-to-float v2, v11

    invoke-interface {v3, v2}, LD1/c;->o0(F)F

    move-result v15

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v16, 0x0

    const/16 v19, 0x1e

    move-object v14, v9

    invoke-direct/range {v14 .. v19}, LQ0/g;-><init>(FFIII)V

    const/16 v10, 0x68

    iget-wide v7, v0, LN0/b;->a:J

    invoke-static/range {v3 .. v10}, LQ0/d;->W(LQ0/d;JFJLQ0/g;I)V

    :cond_a
    return-object v13

    :pswitch_7
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/String;

    const-string v2, "it"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v14, Lv0/Y;

    invoke-interface {v14}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    check-cast v15, LV2/T0;

    iget-object v3, v15, LV2/T0;->a:Ljava/lang/String;

    new-instance v4, Lx4/f;

    invoke-direct {v4, v3, v0}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-string v5, "<this>"

    invoke-static {v2, v5}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_b

    invoke-static {v4}, Ly4/y;->d(Lx4/f;)Ljava/util/Map;

    move-result-object v0

    goto :goto_3

    :cond_b
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4, v2}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    invoke-virtual {v4, v3, v0}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, v4

    :goto_3
    invoke-interface {v14, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    return-object v13

    :pswitch_8
    move-object/from16 v0, p1

    check-cast v0, LD1/c;

    const-string v2, "$this$offset"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v14, LR/c;

    invoke-virtual {v14}, LR/c;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    check-cast v15, Lv0/c0;

    invoke-virtual {v15}, Lv0/c0;->h()F

    move-result v2

    mul-float/2addr v2, v0

    invoke-static {v2}, LM4/a;->f(F)I

    move-result v0

    int-to-long v2, v5

    shl-long/2addr v2, v7

    int-to-long v4, v0

    and-long/2addr v4, v8

    or-long/2addr v2, v4

    new-instance v0, LD1/j;

    invoke-direct {v0, v2, v3}, LD1/j;-><init>(J)V

    return-object v0

    :pswitch_9
    check-cast v14, Landroid/content/Context;

    move-object/from16 v0, p1

    check-cast v0, Landroid/net/Uri;

    if-eqz v0, :cond_10

    :try_start_0
    new-instance v2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    iput-boolean v12, v2, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    invoke-virtual {v14}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v3, :cond_c

    :try_start_1
    invoke-static {v3, v10, v2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-static {v3, v10}, LO3/E2;->a(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_4

    :catchall_0
    move-exception v0

    move-object v2, v0

    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v0

    move-object v4, v0

    :try_start_4
    invoke-static {v3, v2}, LO3/E2;->a(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v4

    :cond_c
    :goto_4
    move v3, v12

    :goto_5
    iget v4, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    div-int/2addr v4, v3

    const/16 v5, 0x3c0

    if-le v4, v5, :cond_d

    iget v4, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    div-int/2addr v4, v3

    if-le v4, v5, :cond_d

    mul-int/2addr v3, v11

    goto :goto_5

    :cond_d
    invoke-virtual {v14}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v2
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    if-eqz v2, :cond_e

    :try_start_5
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    iput v3, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    invoke-static {v2, v10, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :try_start_6
    invoke-static {v2, v10}, LO3/E2;->a(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    goto :goto_6

    :catchall_2
    move-exception v0

    move-object v3, v0

    :try_start_7
    throw v3
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    :catchall_3
    move-exception v0

    move-object v4, v0

    :try_start_8
    invoke-static {v2, v3}, LO3/E2;->a(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v4

    :cond_e
    move-object v0, v10

    :goto_6
    if-nez v0, :cond_f

    goto :goto_7

    :cond_f
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    sub-int/2addr v3, v2

    div-int/2addr v3, v11

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    sub-int/2addr v4, v2

    div-int/2addr v4, v11

    invoke-static {v0, v3, v4, v2, v2}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v0

    const-string v2, "createBitmap(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v2, 0x1e0

    invoke-static {v0, v2, v2, v12}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v0

    const-string v2, "createScaledBitmap(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Ljava/io/FileOutputStream;

    new-instance v3, Ljava/io/File;

    invoke-virtual {v14}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v4

    const-string v5, "avatar.jpg"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    :try_start_9
    sget-object v3, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v4, 0x5a

    invoke-virtual {v0, v3, v4, v2}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    :try_start_a
    invoke-static {v2, v10}, LO3/E2;->a(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_0

    invoke-static {v14}, LV2/H;->i(Landroid/content/Context;)LO0/g;

    move-result-object v0

    check-cast v15, LV2/h0;

    iget-object v2, v15, LV2/h0;->g:Lv0/g0;

    invoke-virtual {v2, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    goto :goto_7

    :catchall_4
    move-exception v0

    move-object v3, v0

    :try_start_b
    throw v3
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    :catchall_5
    move-exception v0

    move-object v4, v0

    :try_start_c
    invoke-static {v2, v3}, LO3/E2;->a(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v4
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_0

    :catch_0
    :cond_10
    :goto_7
    return-object v13

    :pswitch_a
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    check-cast v14, LV/z1;

    iget v0, v14, LV/z1;->e:F

    iput v3, v14, LV/z1;->e:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    check-cast v15, LK4/c;

    invoke-interface {v15, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-object v13

    :pswitch_b
    move-object/from16 v0, p1

    check-cast v0, LV/t;

    iget-wide v4, v0, LV/t;->a:J

    check-cast v15, LV/X0;

    iget-object v0, v15, LV/X0;->d:LV/v0;

    sget-object v2, LV/v0;->J:LV/v0;

    if-ne v0, v2, :cond_11

    invoke-static {v4, v5, v3, v12}, LN0/b;->a(JFI)J

    move-result-wide v2

    goto :goto_8

    :cond_11
    invoke-static {v4, v5, v3, v11}, LN0/b;->a(JFI)J

    move-result-wide v2

    :goto_8
    check-cast v14, LV/U0;

    invoke-virtual {v14, v12, v2, v3}, LV/U0;->a(IJ)J

    return-object v13

    :pswitch_c
    move-object/from16 v0, p1

    check-cast v0, LV/t;

    iget-wide v2, v0, LV/t;->a:J

    check-cast v15, LV/Z;

    iget-boolean v0, v15, LV/Z;->m0:Z

    if-eqz v0, :cond_12

    const/high16 v0, -0x40800000    # -1.0f

    invoke-static {v2, v3, v0}, LN0/b;->i(JF)J

    move-result-wide v2

    goto :goto_9

    :cond_12
    invoke-static {v2, v3, v4}, LN0/b;->i(JF)J

    move-result-wide v2

    :goto_9
    iget-object v0, v15, LV/Z;->i0:LV/v0;

    sget-object v4, LV/V;->a:LV/U;

    sget-object v4, LV/v0;->I:LV/v0;

    if-ne v0, v4, :cond_13

    and-long/2addr v2, v8

    :goto_a
    long-to-int v0, v2

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    goto :goto_b

    :cond_13
    shr-long/2addr v2, v7

    goto :goto_a

    :goto_b
    check-cast v14, LV/k;

    iget v2, v14, LV/k;->a:I

    packed-switch v2, :pswitch_data_1

    iget-object v2, v14, LV/k;->b:LV/a0;

    check-cast v2, Ls0/Y;

    invoke-virtual {v2, v0}, Ls0/Y;->b(F)V

    goto :goto_c

    :pswitch_d
    iget-object v2, v14, LV/k;->b:LV/a0;

    check-cast v2, LV/l;

    iget-object v2, v2, LV/l;->a:LI2/h;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {v2, v0}, LI2/h;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_c
    return-object v13

    :pswitch_e
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Throwable;

    check-cast v14, LC/f;

    iget-object v0, v14, LC/f;->J:Ljava/lang/Object;

    check-cast v0, Lx0/b;

    check-cast v15, LV/f;

    invoke-virtual {v0, v15}, Lx0/b;->k(Ljava/lang/Object;)Z

    return-object v13

    :pswitch_f
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v2

    check-cast v14, LJ2/g;

    invoke-virtual {v14, v2}, LJ2/g;->h(F)V

    check-cast v15, LV2/h0;

    iget-object v2, v15, LV2/h0;->d:Lv0/g0;

    invoke-virtual {v2, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    return-object v13

    :pswitch_10
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    new-instance v3, LT2/p;

    check-cast v15, LR/c;

    invoke-direct {v3, v15, v0, v10}, LT2/p;-><init>(LR/c;FLB4/d;)V

    check-cast v14, LU4/w;

    invoke-static {v14, v10, v2, v3, v12}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    return-object v13

    :pswitch_11
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Throwable;

    check-cast v15, LW/h;

    check-cast v14, LW/i;

    invoke-virtual {v14, v15}, LW/i;->b(LW/h;)V

    return-object v13

    :pswitch_12
    move-object/from16 v2, p1

    check-cast v2, Lg1/K;

    invoke-virtual {v2}, Lg1/K;->c()V

    check-cast v14, LO0/H;

    iget-object v3, v14, LO0/H;->e:LO0/j;

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v4, v15

    check-cast v4, LO0/S;

    const/16 v7, 0x3c

    invoke-static/range {v2 .. v7}, LQ0/d;->J(LQ0/d;LO0/j;LO0/q;FLQ0/g;I)V

    return-object v13

    :pswitch_13
    move-object/from16 v0, p1

    check-cast v0, Lg1/K;

    invoke-virtual {v0}, Lg1/K;->c()V

    move-object v2, v14

    check-cast v2, LO0/j;

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object/from16 v16, v15

    check-cast v16, LO0/S;

    const/16 v19, 0x3c

    move-object v14, v0

    move-object v15, v2

    invoke-static/range {v14 .. v19}, LQ0/d;->J(LQ0/d;LO0/j;LO0/q;FLQ0/g;I)V

    return-object v13

    :pswitch_14
    move-object/from16 v0, p1

    check-cast v0, LO0/B;

    invoke-static {v0, v6}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v14, LR/c;

    invoke-virtual {v14}, LR/c;->d()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    invoke-interface {v0, v2}, LO0/B;->d(F)V

    check-cast v15, LR/c;

    invoke-virtual {v15}, LR/c;->d()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    invoke-interface {v0, v2}, LO0/B;->s(F)V

    invoke-virtual {v15}, LR/c;->d()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    invoke-interface {v0, v2}, LO0/B;->h(F)V

    return-object v13

    :pswitch_15
    move-object/from16 v0, p1

    check-cast v0, Lv0/H;

    check-cast v14, LR/x0;

    iget-object v0, v14, LR/x0;->i:LF0/v;

    check-cast v15, LR/u0;

    invoke-virtual {v0, v15}, LF0/v;->add(Ljava/lang/Object;)Z

    new-instance v0, LR/K;

    const/4 v2, 0x3

    invoke-direct {v0, v14, v2, v15}, LR/K;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    return-object v0

    :pswitch_16
    move-object/from16 v0, p1

    check-cast v0, Lv0/H;

    new-instance v0, LR/K;

    check-cast v14, LR/x0;

    check-cast v15, LR/r0;

    invoke-direct {v0, v14, v11, v15}, LR/K;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    return-object v0

    :pswitch_17
    move-object/from16 v0, p1

    check-cast v0, Lv0/H;

    check-cast v14, LR/x0;

    iget-object v0, v14, LR/x0;->j:LF0/v;

    check-cast v15, LR/x0;

    invoke-virtual {v0, v15}, LF0/v;->add(Ljava/lang/Object;)Z

    new-instance v0, LR/K;

    invoke-direct {v0, v14, v12, v15}, LR/K;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    return-object v0

    :pswitch_18
    move-object/from16 v0, p1

    check-cast v0, Lv0/H;

    new-instance v0, LR/v0;

    check-cast v15, LR/x0;

    invoke-direct {v0, v15, v10}, LR/v0;-><init>(LR/x0;LB4/d;)V

    check-cast v14, LU4/w;

    invoke-static {v14, v10, v2, v0, v12}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    new-instance v0, LR/w0;

    invoke-direct {v0, v5}, LR/w0;-><init>(I)V

    return-object v0

    :pswitch_19
    move-object/from16 v0, p1

    check-cast v0, Lv0/H;

    check-cast v14, LR/I;

    iget-object v0, v14, LR/I;->a:Lx0/b;

    check-cast v15, LR/F;

    invoke-virtual {v0, v15}, Lx0/b;->b(Ljava/lang/Object;)V

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v2, v14, LR/I;->b:Lv0/g0;

    invoke-virtual {v2, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    new-instance v0, LR/K;

    invoke-direct {v0, v14, v5, v15}, LR/K;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    return-object v0

    :pswitch_1a
    move-object/from16 v0, p1

    check-cast v0, LN0/b;

    sget v0, LP2/i0;->d:I

    check-cast v15, Lv0/Y;

    invoke-interface {v15}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_14

    check-cast v14, LK4/a;

    invoke-interface {v14}, LK4/a;->invoke()Ljava/lang/Object;

    :cond_14
    return-object v13

    :pswitch_1b
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v14, LK4/c;

    invoke-interface {v14, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, LN2/n;->a:Lv0/c0;

    check-cast v15, Landroid/content/Context;

    invoke-static {v15}, LN2/n;->g(Landroid/content/Context;)V

    return-object v13

    :pswitch_1c
    move-object/from16 v0, p1

    check-cast v0, Lv0/H;

    const-string v2, "$this$DisposableEffect"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sensor"

    check-cast v14, Landroid/content/Context;

    invoke-virtual {v14, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    instance-of v2, v0, Landroid/hardware/SensorManager;

    if-eqz v2, :cond_15

    check-cast v0, Landroid/hardware/SensorManager;

    goto :goto_d

    :cond_15
    move-object v0, v10

    :goto_d
    if-eqz v0, :cond_16

    invoke-virtual {v0, v12}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v2

    move-object v8, v2

    goto :goto_e

    :cond_16
    move-object v8, v10

    :goto_e
    if-eqz v0, :cond_17

    const/4 v2, 0x5

    invoke-virtual {v0, v2}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v10

    :cond_17
    new-instance v9, LN2/k;

    invoke-direct {v9}, Ljava/lang/Object;-><init>()V

    new-instance v13, Lkotlin/jvm/internal/q;

    invoke-direct {v13}, Ljava/lang/Object;-><init>()V

    new-instance v14, LN2/j;

    move-object v2, v14

    move-object v3, v13

    move-object v4, v0

    move-object v5, v8

    move-object v6, v9

    move-object v7, v10

    invoke-direct/range {v2 .. v7}, LN2/j;-><init>(Lkotlin/jvm/internal/q;Landroid/hardware/SensorManager;Landroid/hardware/Sensor;LN2/k;Landroid/hardware/Sensor;)V

    move-object v3, v15

    check-cast v3, Landroidx/lifecycle/u;

    invoke-interface {v3}, Landroidx/lifecycle/u;->i()Landroidx/lifecycle/w;

    move-result-object v2

    invoke-virtual {v2, v14}, Landroidx/lifecycle/w;->a(Landroidx/lifecycle/t;)V

    invoke-interface {v3}, Landroidx/lifecycle/u;->i()Landroidx/lifecycle/w;

    move-result-object v2

    iget-object v2, v2, Landroidx/lifecycle/w;->c:Landroidx/lifecycle/p;

    sget-object v4, Landroidx/lifecycle/p;->M:Landroidx/lifecycle/p;

    invoke-virtual {v2, v4}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v2

    if-ltz v2, :cond_1a

    iget-boolean v2, v13, Lkotlin/jvm/internal/q;->I:Z

    if-nez v2, :cond_1a

    if-eqz v0, :cond_1a

    if-eqz v8, :cond_18

    invoke-virtual {v0, v9, v8, v11}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    :cond_18
    if-eqz v10, :cond_19

    const/4 v2, 0x3

    invoke-virtual {v0, v9, v10, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    :cond_19
    iput-boolean v12, v13, Lkotlin/jvm/internal/q;->I:Z

    :cond_1a
    new-instance v8, LN2/l;

    move-object v2, v8

    move-object v4, v14

    move-object v5, v13

    move-object v6, v0

    move-object v7, v9

    invoke-direct/range {v2 .. v7}, LN2/l;-><init>(Landroidx/lifecycle/u;LN2/j;Lkotlin/jvm/internal/q;Landroid/hardware/SensorManager;LN2/k;)V

    return-object v8

    :pswitch_1d
    move-object/from16 v0, p1

    check-cast v0, LO0/B;

    invoke-static {v0, v6}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v14, Lv0/T0;

    invoke-interface {v14}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    invoke-interface {v0, v2}, LO0/B;->s(F)V

    invoke-interface {v14}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    invoke-interface {v0, v2}, LO0/B;->h(F)V

    check-cast v15, Lv0/T0;

    invoke-interface {v15}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    invoke-interface {v0, v2}, LO0/B;->f(F)V

    return-object v13

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_d
    .end packed-switch
.end method
