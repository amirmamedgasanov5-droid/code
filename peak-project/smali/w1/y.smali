.class public final Lw1/y;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lw1/p;


# instance fields
.field public final a:Landroid/view/View;

.field public final b:LB/d;

.field public final c:Ljava/util/concurrent/Executor;

.field public d:Z

.field public e:LK4/c;

.field public f:LK4/c;

.field public g:Lw1/u;

.field public h:Lw1/k;

.field public final i:Ljava/util/ArrayList;

.field public final j:Ljava/lang/Object;

.field public k:Landroid/graphics/Rect;

.field public final l:Lw1/c;

.field public final m:Lx0/b;

.field public n:Lw1/w;


# direct methods
.method public constructor <init>(Landroid/view/View;Lh1/v;)V
    .locals 5

    new-instance v0, LB/d;

    invoke-direct {v0, p1}, LB/d;-><init>(Landroid/view/View;)V

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v1

    new-instance v2, Lw1/z;

    invoke-direct {v2, v1}, Lw1/z;-><init>(Landroid/view/Choreographer;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lw1/y;->a:Landroid/view/View;

    iput-object v0, p0, Lw1/y;->b:LB/d;

    iput-object v2, p0, Lw1/y;->c:Ljava/util/concurrent/Executor;

    sget-object p1, Lw1/b;->L:Lw1/b;

    iput-object p1, p0, Lw1/y;->e:LK4/c;

    sget-object p1, Lw1/b;->M:Lw1/b;

    iput-object p1, p0, Lw1/y;->f:LK4/c;

    new-instance p1, Lw1/u;

    sget-wide v1, Lr1/M;->b:J

    const/4 v3, 0x4

    const-string v4, ""

    invoke-direct {p1, v3, v1, v2, v4}, Lw1/u;-><init>(IJLjava/lang/String;)V

    iput-object p1, p0, Lw1/y;->g:Lw1/u;

    sget-object p1, Lw1/k;->g:Lw1/k;

    iput-object p1, p0, Lw1/y;->h:Lw1/k;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lw1/y;->i:Ljava/util/ArrayList;

    sget-object p1, Lx4/e;->I:Lx4/e;

    new-instance v1, LH1/G;

    const/16 v2, 0x13

    invoke-direct {v1, v2, p0}, LH1/G;-><init>(ILjava/lang/Object;)V

    invoke-static {p1, v1}, LP3/f5;->a(Lx4/e;LK4/a;)Lx4/d;

    move-result-object p1

    iput-object p1, p0, Lw1/y;->j:Ljava/lang/Object;

    new-instance p1, Lw1/c;

    invoke-direct {p1, p2, v0}, Lw1/c;-><init>(Lh1/v;LB/d;)V

    iput-object p1, p0, Lw1/y;->l:Lw1/c;

    new-instance p1, Lx0/b;

    const/16 p2, 0x10

    new-array p2, p2, [Lw1/x;

    invoke-direct {p1, p2}, Lx0/b;-><init>([Ljava/lang/Object;)V

    iput-object p1, p0, Lw1/y;->m:Lx0/b;

    return-void
.end method


# virtual methods
.method public final a(Lw1/u;Lw1/k;LE0/f;Lf0/q;)V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lw1/y;->d:Z

    iput-object p1, p0, Lw1/y;->g:Lw1/u;

    iput-object p2, p0, Lw1/y;->h:Lw1/k;

    iput-object p3, p0, Lw1/y;->e:LK4/c;

    iput-object p4, p0, Lw1/y;->f:LK4/c;

    sget-object p1, Lw1/x;->I:Lw1/x;

    invoke-virtual {p0, p1}, Lw1/y;->i(Lw1/x;)V

    return-void
.end method

.method public final b()V
    .locals 1

    sget-object v0, Lw1/x;->K:Lw1/x;

    invoke-virtual {p0, v0}, Lw1/y;->i(Lw1/x;)V

    return-void
.end method

.method public final c(Lw1/u;Lw1/u;)V
    .locals 10

    iget-object v0, p0, Lw1/y;->g:Lw1/u;

    iget-wide v0, v0, Lw1/u;->b:J

    iget-wide v2, p2, Lw1/u;->b:J

    invoke-static {v0, v1, v2, v3}, Lr1/M;->b(JJ)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lw1/y;->g:Lw1/u;

    iget-object v0, v0, Lw1/u;->c:Lr1/M;

    iget-object v2, p2, Lw1/u;->c:Lr1/M;

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    iput-object p2, p0, Lw1/y;->g:Lw1/u;

    iget-object v2, p0, Lw1/y;->i:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    move v3, v1

    :goto_2
    if-ge v3, v2, :cond_3

    iget-object v4, p0, Lw1/y;->i:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/ref/WeakReference;

    invoke-virtual {v4}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lw1/q;

    if-eqz v4, :cond_2

    iput-object p2, v4, Lw1/q;->d:Lw1/u;

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_3
    iget-object v2, p0, Lw1/y;->l:Lw1/c;

    iget-object v3, v2, Lw1/c;->c:Ljava/lang/Object;

    monitor-enter v3

    const/4 v4, 0x0

    :try_start_0
    iput-object v4, v2, Lw1/c;->j:Lw1/u;

    iput-object v4, v2, Lw1/c;->l:LV1/g;

    iput-object v4, v2, Lw1/c;->k:Lr1/J;

    sget-object v5, Lw1/b;->J:Lw1/b;

    iput-object v5, v2, Lw1/c;->m:LK4/c;

    iput-object v4, v2, Lw1/c;->n:LN0/c;

    iput-object v4, v2, Lw1/c;->o:LN0/c;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v3

    invoke-static {p1, p2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, -0x1

    if-eqz v2, :cond_7

    if-eqz v0, :cond_6

    iget-object p1, p0, Lw1/y;->b:LB/d;

    iget-wide v0, p2, Lw1/u;->b:J

    invoke-static {v0, v1}, Lr1/M;->f(J)I

    move-result v6

    iget-wide v0, p2, Lw1/u;->b:J

    invoke-static {v0, v1}, Lr1/M;->e(J)I

    move-result v7

    iget-object p2, p0, Lw1/y;->g:Lw1/u;

    iget-object p2, p2, Lw1/u;->c:Lr1/M;

    if-eqz p2, :cond_4

    iget-wide v0, p2, Lr1/M;->a:J

    invoke-static {v0, v1}, Lr1/M;->f(J)I

    move-result p2

    move v8, p2

    goto :goto_3

    :cond_4
    move v8, v3

    :goto_3
    iget-object p2, p0, Lw1/y;->g:Lw1/u;

    iget-object p2, p2, Lw1/u;->c:Lr1/M;

    if-eqz p2, :cond_5

    iget-wide v0, p2, Lr1/M;->a:J

    invoke-static {v0, v1}, Lr1/M;->e(J)I

    move-result v3

    :cond_5
    move v9, v3

    iget-object p2, p1, LB/d;->K:Ljava/lang/Object;

    invoke-interface {p2}, Lx4/d;->getValue()Ljava/lang/Object;

    move-result-object p2

    move-object v4, p2

    check-cast v4, Landroid/view/inputmethod/InputMethodManager;

    iget-object p1, p1, LB/d;->J:Ljava/lang/Object;

    move-object v5, p1

    check-cast v5, Landroid/view/View;

    invoke-virtual/range {v4 .. v9}, Landroid/view/inputmethod/InputMethodManager;->updateSelection(Landroid/view/View;IIII)V

    :cond_6
    return-void

    :cond_7
    if-eqz p1, :cond_9

    iget-object v0, p1, Lw1/u;->a:Lr1/g;

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    iget-object v2, p2, Lw1/u;->a:Lr1/g;

    iget-object v2, v2, Lr1/g;->J:Ljava/lang/String;

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    iget-wide v4, p1, Lw1/u;->b:J

    iget-wide v6, p2, Lw1/u;->b:J

    invoke-static {v4, v5, v6, v7}, Lr1/M;->b(JJ)Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object p1, p1, Lw1/u;->c:Lr1/M;

    iget-object p2, p2, Lw1/u;->c:Lr1/M;

    invoke-static {p1, p2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9

    :cond_8
    iget-object p1, p0, Lw1/y;->b:LB/d;

    iget-object p2, p1, LB/d;->K:Ljava/lang/Object;

    invoke-interface {p2}, Lx4/d;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/inputmethod/InputMethodManager;

    iget-object p1, p1, LB/d;->J:Ljava/lang/Object;

    check-cast p1, Landroid/view/View;

    invoke-virtual {p2, p1}, Landroid/view/inputmethod/InputMethodManager;->restartInput(Landroid/view/View;)V

    goto/16 :goto_8

    :cond_9
    iget-object p1, p0, Lw1/y;->i:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    :goto_4
    if-ge v1, p1, :cond_f

    iget-object p2, p0, Lw1/y;->i:Ljava/util/ArrayList;

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/ref/WeakReference;

    invoke-virtual {p2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lw1/q;

    if-eqz p2, :cond_e

    iget-object v0, p0, Lw1/y;->g:Lw1/u;

    iget-object v2, p0, Lw1/y;->b:LB/d;

    iget-boolean v4, p2, Lw1/q;->h:Z

    if-nez v4, :cond_a

    goto :goto_7

    :cond_a
    iput-object v0, p2, Lw1/q;->d:Lw1/u;

    iget-boolean v4, p2, Lw1/q;->f:Z

    if-eqz v4, :cond_b

    iget p2, p2, Lw1/q;->e:I

    invoke-static {v0}, LP3/a5;->a(Lw1/u;)Landroid/view/inputmethod/ExtractedText;

    move-result-object v4

    iget-object v5, v2, LB/d;->K:Ljava/lang/Object;

    invoke-interface {v5}, Lx4/d;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/inputmethod/InputMethodManager;

    iget-object v6, v2, LB/d;->J:Ljava/lang/Object;

    check-cast v6, Landroid/view/View;

    invoke-virtual {v5, v6, p2, v4}, Landroid/view/inputmethod/InputMethodManager;->updateExtractedText(Landroid/view/View;ILandroid/view/inputmethod/ExtractedText;)V

    :cond_b
    iget-object p2, v0, Lw1/u;->c:Lr1/M;

    if-eqz p2, :cond_c

    iget-wide v4, p2, Lr1/M;->a:J

    invoke-static {v4, v5}, Lr1/M;->f(J)I

    move-result p2

    move v8, p2

    goto :goto_5

    :cond_c
    move v8, v3

    :goto_5
    iget-object p2, v0, Lw1/u;->c:Lr1/M;

    if-eqz p2, :cond_d

    iget-wide v4, p2, Lr1/M;->a:J

    invoke-static {v4, v5}, Lr1/M;->e(J)I

    move-result p2

    move v9, p2

    goto :goto_6

    :cond_d
    move v9, v3

    :goto_6
    iget-wide v4, v0, Lw1/u;->b:J

    invoke-static {v4, v5}, Lr1/M;->f(J)I

    move-result v6

    invoke-static {v4, v5}, Lr1/M;->e(J)I

    move-result v7

    iget-object p2, v2, LB/d;->K:Ljava/lang/Object;

    invoke-interface {p2}, Lx4/d;->getValue()Ljava/lang/Object;

    move-result-object p2

    move-object v4, p2

    check-cast v4, Landroid/view/inputmethod/InputMethodManager;

    iget-object p2, v2, LB/d;->J:Ljava/lang/Object;

    move-object v5, p2

    check-cast v5, Landroid/view/View;

    invoke-virtual/range {v4 .. v9}, Landroid/view/inputmethod/InputMethodManager;->updateSelection(Landroid/view/View;IIII)V

    :cond_e
    :goto_7
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_f
    :goto_8
    return-void

    :catchall_0
    move-exception p1

    monitor-exit v3

    throw p1
.end method

.method public final d()V
    .locals 1

    sget-object v0, Lw1/x;->L:Lw1/x;

    invoke-virtual {p0, v0}, Lw1/y;->i(Lw1/x;)V

    return-void
.end method

.method public final e()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lw1/y;->d:Z

    sget-object v0, Lw1/b;->N:Lw1/b;

    iput-object v0, p0, Lw1/y;->e:LK4/c;

    sget-object v0, Lw1/b;->O:Lw1/b;

    iput-object v0, p0, Lw1/y;->f:LK4/c;

    const/4 v0, 0x0

    iput-object v0, p0, Lw1/y;->k:Landroid/graphics/Rect;

    sget-object v0, Lw1/x;->J:Lw1/x;

    invoke-virtual {p0, v0}, Lw1/y;->i(Lw1/x;)V

    return-void
.end method

.method public final f(LN0/c;)V
    .locals 4

    new-instance v0, Landroid/graphics/Rect;

    iget v1, p1, LN0/c;->a:F

    invoke-static {v1}, LM4/a;->f(F)I

    move-result v1

    iget v2, p1, LN0/c;->b:F

    invoke-static {v2}, LM4/a;->f(F)I

    move-result v2

    iget v3, p1, LN0/c;->c:F

    invoke-static {v3}, LM4/a;->f(F)I

    move-result v3

    iget p1, p1, LN0/c;->d:F

    invoke-static {p1}, LM4/a;->f(F)I

    move-result p1

    invoke-direct {v0, v1, v2, v3, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v0, p0, Lw1/y;->k:Landroid/graphics/Rect;

    iget-object p1, p0, Lw1/y;->i:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lw1/y;->k:Landroid/graphics/Rect;

    if-eqz p1, :cond_0

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0, p1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    iget-object p1, p0, Lw1/y;->a:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->requestRectangleOnScreen(Landroid/graphics/Rect;)Z

    :cond_0
    return-void
.end method

.method public final g()V
    .locals 1

    sget-object v0, Lw1/x;->I:Lw1/x;

    invoke-virtual {p0, v0}, Lw1/y;->i(Lw1/x;)V

    return-void
.end method

.method public final h(Lw1/u;LV1/g;Lr1/J;LV2/w0;LN0/c;LN0/c;)V
    .locals 2

    iget-object v0, p0, Lw1/y;->l:Lw1/c;

    iget-object v1, v0, Lw1/c;->c:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iput-object p1, v0, Lw1/c;->j:Lw1/u;

    iput-object p2, v0, Lw1/c;->l:LV1/g;

    iput-object p3, v0, Lw1/c;->k:Lr1/J;

    iput-object p4, v0, Lw1/c;->m:LK4/c;

    iput-object p5, v0, Lw1/c;->n:LN0/c;

    iput-object p6, v0, Lw1/c;->o:LN0/c;

    iget-boolean p1, v0, Lw1/c;->e:Z

    if-nez p1, :cond_0

    iget-boolean p1, v0, Lw1/c;->d:Z

    if-eqz p1, :cond_1

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_0
    :goto_0
    invoke-virtual {v0}, Lw1/c;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    monitor-exit v1

    return-void

    :goto_1
    monitor-exit v1

    throw p1
.end method

.method public final i(Lw1/x;)V
    .locals 1

    iget-object v0, p0, Lw1/y;->m:Lx0/b;

    invoke-virtual {v0, p1}, Lx0/b;->b(Ljava/lang/Object;)V

    iget-object p1, p0, Lw1/y;->n:Lw1/w;

    if-nez p1, :cond_0

    new-instance p1, Lw1/w;

    const/4 v0, 0x0

    invoke-direct {p1, v0, p0}, Lw1/w;-><init>(ILjava/lang/Object;)V

    iget-object v0, p0, Lw1/y;->c:Ljava/util/concurrent/Executor;

    invoke-interface {v0, p1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    iput-object p1, p0, Lw1/y;->n:Lw1/w;

    :cond_0
    return-void
.end method
