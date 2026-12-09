.class public final synthetic LG0/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(LU4/w;LK4/c;)V
    .locals 1

    .line 1
    const/16 v0, 0x1b

    iput v0, p0, LG0/c;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LG0/c;->J:Ljava/lang/Object;

    check-cast p2, LD4/j;

    iput-object p2, p0, LG0/c;->K:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    .line 2
    iput p2, p0, LG0/c;->I:I

    iput-object p1, p0, LG0/c;->J:Ljava/lang/Object;

    iput-object p3, p0, LG0/c;->K:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 24

    move-object/from16 v1, p0

    sget-object v2, Ly4/s;->I:Ly4/s;

    const/4 v0, 0x3

    const/4 v3, 0x2

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x1

    sget-object v9, Lx4/n;->a:Lx4/n;

    iget-object v10, v1, LG0/c;->K:Ljava/lang/Object;

    iget-object v11, v1, LG0/c;->J:Ljava/lang/Object;

    iget v12, v1, LG0/c;->I:I

    packed-switch v12, :pswitch_data_0

    check-cast v11, LO/M;

    iget-object v2, v11, LO/M;->b:[Ljava/lang/Object;

    iget-object v4, v11, LO/M;->a:[J

    array-length v5, v4

    sub-int/2addr v5, v3

    if-ltz v5, :cond_3

    const/4 v3, 0x0

    :goto_0
    aget-wide v11, v4, v3

    not-long v13, v11

    const/4 v6, 0x7

    shl-long/2addr v13, v6

    and-long/2addr v13, v11

    const-wide v15, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v13, v15

    cmp-long v6, v13, v15

    if-eqz v6, :cond_2

    sub-int v6, v3, v5

    not-int v6, v6

    ushr-int/lit8 v6, v6, 0x1f

    const/16 v13, 0x8

    rsub-int/lit8 v6, v6, 0x8

    const/4 v14, 0x0

    :goto_1
    if-ge v14, v6, :cond_1

    const-wide/16 v15, 0xff

    and-long/2addr v15, v11

    const-wide/16 v17, 0x80

    cmp-long v15, v15, v17

    if-gez v15, :cond_0

    shl-int/lit8 v15, v3, 0x3

    add-int/2addr v15, v14

    aget-object v15, v2, v15

    move-object v7, v10

    check-cast v7, Lv0/x;

    invoke-virtual {v7, v15}, Lv0/x;->A(Ljava/lang/Object;)V

    :cond_0
    shr-long/2addr v11, v13

    add-int/2addr v14, v8

    goto :goto_1

    :cond_1
    if-ne v6, v13, :cond_3

    :cond_2
    if-eq v3, v5, :cond_3

    add-int/2addr v3, v8

    goto :goto_0

    :cond_3
    return-object v9

    :pswitch_0
    check-cast v10, Lv0/Y;

    invoke-interface {v10}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LD1/l;

    iget-wide v6, v2, LD1/l;->a:J

    check-cast v11, Lq0/Z;

    invoke-virtual {v11}, Lq0/Z;->i()LN0/b;

    move-result-object v2

    if-eqz v2, :cond_a

    invoke-virtual {v11}, Lq0/Z;->m()Lr1/g;

    move-result-object v12

    if-eqz v12, :cond_a

    iget-object v12, v12, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v12

    if-nez v12, :cond_4

    goto/16 :goto_5

    :cond_4
    iget-object v12, v11, Lq0/Z;->q:Lv0/g0;

    invoke-virtual {v12}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lf0/F;

    const/4 v13, -0x1

    if-nez v12, :cond_5

    move v12, v13

    goto :goto_2

    :cond_5
    sget-object v14, Lq0/b0;->a:[I

    invoke-virtual {v12}, Ljava/lang/Enum;->ordinal()I

    move-result v12

    aget v12, v14, v12

    :goto_2
    if-eq v12, v13, :cond_a

    const-wide v13, 0xffffffffL

    const/16 v15, 0x20

    if-eq v12, v8, :cond_7

    if-eq v12, v3, :cond_7

    if-ne v12, v0, :cond_6

    invoke-virtual {v11}, Lq0/Z;->n()Lw1/u;

    move-result-object v0

    iget-wide v9, v0, Lw1/u;->b:J

    sget v0, Lr1/M;->c:I

    and-long v8, v9, v13

    :goto_3
    long-to-int v0, v8

    goto :goto_4

    :cond_6
    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :cond_7
    invoke-virtual {v11}, Lq0/Z;->n()Lw1/u;

    move-result-object v0

    iget-wide v8, v0, Lw1/u;->b:J

    sget v0, Lr1/M;->c:I

    shr-long/2addr v8, v15

    goto :goto_3

    :goto_4
    iget-object v8, v11, Lq0/Z;->d:Lf0/T;

    if-eqz v8, :cond_a

    invoke-virtual {v8}, Lf0/T;->d()Lf0/v0;

    move-result-object v8

    if-nez v8, :cond_8

    goto :goto_5

    :cond_8
    iget-object v9, v11, Lq0/Z;->d:Lf0/T;

    if-eqz v9, :cond_a

    iget-object v9, v9, Lf0/T;->a:Lf0/c0;

    iget-object v9, v9, Lf0/c0;->a:Lr1/g;

    if-nez v9, :cond_9

    goto :goto_5

    :cond_9
    iget-object v10, v11, Lq0/Z;->b:LV1/g;

    invoke-virtual {v10, v0}, LV1/g;->a(I)I

    iget-object v9, v9, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    const/4 v10, 0x0

    invoke-static {v0, v10, v9}, LO3/y3;->e(III)I

    move-result v0

    iget-wide v9, v2, LN0/b;->a:J

    invoke-virtual {v8, v9, v10}, Lf0/v0;->d(J)J

    move-result-wide v9

    shr-long/2addr v9, v15

    long-to-int v2, v9

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    iget-object v8, v8, Lf0/v0;->a:Lr1/J;

    iget-object v9, v8, Lr1/J;->b:Lr1/o;

    invoke-virtual {v9, v0}, Lr1/o;->d(I)I

    move-result v0

    invoke-virtual {v8, v0}, Lr1/J;->e(I)F

    move-result v10

    invoke-virtual {v8, v0}, Lr1/J;->f(I)F

    move-result v8

    invoke-static {v10, v8}, Ljava/lang/Math;->min(FF)F

    move-result v11

    invoke-static {v10, v8}, Ljava/lang/Math;->max(FF)F

    move-result v8

    invoke-static {v2, v11, v8}, LO3/y3;->d(FFF)F

    move-result v8

    invoke-static {v6, v7, v4, v5}, LD1/l;->a(JJ)Z

    move-result v4

    if-nez v4, :cond_b

    sub-float/2addr v2, v8

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    shr-long v4, v6, v15

    long-to-int v4, v4

    div-int/2addr v4, v3

    int-to-float v4, v4

    cmpl-float v2, v2, v4

    if-lez v2, :cond_b

    :cond_a
    :goto_5
    const-wide v9, 0x7fc000007fc00000L    # 2.247117487993712E307

    goto :goto_6

    :cond_b
    invoke-virtual {v9, v0}, Lr1/o;->f(I)F

    move-result v2

    invoke-virtual {v9, v0}, Lr1/o;->b(I)F

    move-result v0

    sub-float/2addr v0, v2

    int-to-float v3, v3

    div-float/2addr v0, v3

    add-float/2addr v0, v2

    invoke-static {v8}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v2, v2

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v4, v0

    shl-long/2addr v2, v15

    and-long/2addr v4, v13

    or-long v9, v2, v4

    :goto_6
    new-instance v0, LN0/b;

    invoke-direct {v0, v9, v10}, LN0/b;-><init>(J)V

    return-object v0

    :pswitch_1
    sget-object v0, LU4/x;->L:LU4/x;

    new-instance v2, Lq0/d0;

    check-cast v10, LD4/j;

    invoke-direct {v2, v10, v6}, Lq0/d0;-><init>(LK4/c;LB4/d;)V

    check-cast v11, LU4/w;

    invoke-static {v11, v6, v0, v2, v8}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    return-object v9

    :pswitch_2
    check-cast v10, Landroid/view/textclassifier/TextClassification;

    invoke-virtual {v10}, Landroid/view/textclassifier/TextClassification;->getText()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v7

    goto :goto_7

    :cond_c
    const/4 v7, 0x0

    :goto_7
    invoke-virtual {v10}, Landroid/view/textclassifier/TextClassification;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const/high16 v2, 0xc000000

    check-cast v11, Landroid/content/Context;

    invoke-static {v11, v7, v0, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x22

    if-lt v0, v3, :cond_d

    :try_start_0
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v0

    invoke-static {v0}, LO0/x;->b(Landroid/app/ActivityOptions;)Landroid/app/ActivityOptions;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v0

    invoke-static {v2, v0}, LO0/x;->s(Landroid/app/PendingIntent;Landroid/os/Bundle;)V
    :try_end_0
    .catch Landroid/app/PendingIntent$CanceledException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_8

    :catch_0
    move-exception v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "error sending pendingIntent: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " error: "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "TextClassification"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_8

    :cond_d
    invoke-virtual {v2}, Landroid/app/PendingIntent;->send()V

    :goto_8
    return-object v9

    :pswitch_3
    check-cast v11, Li0/d;

    iget-object v0, v11, Li0/d;->d:LK4/c;

    check-cast v10, Li0/g;

    invoke-interface {v0, v10}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-object v9

    :pswitch_4
    check-cast v10, LK4/a;

    invoke-interface {v10}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Le1/v;

    check-cast v11, Lm0/e;

    invoke-interface {v11, v0}, Lm0/e;->d0(Le1/v;)J

    move-result-wide v2

    invoke-static {v2, v3}, LO3/A;->a(J)J

    move-result-wide v2

    new-instance v0, LD1/j;

    invoke-direct {v0, v2, v3}, LD1/j;-><init>(J)V

    return-object v0

    :pswitch_5
    check-cast v10, LK4/a;

    invoke-interface {v10}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v11, Lkotlin/jvm/internal/u;

    iput-object v0, v11, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    return-object v9

    :pswitch_6
    check-cast v11, Lw1/u;

    check-cast v10, Lv0/Y;

    invoke-interface {v10}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lw1/u;

    iget-wide v2, v0, Lw1/u;->b:J

    iget-wide v4, v11, Lw1/u;->b:J

    invoke-static {v4, v5, v2, v3}, Lr1/M;->b(JJ)Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-interface {v10}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lw1/u;

    iget-object v0, v0, Lw1/u;->c:Lr1/M;

    iget-object v2, v11, Lw1/u;->c:Lr1/M;

    invoke-static {v2, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    :cond_e
    invoke-interface {v10, v11}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    :cond_f
    return-object v9

    :pswitch_7
    new-instance v0, Lb0/W;

    sget-object v2, Ly4/t;->I:Ly4/t;

    check-cast v11, LE0/k;

    check-cast v10, LE0/i;

    invoke-direct {v0, v11, v2, v10}, Lb0/W;-><init>(LE0/k;Ljava/util/Map;LE0/i;)V

    return-object v0

    :pswitch_8
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    check-cast v10, Lv0/Y;

    invoke-interface {v10, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    check-cast v11, Lx2/C;

    invoke-virtual {v11}, Lx2/C;->n()V

    return-object v9

    :pswitch_9
    check-cast v11, LL2/j;

    invoke-virtual {v11}, LL2/j;->b()V

    check-cast v10, LY2/i;

    iget-object v0, v10, LY2/i;->f:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LY2/a;

    if-nez v2, :cond_10

    goto/16 :goto_e

    :cond_10
    iget-object v3, v2, LY2/a;->e:LY2/g;

    if-eqz v3, :cond_13

    invoke-virtual {v10}, LY2/i;->c()Ljava/util/List;

    move-result-object v7

    invoke-static {v7}, Ly4/l;->N(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v8

    iget v11, v2, LY2/a;->f:I

    if-le v11, v8, :cond_11

    goto :goto_9

    :cond_11
    move v8, v11

    :goto_9
    invoke-virtual {v7, v8, v3}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    invoke-virtual {v10, v7}, LY2/i;->h(Ljava/util/List;)V

    iget-wide v7, v3, LY2/g;->a:J

    invoke-virtual {v10, v7, v8}, LY2/i;->g(J)V

    iget-object v3, v10, LY2/i;->d:Lv0/e0;

    invoke-virtual {v3}, Lv0/e0;->h()J

    move-result-wide v7

    cmp-long v7, v7, v4

    if-nez v7, :cond_12

    iget-wide v7, v2, LY2/a;->g:J

    invoke-virtual {v3, v7, v8}, Lv0/e0;->i(J)V

    :cond_12
    iget-object v3, v10, LY2/i;->e:Lv0/e0;

    invoke-virtual {v3}, Lv0/e0;->h()J

    move-result-wide v7

    cmp-long v3, v7, v4

    if-nez v3, :cond_17

    iget-wide v2, v2, LY2/a;->h:J

    invoke-virtual {v10, v2, v3}, LY2/i;->i(J)V

    goto :goto_d

    :cond_13
    invoke-virtual {v10}, LY2/i;->c()Ljava/util/List;

    move-result-object v3

    new-instance v4, Ljava/util/ArrayList;

    const/16 v5, 0xa

    invoke-static {v3, v5}, Ly4/m;->k(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_16

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, LY2/g;

    iget-wide v7, v5, LY2/g;->a:J

    iget-wide v11, v2, LY2/a;->a:J

    cmp-long v7, v7, v11

    if-eqz v7, :cond_14

    goto :goto_c

    :cond_14
    iget-object v7, v5, LY2/g;->c:Ljava/util/List;

    invoke-static {v7}, Ly4/l;->N(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v8

    iget v11, v2, LY2/a;->b:I

    if-le v11, v8, :cond_15

    goto :goto_b

    :cond_15
    move v8, v11

    :goto_b
    iget-object v11, v2, LY2/a;->c:LY2/h;

    invoke-virtual {v7, v8, v11}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    invoke-static {v5, v7}, LY2/g;->a(LY2/g;Ljava/util/ArrayList;)LY2/g;

    move-result-object v5

    :goto_c
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_a

    :cond_16
    invoke-virtual {v10, v4}, LY2/i;->h(Ljava/util/List;)V

    :cond_17
    :goto_d
    invoke-virtual {v0, v6}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v10}, LY2/i;->e()V

    :goto_e
    return-object v9

    :pswitch_a
    check-cast v11, LY2/i;

    invoke-virtual {v11}, LY2/i;->c()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    iget-object v3, v11, LY2/i;->d:Lv0/e0;

    if-nez v0, :cond_1c

    invoke-virtual {v3}, Lv0/e0;->h()J

    move-result-wide v12

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    invoke-virtual {v11}, LY2/i;->c()Ljava/util/List;

    move-result-object v7

    const-string v6, "history"

    iget-object v4, v11, LY2/i;->a:LY2/l;

    iget-object v5, v4, LY2/l;->b:Landroid/content/SharedPreferences;

    const-string v8, "exercises"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_1
    new-instance v0, Lorg/json/JSONArray;

    const-string v1, "[]"

    invoke-interface {v5, v6, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_f

    :catchall_0
    move-exception v0

    invoke-static {v0}, LP3/g5;->a(Ljava/lang/Throwable;)Lx4/h;

    move-result-object v0

    :goto_f
    invoke-static {v0}, Lx4/i;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v1

    if-nez v1, :cond_18

    goto :goto_10

    :cond_18
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    :goto_10
    check-cast v0, Lorg/json/JSONArray;

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    move-object/from16 v19, v9

    const-string v9, "startedAt"

    invoke-virtual {v1, v9, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v1

    const-string v9, "finishedAt"

    invoke-virtual {v1, v9, v14, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v1

    new-instance v9, Lorg/json/JSONArray;

    invoke-direct {v9}, Lorg/json/JSONArray;-><init>()V

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_11
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_1a

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, LY2/g;

    new-instance v13, Lorg/json/JSONObject;

    invoke-direct {v13}, Lorg/json/JSONObject;-><init>()V

    iget-object v14, v12, LY2/g;->b:Ljava/lang/String;

    const-string v15, "name"

    invoke-virtual {v13, v15, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v13

    new-instance v14, Lorg/json/JSONArray;

    invoke-direct {v14}, Lorg/json/JSONArray;-><init>()V

    iget-object v12, v12, LY2/g;->c:Ljava/util/List;

    invoke-interface {v12}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_12
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_19

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, LY2/h;

    move-object/from16 v20, v7

    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    move-object/from16 v21, v12

    iget v12, v15, LY2/h;->b:F

    move-object/from16 v22, v2

    move-object/from16 v23, v3

    float-to-double v2, v12

    const-string v12, "w"

    invoke-virtual {v7, v12, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "r"

    iget v7, v15, LY2/h;->c:I

    invoke-virtual {v2, v3, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "wu"

    iget-boolean v7, v15, LY2/h;->d:Z

    invoke-virtual {v2, v3, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v14, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-object/from16 v7, v20

    move-object/from16 v12, v21

    move-object/from16 v2, v22

    move-object/from16 v3, v23

    goto :goto_12

    :cond_19
    move-object/from16 v22, v2

    move-object/from16 v23, v3

    move-object/from16 v20, v7

    const-string v2, "sets"

    invoke-virtual {v13, v2, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v9, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-object/from16 v2, v22

    goto :goto_11

    :cond_1a
    move-object/from16 v22, v2

    move-object/from16 v23, v3

    invoke-virtual {v1, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    add-int/lit16 v2, v2, -0xc8

    const/4 v3, 0x0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    :goto_13
    if-ge v2, v3, :cond_1b

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v1, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const/4 v7, 0x1

    add-int/2addr v2, v7

    goto :goto_13

    :cond_1b
    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v6, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    sget-object v0, LJ2/a;->a:LJ2/a;

    iget-object v0, v4, LY2/l;->a:Landroid/content/Context;

    const-string v1, "appContext"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, LJ2/a;->j(Landroid/content/Context;)V

    move-object/from16 v1, v22

    goto :goto_14

    :cond_1c
    move-object/from16 v23, v3

    move-object/from16 v19, v9

    move-object v1, v2

    :goto_14
    invoke-virtual {v11, v1}, LY2/i;->h(Ljava/util/List;)V

    const-wide/16 v1, 0x0

    invoke-virtual {v11, v1, v2}, LY2/i;->g(J)V

    move-object/from16 v3, v23

    invoke-virtual {v3, v1, v2}, Lv0/e0;->i(J)V

    invoke-virtual {v11, v1, v2}, LY2/i;->i(J)V

    iget-object v0, v11, LY2/i;->f:Lv0/g0;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v11}, LY2/i;->e()V

    check-cast v10, LK4/a;

    invoke-interface {v10}, LK4/a;->invoke()Ljava/lang/Object;

    return-object v19

    :pswitch_b
    move-object/from16 v19, v9

    check-cast v10, LY2/g;

    iget-wide v0, v10, LY2/g;->a:J

    check-cast v11, LY2/i;

    invoke-virtual {v11, v0, v1}, LY2/i;->a(J)V

    return-object v19

    :pswitch_c
    move-object/from16 v19, v9

    check-cast v10, Lv0/Y;

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v10, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    check-cast v11, LY2/l;

    iget-object v0, v11, LY2/l;->b:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "tutorial_done"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-object v19

    :pswitch_d
    move-object/from16 v19, v9

    check-cast v11, LX2/c;

    invoke-virtual {v11}, LX2/c;->b()V

    check-cast v10, Lv0/Y;

    const/4 v2, 0x0

    invoke-static {v10, v2}, LX2/q;->h(Lv0/Y;I)V

    return-object v19

    :pswitch_e
    move-object/from16 v19, v9

    check-cast v10, Lv0/Y;

    check-cast v11, LX2/G;

    invoke-interface {v10, v11}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    return-object v19

    :pswitch_f
    move-object/from16 v19, v9

    check-cast v10, Lv0/Y;

    invoke-static {v10}, LX2/q;->d(Lv0/Y;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    check-cast v11, LK4/c;

    invoke-interface {v11, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-object v19

    :pswitch_10
    move-object/from16 v19, v9

    check-cast v11, LV2/h0;

    iget-object v0, v11, LV2/h0;->c:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    check-cast v10, LJ2/g;

    iget-object v1, v10, LJ2/g;->b:Landroid/content/SharedPreferences;

    const-string v2, "prefs"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "rivalEnabled"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-object v19

    :pswitch_11
    move-object/from16 v19, v9

    check-cast v11, Landroid/content/Context;

    const-string v0, "context"

    invoke-static {v11, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/io/File;

    invoke-virtual {v11}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "avatar.jpg"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    check-cast v10, LV2/h0;

    iget-object v0, v10, LV2/h0;->g:Lv0/g0;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    return-object v19

    :pswitch_12
    move-object/from16 v19, v9

    check-cast v10, Lv0/c0;

    invoke-virtual {v10}, Lv0/c0;->h()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    check-cast v11, LK4/c;

    invoke-interface {v11, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-object v19

    :pswitch_13
    move-object/from16 v19, v9

    check-cast v11, LT2/u;

    iget-object v0, v11, LT2/u;->h:LP2/j0;

    if-eqz v0, :cond_1d

    check-cast v10, Lv0/Y;

    invoke-interface {v10, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    :cond_1d
    return-object v19

    :pswitch_14
    move-object/from16 v19, v9

    check-cast v10, Lv0/Y;

    invoke-interface {v10}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_1e

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v10, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    check-cast v11, Landroid/content/SharedPreferences;

    invoke-interface {v11}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "hold_chart"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_1e
    return-object v19

    :pswitch_15
    move-object/from16 v19, v9

    sget-object v0, Le1/V;->a:Lv0/B;

    check-cast v10, LT/N;

    invoke-static {v10, v0}, Lg1/f;->i(Lg1/l;Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v11, Lkotlin/jvm/internal/u;

    iput-object v0, v11, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    return-object v19

    :pswitch_16
    move-object/from16 v19, v9

    check-cast v11, LT/u;

    iget-object v0, v11, LT/u;->Z:LO0/P;

    check-cast v10, Lg1/K;

    iget-object v1, v10, Lg1/K;->I:LQ0/b;

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v1

    invoke-virtual {v10}, Lg1/K;->getLayoutDirection()LD1/m;

    move-result-object v3

    invoke-interface {v0, v1, v2, v3, v10}, LO0/P;->a(JLD1/m;LD1/c;)LO0/q;

    move-result-object v0

    iput-object v0, v11, LT/u;->e0:LO0/q;

    return-object v19

    :pswitch_17
    move-object/from16 v19, v9

    check-cast v11, LW4/g;

    invoke-interface {v11, v10}, LW4/q;->e(Ljava/lang/Object;)Ljava/lang/Object;

    return-object v19

    :pswitch_18
    move-object/from16 v19, v9

    check-cast v11, LK4/c;

    check-cast v10, LP2/j0;

    invoke-interface {v11, v10}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-object v19

    :pswitch_19
    move-object/from16 v19, v9

    check-cast v11, LK4/c;

    check-cast v10, LP2/F;

    invoke-interface {v11, v10}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-object v19

    :pswitch_1a
    move-object/from16 v19, v9

    sget-object v0, LN2/n;->a:Lv0/c0;

    check-cast v11, Landroid/content/Context;

    invoke-static {v11}, LN2/n;->g(Landroid/content/Context;)V

    check-cast v10, LK4/a;

    invoke-interface {v10}, LK4/a;->invoke()Ljava/lang/Object;

    return-object v19

    :pswitch_1b
    check-cast v11, LR/c;

    invoke-virtual {v11}, LR/c;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-static {v0}, LM4/a;->f(F)I

    move-result v0

    check-cast v10, LP4/e;

    invoke-static {v0, v10}, LO3/y3;->f(ILP4/b;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :pswitch_1c
    move-object v1, v2

    const/4 v2, 0x0

    check-cast v11, LG0/d;

    iget-object v0, v11, LG0/d;->I:Lv0/r;

    iget-boolean v3, v0, Lv0/r;->C:Z

    if-nez v3, :cond_20

    :cond_1f
    move-object v2, v1

    goto/16 :goto_22

    :cond_20
    iget-object v3, v0, Lv0/r;->c:Lv0/C0;

    invoke-virtual {v3}, Lv0/C0;->e()Lv0/B0;

    move-result-object v4

    move v5, v2

    :goto_15
    :try_start_2
    iget v6, v3, Lv0/C0;->J:I

    if-ge v5, v6, :cond_2b

    invoke-virtual {v4, v5}, Lv0/B0;->l(I)Z

    move-result v6

    if-eqz v6, :cond_23

    invoke-virtual {v4, v5}, Lv0/B0;->n(I)Ljava/lang/Object;

    move-result-object v6

    if-eq v6, v10, :cond_24

    instance-of v7, v6, Lv0/y0;

    if-eqz v7, :cond_21

    check-cast v6, Lv0/y0;

    goto :goto_16

    :cond_21
    const/4 v6, 0x0

    :goto_16
    if-eqz v6, :cond_22

    iget-object v6, v6, Lv0/y0;->a:Lv0/x0;

    goto :goto_17

    :cond_22
    const/4 v6, 0x0

    :goto_17
    if-ne v6, v10, :cond_23

    goto :goto_18

    :cond_23
    const/4 v6, 0x0

    goto :goto_19

    :cond_24
    :goto_18
    new-instance v2, LG0/i;

    const/4 v6, 0x0

    invoke-direct {v2, v5, v6}, LG0/i;-><init>(ILjava/lang/Integer;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    invoke-virtual {v4}, Lv0/B0;->c()V

    move-object v6, v2

    goto :goto_20

    :catchall_1
    move-exception v0

    goto/16 :goto_23

    :goto_19
    :try_start_3
    iget-object v7, v4, Lv0/B0;->b:[I

    invoke-static {v7, v5}, Lv0/E0;->c([II)I

    move-result v8

    const/4 v9, 0x1

    add-int/lit8 v11, v5, 0x1

    iget v9, v4, Lv0/B0;->c:I

    if-ge v11, v9, :cond_25

    mul-int/lit8 v9, v11, 0x5

    add-int/lit8 v9, v9, 0x4

    aget v7, v7, v9

    goto :goto_1a

    :cond_25
    iget v7, v4, Lv0/B0;->e:I

    :goto_1a
    sub-int/2addr v7, v8

    move v8, v2

    :goto_1b
    if-ge v8, v7, :cond_2a

    invoke-virtual {v4, v5, v8}, Lv0/B0;->h(II)Ljava/lang/Object;

    move-result-object v9

    if-eq v9, v10, :cond_29

    instance-of v12, v9, Lv0/y0;

    if-eqz v12, :cond_26

    check-cast v9, Lv0/y0;

    goto :goto_1c

    :cond_26
    move-object v9, v6

    :goto_1c
    if-eqz v9, :cond_27

    iget-object v9, v9, Lv0/y0;->a:Lv0/x0;

    goto :goto_1d

    :cond_27
    move-object v9, v6

    :goto_1d
    if-ne v9, v10, :cond_28

    goto :goto_1e

    :cond_28
    const/4 v9, 0x1

    add-int/2addr v8, v9

    goto :goto_1b

    :cond_29
    :goto_1e
    new-instance v6, LG0/i;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v6, v5, v2}, LG0/i;-><init>(ILjava/lang/Integer;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :goto_1f
    invoke-virtual {v4}, Lv0/B0;->c()V

    goto :goto_20

    :cond_2a
    move v5, v11

    goto :goto_15

    :cond_2b
    const/4 v6, 0x0

    goto :goto_1f

    :goto_20
    if-eqz v6, :cond_1f

    iget v2, v6, LG0/i;->a:I

    iget-object v4, v6, LG0/i;->b:Ljava/lang/Integer;

    iget-boolean v5, v0, Lv0/r;->C:Z

    if-nez v5, :cond_2c

    move-object v2, v1

    goto :goto_21

    :cond_2c
    invoke-virtual {v3}, Lv0/C0;->e()Lv0/B0;

    move-result-object v1

    :try_start_4
    invoke-static {v1, v2, v4}, LO3/J;->c(Lv0/B0;ILjava/lang/Integer;)Ljava/util/ArrayList;

    move-result-object v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    invoke-virtual {v1}, Lv0/B0;->c()V

    :goto_21
    invoke-virtual {v0}, Lv0/r;->H()Ljava/util/List;

    move-result-object v0

    invoke-static {v2, v0}, Ly4/l;->E(Ljava/util/Collection;Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v2

    goto :goto_22

    :catchall_2
    move-exception v0

    move-object v2, v0

    invoke-virtual {v1}, Lv0/B0;->c()V

    throw v2

    :goto_22
    return-object v2

    :goto_23
    invoke-virtual {v4}, Lv0/B0;->c()V

    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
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
        :pswitch_d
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
.end method
