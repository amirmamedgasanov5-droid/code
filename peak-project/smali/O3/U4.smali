.class public abstract LO3/U4;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static a:LN3/s;


# direct methods
.method public static final a(LH0/q;LD0/g;Lv0/r;I)V
    .locals 3

    const v0, 0x7b14daa1

    invoke-virtual {p2, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p3, 0x6

    if-nez v0, :cond_1

    invoke-virtual {p2, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, p3

    goto :goto_1

    :cond_1
    move v0, p3

    :goto_1
    and-int/lit8 v1, p3, 0x30

    if-nez v1, :cond_3

    invoke-virtual {p2, p1}, Lv0/r;->h(Ljava/lang/Object;)Z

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

    if-eq v1, v2, :cond_4

    const/4 v1, 0x1

    goto :goto_3

    :cond_4
    const/4 v1, 0x0

    :goto_3
    and-int/lit8 v2, v0, 0x1

    invoke-virtual {p2, v2, v1}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_5

    and-int/lit8 v1, v0, 0xe

    or-int/lit8 v1, v1, 0x30

    shl-int/lit8 v0, v0, 0x3

    and-int/lit16 v0, v0, 0x380

    or-int/2addr v0, v1

    invoke-static {p0, p1, p2, v0}, LO3/U4;->b(LH0/q;LD0/g;Lv0/r;I)V

    goto :goto_4

    :cond_5
    invoke-virtual {p2}, Lv0/r;->U()V

    :goto_4
    invoke-virtual {p2}, Lv0/r;->t()Lv0/p0;

    move-result-object p2

    if-eqz p2, :cond_6

    new-instance v0, Lk0/h;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p3, v1}, Lk0/h;-><init>(LH0/q;LD0/g;II)V

    iput-object v0, p2, Lv0/p0;->d:LK4/e;

    :cond_6
    return-void
.end method

.method public static final b(LH0/q;LD0/g;Lv0/r;I)V
    .locals 6

    const v0, 0x2e032b74

    invoke-virtual {p2, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p3, 0x6

    if-nez v0, :cond_1

    invoke-virtual {p2, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, p3

    goto :goto_1

    :cond_1
    move v0, p3

    :goto_1
    and-int/lit8 v1, p3, 0x30

    const/4 v2, 0x0

    if-nez v1, :cond_3

    invoke-virtual {p2, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x20

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit16 v1, p3, 0x180

    if-nez v1, :cond_5

    invoke-virtual {p2, p1}, Lv0/r;->h(Ljava/lang/Object;)Z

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

    const/4 v3, 0x1

    const/16 v4, 0x92

    const/4 v5, 0x0

    if-eq v1, v4, :cond_6

    move v1, v3

    goto :goto_4

    :cond_6
    move v1, v5

    :goto_4
    and-int/2addr v0, v3

    invoke-virtual {p2, v0, v1}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lv0/n;->a:Lv0/U;

    if-ne v0, v1, :cond_7

    sget-object v0, Lv0/U;->K:Lv0/U;

    new-instance v3, Lv0/g0;

    invoke-direct {v3, v2, v0}, Lv0/g0;-><init>(Ljava/lang/Object;Lv0/K0;)V

    invoke-virtual {p2, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v0, v3

    :cond_7
    check-cast v0, Lv0/Y;

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_8

    new-instance v2, LX2/M0;

    const/16 v1, 0x8

    invoke-direct {v2, v0, v1}, LX2/M0;-><init>(Lv0/Y;I)V

    invoke-virtual {p2, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_8
    check-cast v2, LK4/a;

    invoke-static {v2, p2, v5}, LO3/U4;->c(LK4/a;Lv0/r;I)Lk0/g;

    move-result-object v1

    sget-object v2, Lm0/g;->b:Lv0/B;

    invoke-virtual {v2, v1}, Lv0/B;->a(Ljava/lang/Object;)Lq/u0;

    move-result-object v1

    new-instance v2, LX2/U0;

    const/4 v3, 0x1

    invoke-direct {v2, p0, v0, p1, v3}, LX2/U0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v0, -0x115affcc

    invoke-static {v0, v2, p2}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v0

    const/16 v2, 0x38

    invoke-static {v1, v0, p2, v2}, Lv0/b;->a(Lq/u0;LK4/e;Lv0/r;I)V

    goto :goto_5

    :cond_9
    invoke-virtual {p2}, Lv0/r;->U()V

    :goto_5
    invoke-virtual {p2}, Lv0/r;->t()Lv0/p0;

    move-result-object p2

    if-eqz p2, :cond_a

    new-instance v0, Lk0/h;

    const/4 v1, 0x1

    invoke-direct {v0, p0, p1, p3, v1}, Lk0/h;-><init>(LH0/q;LD0/g;II)V

    iput-object v0, p2, Lv0/p0;->d:LK4/e;

    :cond_a
    return-void
.end method

.method public static final c(LK4/a;Lv0/r;I)Lk0/g;
    .locals 3

    sget-object p2, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->f:Lv0/U0;

    invoke-virtual {p1, p2}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/View;

    invoke-virtual {p1, p2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lv0/n;->a:Lv0/U;

    if-nez v0, :cond_0

    if-ne v1, v2, :cond_1

    :cond_0
    new-instance v1, Lk0/g;

    const/4 v0, 0x0

    invoke-direct {v1, p2, v0, p0}, Lk0/g;-><init>(Landroid/view/View;LK4/c;LK4/a;)V

    invoke-virtual {p1, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1
    check-cast v1, Lk0/g;

    invoke-virtual {p1, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result p0

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object p2

    if-nez p0, :cond_2

    if-ne p2, v2, :cond_3

    :cond_2
    new-instance p2, Lk0/a;

    const/4 p0, 0x3

    invoke-direct {p2, v1, p0}, Lk0/a;-><init>(Lk0/g;I)V

    invoke-virtual {p1, p2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3
    check-cast p2, LK4/c;

    invoke-static {v1, p2, p1}, Lv0/b;->c(Ljava/lang/Object;LK4/c;Lv0/r;)V

    return-object v1
.end method
