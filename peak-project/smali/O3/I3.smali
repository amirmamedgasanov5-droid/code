.class public abstract LO3/I3;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(ILH0/q;LK4/c;Lv0/r;)V
    .locals 4

    const v0, -0x3799f46e

    invoke-virtual {p3, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p0, 0x6

    if-nez v0, :cond_1

    invoke-virtual {p3, p1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, p0

    goto :goto_1

    :cond_1
    move v0, p0

    :goto_1
    and-int/lit8 v1, p0, 0x30

    if-nez v1, :cond_3

    invoke-virtual {p3, p2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x20

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit8 v1, v0, 0x13

    const/16 v2, 0x12

    const/4 v3, 0x1

    if-eq v1, v2, :cond_4

    move v1, v3

    goto :goto_3

    :cond_4
    const/4 v1, 0x0

    :goto_3
    and-int/2addr v0, v3

    invoke-virtual {p3, v0, v1}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static {p1, p2}, Landroidx/compose/ui/draw/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v0

    invoke-static {v0, p3}, LY/c;->d(LH0/q;Lv0/r;)V

    goto :goto_4

    :cond_5
    invoke-virtual {p3}, Lv0/r;->U()V

    :goto_4
    invoke-virtual {p3}, Lv0/r;->t()Lv0/p0;

    move-result-object p3

    if-eqz p3, :cond_6

    new-instance v0, LT/A;

    invoke-direct {v0, p1, p2, p0}, LT/A;-><init>(LH0/q;LK4/c;I)V

    iput-object v0, p3, Lv0/p0;->d:LK4/e;

    :cond_6
    return-void
.end method
