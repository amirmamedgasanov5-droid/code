.class public final Lr4/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LO0/B;


# instance fields
.field public I:J

.field public J:F

.field public K:F

.field public L:F

.field public M:F

.field public N:F

.field public O:[F


# virtual methods
.method public final D(J)V
    .locals 0

    return-void
.end method

.method public final L()F
    .locals 1

    iget v0, p0, Lr4/g;->K:F

    return v0
.end method

.method public final R0(LO0/P;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public final a()J
    .locals 2

    iget-wide v0, p0, Lr4/g;->I:J

    return-wide v0
.end method

.method public final b(F)V
    .locals 0

    return-void
.end method

.method public final c(LC/f;LD1/c;LK4/c;)V
    .locals 9

    const-string v0, "density"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "layerBlock"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p1, LC/f;->J:Ljava/lang/Object;

    check-cast v0, LB/d;

    invoke-virtual {v0}, LB/d;->s()J

    move-result-wide v1

    iput-wide v1, p0, Lr4/g;->I:J

    invoke-interface {p2}, LD1/c;->j()F

    move-result v1

    iput v1, p0, Lr4/g;->J:F

    invoke-interface {p2}, LD1/c;->L()F

    move-result p2

    iput p2, p0, Lr4/g;->K:F

    invoke-interface {p3, p0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    iget p2, p0, Lr4/g;->N:F

    iget p3, p0, Lr4/g;->L:F

    iget v1, p0, Lr4/g;->M:F

    const/4 v2, 0x0

    cmpg-float v3, p2, v2

    const/high16 v4, 0x3f800000    # 1.0f

    if-nez v3, :cond_2

    cmpg-float p2, p3, v2

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    cmpg-float p2, v1, v2

    if-nez p2, :cond_1

    goto :goto_0

    :cond_1
    div-float p2, v4, p3

    div-float/2addr v4, v1

    const-wide/16 v0, 0x0

    invoke-virtual {p1, p2, v4, v0, v1}, LC/f;->u(FFJ)V

    goto :goto_0

    :cond_2
    iget-object p1, p0, Lr4/g;->O:[F

    if-nez p1, :cond_3

    invoke-static {}, LO0/G;->a()[F

    move-result-object p1

    iput-object p1, p0, Lr4/g;->O:[F

    :cond_3
    array-length v3, p1

    const/16 v5, 0x10

    if-ge v3, v5, :cond_4

    goto :goto_0

    :cond_4
    float-to-double v5, p2

    const-wide v7, 0x3f91df46a2529d39L    # 0.017453292519943295

    mul-double/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v7

    double-to-float p2, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    double-to-float v3, v5

    mul-float v5, v3, p3

    mul-float v6, p2, v1

    neg-float p2, p2

    mul-float/2addr p2, p3

    mul-float/2addr v3, v1

    mul-float p3, v5, v3

    mul-float v1, v6, p2

    sub-float/2addr p3, v1

    cmpg-float v1, p3, v2

    if-nez v1, :cond_5

    goto :goto_0

    :cond_5
    div-float/2addr v4, p3

    mul-float/2addr v3, v4

    const/4 p3, 0x0

    aput v3, p1, p3

    neg-float p3, v6

    mul-float/2addr p3, v4

    const/4 v1, 0x1

    aput p3, p1, v1

    neg-float p2, p2

    mul-float/2addr p2, v4

    const/4 p3, 0x4

    aput p2, p1, p3

    mul-float/2addr v5, v4

    const/4 p2, 0x5

    aput v5, p1, p2

    invoke-virtual {v0}, LB/d;->j()LO0/s;

    move-result-object p2

    invoke-interface {p2, p1}, LO0/s;->m([F)V

    :goto_0
    return-void
.end method

.method public final d(F)V
    .locals 0

    return-void
.end method

.method public final e(J)V
    .locals 0

    return-void
.end method

.method public final f(F)V
    .locals 0

    return-void
.end method

.method public final g()F
    .locals 1

    iget v0, p0, Lr4/g;->L:F

    return v0
.end method

.method public final h(F)V
    .locals 0

    iput p1, p0, Lr4/g;->M:F

    return-void
.end method

.method public final h0(I)V
    .locals 0

    return-void
.end method

.method public final i(F)V
    .locals 0

    return-void
.end method

.method public final j()F
    .locals 1

    iget v0, p0, Lr4/g;->J:F

    return v0
.end method

.method public final k(LO0/n;)V
    .locals 0

    return-void
.end method

.method public final l(F)V
    .locals 0

    iput p1, p0, Lr4/g;->N:F

    return-void
.end method

.method public final n(F)V
    .locals 0

    return-void
.end method

.method public final o(J)V
    .locals 0

    return-void
.end method

.method public final p(F)V
    .locals 0

    return-void
.end method

.method public final r()F
    .locals 1

    iget v0, p0, Lr4/g;->M:F

    return v0
.end method

.method public final s(F)V
    .locals 0

    iput p1, p0, Lr4/g;->L:F

    return-void
.end method

.method public final t(F)V
    .locals 0

    return-void
.end method

.method public final u(I)V
    .locals 0

    return-void
.end method

.method public final v(LG0/a;)V
    .locals 0

    return-void
.end method

.method public final w(Z)V
    .locals 0

    return-void
.end method
