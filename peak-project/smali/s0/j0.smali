.class public final Ls0/j0;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements Lg1/z;


# instance fields
.field public W:LW/i;

.field public X:Z

.field public Y:Z

.field public Z:LR/c;

.field public a0:LR/c;

.field public b0:F

.field public c0:F


# virtual methods
.method public final Z0()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final c1()V
    .locals 4

    invoke-virtual {p0}, LH0/p;->Y0()LU4/w;

    move-result-object v0

    new-instance v1, Ls0/i0;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Ls0/i0;-><init>(Ls0/j0;LB4/d;)V

    const/4 v3, 0x3

    invoke-static {v0, v2, v2, v1, v3}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    return-void
.end method

.method public final m(Le1/N;Le1/K;J)Le1/M;
    .locals 5

    invoke-static {p3, p4}, LD1/a;->h(J)I

    move-result v0

    invoke-interface {p2, v0}, Le1/K;->y(I)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    invoke-static {p3, p4}, LD1/a;->g(J)I

    move-result p3

    invoke-interface {p2, p3}, Le1/K;->x0(I)I

    move-result p3

    if-eqz p3, :cond_0

    move p3, v2

    goto :goto_0

    :cond_0
    move p3, v1

    :goto_0
    iget-boolean p4, p0, Ls0/j0;->Y:Z

    if-eqz p4, :cond_1

    sget p3, Lu0/i;->a:F

    goto :goto_2

    :cond_1
    if-nez p3, :cond_3

    iget-boolean p3, p0, Ls0/j0;->X:Z

    if-eqz p3, :cond_2

    goto :goto_1

    :cond_2
    sget p3, Landroidx/compose/material3/a;->b:F

    goto :goto_2

    :cond_3
    :goto_1
    sget p3, Landroidx/compose/material3/a;->a:F

    :goto_2
    invoke-interface {p1, p3}, LD1/c;->o0(F)F

    move-result p3

    iget-object p4, p0, Ls0/j0;->a0:LR/c;

    if-eqz p4, :cond_4

    invoke-virtual {p4}, LR/c;->d()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/Number;

    invoke-virtual {p4}, Ljava/lang/Number;->floatValue()F

    move-result p4

    goto :goto_3

    :cond_4
    move p4, p3

    :goto_3
    float-to-int p4, p4

    if-ltz p4, :cond_5

    move v0, v2

    goto :goto_4

    :cond_5
    move v0, v1

    :goto_4
    if-ltz p4, :cond_6

    move v1, v2

    :cond_6
    and-int/2addr v0, v1

    if-nez v0, :cond_7

    const-string v0, "width and height must be >= 0"

    invoke-static {v0}, LD1/i;->a(Ljava/lang/String;)V

    :cond_7
    invoke-static {p4, p4, p4, p4}, LD1/b;->h(IIII)J

    move-result-wide v0

    invoke-interface {p2, v0, v1}, Le1/K;->q(J)Le1/X;

    move-result-object p2

    sget v0, Landroidx/compose/material3/a;->d:F

    invoke-interface {p1, p3}, LD1/c;->U0(F)F

    move-result v1

    sub-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    invoke-interface {p1, v0}, LD1/c;->o0(F)F

    move-result v0

    sget v1, Landroidx/compose/material3/a;->c:F

    sget v2, Landroidx/compose/material3/a;->a:F

    sub-float/2addr v1, v2

    sget v2, Landroidx/compose/material3/a;->e:F

    sub-float/2addr v1, v2

    invoke-interface {p1, v1}, LD1/c;->o0(F)F

    move-result v1

    iget-boolean v2, p0, Ls0/j0;->Y:Z

    if-eqz v2, :cond_8

    iget-boolean v3, p0, Ls0/j0;->X:Z

    if-eqz v3, :cond_8

    sget v0, Lu0/i;->e:F

    invoke-interface {p1, v0}, LD1/c;->o0(F)F

    move-result v0

    sub-float v0, v1, v0

    goto :goto_5

    :cond_8
    if-eqz v2, :cond_9

    iget-boolean v2, p0, Ls0/j0;->X:Z

    if-nez v2, :cond_9

    sget v0, Lu0/i;->e:F

    invoke-interface {p1, v0}, LD1/c;->o0(F)F

    move-result v0

    goto :goto_5

    :cond_9
    iget-boolean v2, p0, Ls0/j0;->X:Z

    if-eqz v2, :cond_a

    move v0, v1

    :cond_a
    :goto_5
    iget-object v1, p0, Ls0/j0;->a0:LR/c;

    const/4 v2, 0x0

    if-eqz v1, :cond_b

    iget-object v1, v1, LR/c;->e:Lv0/g0;

    invoke-virtual {v1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    goto :goto_6

    :cond_b
    move-object v1, v2

    :goto_6
    invoke-static {v1, p3}, Lkotlin/jvm/internal/k;->a(Ljava/lang/Float;F)Z

    move-result v1

    const/4 v3, 0x3

    if-nez v1, :cond_c

    invoke-virtual {p0}, LH0/p;->Y0()LU4/w;

    move-result-object v1

    new-instance v4, Ls0/f0;

    invoke-direct {v4, p0, p3, v2}, Ls0/f0;-><init>(Ls0/j0;FLB4/d;)V

    invoke-static {v1, v2, v2, v4, v3}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    :cond_c
    iget-object v1, p0, Ls0/j0;->Z:LR/c;

    if-eqz v1, :cond_d

    iget-object v1, v1, LR/c;->e:Lv0/g0;

    invoke-virtual {v1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    goto :goto_7

    :cond_d
    move-object v1, v2

    :goto_7
    invoke-static {v1, v0}, Lkotlin/jvm/internal/k;->a(Ljava/lang/Float;F)Z

    move-result v1

    if-nez v1, :cond_e

    invoke-virtual {p0}, LH0/p;->Y0()LU4/w;

    move-result-object v1

    new-instance v4, Ls0/g0;

    invoke-direct {v4, p0, v0, v2}, Ls0/g0;-><init>(Ls0/j0;FLB4/d;)V

    invoke-static {v1, v2, v2, v4, v3}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    :cond_e
    iget v1, p0, Ls0/j0;->c0:F

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-eqz v1, :cond_f

    iget v1, p0, Ls0/j0;->b0:F

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-eqz v1, :cond_f

    iput p3, p0, Ls0/j0;->c0:F

    iput v0, p0, Ls0/j0;->b0:F

    :cond_f
    new-instance p3, Ls0/h0;

    invoke-direct {p3, p2, p0, v0}, Ls0/h0;-><init>(Le1/X;Ls0/j0;F)V

    sget-object p2, Ly4/t;->I:Ly4/t;

    invoke-interface {p1, p4, p4, p2, p3}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object p1

    return-object p1
.end method
