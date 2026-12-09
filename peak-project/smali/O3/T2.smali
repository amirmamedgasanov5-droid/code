.class public abstract LO3/T2;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(LH0/q;IJLv0/r;II)LH0/q;
    .locals 7

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 p6, p6, 0x2

    if-eqz p6, :cond_0

    const-wide/16 p2, 0x23

    :cond_0
    move-wide v2, p2

    invoke-virtual {p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object p2

    sget-object p3, Lv0/n;->a:Lv0/U;

    if-ne p2, p3, :cond_1

    const/4 p2, 0x0

    invoke-static {p2}, LR/d;->a(F)LR/c;

    move-result-object p2

    invoke-virtual {p4, p2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1
    check-cast p2, LR/c;

    sget-object p6, Lx4/n;->a:Lx4/n;

    and-int/lit8 v0, p5, 0x70

    xor-int/lit8 v0, v0, 0x30

    const/4 v1, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x20

    if-le v0, v5, :cond_2

    invoke-virtual {p4, p1}, Lv0/r;->d(I)Z

    move-result v0

    if-nez v0, :cond_3

    :cond_2
    and-int/lit8 v0, p5, 0x30

    if-ne v0, v5, :cond_4

    :cond_3
    move v0, v4

    goto :goto_0

    :cond_4
    move v0, v1

    :goto_0
    and-int/lit16 v5, p5, 0x380

    xor-int/lit16 v5, v5, 0x180

    const/16 v6, 0x100

    if-le v5, v6, :cond_5

    invoke-virtual {p4, v2, v3}, Lv0/r;->e(J)Z

    move-result v5

    if-nez v5, :cond_6

    :cond_5
    and-int/lit16 p5, p5, 0x180

    if-ne p5, v6, :cond_7

    :cond_6
    move v1, v4

    :cond_7
    or-int p5, v0, v1

    invoke-virtual {p4, p2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    or-int/2addr p5, v0

    invoke-virtual {p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-nez p5, :cond_8

    if-ne v0, p3, :cond_9

    :cond_8
    new-instance p5, LL2/t;

    const/4 v5, 0x0

    move-object v0, p5

    move v1, p1

    move-object v4, p2

    invoke-direct/range {v0 .. v5}, LL2/t;-><init>(IJLR/c;LB4/d;)V

    invoke-virtual {p4, p5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_9
    check-cast v0, LK4/e;

    invoke-static {v0, p6, p4}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-virtual {p4, p2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object p5

    if-nez p1, :cond_a

    if-ne p5, p3, :cond_b

    :cond_a
    new-instance p5, LL2/s;

    const/4 p1, 0x0

    invoke-direct {p5, p2, p1}, LL2/s;-><init>(LR/c;I)V

    invoke-virtual {p4, p5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_b
    check-cast p5, LK4/c;

    invoke-static {p0, p5}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object p0

    return-object p0
.end method
