.class public abstract LP3/y0;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(JLr1/N;LD0/g;Lv0/r;I)V
    .locals 7

    const v0, -0x2aaf331b

    invoke-virtual {p4, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p5, 0x6

    if-nez v0, :cond_1

    invoke-virtual {p4, p0, p1}, Lv0/r;->e(J)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, p5

    goto :goto_1

    :cond_1
    move v0, p5

    :goto_1
    and-int/lit8 v1, p5, 0x30

    if-nez v1, :cond_3

    invoke-virtual {p4, p2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x20

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit16 v1, p5, 0x180

    if-nez v1, :cond_5

    invoke-virtual {p4, p3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/16 v1, 0x100

    goto :goto_3

    :cond_4
    const/16 v1, 0x80

    :goto_3
    or-int/2addr v0, v1

    :cond_5
    and-int/lit16 v1, v0, 0x93

    const/16 v2, 0x92

    if-ne v1, v2, :cond_7

    invoke-virtual {p4}, Lv0/r;->D()Z

    move-result v1

    if-nez v1, :cond_6

    goto :goto_4

    :cond_6
    invoke-virtual {p4}, Lv0/r;->U()V

    goto :goto_5

    :cond_7
    :goto_4
    sget-object v1, Ls0/e0;->a:Lv0/B;

    invoke-virtual {p4, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lr1/N;

    invoke-virtual {v2, p2}, Lr1/N;->d(Lr1/N;)Lr1/N;

    move-result-object v2

    sget-object v3, Ls0/m;->a:Lv0/B;

    new-instance v4, LO0/u;

    invoke-direct {v4, p0, p1}, LO0/u;-><init>(J)V

    invoke-virtual {v3, v4}, Lv0/B;->a(Ljava/lang/Object;)Lq/u0;

    move-result-object v3

    invoke-virtual {v1, v2}, Lv0/B;->a(Ljava/lang/Object;)Lq/u0;

    move-result-object v1

    filled-new-array {v3, v1}, [Lq/u0;

    move-result-object v1

    shr-int/lit8 v0, v0, 0x3

    and-int/lit8 v0, v0, 0x70

    const/16 v2, 0x8

    or-int/2addr v0, v2

    invoke-static {v1, p3, p4, v0}, Lv0/b;->b([Lq/u0;LD0/g;Lv0/r;I)V

    :goto_5
    invoke-virtual {p4}, Lv0/r;->t()Lv0/p0;

    move-result-object p4

    if-eqz p4, :cond_8

    new-instance v6, Lt0/f;

    move-object v0, v6

    move-wide v1, p0

    move-object v3, p2

    move-object v4, p3

    move v5, p5

    invoke-direct/range {v0 .. v5}, Lt0/f;-><init>(JLr1/N;LD0/g;I)V

    iput-object v6, p4, Lv0/p0;->d:LK4/e;

    :cond_8
    return-void
.end method
