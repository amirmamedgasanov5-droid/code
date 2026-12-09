.class public final Lr0/b;
.super Lr0/x;
.source "SourceFile"

# interfaces
.implements Lr0/s;


# instance fields
.field public g0:Lr0/r;

.field public h0:Lr0/t;


# virtual methods
.method public final d1()V
    .locals 5

    iget-object v0, p0, Lr0/b;->g0:Lr0/r;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lr0/b;->z0()V

    iget-object v1, v0, Lr0/r;->L:Lk/t;

    iget-object v2, v1, Lk/t;->J:Ljava/lang/Object;

    check-cast v2, Ljava/util/LinkedHashMap;

    invoke-virtual {v2, p0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lr0/t;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lr0/t;->c()V

    iget-object v3, v1, Lk/t;->J:Ljava/lang/Object;

    check-cast v3, Ljava/util/LinkedHashMap;

    invoke-virtual {v3, p0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lr0/t;

    if-eqz v4, :cond_0

    iget-object v1, v1, Lk/t;->K:Ljava/lang/Object;

    check-cast v1, Ljava/util/LinkedHashMap;

    invoke-interface {v1, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lr0/s;

    :cond_0
    invoke-interface {v3, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, v0, Lr0/r;->K:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method public final k1(LW/k;JF)V
    .locals 11

    iget-object v0, p0, Lr0/b;->g0:Lr0/r;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->f:Lv0/U0;

    invoke-static {p0, v0}, Lg1/f;->i(Lg1/l;Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-static {v0}, Lr0/B;->b(Landroid/view/View;)Landroid/view/ViewGroup;

    move-result-object v0

    invoke-static {v0}, Lr0/B;->a(Landroid/view/ViewGroup;)Lr0/r;

    move-result-object v0

    iput-object v0, p0, Lr0/b;->g0:Lr0/r;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    :goto_0
    invoke-virtual {v0, p0}, Lr0/r;->a(Lr0/s;)Lr0/t;

    move-result-object v0

    invoke-static {p4}, LM4/a;->f(F)I

    move-result v6

    iget-object p4, p0, Lr0/x;->Z:Lq/p;

    invoke-virtual {p4}, Lq/p;->p()J

    move-result-wide v7

    iget-object p4, p0, Lr0/x;->a0:Ls0/n;

    invoke-virtual {p4}, Ls0/n;->invoke()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lr0/h;

    new-instance v10, LH1/G;

    const/16 v1, 0x10

    invoke-direct {v10, v1, p0}, LH1/G;-><init>(ILjava/lang/Object;)V

    iget-boolean v3, p0, Lr0/x;->X:Z

    iget v9, p4, Lr0/h;->d:F

    move-object v1, v0

    move-object v2, p1

    move-wide v4, p2

    invoke-virtual/range {v1 .. v10}, Lr0/t;->b(LW/k;ZJIJFLK4/a;)V

    iput-object v0, p0, Lr0/b;->h0:Lr0/t;

    invoke-static {p0}, Lg1/f;->m(Lg1/p;)V

    return-void
.end method

.method public final l1(Lg1/K;)V
    .locals 7

    iget-object p1, p1, Lg1/K;->I:LQ0/b;

    iget-object p1, p1, LQ0/b;->J:LB/d;

    invoke-virtual {p1}, LB/d;->j()LO0/s;

    move-result-object p1

    iget-object v6, p0, Lr0/b;->h0:Lr0/t;

    if-eqz v6, :cond_0

    iget-wide v1, p0, Lr0/x;->d0:J

    iget-object v0, p0, Lr0/x;->Z:Lq/p;

    invoke-virtual {v0}, Lq/p;->p()J

    move-result-wide v3

    iget-object v0, p0, Lr0/x;->a0:Ls0/n;

    invoke-virtual {v0}, Ls0/n;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr0/h;

    iget v5, v0, Lr0/h;->d:F

    move-object v0, v6

    invoke-virtual/range {v0 .. v5}, Lr0/t;->e(JJF)V

    invoke-static {p1}, LO0/c;->a(LO0/s;)Landroid/graphics/Canvas;

    move-result-object p1

    invoke-virtual {v6, p1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    :cond_0
    return-void
.end method

.method public final n1(LW/k;)V
    .locals 0

    iget-object p1, p0, Lr0/b;->h0:Lr0/t;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lr0/t;->d()V

    :cond_0
    return-void
.end method

.method public final z0()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lr0/b;->h0:Lr0/t;

    invoke-static {p0}, Lg1/f;->m(Lg1/p;)V

    return-void
.end method
