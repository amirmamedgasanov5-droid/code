.class public final LR0/a;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Z

.field public b:Ljava/lang/Object;

.field public c:Ljava/lang/Object;

.field public d:Ljava/lang/Object;

.field public e:Ljava/lang/Object;


# direct methods
.method public constructor <init>(LK4/a;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p2, p0, LR0/a;->a:Z

    check-cast p1, Lkotlin/jvm/internal/l;

    iput-object p1, p0, LR0/a;->b:Ljava/lang/Object;

    const/4 p1, 0x0

    invoke-static {p1}, LR/d;->a(F)LR/c;

    move-result-object p1

    iput-object p1, p0, LR0/a;->c:Ljava/lang/Object;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, LR0/a;->d:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public a(FF)Z
    .locals 3

    iget-boolean v0, p0, LR0/a;->a:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p0, v1}, LR0/a;->e(I)Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v2, p0, LR0/a;->d:Ljava/lang/Object;

    check-cast v2, Landroidx/core/widget/NestedScrollView;

    :try_start_0
    invoke-interface {v0, v2, p1, p2}, Landroid/view/ViewParent;->onNestedPreFling(Landroid/view/View;FF)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/AbstractMethodError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v2, "ViewParent "

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " does not implement interface method onNestedPreFling"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "ViewParentCompat"

    invoke-static {v0, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    :goto_0
    return v1
.end method

.method public b(III[I[I)Z
    .locals 7

    iget-boolean v0, p0, LR0/a;->a:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    invoke-virtual {p0, p3}, LR0/a;->e(I)Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/4 v2, 0x1

    if-nez p1, :cond_2

    if-eqz p2, :cond_1

    goto :goto_0

    :cond_1
    if-eqz p5, :cond_a

    aput v1, p5, v1

    aput v1, p5, v2

    goto :goto_3

    :cond_2
    :goto_0
    iget-object v3, p0, LR0/a;->d:Ljava/lang/Object;

    check-cast v3, Landroidx/core/widget/NestedScrollView;

    if-eqz p5, :cond_3

    invoke-virtual {v3, p5}, Landroid/view/View;->getLocationInWindow([I)V

    aget v4, p5, v1

    aget v5, p5, v2

    goto :goto_1

    :cond_3
    move v4, v1

    move v5, v4

    :goto_1
    if-nez p4, :cond_5

    iget-object p4, p0, LR0/a;->e:Ljava/lang/Object;

    check-cast p4, [I

    if-nez p4, :cond_4

    const/4 p4, 0x2

    new-array p4, p4, [I

    iput-object p4, p0, LR0/a;->e:Ljava/lang/Object;

    :cond_4
    iget-object p4, p0, LR0/a;->e:Ljava/lang/Object;

    check-cast p4, [I

    :cond_5
    aput v1, p4, v1

    aput v1, p4, v2

    instance-of v6, v0, LV1/e;

    if-eqz v6, :cond_6

    check-cast v0, LV1/e;

    invoke-interface {v0, p1, p2, p4, p3}, LV1/e;->f(II[II)V

    goto :goto_2

    :cond_6
    if-nez p3, :cond_7

    :try_start_0
    invoke-interface {v0, v3, p1, p2, p4}, Landroid/view/ViewParent;->onNestedPreScroll(Landroid/view/View;II[I)V
    :try_end_0
    .catch Ljava/lang/AbstractMethodError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "ViewParent "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p3, " does not implement interface method onNestedPreScroll"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "ViewParentCompat"

    invoke-static {p3, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_7
    :goto_2
    if-eqz p5, :cond_8

    invoke-virtual {v3, p5}, Landroid/view/View;->getLocationInWindow([I)V

    aget p1, p5, v1

    sub-int/2addr p1, v4

    aput p1, p5, v1

    aget p1, p5, v2

    sub-int/2addr p1, v5

    aput p1, p5, v2

    :cond_8
    aget p1, p4, v1

    if-nez p1, :cond_9

    aget p1, p4, v2

    if-eqz p1, :cond_a

    :cond_9
    move v1, v2

    :cond_a
    :goto_3
    return v1
.end method

.method public c(IIII[II[I)Z
    .locals 16

    move-object/from16 v1, p0

    move-object/from16 v10, p5

    move/from16 v0, p6

    iget-boolean v2, v1, LR0/a;->a:Z

    const/4 v11, 0x0

    if-eqz v2, :cond_a

    invoke-virtual {v1, v0}, LR0/a;->e(I)Landroid/view/ViewParent;

    move-result-object v8

    if-nez v8, :cond_0

    return v11

    :cond_0
    const/4 v12, 0x1

    if-nez p1, :cond_2

    if-nez p2, :cond_2

    if-nez p3, :cond_2

    if-eqz p4, :cond_1

    goto :goto_0

    :cond_1
    if-eqz v10, :cond_a

    aput v11, v10, v11

    aput v11, v10, v12

    goto/16 :goto_4

    :cond_2
    :goto_0
    iget-object v2, v1, LR0/a;->d:Ljava/lang/Object;

    move-object v13, v2

    check-cast v13, Landroidx/core/widget/NestedScrollView;

    if-eqz v10, :cond_3

    invoke-virtual {v13, v10}, Landroid/view/View;->getLocationInWindow([I)V

    aget v2, v10, v11

    aget v3, v10, v12

    move v14, v2

    move v15, v3

    goto :goto_1

    :cond_3
    move v14, v11

    move v15, v14

    :goto_1
    if-nez p7, :cond_5

    iget-object v2, v1, LR0/a;->e:Ljava/lang/Object;

    check-cast v2, [I

    if-nez v2, :cond_4

    const/4 v2, 0x2

    new-array v2, v2, [I

    iput-object v2, v1, LR0/a;->e:Ljava/lang/Object;

    :cond_4
    iget-object v2, v1, LR0/a;->e:Ljava/lang/Object;

    check-cast v2, [I

    aput v11, v2, v11

    aput v11, v2, v12

    move-object v9, v2

    goto :goto_2

    :cond_5
    move-object/from16 v9, p7

    :goto_2
    instance-of v2, v8, LV1/f;

    if-eqz v2, :cond_6

    move-object v2, v8

    check-cast v2, LV1/f;

    move-object v3, v13

    move/from16 v4, p1

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    move/from16 v8, p6

    invoke-interface/range {v2 .. v9}, LV1/f;->d(Landroidx/core/widget/NestedScrollView;IIIII[I)V

    goto :goto_3

    :cond_6
    aget v2, v9, v11

    add-int v2, v2, p3

    aput v2, v9, v11

    aget v2, v9, v12

    add-int v2, v2, p4

    aput v2, v9, v12

    instance-of v2, v8, LV1/e;

    if-eqz v2, :cond_7

    move-object v2, v8

    check-cast v2, LV1/e;

    move-object v3, v13

    move/from16 v4, p1

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    move/from16 v8, p6

    invoke-interface/range {v2 .. v8}, LV1/e;->g(Landroidx/core/widget/NestedScrollView;IIIII)V

    goto :goto_3

    :cond_7
    if-nez v0, :cond_8

    move-object v2, v8

    move-object v3, v13

    move/from16 v4, p1

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    :try_start_0
    invoke-interface/range {v2 .. v7}, Landroid/view/ViewParent;->onNestedScroll(Landroid/view/View;IIII)V
    :try_end_0
    .catch Ljava/lang/AbstractMethodError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception v0

    move-object v2, v0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "ViewParent "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " does not implement interface method onNestedScroll"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "ViewParentCompat"

    invoke-static {v3, v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_8
    :goto_3
    if-eqz v10, :cond_9

    invoke-virtual {v13, v10}, Landroid/view/View;->getLocationInWindow([I)V

    aget v0, v10, v11

    sub-int/2addr v0, v14

    aput v0, v10, v11

    aget v0, v10, v12

    sub-int/2addr v0, v15

    aput v0, v10, v12

    :cond_9
    return v12

    :cond_a
    :goto_4
    return v11
.end method

.method public d(Lg1/K;FJ)V
    .locals 11

    iget-object v0, p0, LR0/a;->c:Ljava/lang/Object;

    check-cast v0, LR/c;

    invoke-virtual {v0}, LR/c;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-lez v1, :cond_1

    invoke-static {p3, p4, v0}, LO0/u;->b(JF)J

    move-result-wide v3

    iget-boolean p3, p0, LR0/a;->a:Z

    if-eqz p3, :cond_0

    iget-object p3, p1, Lg1/K;->I:LQ0/b;

    invoke-interface {p3}, LQ0/d;->a()J

    move-result-wide v0

    invoke-static {v0, v1}, LN0/e;->d(J)F

    move-result v8

    invoke-interface {p3}, LQ0/d;->a()J

    move-result-wide v0

    invoke-static {v0, v1}, LN0/e;->b(J)F

    move-result v9

    iget-object p3, p3, LQ0/b;->J:LB/d;

    invoke-virtual {p3}, LB/d;->s()J

    move-result-wide v0

    invoke-virtual {p3}, LB/d;->j()LO0/s;

    move-result-object p4

    invoke-interface {p4}, LO0/s;->g()V

    :try_start_0
    iget-object p4, p3, LB/d;->J:Ljava/lang/Object;

    move-object v5, p4

    check-cast v5, LC/f;

    const/4 v7, 0x0

    const/4 v10, 0x1

    const/4 v6, 0x0

    invoke-virtual/range {v5 .. v10}, LC/f;->l(FFFFI)V

    const/16 v9, 0x7c

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    move-object v2, p1

    move v5, p2

    invoke-static/range {v2 .. v9}, LQ0/d;->W(LQ0/d;JFJLQ0/g;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {p3, v0, v1}, LA/f;->v(LB/d;J)V

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {p3, v0, v1}, LA/f;->v(LB/d;J)V

    throw p1

    :cond_0
    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x7c

    move-object v2, p1

    move v5, p2

    invoke-static/range {v2 .. v9}, LQ0/d;->W(LQ0/d;JFJLQ0/g;I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public e(I)Landroid/view/ViewParent;
    .locals 1

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    iget-object p1, p0, LR0/a;->c:Ljava/lang/Object;

    check-cast p1, Landroid/view/ViewParent;

    return-object p1

    :cond_1
    iget-object p1, p0, LR0/a;->b:Ljava/lang/Object;

    check-cast p1, Landroid/view/ViewParent;

    return-object p1
.end method

.method public f(LW/h;LU4/w;)V
    .locals 7

    instance-of v0, p1, LW/f;

    iget-object v1, p0, LR0/a;->d:Ljava/lang/Object;

    check-cast v1, Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    instance-of v2, p1, LW/g;

    if-eqz v2, :cond_1

    move-object v2, p1

    check-cast v2, LW/g;

    iget-object v2, v2, LW/g;->a:LW/f;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    instance-of v2, p1, LW/d;

    if-eqz v2, :cond_2

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    instance-of v2, p1, LW/e;

    if-eqz v2, :cond_3

    move-object v2, p1

    check-cast v2, LW/e;

    iget-object v2, v2, LW/e;->a:LW/d;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    instance-of v2, p1, LW/b;

    if-eqz v2, :cond_4

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_4
    instance-of v2, p1, LW/c;

    if-eqz v2, :cond_5

    move-object v2, p1

    check-cast v2, LW/c;

    iget-object v2, v2, LW/c;->a:LW/b;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_5
    instance-of v2, p1, LW/a;

    if-eqz v2, :cond_10

    move-object v2, p1

    check-cast v2, LW/a;

    iget-object v2, v2, LW/a;->a:LW/b;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    :goto_0
    invoke-static {v1}, Ly4/l;->y(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LW/h;

    iget-object v2, p0, LR0/a;->e:Ljava/lang/Object;

    check-cast v2, LW/h;

    invoke-static {v2, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_10

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x0

    if-eqz v1, :cond_c

    iget-object v5, p0, LR0/a;->b:Ljava/lang/Object;

    check-cast v5, Lkotlin/jvm/internal/l;

    invoke-interface {v5}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lr0/h;

    if-eqz v0, :cond_6

    iget p1, v5, Lr0/h;->c:F

    goto :goto_1

    :cond_6
    instance-of v0, p1, LW/d;

    if-eqz v0, :cond_7

    iget p1, v5, Lr0/h;->b:F

    goto :goto_1

    :cond_7
    instance-of p1, p1, LW/b;

    if-eqz p1, :cond_8

    iget p1, v5, Lr0/h;->a:F

    goto :goto_1

    :cond_8
    const/4 p1, 0x0

    :goto_1
    sget-object v0, Lr0/v;->a:LR/D0;

    instance-of v0, v1, LW/f;

    sget-object v5, Lr0/v;->a:LR/D0;

    if-eqz v0, :cond_9

    goto :goto_2

    :cond_9
    instance-of v0, v1, LW/d;

    const/16 v6, 0x2d

    if-eqz v0, :cond_a

    new-instance v5, LR/D0;

    sget-object v0, LR/y;->b:LD/c;

    invoke-direct {v5, v6, v0, v3}, LR/D0;-><init>(ILR/x;I)V

    goto :goto_2

    :cond_a
    instance-of v0, v1, LW/b;

    if-eqz v0, :cond_b

    new-instance v5, LR/D0;

    sget-object v0, LR/y;->b:LD/c;

    invoke-direct {v5, v6, v0, v3}, LR/D0;-><init>(ILR/x;I)V

    :cond_b
    :goto_2
    new-instance v0, Lr0/C;

    invoke-direct {v0, p0, p1, v5, v4}, Lr0/C;-><init>(LR0/a;FLR/D0;LB4/d;)V

    invoke-static {p2, v4, v4, v0, v2}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    goto :goto_4

    :cond_c
    iget-object p1, p0, LR0/a;->e:Ljava/lang/Object;

    check-cast p1, LW/h;

    sget-object v0, Lr0/v;->a:LR/D0;

    instance-of v0, p1, LW/f;

    sget-object v5, Lr0/v;->a:LR/D0;

    if-eqz v0, :cond_d

    goto :goto_3

    :cond_d
    instance-of v0, p1, LW/d;

    if-eqz v0, :cond_e

    goto :goto_3

    :cond_e
    instance-of p1, p1, LW/b;

    if-eqz p1, :cond_f

    new-instance v5, LR/D0;

    sget-object p1, LR/y;->b:LD/c;

    const/16 v0, 0x96

    invoke-direct {v5, v0, p1, v3}, LR/D0;-><init>(ILR/x;I)V

    :cond_f
    :goto_3
    new-instance p1, Lr0/D;

    invoke-direct {p1, p0, v5, v4}, Lr0/D;-><init>(LR0/a;LR/D0;LB4/d;)V

    invoke-static {p2, v4, v4, p1, v2}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    :goto_4
    iput-object v1, p0, LR0/a;->e:Ljava/lang/Object;

    :cond_10
    return-void
.end method

.method public g(Lo0/p;Lh1/v;Z)I
    .locals 18

    move-object/from16 v1, p0

    iget-object v0, v1, LR0/a;->e:Ljava/lang/Object;

    check-cast v0, Lg1/s;

    iget-boolean v2, v1, LR0/a;->a:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    return v3

    :cond_0
    const/4 v2, 0x1

    :try_start_0
    iput-boolean v2, v1, LR0/a;->a:Z

    iget-object v4, v1, LR0/a;->d:Ljava/lang/Object;

    check-cast v4, Lh4/c;

    move-object/from16 v5, p1

    move-object/from16 v6, p2

    invoke-virtual {v4, v5, v6}, Lh4/c;->r(Lo0/p;Lh1/v;)LT3/h;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v5, v4, LT3/h;->K:Ljava/lang/Object;

    check-cast v5, LO/s;

    :try_start_1
    invoke-virtual {v5}, LO/s;->d()I

    move-result v6

    move v7, v3

    :goto_0
    if-ge v7, v6, :cond_3

    invoke-virtual {v5, v7}, LO/s;->e(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, La1/r;

    iget-boolean v9, v8, La1/r;->d:Z

    if-nez v9, :cond_2

    iget-boolean v8, v8, La1/r;->h:Z

    if-eqz v8, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    move v6, v3

    goto :goto_2

    :catchall_0
    move-exception v0

    goto/16 :goto_8

    :cond_3
    move v6, v2

    :goto_2
    invoke-virtual {v5}, LO/s;->d()I

    move-result v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move v8, v3

    :goto_3
    iget-object v9, v1, LR0/a;->c:Ljava/lang/Object;

    check-cast v9, La1/d;

    if-ge v8, v7, :cond_6

    :try_start_2
    invoke-virtual {v5, v8}, LO/s;->e(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, La1/r;

    if-nez v6, :cond_4

    invoke-static {v10}, La1/q;->a(La1/r;)Z

    move-result v11

    if-eqz v11, :cond_5

    :cond_4
    iget-object v11, v1, LR0/a;->b:Ljava/lang/Object;

    move-object v12, v11

    check-cast v12, Lg1/I;

    iget-wide v13, v10, La1/r;->c:J

    iget-object v11, v1, LR0/a;->e:Ljava/lang/Object;

    move-object v15, v11

    check-cast v15, Lg1/s;

    iget v11, v10, La1/r;->i:I

    const/16 v17, 0x1

    move/from16 v16, v11

    invoke-virtual/range {v12 .. v17}, Lg1/I;->z(JLg1/s;IZ)V

    iget-object v11, v0, Lg1/s;->I:LO/H;

    invoke-virtual {v11}, LO/H;->g()Z

    move-result v11

    if-nez v11, :cond_5

    iget-wide v11, v10, La1/r;->a:J

    invoke-static {v10}, La1/q;->a(La1/r;)Z

    move-result v10

    invoke-virtual {v9, v11, v12, v0, v10}, La1/d;->a(JLjava/util/List;Z)V

    invoke-virtual {v0}, Lg1/s;->clear()V

    :cond_5
    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    :cond_6
    move/from16 v0, p3

    invoke-virtual {v9, v4, v0}, La1/d;->b(LT3/h;Z)Z

    move-result v0

    iget-boolean v4, v4, LT3/h;->J:Z

    if-eqz v4, :cond_8

    :cond_7
    move v4, v3

    goto :goto_5

    :cond_8
    invoke-virtual {v5}, LO/s;->d()I

    move-result v4

    move v6, v3

    :goto_4
    if-ge v6, v4, :cond_7

    invoke-virtual {v5, v6}, LO/s;->e(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, La1/r;

    invoke-static {v7, v2}, La1/q;->h(La1/r;Z)J

    move-result-wide v8

    const-wide/16 v10, 0x0

    invoke-static {v8, v9, v10, v11}, LN0/b;->c(JJ)Z

    move-result v8

    if-nez v8, :cond_9

    invoke-virtual {v7}, La1/r;->b()Z

    move-result v7

    if-eqz v7, :cond_9

    move v4, v2

    goto :goto_5

    :cond_9
    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    :goto_5
    invoke-virtual {v5}, LO/s;->d()I

    move-result v6

    move v7, v3

    :goto_6
    if-ge v7, v6, :cond_b

    invoke-virtual {v5, v7}, LO/s;->e(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, La1/r;

    invoke-virtual {v8}, La1/r;->b()Z

    move-result v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v8, :cond_a

    move v5, v2

    goto :goto_7

    :cond_a
    add-int/lit8 v7, v7, 0x1

    goto :goto_6

    :cond_b
    move v5, v3

    :goto_7
    shl-int/lit8 v2, v4, 0x1

    or-int/2addr v0, v2

    shl-int/lit8 v2, v5, 0x2

    or-int/2addr v0, v2

    iput-boolean v3, v1, LR0/a;->a:Z

    return v0

    :goto_8
    iput-boolean v3, v1, LR0/a;->a:Z

    throw v0
.end method

.method public h(II)V
    .locals 3

    int-to-float v0, p1

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Index should be non-negative ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LX/a;->a(Ljava/lang/String;)V

    :goto_0
    iget-object v0, p0, LR0/a;->b:Ljava/lang/Object;

    check-cast v0, Lv0/d0;

    invoke-virtual {v0, p1}, Lv0/d0;->i(I)V

    iget-object v0, p0, LR0/a;->e:Ljava/lang/Object;

    check-cast v0, Lb0/I;

    iget v1, v0, Lb0/I;->J:I

    if-eq p1, v1, :cond_1

    iput p1, v0, Lb0/I;->J:I

    div-int/lit8 p1, p1, 0x1e

    mul-int/lit8 p1, p1, 0x1e

    add-int/lit8 v1, p1, -0x64

    const/4 v2, 0x0

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    add-int/lit16 p1, p1, 0x82

    invoke-static {v1, p1}, LO3/y3;->j(II)LP4/e;

    move-result-object p1

    iget-object v0, v0, Lb0/I;->I:Lv0/g0;

    invoke-virtual {v0, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    :cond_1
    iget-object p1, p0, LR0/a;->c:Ljava/lang/Object;

    check-cast p1, Lv0/d0;

    invoke-virtual {p1, p2}, Lv0/d0;->i(I)V

    return-void
.end method
