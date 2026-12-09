.class public final LR/u0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv0/T0;


# instance fields
.field public final I:LR/E0;

.field public final J:Lv0/g0;

.field public final K:Lv0/g0;

.field public final L:Lv0/g0;

.field public M:LR/V;

.field public N:LR/o0;

.field public final O:Lv0/g0;

.field public final P:Lv0/c0;

.field public Q:Z

.field public final R:Lv0/g0;

.field public S:LR/r;

.field public final T:Lv0/e0;

.field public U:Z

.field public final V:LR/i0;

.field public final synthetic W:LR/x0;


# direct methods
.method public constructor <init>(LR/x0;Ljava/lang/Object;LR/r;LR/E0;)V
    .locals 10

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LR/u0;->W:LR/x0;

    iput-object p4, p0, LR/u0;->I:LR/E0;

    invoke-static {p2}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p1

    iput-object p1, p0, LR/u0;->J:Lv0/g0;

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x7

    invoke-static {v0, v0, v1, v2}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v2

    invoke-static {v2}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v2

    iput-object v2, p0, LR/u0;->K:Lv0/g0;

    new-instance v9, LR/o0;

    invoke-virtual {v2}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, LR/z;

    invoke-virtual {p1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v7

    move-object v3, v9

    move-object v5, p4

    move-object v6, p2

    move-object v8, p3

    invoke-direct/range {v3 .. v8}, LR/o0;-><init>(LR/l;LR/E0;Ljava/lang/Object;Ljava/lang/Object;LR/r;)V

    invoke-static {v9}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p1

    iput-object p1, p0, LR/u0;->L:Lv0/g0;

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p1

    iput-object p1, p0, LR/u0;->O:Lv0/g0;

    new-instance p1, Lv0/c0;

    const/high16 v2, -0x40800000    # -1.0f

    invoke-direct {p1, v2}, Lv0/c0;-><init>(F)V

    iput-object p1, p0, LR/u0;->P:Lv0/c0;

    invoke-static {p2}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p1

    iput-object p1, p0, LR/u0;->R:Lv0/g0;

    iput-object p3, p0, LR/u0;->S:LR/r;

    invoke-virtual {p0}, LR/u0;->b()LR/o0;

    move-result-object p1

    invoke-virtual {p1}, LR/o0;->d()J

    move-result-wide v2

    new-instance p1, Lv0/e0;

    invoke-direct {p1, v2, v3}, Lv0/e0;-><init>(J)V

    iput-object p1, p0, LR/u0;->T:Lv0/e0;

    sget-object p1, LR/N0;->a:Ljava/lang/Object;

    invoke-interface {p1, p4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    iget-object p3, p4, LR/E0;->a:LK4/c;

    invoke-interface {p3, p2}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, LR/r;

    invoke-virtual {p2}, LR/r;->b()I

    move-result p3

    const/4 p4, 0x0

    :goto_0
    if-ge p4, p3, :cond_0

    invoke-virtual {p2, p4, p1}, LR/r;->e(IF)V

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    iget-object p1, p0, LR/u0;->I:LR/E0;

    iget-object p1, p1, LR/E0;->b:LK4/c;

    invoke-interface {p1, p2}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    :cond_1
    const/4 p1, 0x3

    invoke-static {v0, v0, v1, p1}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object p1

    iput-object p1, p0, LR/u0;->V:LR/i0;

    return-void
.end method


# virtual methods
.method public final b()LR/o0;
    .locals 1

    iget-object v0, p0, LR/u0;->L:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LR/o0;

    return-object v0
.end method

.method public final c(J)V
    .locals 2

    iget-object v0, p0, LR/u0;->P:Lv0/c0;

    invoke-virtual {v0}, Lv0/c0;->h()F

    move-result v0

    const/high16 v1, -0x40800000    # -1.0f

    cmpg-float v0, v0, v1

    if-nez v0, :cond_1

    const/4 v0, 0x1

    iput-boolean v0, p0, LR/u0;->U:Z

    invoke-virtual {p0}, LR/u0;->b()LR/o0;

    move-result-object v0

    iget-object v0, v0, LR/o0;->c:Ljava/lang/Object;

    invoke-virtual {p0}, LR/u0;->b()LR/o0;

    move-result-object v1

    iget-object v1, v1, LR/o0;->d:Ljava/lang/Object;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LR/u0;->b()LR/o0;

    move-result-object p1

    iget-object p1, p1, LR/o0;->c:Ljava/lang/Object;

    invoke-virtual {p0, p1}, LR/u0;->e(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, LR/u0;->b()LR/o0;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, LR/o0;->c(J)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, LR/u0;->e(Ljava/lang/Object;)V

    invoke-virtual {p0}, LR/u0;->b()LR/o0;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, LR/o0;->h(J)LR/r;

    move-result-object p1

    iput-object p1, p0, LR/u0;->S:LR/r;

    :cond_1
    :goto_0
    return-void
.end method

.method public final e(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, LR/u0;->R:Lv0/g0;

    invoke-virtual {v0, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final f(Ljava/lang/Object;Z)V
    .locals 12

    iget-object v0, p0, LR/u0;->N:LR/o0;

    if-eqz v0, :cond_0

    iget-object v0, v0, LR/o0;->c:Ljava/lang/Object;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, LR/u0;->J:Lv0/g0;

    invoke-virtual {v1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    iget-object v2, p0, LR/u0;->T:Lv0/e0;

    iget-object v3, p0, LR/u0;->L:Lv0/g0;

    iget-object v6, p0, LR/u0;->I:LR/E0;

    iget-object v5, p0, LR/u0;->V:LR/i0;

    if-eqz v0, :cond_1

    new-instance p2, LR/o0;

    iget-object v0, p0, LR/u0;->S:LR/r;

    invoke-virtual {v0}, LR/r;->c()LR/r;

    move-result-object v9

    move-object v4, p2

    move-object v7, p1

    move-object v8, p1

    invoke-direct/range {v4 .. v9}, LR/o0;-><init>(LR/l;LR/E0;Ljava/lang/Object;Ljava/lang/Object;LR/r;)V

    invoke-virtual {v3, p2}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, LR/u0;->Q:Z

    invoke-virtual {p0}, LR/u0;->b()LR/o0;

    move-result-object p1

    invoke-virtual {p1}, LR/o0;->d()J

    move-result-wide p1

    invoke-virtual {v2, p1, p2}, Lv0/e0;->i(J)V

    return-void

    :cond_1
    iget-object v0, p0, LR/u0;->K:Lv0/g0;

    if-eqz p2, :cond_2

    iget-boolean p2, p0, LR/u0;->U:Z

    if-nez p2, :cond_2

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, LR/z;

    instance-of p2, p2, LR/i0;

    if-eqz p2, :cond_3

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object p2

    move-object v5, p2

    check-cast v5, LR/z;

    goto :goto_1

    :cond_2
    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object p2

    move-object v5, p2

    check-cast v5, LR/z;

    :cond_3
    :goto_1
    iget-object p2, p0, LR/u0;->W:LR/x0;

    invoke-virtual {p2}, LR/x0;->e()J

    move-result-wide v7

    const-wide/16 v10, 0x0

    cmp-long v0, v7, v10

    if-gtz v0, :cond_4

    goto :goto_2

    :cond_4
    invoke-virtual {p2}, LR/x0;->e()J

    move-result-wide v7

    new-instance v0, LR/j0;

    invoke-direct {v0, v5, v7, v8}, LR/j0;-><init>(LR/z;J)V

    move-object v5, v0

    :goto_2
    new-instance v0, LR/o0;

    invoke-virtual {v1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v8

    iget-object v9, p0, LR/u0;->S:LR/r;

    move-object v4, v0

    move-object v7, p1

    invoke-direct/range {v4 .. v9}, LR/o0;-><init>(LR/l;LR/E0;Ljava/lang/Object;Ljava/lang/Object;LR/r;)V

    invoke-virtual {v3, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    invoke-virtual {p0}, LR/u0;->b()LR/o0;

    move-result-object p1

    invoke-virtual {p1}, LR/o0;->d()J

    move-result-wide v0

    invoke-virtual {v2, v0, v1}, Lv0/e0;->i(J)V

    const/4 p1, 0x0

    iput-boolean p1, p0, LR/u0;->Q:Z

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v1, p2, LR/x0;->h:Lv0/g0;

    invoke-virtual {v1, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    invoke-virtual {p2}, LR/x0;->g()Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object p2, p2, LR/x0;->i:LF0/v;

    invoke-virtual {p2}, LF0/v;->size()I

    move-result v0

    move-wide v2, v10

    :goto_3
    if-ge p1, v0, :cond_5

    invoke-virtual {p2, p1}, LF0/v;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LR/u0;

    iget-object v5, v4, LR/u0;->T:Lv0/e0;

    invoke-virtual {v5}, Lv0/e0;->h()J

    move-result-wide v5

    invoke-static {v2, v3, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    invoke-virtual {v4, v10, v11}, LR/u0;->c(J)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_3

    :cond_5
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v1, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    :cond_6
    return-void
.end method

.method public final g(Ljava/lang/Object;Ljava/lang/Object;LR/z;)V
    .locals 1

    iget-object v0, p0, LR/u0;->J:Lv0/g0;

    invoke-virtual {v0, p2}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iget-object v0, p0, LR/u0;->K:Lv0/g0;

    invoke-virtual {v0, p3}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    invoke-virtual {p0}, LR/u0;->b()LR/o0;

    move-result-object p3

    iget-object p3, p3, LR/o0;->d:Ljava/lang/Object;

    invoke-static {p3, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_0

    invoke-virtual {p0}, LR/u0;->b()LR/o0;

    move-result-object p3

    iget-object p3, p3, LR/o0;->c:Ljava/lang/Object;

    invoke-static {p3, p2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    return-void

    :cond_0
    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, LR/u0;->f(Ljava/lang/Object;Z)V

    return-void
.end method

.method public final getValue()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, LR/u0;->R:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final h(Ljava/lang/Object;LR/z;)V
    .locals 6

    iget-boolean v0, p0, LR/u0;->Q:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, LR/u0;->N:LR/o0;

    if-eqz v0, :cond_0

    iget-object v0, v0, LR/o0;->c:Ljava/lang/Object;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, LR/u0;->J:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    iget-object v2, p0, LR/u0;->P:Lv0/c0;

    const/high16 v3, -0x40800000    # -1.0f

    if-eqz v1, :cond_2

    invoke-virtual {v2}, Lv0/c0;->h()F

    move-result v1

    cmpg-float v1, v1, v3

    if-nez v1, :cond_2

    return-void

    :cond_2
    invoke-virtual {v0, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iget-object v0, p0, LR/u0;->K:Lv0/g0;

    invoke-virtual {v0, p2}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v2}, Lv0/c0;->h()F

    move-result p2

    const/high16 v0, -0x3fc00000    # -3.0f

    cmpg-float p2, p2, v0

    if-nez p2, :cond_3

    move-object p2, p1

    goto :goto_1

    :cond_3
    iget-object p2, p0, LR/u0;->R:Lv0/g0;

    invoke-virtual {p2}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object p2

    :goto_1
    iget-object v1, p0, LR/u0;->O:Lv0/g0;

    invoke-virtual {v1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    const/4 v5, 0x1

    xor-int/2addr v4, v5

    invoke-virtual {p0, p2, v4}, LR/u0;->f(Ljava/lang/Object;Z)V

    invoke-virtual {v2}, Lv0/c0;->h()F

    move-result p2

    cmpg-float p2, p2, v0

    const/4 v4, 0x0

    if-nez p2, :cond_4

    goto :goto_2

    :cond_4
    move v5, v4

    :goto_2
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {v1, p2}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v2}, Lv0/c0;->h()F

    move-result p2

    const/4 v1, 0x0

    cmpl-float p2, p2, v1

    if-ltz p2, :cond_5

    invoke-virtual {p0}, LR/u0;->b()LR/o0;

    move-result-object p1

    invoke-virtual {p1}, LR/o0;->d()J

    move-result-wide p1

    invoke-virtual {p0}, LR/u0;->b()LR/o0;

    move-result-object v0

    long-to-float p1, p1

    invoke-virtual {v2}, Lv0/c0;->h()F

    move-result p2

    mul-float/2addr p2, p1

    float-to-long p1, p2

    invoke-virtual {v0, p1, p2}, LR/o0;->c(J)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p1}, LR/u0;->e(Ljava/lang/Object;)V

    goto :goto_3

    :cond_5
    invoke-virtual {v2}, Lv0/c0;->h()F

    move-result p2

    cmpg-float p2, p2, v0

    if-nez p2, :cond_6

    invoke-virtual {p0, p1}, LR/u0;->e(Ljava/lang/Object;)V

    :cond_6
    :goto_3
    iput-boolean v4, p0, LR/u0;->Q:Z

    invoke-virtual {v2, v3}, Lv0/c0;->i(F)V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "current value: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, LR/u0;->R:Lv0/g0;

    invoke-virtual {v1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", target: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, LR/u0;->J:Lv0/g0;

    invoke-virtual {v1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", spec: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, LR/u0;->K:Lv0/g0;

    invoke-virtual {v1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LR/z;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
