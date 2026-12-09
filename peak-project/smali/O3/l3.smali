.class public abstract LO3/l3;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(ILv0/r;)V
    .locals 4

    sget-object v0, LH2/a;->b:LD0/g;

    const v1, -0x2c675b87

    invoke-virtual {p1, v1}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v1, p0, 0x6

    const/4 v2, 0x2

    if-nez v1, :cond_1

    invoke-virtual {p1, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    or-int/2addr v0, p0

    goto :goto_1

    :cond_1
    move v0, p0

    :goto_1
    and-int/lit8 v1, v0, 0x3

    const/4 v3, 0x1

    if-eq v1, v2, :cond_2

    move v1, v3

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    :goto_2
    and-int/2addr v0, v3

    invoke-virtual {p1, v0, v1}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_3

    sget-object v0, Lh1/n0;->h:Lv0/U0;

    invoke-virtual {p1, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LD1/c;

    invoke-interface {v1}, LD1/c;->j()F

    move-result v2

    invoke-interface {v1}, LD1/c;->L()F

    move-result v1

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v1, v3}, Ljava/lang/Math;->min(FF)F

    move-result v1

    new-instance v3, LD1/d;

    invoke-direct {v3, v2, v1}, LD1/d;-><init>(FF)V

    invoke-virtual {v0, v3}, Lv0/U0;->a(Ljava/lang/Object;)Lq/u0;

    move-result-object v0

    new-instance v1, LB4/b;

    const/16 v2, 0x8

    invoke-direct {v1, v2}, LB4/b;-><init>(I)V

    const v2, -0x587b06c7

    invoke-static {v2, v1, p1}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v1

    const/16 v2, 0x38

    invoke-static {v0, v1, p1, v2}, Lv0/b;->a(Lq/u0;LK4/e;Lv0/r;I)V

    goto :goto_3

    :cond_3
    invoke-virtual {p1}, Lv0/r;->U()V

    :goto_3
    invoke-virtual {p1}, Lv0/r;->t()Lv0/p0;

    move-result-object p1

    if-eqz p1, :cond_4

    new-instance v0, LI2/d;

    const/4 v1, 0x4

    invoke-direct {v0, p0, v1}, LI2/d;-><init>(II)V

    iput-object v0, p1, Lv0/p0;->d:LK4/e;

    :cond_4
    return-void
.end method
