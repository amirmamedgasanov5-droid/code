.class public abstract LP3/U;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(LH0/q;Lv0/B;LD0/g;Lv0/r;I)V
    .locals 5

    sget-object v0, Lk0/j;->a:LD0/g;

    const v1, -0x2a95dc91

    invoke-virtual {p3, v1}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v1, p4, 0x6

    if-nez v1, :cond_1

    invoke-virtual {p3, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    :goto_0
    or-int/2addr v1, p4

    goto :goto_1

    :cond_1
    move v1, p4

    :goto_1
    and-int/lit8 v2, p4, 0x30

    if-nez v2, :cond_3

    invoke-virtual {p3, p1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const/16 v2, 0x20

    goto :goto_2

    :cond_2
    const/16 v2, 0x10

    :goto_2
    or-int/2addr v1, v2

    :cond_3
    and-int/lit16 v2, p4, 0x180

    if-nez v2, :cond_5

    invoke-virtual {p3, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v2, 0x100

    goto :goto_3

    :cond_4
    const/16 v2, 0x80

    :goto_3
    or-int/2addr v1, v2

    :cond_5
    and-int/lit16 v2, p4, 0xc00

    if-nez v2, :cond_7

    invoke-virtual {p3, p2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    const/16 v2, 0x800

    goto :goto_4

    :cond_6
    const/16 v2, 0x400

    :goto_4
    or-int/2addr v1, v2

    :cond_7
    and-int/lit16 v2, v1, 0x493

    const/16 v3, 0x492

    if-eq v2, v3, :cond_8

    const/4 v2, 0x1

    goto :goto_5

    :cond_8
    const/4 v2, 0x0

    :goto_5
    and-int/lit8 v3, v1, 0x1

    invoke-virtual {p3, v3, v2}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-virtual {p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    sget-object v3, Lv0/n;->a:Lv0/U;

    if-ne v2, v3, :cond_9

    sget-object v2, Lv0/U;->K:Lv0/U;

    new-instance v3, Lv0/g0;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v2}, Lv0/g0;-><init>(Ljava/lang/Object;Lv0/K0;)V

    invoke-virtual {p3, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v2, v3

    :cond_9
    check-cast v2, Lv0/Y;

    shr-int/lit8 v1, v1, 0x6

    and-int/lit8 v1, v1, 0xe

    invoke-static {v0, p3, v1}, LP3/U;->b(LD0/g;Lv0/r;I)Lm0/c;

    move-result-object v0

    invoke-virtual {p1, v0}, Lv0/B;->a(Ljava/lang/Object;)Lq/u0;

    move-result-object v1

    new-instance v3, Lm0/d;

    invoke-direct {v3, p0, v2, p2, v0}, Lm0/d;-><init>(LH0/q;Lv0/Y;LD0/g;Lm0/c;)V

    const v0, 0x1059082f

    invoke-static {v0, v3, p3}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v0

    const/16 v2, 0x38

    invoke-static {v1, v0, p3, v2}, Lv0/b;->a(Lq/u0;LK4/e;Lv0/r;I)V

    goto :goto_6

    :cond_a
    invoke-virtual {p3}, Lv0/r;->U()V

    :goto_6
    invoke-virtual {p3}, Lv0/r;->t()Lv0/p0;

    move-result-object p3

    if-eqz p3, :cond_b

    new-instance v0, LD0/d;

    invoke-direct {v0, p0, p1, p2, p4}, LD0/d;-><init>(LH0/q;Lv0/B;LD0/g;I)V

    iput-object v0, p3, Lv0/p0;->d:LK4/e;

    :cond_b
    return-void
.end method

.method public static final b(LD0/g;Lv0/r;I)Lm0/c;
    .locals 2

    and-int/lit8 v0, p2, 0xe

    xor-int/lit8 v0, v0, 0x6

    const/4 v1, 0x4

    if-le v0, v1, :cond_0

    invoke-virtual {p1, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    and-int/lit8 p2, p2, 0x6

    if-ne p2, v1, :cond_2

    :cond_1
    const/4 p2, 0x1

    goto :goto_0

    :cond_2
    const/4 p2, 0x0

    :goto_0
    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lv0/n;->a:Lv0/U;

    if-nez p2, :cond_3

    if-ne v0, v1, :cond_4

    :cond_3
    new-instance v0, Lm0/c;

    invoke-direct {v0, p0}, Lm0/c;-><init>(LD0/g;)V

    invoke-virtual {p1, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_4
    check-cast v0, Lm0/c;

    invoke-virtual {p1, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result p0

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object p2

    if-nez p0, :cond_5

    if-ne p2, v1, :cond_6

    :cond_5
    new-instance p2, Lf0/a;

    const/4 p0, 0x6

    invoke-direct {p2, p0, v0}, Lf0/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p1, p2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_6
    check-cast p2, LK4/c;

    invoke-static {v0, p2, p1}, Lv0/b;->c(Ljava/lang/Object;LK4/c;Lv0/r;)V

    return-object v0
.end method
