.class public abstract LO3/S2;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(ILv0/r;)V
    .locals 8

    sget-object v0, LH2/a;->a:LD0/g;

    const v1, -0x38199653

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

    move-result-object v0

    check-cast v0, LD1/c;

    sget-object v1, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    new-instance v2, LL2/r;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v0}, LL2/r;-><init>(ILjava/lang/Object;)V

    const v0, 0x1b616083

    invoke-static {v0, v2, p1}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v4

    const/4 v2, 0x0

    const/16 v6, 0xc06

    const/4 v7, 0x6

    move-object v5, p1

    invoke-static/range {v1 .. v7}, LY/c;->a(LH0/q;LH0/d;ZLD0/g;Lv0/r;II)V

    goto :goto_3

    :cond_3
    invoke-virtual {p1}, Lv0/r;->U()V

    :goto_3
    invoke-virtual {p1}, Lv0/r;->t()Lv0/p0;

    move-result-object p1

    if-eqz p1, :cond_4

    new-instance v0, LI2/d;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1}, LI2/d;-><init>(II)V

    iput-object v0, p1, Lv0/p0;->d:LK4/e;

    :cond_4
    return-void
.end method
