.class public final LX2/l1;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic M:Z

.field public final synthetic N:LY2/i;

.field public final synthetic O:LW2/d;


# direct methods
.method public constructor <init>(ZLY2/i;LW2/d;LB4/d;)V
    .locals 0

    iput-boolean p1, p0, LX2/l1;->M:Z

    iput-object p2, p0, LX2/l1;->N:LY2/i;

    iput-object p3, p0, LX2/l1;->O:LW2/d;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 3

    new-instance p2, LX2/l1;

    iget-object v0, p0, LX2/l1;->N:LY2/i;

    iget-object v1, p0, LX2/l1;->O:LW2/d;

    iget-boolean v2, p0, LX2/l1;->M:Z

    invoke-direct {p2, v2, v0, v1, p1}, LX2/l1;-><init>(ZLY2/i;LW2/d;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 22

    move-object/from16 v0, p0

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-boolean v1, v0, LX2/l1;->M:Z

    if-eqz v1, :cond_18

    iget-object v1, v0, LX2/l1;->N:LY2/i;

    invoke-virtual {v1}, LY2/i;->b()LY2/g;

    move-result-object v2

    if-eqz v2, :cond_18

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iget-object v4, v2, LY2/g;->c:Ljava/util/List;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, LY2/h;

    iget-boolean v6, v6, LY2/h;->d:Z

    if-nez v6, :cond_0

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, LY2/i;->c()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v4, 0x0

    move v5, v4

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, LY2/g;

    iget-object v6, v6, LY2/g;->c:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    add-int/2addr v5, v6

    goto :goto_1

    :cond_2
    iget-object v1, v0, LX2/l1;->O:LW2/d;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, v2, LY2/g;->b:Ljava/lang/String;

    const-string v6, "exerciseName"

    invoke-static {v2, v6}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2}, LW2/d;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iget-object v7, v1, LW2/d;->d:Lv0/g0;

    invoke-virtual {v7}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, LW2/c;

    sget-object v9, LW2/e;->I:LW2/e;

    const/4 v10, 0x3

    const/4 v11, 0x1

    iget-object v12, v1, LW2/d;->b:Landroid/content/SharedPreferences;

    if-eqz v8, :cond_d

    iget-object v15, v8, LW2/c;->b:Ljava/lang/String;

    invoke-virtual {v15, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    iget-boolean v2, v8, LW2/c;->e:Z

    if-eqz v2, :cond_3

    goto/16 :goto_6

    :cond_3
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4

    goto/16 :goto_3

    :cond_4
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, LY2/h;

    invoke-static {v5}, LW2/d;->c(LY2/h;)F

    move-result v5

    iget v6, v8, LW2/c;->d:I

    int-to-float v13, v6

    const/high16 v14, 0x41f00000    # 30.0f

    div-float/2addr v13, v14

    const/high16 v14, 0x3f800000    # 1.0f

    add-float/2addr v13, v14

    iget v14, v8, LW2/c;->c:F

    mul-float/2addr v13, v14

    const v16, 0x3c23d70a    # 0.01f

    sub-float v13, v13, v16

    cmpl-float v5, v5, v13

    if-ltz v5, :cond_5

    const-string v2, "exercise"

    iget-object v5, v8, LW2/c;->a:Ljava/lang/String;

    invoke-static {v5, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, LW2/c;

    const/16 v18, 0x1

    move-object v13, v2

    move v9, v14

    move-object v14, v5

    move/from16 v16, v9

    move/from16 v17, v6

    invoke-direct/range {v13 .. v18}, LW2/c;-><init>(Ljava/lang/String;Ljava/lang/String;FIZ)V

    invoke-virtual {v7, v2}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    invoke-interface {v12}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v5, "wins"

    invoke-interface {v12, v5, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    add-int/2addr v6, v11

    invoke-interface {v2, v5, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v5, "lost"

    invoke-interface {v2, v5, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    sget-object v2, LW2/e;->J:LW2/e;

    invoke-static {}, LW2/g;->a()LP3/j5;

    move-result-object v4

    if-eqz v4, :cond_6

    iget-object v4, v4, LP3/j5;->K:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    goto :goto_2

    :cond_6
    sget-object v4, LW2/h;->c:Ljava/util/List;

    :goto_2
    invoke-virtual {v1, v4, v8}, LW2/d;->d(Ljava/util/List;LW2/c;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, LW2/d;->e(LW2/e;Ljava/lang/String;)V

    goto :goto_5

    :cond_7
    :goto_3
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v2

    iget v4, v1, LW2/d;->f:I

    if-le v2, v4, :cond_b

    if-ltz v4, :cond_b

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iget v2, v1, LW2/d;->h:I

    if-ge v2, v10, :cond_b

    iget-wide v6, v1, LW2/d;->g:J

    sub-long v6, v4, v6

    const-wide/32 v12, 0x15f90

    cmp-long v2, v6, v12

    if-gez v2, :cond_8

    goto :goto_5

    :cond_8
    sget-object v2, LN4/d;->I:LN4/c;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, LN4/d;->J:LN4/a;

    invoke-virtual {v2}, LN4/a;->e()Ljava/util/Random;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Random;->nextDouble()D

    move-result-wide v6

    const-wide v12, 0x3fe3333333333333L    # 0.6

    cmpl-double v2, v6, v12

    if-lez v2, :cond_9

    goto :goto_5

    :cond_9
    iget v2, v1, LW2/d;->h:I

    add-int/2addr v2, v11

    iput v2, v1, LW2/d;->h:I

    iput-wide v4, v1, LW2/d;->g:J

    invoke-static {}, LW2/g;->a()LP3/j5;

    move-result-object v2

    if-eqz v2, :cond_a

    iget-object v2, v2, LP3/j5;->J:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    goto :goto_4

    :cond_a
    sget-object v2, LW2/h;->b:Ljava/util/List;

    :goto_4
    invoke-virtual {v1, v2, v8}, LW2/d;->d(Ljava/util/List;LW2/c;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v9, v2}, LW2/d;->e(LW2/e;Ljava/lang/String;)V

    :cond_b
    :goto_5
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v2

    iput v2, v1, LW2/d;->f:I

    goto/16 :goto_b

    :cond_c
    :goto_6
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v2

    iput v2, v1, LW2/d;->f:I

    goto/16 :goto_b

    :cond_d
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    iput v3, v1, LW2/d;->f:I

    iget-boolean v3, v1, LW2/d;->e:Z

    if-nez v3, :cond_18

    const/4 v3, 0x2

    if-ge v5, v3, :cond_e

    goto/16 :goto_b

    :cond_e
    iput-boolean v11, v1, LW2/d;->e:Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v8

    invoke-virtual {v8, v5, v6}, Ljava/util/TimeZone;->getOffset(J)I

    move-result v8

    int-to-long v13, v8

    add-long/2addr v5, v13

    const-wide/32 v13, 0x5265c00

    invoke-static {v5, v6, v13, v14}, Ljava/lang/Math;->floorDiv(JJ)J

    move-result-wide v5

    int-to-long v10, v10

    add-long/2addr v5, v10

    const/4 v8, 0x7

    int-to-long v3, v8

    div-long/2addr v5, v3

    const-wide/16 v13, -0x1

    const-string v8, "week"

    invoke-interface {v12, v8, v13, v14}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v13

    cmp-long v13, v13, v5

    if-nez v13, :cond_f

    goto/16 :goto_b

    :cond_f
    iget-object v13, v1, LW2/d;->a:Ljava/util/List;

    invoke-interface {v13}, Ljava/util/Collection;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_10

    move-object/from16 v18, v7

    move-object/from16 v19, v8

    move-object/from16 v20, v12

    const/4 v3, 0x2

    const/4 v4, 0x0

    goto :goto_8

    :cond_10
    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    const/4 v14, 0x0

    :goto_7
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_13

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    move-object/from16 v15, v18

    check-cast v15, LY2/f;

    move-object/from16 v18, v7

    move-object/from16 v19, v8

    iget-wide v7, v15, LY2/f;->b:J

    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v15

    invoke-virtual {v15, v7, v8}, Ljava/util/TimeZone;->getOffset(J)I

    move-result v15

    move-object/from16 v20, v12

    move-object/from16 v21, v13

    int-to-long v12, v15

    add-long/2addr v7, v12

    const-wide/32 v12, 0x5265c00

    invoke-static {v7, v8, v12, v13}, Ljava/lang/Math;->floorDiv(JJ)J

    move-result-wide v7

    add-long/2addr v7, v10

    div-long/2addr v7, v3

    cmp-long v7, v7, v5

    if-nez v7, :cond_11

    add-int/lit8 v14, v14, 0x1

    if-ltz v14, :cond_12

    :cond_11
    move-object/from16 v7, v18

    move-object/from16 v8, v19

    move-object/from16 v12, v20

    move-object/from16 v13, v21

    goto :goto_7

    :cond_12
    invoke-static {}, LP3/v5;->i()V

    const/4 v1, 0x0

    throw v1

    :cond_13
    move-object/from16 v18, v7

    move-object/from16 v19, v8

    move-object/from16 v20, v12

    move v4, v14

    const/4 v3, 0x2

    :goto_8
    if-lt v4, v3, :cond_14

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    goto :goto_9

    :cond_14
    const-wide v3, 0x3fd999999999999aL    # 0.4

    :goto_9
    sget-object v7, LN4/d;->I:LN4/c;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v7, LN4/d;->J:LN4/a;

    invoke-virtual {v7}, LN4/a;->e()Ljava/util/Random;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/Random;->nextDouble()D

    move-result-wide v7

    cmpl-double v3, v7, v3

    if-lez v3, :cond_15

    goto :goto_b

    :cond_15
    invoke-virtual {v1, v2}, LW2/d;->a(Ljava/lang/String;)LW2/c;

    move-result-object v2

    if-nez v2, :cond_16

    goto :goto_b

    :cond_16
    invoke-interface/range {v20 .. v20}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    move-object/from16 v4, v19

    invoke-interface {v3, v4, v5, v6}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    move-object/from16 v3, v18

    invoke-virtual {v3, v2}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    invoke-static {}, LW2/g;->a()LP3/j5;

    move-result-object v3

    if-eqz v3, :cond_17

    iget-object v3, v3, LP3/j5;->I:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    goto :goto_a

    :cond_17
    sget-object v3, LW2/h;->a:Ljava/util/List;

    :goto_a
    invoke-virtual {v1, v3, v2}, LW2/d;->d(Ljava/util/List;LW2/c;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v9, v2}, LW2/d;->e(LW2/e;Ljava/lang/String;)V

    :cond_18
    :goto_b
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LX2/l1;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LX2/l1;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LX2/l1;->h(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p2
.end method
