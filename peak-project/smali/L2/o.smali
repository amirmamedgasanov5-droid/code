.class public final synthetic LL2/o;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:Ljava/lang/Object;

.field public final synthetic L:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(LX2/c;LL2/j;Lv0/Y;)V
    .locals 1

    .line 1
    const/4 v0, 0x4

    iput v0, p0, LL2/o;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LL2/o;->K:Ljava/lang/Object;

    iput-object p2, p0, LL2/o;->J:Ljava/lang/Object;

    iput-object p3, p0, LL2/o;->L:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;LK4/a;Ljava/lang/Object;I)V
    .locals 0

    .line 2
    iput p4, p0, LL2/o;->I:I

    iput-object p1, p0, LL2/o;->J:Ljava/lang/Object;

    iput-object p2, p0, LL2/o;->L:Ljava/lang/Object;

    iput-object p3, p0, LL2/o;->K:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    .line 3
    iput p4, p0, LL2/o;->I:I

    iput-object p1, p0, LL2/o;->J:Ljava/lang/Object;

    iput-object p2, p0, LL2/o;->K:Ljava/lang/Object;

    iput-object p3, p0, LL2/o;->L:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lv0/r;Lw0/a;Lv0/B0;Lv0/X;)V
    .locals 0

    .line 4
    const/16 p4, 0xb

    iput p4, p0, LL2/o;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LL2/o;->J:Ljava/lang/Object;

    iput-object p2, p0, LL2/o;->K:Ljava/lang/Object;

    iput-object p3, p0, LL2/o;->L:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 18

    move-object/from16 v1, p0

    const-string v0, "squat"

    const/4 v2, 0x3

    const/4 v3, 0x0

    const/4 v4, 0x0

    sget-object v5, Lx4/n;->a:Lx4/n;

    const/4 v6, 0x1

    iget-object v7, v1, LL2/o;->L:Ljava/lang/Object;

    iget-object v8, v1, LL2/o;->J:Ljava/lang/Object;

    iget-object v9, v1, LL2/o;->K:Ljava/lang/Object;

    iget v10, v1, LL2/o;->I:I

    packed-switch v10, :pswitch_data_0

    check-cast v9, Lv0/F0;

    check-cast v8, Lv0/a;

    if-eqz v8, :cond_0

    invoke-virtual {v9, v8}, Lv0/F0;->c(Lv0/a;)I

    move-result v0

    iget v2, v9, Lv0/F0;->t:I

    sub-int/2addr v0, v2

    invoke-virtual {v9, v0}, Lv0/F0;->a(I)V

    :cond_0
    iget v0, v9, Lv0/F0;->t:I

    invoke-static {v9, v4, v0, v4}, LO3/J;->a(Lv0/F0;Ljava/lang/Object;ILjava/lang/Integer;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Ly4/l;->y(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LG0/b;

    if-eqz v2, :cond_1

    iget-object v2, v2, LG0/b;->a:Ljava/lang/Integer;

    goto :goto_0

    :cond_1
    move-object v2, v4

    :goto_0
    check-cast v7, Lw0/K;

    invoke-interface {v7, v2}, Lw0/K;->o(Ljava/lang/Integer;)Ljava/util/List;

    move-result-object v3

    if-eqz v2, :cond_3

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_1

    :cond_2
    invoke-static {v3}, Ly4/l;->q(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, LG0/b;

    invoke-static {v6, v3}, Ly4/l;->p(ILjava/util/List;)Ljava/util/List;

    move-result-object v3

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v5, LG0/b;

    invoke-direct {v5, v4, v2}, LG0/b;-><init>(LO3/L;Ljava/lang/Integer;)V

    invoke-static {v5}, LP3/v5;->d(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-static {v2, v3}, Ly4/l;->E(Ljava/util/Collection;Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v3

    :cond_3
    :goto_1
    invoke-static {v0, v3}, Ly4/l;->E(Ljava/util/Collection;Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v0

    return-object v0

    :pswitch_0
    check-cast v9, Lw0/a;

    check-cast v7, Lv0/B0;

    check-cast v8, Lv0/r;

    iget-object v2, v8, Lv0/r;->M:Lw0/b;

    iget-object v5, v2, Lw0/b;->b:Lw0/a;

    :try_start_0
    iput-object v9, v2, Lw0/b;->b:Lw0/a;

    iget-object v6, v8, Lv0/r;->G:Lv0/B0;

    iget-object v9, v8, Lv0/r;->o:[I

    iget-object v10, v8, Lv0/r;->v:LO/y;

    iput-object v4, v8, Lv0/r;->o:[I

    iput-object v4, v8, Lv0/r;->v:LO/y;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    iput-object v7, v8, Lv0/r;->G:Lv0/B0;

    iget-boolean v7, v2, Lw0/b;->e:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    iput-boolean v3, v2, Lw0/b;->e:Z

    throw v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception v0

    :try_start_3
    iput-boolean v7, v2, Lw0/b;->e:Z

    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v0

    :try_start_4
    iput-object v6, v8, Lv0/r;->G:Lv0/B0;

    iput-object v9, v8, Lv0/r;->o:[I

    iput-object v10, v8, Lv0/r;->v:LO/y;

    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception v0

    iput-object v5, v2, Lw0/b;->b:Lw0/a;

    throw v0

    :pswitch_1
    check-cast v9, Lg1/j0;

    check-cast v7, LL0/c;

    check-cast v8, Lc0/g;

    invoke-static {v8, v9, v7}, Lc0/g;->k1(Lc0/g;Lg1/j0;LL0/c;)LN0/c;

    move-result-object v0

    if-eqz v0, :cond_5

    iget-object v2, v8, Lc0/g;->W:LV/i;

    iget-wide v3, v2, LV/i;->e0:J

    const-wide/16 v5, 0x0

    invoke-static {v3, v4, v5, v6}, LD1/l;->a(JJ)Z

    move-result v3

    if-eqz v3, :cond_4

    const-string v3, "Expected BringIntoViewRequester to not be used before parents are placed."

    invoke-static {v3}, LX/a;->c(Ljava/lang/String;)V

    :cond_4
    iget-wide v3, v2, LV/i;->e0:J

    invoke-virtual {v2, v0, v3, v4}, LV/i;->o1(LN0/c;J)J

    move-result-wide v2

    const-wide v4, -0x7fffffff80000000L    # -1.0609978955E-314

    xor-long/2addr v2, v4

    invoke-virtual {v0, v2, v3}, LN0/c;->i(J)LN0/c;

    move-result-object v4

    :cond_5
    return-object v4

    :pswitch_2
    check-cast v8, Lv0/E;

    invoke-virtual {v8}, Lv0/E;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La0/g;

    new-instance v2, LF0/A;

    check-cast v9, La0/s;

    iget-object v4, v9, La0/s;->e:LR0/a;

    iget-object v4, v4, LR0/a;->e:Ljava/lang/Object;

    check-cast v4, Lb0/I;

    invoke-virtual {v4}, Lb0/I;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LP4/e;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iget-object v5, v0, La0/g;->a:LF0/A;

    iget v8, v4, LP4/c;->I:I

    if-ltz v8, :cond_6

    goto :goto_2

    :cond_6
    const-string v10, "negative nearestRange.first"

    invoke-static {v10}, LX/a;->c(Ljava/lang/String;)V

    :goto_2
    iget v10, v5, LF0/A;->I:I

    sub-int/2addr v10, v6

    iget v4, v4, LP4/c;->J:I

    invoke-static {v4, v10}, Ljava/lang/Math;->min(II)I

    move-result v4

    if-ge v4, v8, :cond_7

    sget-object v4, LO/P;->a:LO/D;

    const-string v5, "null cannot be cast to non-null type androidx.collection.ObjectIntMap<K of androidx.collection.ObjectIntMapKt.emptyObjectIntMap>"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v4, v2, LF0/A;->J:Ljava/lang/Object;

    new-array v4, v3, [Ljava/lang/Object;

    iput-object v4, v2, LF0/A;->K:Ljava/lang/Object;

    iput v3, v2, LF0/A;->I:I

    goto/16 :goto_9

    :cond_7
    sub-int v3, v4, v8

    add-int/2addr v3, v6

    new-array v10, v3, [Ljava/lang/Object;

    iput-object v10, v2, LF0/A;->K:Ljava/lang/Object;

    iput v8, v2, LF0/A;->I:I

    new-instance v10, LO/D;

    invoke-direct {v10, v3}, LO/D;-><init>(I)V

    const-string v3, ", size "

    const-string v11, "Index "

    if-ltz v8, :cond_8

    iget v12, v5, LF0/A;->I:I

    if-ge v8, v12, :cond_8

    goto :goto_3

    :cond_8
    invoke-static {v11, v8, v3}, Lk/A;->f(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    iget v13, v5, LF0/A;->I:I

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, LX/a;->e(Ljava/lang/String;)V

    :goto_3
    if-ltz v4, :cond_9

    iget v12, v5, LF0/A;->I:I

    if-ge v4, v12, :cond_9

    goto :goto_4

    :cond_9
    invoke-static {v11, v4, v3}, Lk/A;->f(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v11, v5, LF0/A;->I:I

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, LX/a;->e(Ljava/lang/String;)V

    :goto_4
    if-lt v4, v8, :cond_a

    goto :goto_5

    :cond_a
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v11, "toIndex ("

    invoke-direct {v3, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, ") should be not smaller than fromIndex ("

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v11, 0x29

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, LX/a;->a(Ljava/lang/String;)V

    :goto_5
    iget-object v3, v5, LF0/A;->J:Ljava/lang/Object;

    check-cast v3, Lx0/b;

    invoke-static {v8, v3}, Lb0/D;->e(ILx0/b;)I

    move-result v5

    iget-object v11, v3, Lx0/b;->I:[Ljava/lang/Object;

    aget-object v11, v11, v5

    check-cast v11, Lb0/i;

    iget v11, v11, Lb0/i;->a:I

    :goto_6
    if-gt v11, v4, :cond_f

    iget-object v12, v3, Lx0/b;->I:[Ljava/lang/Object;

    aget-object v12, v12, v5

    check-cast v12, Lb0/i;

    iget-object v13, v12, Lb0/i;->c:LB/d;

    iget v14, v12, Lb0/i;->a:I

    invoke-static {v8, v14}, Ljava/lang/Math;->max(II)I

    move-result v15

    iget v1, v12, Lb0/i;->b:I

    add-int/2addr v1, v14

    sub-int/2addr v1, v6

    invoke-static {v4, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    if-gt v15, v1, :cond_d

    :goto_7
    iget-object v6, v13, LB/d;->J:Ljava/lang/Object;

    check-cast v6, LK4/c;

    if-eqz v6, :cond_b

    sub-int v16, v15, v14

    move-object/from16 v17, v3

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v6, v3}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_c

    goto :goto_8

    :cond_b
    move-object/from16 v17, v3

    :goto_8
    new-instance v3, Lb0/g;

    invoke-direct {v3, v15}, Lb0/g;-><init>(I)V

    :cond_c
    invoke-virtual {v10, v15, v3}, LO/D;->h(ILjava/lang/Object;)V

    iget-object v6, v2, LF0/A;->K:Ljava/lang/Object;

    check-cast v6, [Ljava/lang/Object;

    move/from16 v16, v4

    iget v4, v2, LF0/A;->I:I

    sub-int v4, v15, v4

    aput-object v3, v6, v4

    const/4 v3, 0x1

    if-eq v15, v1, :cond_e

    add-int/2addr v15, v3

    move/from16 v4, v16

    move-object/from16 v3, v17

    goto :goto_7

    :cond_d
    move-object/from16 v17, v3

    move/from16 v16, v4

    move v3, v6

    :cond_e
    iget v1, v12, Lb0/i;->b:I

    add-int/2addr v11, v1

    add-int/2addr v5, v3

    move-object/from16 v1, p0

    move v6, v3

    move/from16 v4, v16

    move-object/from16 v3, v17

    goto :goto_6

    :cond_f
    iput-object v10, v2, LF0/A;->J:Ljava/lang/Object;

    :goto_9
    new-instance v1, La0/i;

    check-cast v7, La0/c;

    invoke-direct {v1, v9, v0, v7, v2}, La0/i;-><init>(La0/s;La0/g;La0/c;LF0/A;)V

    return-object v1

    :pswitch_3
    check-cast v8, LL2/j;

    invoke-virtual {v8}, LL2/j;->b()V

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_10

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type java.lang.String"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "toUpperCase(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/4 v1, 0x1

    invoke-virtual {v7, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "substring(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    :cond_10
    check-cast v9, LK4/c;

    invoke-interface {v9, v7}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-object v5

    :pswitch_4
    check-cast v8, LY2/g;

    iget-object v1, v8, LY2/g;->b:Ljava/lang/String;

    invoke-static {v1}, LX2/r;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    check-cast v7, Lv0/Y;

    invoke-interface {v7, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    goto :goto_a

    :cond_11
    const-string v0, "hands-free works only for squats"

    invoke-static {v0}, LK2/c;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    check-cast v9, Landroid/content/Context;

    invoke-static {v9, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :goto_a
    return-object v5

    :pswitch_5
    check-cast v8, LF0/v;

    invoke-virtual {v8}, LF0/v;->listIterator()Ljava/util/ListIterator;

    move-result-object v1

    :goto_b
    move-object v2, v1

    check-cast v2, LF0/B;

    invoke-virtual {v2}, LF0/B;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_12

    invoke-virtual {v2}, LF0/B;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LX2/F;

    iget v3, v2, LX2/F;->b:I

    invoke-virtual {v2}, LX2/F;->a()I

    move-result v2

    move-object v4, v9

    check-cast v4, Landroid/content/Context;

    invoke-static {v4, v0, v3, v2}, LX2/r;->j(Landroid/content/Context;Ljava/lang/String;II)V

    goto :goto_b

    :cond_12
    check-cast v7, LK4/a;

    invoke-interface {v7}, LK4/a;->invoke()Ljava/lang/Object;

    return-object v5

    :pswitch_6
    check-cast v9, LX2/G;

    iget-object v0, v9, LX2/G;->a:Ljava/lang/String;

    const-string v1, "c"

    check-cast v8, Landroid/content/Context;

    invoke-static {v8, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "key"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v8}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "autocount"

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "smp_"

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "stat_"

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    check-cast v7, Lv0/Y;

    invoke-static {v7}, LX2/q;->g(Lv0/Y;)I

    move-result v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v7, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    return-object v5

    :pswitch_7
    check-cast v9, LX2/c;

    invoke-virtual {v9}, LX2/c;->b()V

    check-cast v8, LL2/j;

    invoke-virtual {v8}, LL2/j;->f()V

    check-cast v7, Lv0/Y;

    invoke-static {v7, v2}, LX2/q;->c(Lv0/Y;I)V

    return-object v5

    :pswitch_8
    new-instance v0, LV2/G0;

    check-cast v9, Landroid/content/Context;

    check-cast v7, Lv0/Y;

    invoke-direct {v0, v9, v7, v4}, LV2/G0;-><init>(Landroid/content/Context;Lv0/Y;LB4/d;)V

    check-cast v8, LU4/w;

    invoke-static {v8, v4, v4, v0, v2}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    return-object v5

    :pswitch_9
    sget-object v0, LJ2/a;->a:LJ2/a;

    sget-object v0, LJ2/a;->d:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_c

    :cond_13
    sget-object v0, LJ2/a;->e:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    check-cast v8, Landroid/content/Context;

    if-eqz v0, :cond_14

    invoke-static {v8}, LJ2/a;->j(Landroid/content/Context;)V

    check-cast v7, LK4/a;

    invoke-interface {v7}, LK4/a;->invoke()Ljava/lang/Object;

    goto :goto_c

    :cond_14
    invoke-static {}, LJ2/a;->b()Z

    move-result v0

    if-eqz v0, :cond_15

    invoke-static {v8}, LJ2/a;->j(Landroid/content/Context;)V

    goto :goto_c

    :cond_15
    new-instance v0, LV2/f0;

    invoke-direct {v0, v8, v4}, LV2/f0;-><init>(Landroid/content/Context;LB4/d;)V

    check-cast v9, LU4/w;

    invoke-static {v9, v4, v4, v0, v2}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    :goto_c
    return-object v5

    :pswitch_a
    check-cast v8, LV/i;

    iget-object v0, v8, LV/i;->a0:LC/f;

    :goto_d
    iget-object v1, v0, LC/f;->J:Ljava/lang/Object;

    check-cast v1, Lx0/b;

    iget v2, v1, Lx0/b;->K:I

    if-eqz v2, :cond_18

    if-eqz v2, :cond_17

    const/4 v4, 0x1

    sub-int/2addr v2, v4

    iget-object v1, v1, Lx0/b;->I:[Ljava/lang/Object;

    aget-object v1, v1, v2

    check-cast v1, LV/f;

    iget-object v1, v1, LV/f;->a:LX2/c1;

    invoke-virtual {v1}, LX2/c1;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LN0/c;

    if-nez v1, :cond_16

    const/4 v1, 0x1

    goto :goto_e

    :cond_16
    iget-wide v10, v8, LV/i;->e0:J

    invoke-virtual {v8, v1, v10, v11}, LV/i;->m1(LN0/c;J)Z

    move-result v1

    :goto_e
    if-eqz v1, :cond_18

    iget-object v1, v0, LC/f;->J:Ljava/lang/Object;

    check-cast v1, Lx0/b;

    iget v2, v1, Lx0/b;->K:I

    const/4 v4, 0x1

    sub-int/2addr v2, v4

    invoke-virtual {v1, v2}, Lx0/b;->l(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LV/f;

    iget-object v1, v1, LV/f;->b:LU4/g;

    invoke-virtual {v1, v5}, LU4/g;->y(Ljava/lang/Object;)V

    goto :goto_d

    :cond_17
    new-instance v0, Ljava/util/NoSuchElementException;

    const-string v1, "MutableVector is empty."

    invoke-direct {v0, v1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_18
    iget-boolean v0, v8, LV/i;->c0:Z

    if-eqz v0, :cond_1a

    invoke-virtual {v8}, LV/i;->l1()LN0/c;

    move-result-object v0

    if-eqz v0, :cond_19

    iget-wide v1, v8, LV/i;->e0:J

    invoke-virtual {v8, v0, v1, v2}, LV/i;->m1(LN0/c;J)Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_19

    const/4 v6, 0x1

    goto :goto_f

    :cond_19
    move v6, v3

    :goto_f
    if-eqz v6, :cond_1a

    iput-boolean v3, v8, LV/i;->c0:Z

    :cond_1a
    check-cast v7, LV/c;

    invoke-static {v8, v7}, LV/i;->k1(LV/i;LV/c;)F

    move-result v0

    check-cast v9, LV/z1;

    iput v0, v9, LV/z1;->e:F

    return-object v5

    :pswitch_b
    check-cast v8, LL2/j;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "kind"

    check-cast v9, LL2/g;

    invoke-static {v9, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    if-eqz v0, :cond_1d

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1c

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1b

    invoke-virtual {v8}, LL2/j;->f()V

    goto :goto_10

    :cond_1b
    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :cond_1c
    invoke-virtual {v8}, LL2/j;->b()V

    :cond_1d
    :goto_10
    check-cast v7, LK4/a;

    invoke-interface {v7}, LK4/a;->invoke()Ljava/lang/Object;

    return-object v5

    :pswitch_data_0
    .packed-switch 0x0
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
