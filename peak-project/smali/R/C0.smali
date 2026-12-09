.class public abstract LR/C0;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LN2/p;

.field public static final b:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, LN2/p;

    const/16 v1, 0xf

    invoke-direct {v0, v1}, LN2/p;-><init>(I)V

    sput-object v0, LR/C0;->a:LN2/p;

    sget-object v0, Lx4/e;->I:Lx4/e;

    new-instance v1, LB2/a;

    const/16 v2, 0xe

    invoke-direct {v1, v2}, LB2/a;-><init>(I)V

    invoke-static {v0, v1}, LP3/f5;->a(Lx4/e;LK4/a;)Lx4/d;

    move-result-object v0

    sput-object v0, LR/C0;->b:Ljava/lang/Object;

    return-void
.end method

.method public static final a(LR/x0;LR/u0;Ljava/lang/Comparable;Ljava/lang/Comparable;LR/z;Lv0/r;I)V
    .locals 9

    const v0, 0x33ae021d

    invoke-virtual {p5, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p6, 0x6

    if-nez v0, :cond_1

    invoke-virtual {p5, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, p6

    goto :goto_1

    :cond_1
    move v0, p6

    :goto_1
    and-int/lit8 v1, p6, 0x30

    if-nez v1, :cond_3

    invoke-virtual {p5, p1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x20

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit16 v1, p6, 0x180

    if-nez v1, :cond_6

    and-int/lit16 v1, p6, 0x200

    if-nez v1, :cond_4

    invoke-virtual {p5, p2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    goto :goto_3

    :cond_4
    invoke-virtual {p5, p2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    :goto_3
    if-eqz v1, :cond_5

    const/16 v1, 0x100

    goto :goto_4

    :cond_5
    const/16 v1, 0x80

    :goto_4
    or-int/2addr v0, v1

    :cond_6
    and-int/lit16 v1, p6, 0xc00

    if-nez v1, :cond_9

    and-int/lit16 v1, p6, 0x1000

    if-nez v1, :cond_7

    invoke-virtual {p5, p3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    goto :goto_5

    :cond_7
    invoke-virtual {p5, p3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    :goto_5
    if-eqz v1, :cond_8

    const/16 v1, 0x800

    goto :goto_6

    :cond_8
    const/16 v1, 0x400

    :goto_6
    or-int/2addr v0, v1

    :cond_9
    and-int/lit16 v1, p6, 0x6000

    if-nez v1, :cond_c

    const v1, 0x8000

    and-int/2addr v1, p6

    if-nez v1, :cond_a

    invoke-virtual {p5, p4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    goto :goto_7

    :cond_a
    invoke-virtual {p5, p4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    :goto_7
    if-eqz v1, :cond_b

    const/16 v1, 0x4000

    goto :goto_8

    :cond_b
    const/16 v1, 0x2000

    :goto_8
    or-int/2addr v0, v1

    :cond_c
    and-int/lit16 v1, v0, 0x2493

    const/16 v2, 0x2492

    const/4 v3, 0x1

    if-eq v1, v2, :cond_d

    move v1, v3

    goto :goto_9

    :cond_d
    const/4 v1, 0x0

    :goto_9
    and-int/2addr v0, v3

    invoke-virtual {p5, v0, v1}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-virtual {p0}, LR/x0;->g()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-virtual {p1, p2, p3, p4}, LR/u0;->g(Ljava/lang/Object;Ljava/lang/Object;LR/z;)V

    goto :goto_a

    :cond_e
    invoke-virtual {p1, p3, p4}, LR/u0;->h(Ljava/lang/Object;LR/z;)V

    goto :goto_a

    :cond_f
    invoke-virtual {p5}, Lv0/r;->U()V

    :goto_a
    invoke-virtual {p5}, Lv0/r;->t()Lv0/p0;

    move-result-object p5

    if-eqz p5, :cond_10

    new-instance v8, LR/y0;

    const/4 v7, 0x0

    move-object v0, v8

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move v6, p6

    invoke-direct/range {v0 .. v7}, LR/y0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;II)V

    iput-object v8, p5, Lv0/p0;->d:LK4/e;

    :cond_10
    return-void
.end method

.method public static final b(LR/x0;LR/E0;Ljava/lang/String;Lv0/r;II)LR/r0;
    .locals 6

    and-int/lit8 p5, p5, 0x2

    if-eqz p5, :cond_0

    const-string p2, "DeferredAnimation"

    :cond_0
    and-int/lit8 p5, p4, 0xe

    xor-int/lit8 p5, p5, 0x6

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x4

    if-le p5, v2, :cond_1

    invoke-virtual {p3, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    :cond_1
    and-int/lit8 v3, p4, 0x6

    if-ne v3, v2, :cond_3

    :cond_2
    move v3, v0

    goto :goto_0

    :cond_3
    move v3, v1

    :goto_0
    invoke-virtual {p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    sget-object v5, Lv0/n;->a:Lv0/U;

    if-nez v3, :cond_4

    if-ne v4, v5, :cond_5

    :cond_4
    new-instance v4, LR/r0;

    invoke-direct {v4, p0, p1, p2}, LR/r0;-><init>(LR/x0;LR/E0;Ljava/lang/String;)V

    invoke-virtual {p3, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5
    check-cast v4, LR/r0;

    if-le p5, v2, :cond_6

    invoke-virtual {p3, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8

    :cond_6
    and-int/lit8 p1, p4, 0x6

    if-ne p1, v2, :cond_7

    goto :goto_1

    :cond_7
    move v0, v1

    :cond_8
    :goto_1
    invoke-virtual {p3, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result p1

    or-int/2addr p1, v0

    invoke-virtual {p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object p2

    if-nez p1, :cond_9

    if-ne p2, v5, :cond_a

    :cond_9
    new-instance p2, LL2/n;

    const/4 p1, 0x7

    invoke-direct {p2, p0, p1, v4}, LL2/n;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {p3, p2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_a
    check-cast p2, LK4/c;

    invoke-static {v4, p2, p3}, Lv0/b;->c(Ljava/lang/Object;LK4/c;Lv0/r;)V

    invoke-virtual {p0}, LR/x0;->g()Z

    move-result p0

    if-eqz p0, :cond_b

    iget-object p0, v4, LR/r0;->b:Lv0/g0;

    invoke-virtual {p0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, LR/q0;

    if-eqz p0, :cond_b

    iget-object p1, p0, LR/q0;->K:Lkotlin/jvm/internal/l;

    iget-object p2, v4, LR/r0;->c:LR/x0;

    invoke-virtual {p2}, LR/x0;->f()LR/s0;

    move-result-object p3

    invoke-interface {p3}, LR/s0;->a()Ljava/lang/Object;

    move-result-object p3

    invoke-interface {p1, p3}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iget-object p3, p0, LR/q0;->K:Lkotlin/jvm/internal/l;

    invoke-virtual {p2}, LR/x0;->f()LR/s0;

    move-result-object p4

    invoke-interface {p4}, LR/s0;->b()Ljava/lang/Object;

    move-result-object p4

    invoke-interface {p3, p4}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    iget-object p4, p0, LR/q0;->J:Lkotlin/jvm/internal/l;

    invoke-virtual {p2}, LR/x0;->f()LR/s0;

    move-result-object p2

    invoke-interface {p4, p2}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, LR/z;

    iget-object p0, p0, LR/q0;->I:LR/u0;

    invoke-virtual {p0, p1, p3, p2}, LR/u0;->g(Ljava/lang/Object;Ljava/lang/Object;LR/z;)V

    :cond_b
    return-object v4
.end method

.method public static final c(LR/x0;Ljava/lang/Comparable;Ljava/lang/Comparable;LR/z;LR/E0;Lv0/r;I)LR/u0;
    .locals 9

    invoke-virtual {p5, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result p6

    invoke-virtual {p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lv0/n;->a:Lv0/U;

    if-nez p6, :cond_0

    if-ne v0, v1, :cond_2

    :cond_0
    invoke-static {}, Li4/b;->q()LF0/h;

    move-result-object p6

    if-eqz p6, :cond_1

    invoke-virtual {p6}, LF0/h;->e()LK4/c;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    invoke-static {p6}, Li4/b;->r(LF0/h;)LF0/h;

    move-result-object v2

    :try_start_0
    new-instance v3, LR/u0;

    iget-object v4, p4, LR/E0;->a:LK4/c;

    invoke-interface {v4, p2}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LR/r;

    invoke-virtual {v4}, LR/r;->d()V

    invoke-direct {v3, p0, p1, v4, p4}, LR/u0;-><init>(LR/x0;Ljava/lang/Object;LR/r;LR/E0;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {p6, v2, v0}, Li4/b;->t(LF0/h;LF0/h;LK4/c;)V

    invoke-virtual {p5, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v0, v3

    :cond_2
    check-cast v0, LR/u0;

    const/4 v8, 0x0

    move-object v2, p0

    move-object v3, v0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v7, p5

    invoke-static/range {v2 .. v8}, LR/C0;->a(LR/x0;LR/u0;Ljava/lang/Comparable;Ljava/lang/Comparable;LR/z;Lv0/r;I)V

    invoke-virtual {p5, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p5, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result p2

    or-int/2addr p1, p2

    invoke-virtual {p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object p2

    if-nez p1, :cond_3

    if-ne p2, v1, :cond_4

    :cond_3
    new-instance p2, LL2/n;

    const/16 p1, 0x8

    invoke-direct {p2, p0, p1, v0}, LL2/n;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {p5, p2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_4
    check-cast p2, LK4/c;

    invoke-static {v0, p2, p5}, Lv0/b;->c(Ljava/lang/Object;LK4/c;Lv0/r;)V

    return-object v0

    :catchall_0
    move-exception p0

    invoke-static {p6, v2, v0}, Li4/b;->t(LF0/h;LF0/h;LK4/c;)V

    throw p0
.end method

.method public static final d(Ljava/lang/Object;Ljava/lang/String;Lv0/r;I)LR/x0;
    .locals 4

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lv0/n;->a:Lv0/U;

    if-ne v0, v1, :cond_0

    new-instance v0, LR/x0;

    new-instance v2, LR/L;

    invoke-direct {v2, p0}, LR/L;-><init>(Ljava/lang/Object;)V

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, p1}, LR/x0;-><init>(LG0/a;LR/x0;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_0
    check-cast v0, LR/x0;

    and-int/lit8 p1, p3, 0x8

    or-int/lit8 p1, p1, 0x30

    and-int/lit8 p3, p3, 0xe

    or-int/2addr p1, p3

    invoke-virtual {v0, p0, p2, p1}, LR/x0;->a(Ljava/lang/Object;Lv0/r;I)V

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_1

    new-instance p0, LR/z0;

    const/4 p1, 0x1

    invoke-direct {p0, v0, p1}, LR/z0;-><init>(LR/x0;I)V

    invoke-virtual {p2, p0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1
    check-cast p0, LK4/c;

    invoke-static {v0, p0, p2}, Lv0/b;->c(Ljava/lang/Object;LK4/c;Lv0/r;)V

    return-object v0
.end method
