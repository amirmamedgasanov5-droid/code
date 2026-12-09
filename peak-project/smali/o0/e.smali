.class public final Lo0/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lw1/p;


# instance fields
.field public a:Lo0/r;

.field public b:LU4/o0;

.field public c:Lo0/v;

.field public d:LX4/E;


# virtual methods
.method public final a(Lw1/u;Lw1/k;LE0/f;Lf0/q;)V
    .locals 8

    new-instance v7, LV/m0;

    const/4 v6, 0x4

    move-object v0, v7

    move-object v1, p1

    move-object v2, p0

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v6}, LV/m0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {p0, v7}, Lo0/e;->j(LV/m0;)V

    return-void
.end method

.method public final b()V
    .locals 2

    iget-object v0, p0, Lo0/e;->a:Lo0/r;

    if-eqz v0, :cond_0

    sget-object v1, Lh1/n0;->p:Lv0/U0;

    invoke-static {v0, v1}, Lg1/f;->i(Lg1/l;Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lh1/J0;

    if-eqz v0, :cond_0

    check-cast v0, Lh1/o0;

    invoke-virtual {v0}, Lh1/o0;->b()V

    :cond_0
    return-void
.end method

.method public final c(Lw1/u;Lw1/u;)V
    .locals 11

    iget-object v0, p0, Lo0/e;->c:Lo0/v;

    if-eqz v0, :cond_e

    iget-object v1, v0, Lo0/v;->h:Lw1/u;

    iget-wide v1, v1, Lw1/u;->b:J

    iget-wide v3, p2, Lw1/u;->b:J

    invoke-static {v1, v2, v3, v4}, Lr1/M;->b(JJ)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    iget-object v1, v0, Lo0/v;->h:Lw1/u;

    iget-object v1, v1, Lw1/u;->c:Lr1/M;

    iget-object v3, p2, Lw1/u;->c:Lr1/M;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    move v1, v2

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x1

    :goto_1
    iput-object p2, v0, Lo0/v;->h:Lw1/u;

    iget-object v3, v0, Lo0/v;->j:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    move v4, v2

    :goto_2
    if-ge v4, v3, :cond_3

    iget-object v5, v0, Lo0/v;->j:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/ref/WeakReference;

    invoke-virtual {v5}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lo0/w;

    if-eqz v5, :cond_2

    iput-object p2, v5, Lo0/w;->g:Lw1/u;

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_3
    iget-object v3, v0, Lo0/v;->m:Lo0/s;

    iget-object v4, v3, Lo0/s;->c:Ljava/lang/Object;

    monitor-enter v4

    const/4 v5, 0x0

    :try_start_0
    iput-object v5, v3, Lo0/s;->j:Lw1/u;

    iput-object v5, v3, Lo0/s;->l:LV1/g;

    iput-object v5, v3, Lo0/s;->k:Lr1/J;

    iput-object v5, v3, Lo0/s;->m:LN0/c;

    iput-object v5, v3, Lo0/s;->n:LN0/c;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v4

    invoke-static {p1, p2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, -0x1

    if-eqz v3, :cond_6

    if-eqz v1, :cond_e

    iget-object p1, v0, Lo0/v;->b:Lo0/p;

    iget-wide v1, p2, Lw1/u;->b:J

    invoke-static {v1, v2}, Lr1/M;->f(J)I

    move-result v7

    iget-wide v1, p2, Lw1/u;->b:J

    invoke-static {v1, v2}, Lr1/M;->e(J)I

    move-result v8

    iget-object p2, v0, Lo0/v;->h:Lw1/u;

    iget-object p2, p2, Lw1/u;->c:Lr1/M;

    if-eqz p2, :cond_4

    iget-wide v1, p2, Lr1/M;->a:J

    invoke-static {v1, v2}, Lr1/M;->f(J)I

    move-result p2

    move v9, p2

    goto :goto_3

    :cond_4
    move v9, v4

    :goto_3
    iget-object p2, v0, Lo0/v;->h:Lw1/u;

    iget-object p2, p2, Lw1/u;->c:Lr1/M;

    if-eqz p2, :cond_5

    iget-wide v0, p2, Lr1/M;->a:J

    invoke-static {v0, v1}, Lr1/M;->e(J)I

    move-result v4

    :cond_5
    move v10, v4

    invoke-virtual {p1}, Lo0/p;->o()Landroid/view/inputmethod/InputMethodManager;

    move-result-object v5

    iget-object p1, p1, Lo0/p;->J:Ljava/lang/Object;

    move-object v6, p1

    check-cast v6, Landroid/view/View;

    invoke-virtual/range {v5 .. v10}, Landroid/view/inputmethod/InputMethodManager;->updateSelection(Landroid/view/View;IIII)V

    goto/16 :goto_8

    :cond_6
    if-eqz p1, :cond_8

    iget-object v1, p1, Lw1/u;->a:Lr1/g;

    iget-object v1, v1, Lr1/g;->J:Ljava/lang/String;

    iget-object v3, p2, Lw1/u;->a:Lr1/g;

    iget-object v3, v3, Lr1/g;->J:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    iget-wide v5, p1, Lw1/u;->b:J

    iget-wide v7, p2, Lw1/u;->b:J

    invoke-static {v5, v6, v7, v8}, Lr1/M;->b(JJ)Z

    move-result v1

    if-eqz v1, :cond_8

    iget-object p1, p1, Lw1/u;->c:Lr1/M;

    iget-object p2, p2, Lw1/u;->c:Lr1/M;

    invoke-static {p1, p2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8

    :cond_7
    iget-object p1, v0, Lo0/v;->b:Lo0/p;

    invoke-virtual {p1}, Lo0/p;->o()Landroid/view/inputmethod/InputMethodManager;

    move-result-object p2

    iget-object p1, p1, Lo0/p;->J:Ljava/lang/Object;

    check-cast p1, Landroid/view/View;

    invoke-virtual {p2, p1}, Landroid/view/inputmethod/InputMethodManager;->restartInput(Landroid/view/View;)V

    goto/16 :goto_8

    :cond_8
    iget-object p1, v0, Lo0/v;->j:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    :goto_4
    if-ge v2, p1, :cond_e

    iget-object p2, v0, Lo0/v;->j:Ljava/util/ArrayList;

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/ref/WeakReference;

    invoke-virtual {p2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lo0/w;

    if-eqz p2, :cond_d

    iget-object v1, v0, Lo0/v;->h:Lw1/u;

    iget-object v3, v0, Lo0/v;->b:Lo0/p;

    iget-boolean v5, p2, Lo0/w;->k:Z

    if-nez v5, :cond_9

    goto :goto_7

    :cond_9
    iput-object v1, p2, Lo0/w;->g:Lw1/u;

    iget-boolean v5, p2, Lo0/w;->i:Z

    if-eqz v5, :cond_a

    iget p2, p2, Lo0/w;->h:I

    invoke-static {v1}, LP3/c0;->a(Lw1/u;)Landroid/view/inputmethod/ExtractedText;

    move-result-object v5

    invoke-virtual {v3}, Lo0/p;->o()Landroid/view/inputmethod/InputMethodManager;

    move-result-object v6

    iget-object v7, v3, Lo0/p;->J:Ljava/lang/Object;

    check-cast v7, Landroid/view/View;

    invoke-virtual {v6, v7, p2, v5}, Landroid/view/inputmethod/InputMethodManager;->updateExtractedText(Landroid/view/View;ILandroid/view/inputmethod/ExtractedText;)V

    :cond_a
    iget-object p2, v1, Lw1/u;->c:Lr1/M;

    if-eqz p2, :cond_b

    iget-wide v5, p2, Lr1/M;->a:J

    invoke-static {v5, v6}, Lr1/M;->f(J)I

    move-result p2

    move v9, p2

    goto :goto_5

    :cond_b
    move v9, v4

    :goto_5
    iget-object p2, v1, Lw1/u;->c:Lr1/M;

    if-eqz p2, :cond_c

    iget-wide v5, p2, Lr1/M;->a:J

    invoke-static {v5, v6}, Lr1/M;->e(J)I

    move-result p2

    move v10, p2

    goto :goto_6

    :cond_c
    move v10, v4

    :goto_6
    iget-wide v5, v1, Lw1/u;->b:J

    invoke-static {v5, v6}, Lr1/M;->f(J)I

    move-result v7

    invoke-static {v5, v6}, Lr1/M;->e(J)I

    move-result v8

    invoke-virtual {v3}, Lo0/p;->o()Landroid/view/inputmethod/InputMethodManager;

    move-result-object v5

    iget-object p2, v3, Lo0/p;->J:Ljava/lang/Object;

    move-object v6, p2

    check-cast v6, Landroid/view/View;

    invoke-virtual/range {v5 .. v10}, Landroid/view/inputmethod/InputMethodManager;->updateSelection(Landroid/view/View;IIII)V

    :cond_d
    :goto_7
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :catchall_0
    move-exception p1

    monitor-exit v4

    throw p1

    :cond_e
    :goto_8
    return-void
.end method

.method public final d()V
    .locals 2

    iget-object v0, p0, Lo0/e;->a:Lo0/r;

    if-eqz v0, :cond_0

    sget-object v1, Lh1/n0;->p:Lv0/U0;

    invoke-static {v0, v1}, Lg1/f;->i(Lg1/l;Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lh1/J0;

    if-eqz v0, :cond_0

    check-cast v0, Lh1/o0;

    invoke-virtual {v0}, Lh1/o0;->a()V

    :cond_0
    return-void
.end method

.method public final e()V
    .locals 12

    iget-object v0, p0, Lo0/e;->b:LU4/o0;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0, v1}, LU4/h0;->c(Ljava/util/concurrent/CancellationException;)V

    :cond_0
    iput-object v1, p0, Lo0/e;->b:LU4/o0;

    invoke-virtual {p0}, Lo0/e;->i()LX4/y;

    move-result-object v0

    if-eqz v0, :cond_1

    check-cast v0, LX4/E;

    monitor-enter v0

    :try_start_0
    invoke-virtual {v0}, LX4/E;->o()J

    move-result-wide v1

    iget v3, v0, LX4/E;->S:I

    int-to-long v3, v3

    add-long v2, v1, v3

    iget-wide v4, v0, LX4/E;->R:J

    invoke-virtual {v0}, LX4/E;->o()J

    move-result-wide v6

    iget v1, v0, LX4/E;->S:I

    int-to-long v8, v1

    add-long/2addr v6, v8

    invoke-virtual {v0}, LX4/E;->o()J

    move-result-wide v8

    iget v1, v0, LX4/E;->S:I

    int-to-long v10, v1

    add-long/2addr v8, v10

    iget v1, v0, LX4/E;->T:I

    int-to-long v10, v1

    add-long/2addr v8, v10

    move-object v1, v0

    invoke-virtual/range {v1 .. v9}, LX4/E;->u(JJJJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1

    :cond_1
    :goto_0
    return-void
.end method

.method public final f(LN0/c;)V
    .locals 5

    iget-object v0, p0, Lo0/e;->c:Lo0/v;

    if-eqz v0, :cond_0

    new-instance v1, Landroid/graphics/Rect;

    iget v2, p1, LN0/c;->a:F

    invoke-static {v2}, LM4/a;->f(F)I

    move-result v2

    iget v3, p1, LN0/c;->b:F

    invoke-static {v3}, LM4/a;->f(F)I

    move-result v3

    iget v4, p1, LN0/c;->c:F

    invoke-static {v4}, LM4/a;->f(F)I

    move-result v4

    iget p1, p1, LN0/c;->d:F

    invoke-static {p1}, LM4/a;->f(F)I

    move-result p1

    invoke-direct {v1, v2, v3, v4, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v1, v0, Lo0/v;->l:Landroid/graphics/Rect;

    iget-object p1, v0, Lo0/v;->j:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, v0, Lo0/v;->l:Landroid/graphics/Rect;

    if-eqz p1, :cond_0

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1, p1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    iget-object p1, v0, Lo0/v;->a:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->requestRectangleOnScreen(Landroid/graphics/Rect;)Z

    :cond_0
    return-void
.end method

.method public final g()V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lo0/e;->j(LV/m0;)V

    return-void
.end method

.method public final h(Lw1/u;LV1/g;Lr1/J;LV2/w0;LN0/c;LN0/c;)V
    .locals 1

    iget-object p4, p0, Lo0/e;->c:Lo0/v;

    if-eqz p4, :cond_2

    iget-object p4, p4, Lo0/v;->m:Lo0/s;

    iget-object v0, p4, Lo0/s;->c:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iput-object p1, p4, Lo0/s;->j:Lw1/u;

    iput-object p2, p4, Lo0/s;->l:LV1/g;

    iput-object p3, p4, Lo0/s;->k:Lr1/J;

    iput-object p5, p4, Lo0/s;->m:LN0/c;

    iput-object p6, p4, Lo0/s;->n:LN0/c;

    iget-boolean p1, p4, Lo0/s;->e:Z

    if-nez p1, :cond_0

    iget-boolean p1, p4, Lo0/s;->d:Z

    if-eqz p1, :cond_1

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_0
    :goto_0
    invoke-virtual {p4}, Lo0/s;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    monitor-exit v0

    goto :goto_2

    :goto_1
    monitor-exit v0

    throw p1

    :cond_2
    :goto_2
    return-void
.end method

.method public final i()LX4/y;
    .locals 4

    iget-object v0, p0, Lo0/e;->d:LX4/E;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    sget-boolean v0, Ln0/c;->a:Z

    if-nez v0, :cond_1

    const/4 v0, 0x0

    return-object v0

    :cond_1
    sget-object v0, LW4/a;->K:LW4/a;

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x2

    invoke-static {v1, v2, v0, v3}, LX4/F;->a(IILW4/a;I)LX4/E;

    move-result-object v0

    iput-object v0, p0, Lo0/e;->d:LX4/E;

    return-object v0
.end method

.method public final j(LV/m0;)V
    .locals 5

    iget-object v0, p0, Lo0/e;->a:Lo0/r;

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v1, Lo0/d;

    const/4 v2, 0x0

    invoke-direct {v1, p1, p0, v0, v2}, Lo0/d;-><init>(LV/m0;Lo0/e;Lo0/r;LB4/d;)V

    iget-boolean p1, v0, LH0/p;->V:Z

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, LH0/p;->Y0()LU4/w;

    move-result-object p1

    sget-object v3, LU4/x;->L:LU4/x;

    new-instance v4, Lo0/q;

    invoke-direct {v4, v0, v1, v2}, Lo0/q;-><init>(Lo0/r;Lo0/d;LB4/d;)V

    const/4 v0, 0x1

    invoke-static {p1, v2, v3, v4, v0}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    move-result-object v2

    :goto_0
    iput-object v2, p0, Lo0/e;->b:LU4/o0;

    return-void
.end method

.method public final k(Lo0/r;)V
    .locals 2

    iget-object v0, p0, Lo0/e;->a:Lo0/r;

    if-ne v0, p1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Expected textInputModifierNode to be "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " but was "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lo0/e;->a:Lo0/r;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LX/a;->c(Ljava/lang/String;)V

    :goto_0
    const/4 p1, 0x0

    iput-object p1, p0, Lo0/e;->a:Lo0/r;

    return-void
.end method
