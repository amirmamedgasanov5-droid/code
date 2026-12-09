.class public final Lv0/b;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Ljava/lang/Object;

.field public static final b:Lv0/H;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lv0/b;->a:Ljava/lang/Object;

    new-instance v0, Lv0/H;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lv0/b;->b:Lv0/H;

    return-void
.end method

.method public static final A(LO/x;)I
    .locals 10

    iget v0, p0, LO/x;->b:I

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, LO/x;->b(I)I

    move-result v1

    :cond_0
    iget v2, p0, LO/x;->b:I

    if-eqz v2, :cond_2

    invoke-virtual {p0, v0}, LO/x;->b(I)I

    move-result v2

    if-ne v2, v1, :cond_2

    invoke-virtual {p0}, LO/x;->c()I

    move-result v2

    invoke-virtual {p0, v0, v2}, LO/x;->e(II)V

    iget v2, p0, LO/x;->b:I

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {p0, v2}, LO/x;->d(I)V

    iget v2, p0, LO/x;->b:I

    ushr-int/lit8 v3, v2, 0x1

    move v4, v0

    :goto_0
    if-ge v4, v3, :cond_0

    invoke-virtual {p0, v4}, LO/x;->b(I)I

    move-result v5

    add-int/lit8 v6, v4, 0x1

    mul-int/lit8 v6, v6, 0x2

    add-int/lit8 v7, v6, -0x1

    invoke-virtual {p0, v7}, LO/x;->b(I)I

    move-result v8

    if-ge v6, v2, :cond_1

    invoke-virtual {p0, v6}, LO/x;->b(I)I

    move-result v9

    if-le v9, v8, :cond_1

    if-le v9, v5, :cond_0

    invoke-virtual {p0, v4, v9}, LO/x;->e(II)V

    invoke-virtual {p0, v6, v5}, LO/x;->e(II)V

    move v4, v6

    goto :goto_0

    :cond_1
    if-le v8, v5, :cond_0

    invoke-virtual {p0, v4, v8}, LO/x;->e(II)V

    invoke-virtual {p0, v7, v5}, LO/x;->e(II)V

    move v4, v7

    goto :goto_0

    :cond_2
    return v1
.end method

.method public static final B(I)I
    .locals 3

    const v0, 0x12492492

    and-int/2addr v0, p0

    const v1, 0x24924924

    and-int/2addr v1, p0

    const v2, -0x36db6db7

    and-int/2addr p0, v2

    shr-int/lit8 v2, v1, 0x1

    or-int/2addr v2, v0

    or-int/2addr p0, v2

    shl-int/lit8 v0, v0, 0x1

    and-int/2addr v0, v1

    or-int/2addr p0, v0

    return p0
.end method

.method public static final C([Lq/u0;Lv0/l0;Lv0/l0;)LD0/k;
    .locals 6

    sget-object v0, LD0/k;->L:LD0/k;

    new-instance v1, LD0/j;

    invoke-direct {v1, v0}, LD0/j;-><init>(LD0/k;)V

    array-length v0, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_2

    aget-object v3, p0, v2

    iget-object v4, v3, Lq/u0;->d:Ljava/lang/Object;

    check-cast v4, Lv0/o0;

    iget-boolean v5, v3, Lq/u0;->c:Z

    if-nez v5, :cond_0

    invoke-interface {p1, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    :cond_0
    invoke-interface {p2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lv0/W0;

    invoke-virtual {v4, v3, v5}, Lv0/o0;->c(Lq/u0;Lv0/W0;)Lv0/W0;

    move-result-object v3

    invoke-virtual {v1, v4, v3}, LD0/j;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {v1}, LD0/j;->a()LD0/k;

    move-result-object p0

    return-object p0
.end method

.method public static final a(Lq/u0;LK4/e;Lv0/r;I)V
    .locals 10

    const v0, -0x8ed3d8b

    invoke-virtual {p2, v0}, Lv0/r;->b0(I)Lv0/r;

    invoke-virtual {p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v0

    sget-object v1, Lv0/s;->b:Lv0/a0;

    const/16 v2, 0xc9

    invoke-virtual {p2, v2, v1}, Lv0/r;->X(ILv0/a0;)V

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lv0/n;->a:Lv0/U;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    move-object v1, v3

    goto :goto_0

    :cond_0
    const-string v2, "null cannot be cast to non-null type androidx.compose.runtime.ValueHolder<kotlin.Any?>"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lv0/W0;

    :goto_0
    iget-object v2, p0, Lq/u0;->d:Ljava/lang/Object;

    check-cast v2, Lv0/o0;

    invoke-virtual {v2, p0, v1}, Lv0/o0;->c(Lq/u0;Lv0/W0;)Lv0/W0;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p2, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1
    iget-boolean v5, p2, Lv0/r;->S:Z

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v5, :cond_5

    iget-boolean v1, p0, Lq/u0;->c:Z

    if-nez v1, :cond_2

    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    :cond_2
    check-cast v0, LD0/k;

    invoke-virtual {v0, v2, v4}, LD0/k;->b(Lv0/o0;Lv0/W0;)LD0/k;

    move-result-object v0

    :cond_3
    iput-boolean v6, p2, Lv0/r;->J:Z

    :cond_4
    move v1, v7

    goto :goto_4

    :cond_5
    iget-object v5, p2, Lv0/r;->G:Lv0/B0;

    iget v8, v5, Lv0/B0;->g:I

    iget-object v9, v5, Lv0/B0;->b:[I

    invoke-virtual {v5, v9, v8}, Lv0/B0;->b([II)Ljava/lang/Object;

    move-result-object v5

    const-string v8, "null cannot be cast to non-null type androidx.compose.runtime.PersistentCompositionLocalMap"

    invoke-static {v5, v8}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Lv0/l0;

    invoke-virtual {p2}, Lv0/r;->D()Z

    move-result v8

    if-eqz v8, :cond_6

    if-nez v1, :cond_7

    :cond_6
    iget-boolean v8, p0, Lq/u0;->c:Z

    if-nez v8, :cond_a

    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_7

    goto :goto_2

    :cond_7
    if-eqz v1, :cond_8

    iget-boolean v1, p2, Lv0/r;->w:Z

    if-nez v1, :cond_8

    goto :goto_1

    :cond_8
    iget-boolean v1, p2, Lv0/r;->w:Z

    if-eqz v1, :cond_9

    goto :goto_3

    :cond_9
    :goto_1
    move-object v0, v5

    goto :goto_3

    :cond_a
    :goto_2
    check-cast v0, LD0/k;

    invoke-virtual {v0, v2, v4}, LD0/k;->b(Lv0/o0;Lv0/W0;)LD0/k;

    move-result-object v0

    :goto_3
    iget-boolean v1, p2, Lv0/r;->y:Z

    if-nez v1, :cond_b

    if-eq v5, v0, :cond_4

    :cond_b
    move v1, v6

    :goto_4
    if-eqz v1, :cond_c

    iget-boolean v2, p2, Lv0/r;->S:Z

    if-nez v2, :cond_c

    invoke-virtual {p2, v0}, Lv0/r;->M(Lv0/l0;)V

    :cond_c
    iget-boolean v2, p2, Lv0/r;->w:Z

    iget-object v4, p2, Lv0/r;->x:Lg1/v;

    invoke-virtual {v4, v2}, Lg1/v;->c(I)V

    iput-boolean v1, p2, Lv0/r;->w:Z

    iput-object v0, p2, Lv0/r;->K:Lv0/l0;

    sget-object v1, Lv0/s;->c:Lv0/a0;

    const/16 v2, 0xca

    invoke-virtual {p2, v1, v2, v0, v7}, Lv0/r;->V(Ljava/lang/Object;ILjava/lang/Object;I)V

    shr-int/lit8 v0, p3, 0x3

    and-int/lit8 v0, v0, 0xe

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, p2, v0}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p2, v7}, Lv0/r;->p(Z)V

    invoke-virtual {p2, v7}, Lv0/r;->p(Z)V

    invoke-virtual {v4}, Lg1/v;->b()I

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_5

    :cond_d
    move v6, v7

    :goto_5
    iput-boolean v6, p2, Lv0/r;->w:Z

    iput-object v3, p2, Lv0/r;->K:Lv0/l0;

    invoke-virtual {p2}, Lv0/r;->t()Lv0/p0;

    move-result-object p2

    if-eqz p2, :cond_e

    new-instance v0, LD0/e;

    const/16 v1, 0x11

    invoke-direct {v0, p0, p1, p3, v1}, LD0/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;II)V

    iput-object v0, p2, Lv0/p0;->d:LK4/e;

    :cond_e
    return-void
.end method

.method public static final b([Lq/u0;LD0/g;Lv0/r;I)V
    .locals 7

    const v0, 0x18bf8a0a

    invoke-virtual {p2, v0}, Lv0/r;->b0(I)Lv0/r;

    invoke-virtual {p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v0

    sget-object v1, Lv0/s;->b:Lv0/a0;

    const/16 v2, 0xc9

    invoke-virtual {p2, v2, v1}, Lv0/r;->X(ILv0/a0;)V

    iget-boolean v1, p2, Lv0/r;->S:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    sget-object v1, LD0/k;->L:LD0/k;

    invoke-static {p0, v0, v1}, Lv0/b;->C([Lq/u0;Lv0/l0;Lv0/l0;)LD0/k;

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Lv0/r;->j0(Lv0/l0;LD0/k;)LD0/k;

    move-result-object v0

    iput-boolean v2, p2, Lv0/r;->J:Z

    :cond_0
    :goto_0
    move v1, v3

    goto :goto_2

    :cond_1
    iget-object v1, p2, Lv0/r;->G:Lv0/B0;

    iget v4, v1, Lv0/B0;->g:I

    invoke-virtual {v1, v4, v3}, Lv0/B0;->h(II)Ljava/lang/Object;

    move-result-object v1

    const-string v4, "null cannot be cast to non-null type androidx.compose.runtime.PersistentCompositionLocalMap"

    invoke-static {v1, v4}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lv0/l0;

    iget-object v5, p2, Lv0/r;->G:Lv0/B0;

    iget v6, v5, Lv0/B0;->g:I

    invoke-virtual {v5, v6, v2}, Lv0/B0;->h(II)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5, v4}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Lv0/l0;

    invoke-static {p0, v0, v5}, Lv0/b;->C([Lq/u0;Lv0/l0;Lv0/l0;)LD0/k;

    move-result-object v4

    invoke-virtual {p2}, Lv0/r;->D()Z

    move-result v6

    if-eqz v6, :cond_3

    iget-boolean v6, p2, Lv0/r;->y:Z

    if-nez v6, :cond_3

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    goto :goto_1

    :cond_2
    iget v0, p2, Lv0/r;->l:I

    iget-object v4, p2, Lv0/r;->G:Lv0/B0;

    invoke-virtual {v4}, Lv0/B0;->s()I

    move-result v4

    add-int/2addr v4, v0

    iput v4, p2, Lv0/r;->l:I

    move-object v0, v1

    goto :goto_0

    :cond_3
    :goto_1
    invoke-virtual {p2, v0, v4}, Lv0/r;->j0(Lv0/l0;LD0/k;)LD0/k;

    move-result-object v0

    iget-boolean v4, p2, Lv0/r;->y:Z

    if-nez v4, :cond_4

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    :cond_4
    move v1, v2

    :goto_2
    if-eqz v1, :cond_5

    iget-boolean v4, p2, Lv0/r;->S:Z

    if-nez v4, :cond_5

    invoke-virtual {p2, v0}, Lv0/r;->M(Lv0/l0;)V

    :cond_5
    iget-boolean v4, p2, Lv0/r;->w:Z

    iget-object v5, p2, Lv0/r;->x:Lg1/v;

    invoke-virtual {v5, v4}, Lg1/v;->c(I)V

    iput-boolean v1, p2, Lv0/r;->w:Z

    iput-object v0, p2, Lv0/r;->K:Lv0/l0;

    sget-object v1, Lv0/s;->c:Lv0/a0;

    const/16 v4, 0xca

    invoke-virtual {p2, v1, v4, v0, v3}, Lv0/r;->V(Ljava/lang/Object;ILjava/lang/Object;I)V

    shr-int/lit8 v0, p3, 0x3

    and-int/lit8 v0, v0, 0xe

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, LD0/g;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p2, v3}, Lv0/r;->p(Z)V

    invoke-virtual {p2, v3}, Lv0/r;->p(Z)V

    invoke-virtual {v5}, Lg1/v;->b()I

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_3

    :cond_6
    move v2, v3

    :goto_3
    iput-boolean v2, p2, Lv0/r;->w:Z

    const/4 v0, 0x0

    iput-object v0, p2, Lv0/r;->K:Lv0/l0;

    invoke-virtual {p2}, Lv0/r;->t()Lv0/p0;

    move-result-object p2

    if-eqz p2, :cond_7

    new-instance v0, LD0/e;

    const/16 v1, 0x12

    invoke-direct {v0, p0, p1, p3, v1}, LD0/e;-><init>(Ljava/lang/Object;LD0/g;II)V

    iput-object v0, p2, Lv0/p0;->d:LK4/e;

    :cond_7
    return-void
.end method

.method public static final c(Ljava/lang/Object;LK4/c;Lv0/r;)V
    .locals 1

    invoke-virtual {p2, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result p0

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-nez p0, :cond_0

    sget-object p0, Lv0/n;->a:Lv0/U;

    if-ne v0, p0, :cond_1

    :cond_0
    new-instance v0, Lv0/F;

    invoke-direct {v0, p1}, Lv0/F;-><init>(LK4/c;)V

    invoke-virtual {p2, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1
    check-cast v0, Lv0/F;

    return-void
.end method

.method public static final d(Ljava/lang/Object;Ljava/lang/Object;LK4/c;Lv0/r;)V
    .locals 0

    invoke-virtual {p3, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result p0

    invoke-virtual {p3, p1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result p1

    or-int/2addr p0, p1

    invoke-virtual {p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object p1

    if-nez p0, :cond_0

    sget-object p0, Lv0/n;->a:Lv0/U;

    if-ne p1, p0, :cond_1

    :cond_0
    new-instance p1, Lv0/F;

    invoke-direct {p1, p2}, Lv0/F;-><init>(LK4/c;)V

    invoke-virtual {p3, p1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1
    check-cast p1, Lv0/F;

    return-void
.end method

.method public static final e(LK4/e;Ljava/lang/Object;Lv0/r;)V
    .locals 2

    iget-object v0, p2, Lv0/r;->R:LB4/i;

    invoke-virtual {p2, p1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez p1, :cond_0

    sget-object p1, Lv0/n;->a:Lv0/U;

    if-ne v1, p1, :cond_1

    :cond_0
    new-instance v1, Lv0/S;

    invoke-direct {v1, v0, p0}, Lv0/S;-><init>(LB4/i;LK4/e;)V

    invoke-virtual {p2, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1
    check-cast v1, Lv0/S;

    return-void
.end method

.method public static final f(Ljava/lang/Object;Ljava/lang/Object;LK4/e;Lv0/r;)V
    .locals 1

    iget-object v0, p3, Lv0/r;->R:LB4/i;

    invoke-virtual {p3, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result p0

    invoke-virtual {p3, p1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result p1

    or-int/2addr p0, p1

    invoke-virtual {p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object p1

    if-nez p0, :cond_0

    sget-object p0, Lv0/n;->a:Lv0/U;

    if-ne p1, p0, :cond_1

    :cond_0
    new-instance p1, Lv0/S;

    invoke-direct {p1, v0, p2}, Lv0/S;-><init>(LB4/i;LK4/e;)V

    invoke-virtual {p3, p1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1
    check-cast p1, Lv0/S;

    return-void
.end method

.method public static final g(LK4/a;Lv0/r;)V
    .locals 1

    iget-object p1, p1, Lv0/r;->M:Lw0/b;

    iget-object p1, p1, Lw0/b;->b:Lw0/a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lw0/B;->c:Lw0/B;

    iget-object p1, p1, Lw0/a;->a:Lw0/L;

    invoke-virtual {p1, v0}, Lw0/L;->e(Lw0/J;)V

    const/4 v0, 0x0

    invoke-static {p1, v0, p0}, LP3/W4;->a(Lw0/L;ILjava/lang/Object;)V

    return-void
.end method

.method public static final h(LO/x;I)V
    .locals 3

    iget v0, p0, LO/x;->b:I

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, LO/x;->b(I)I

    move-result v0

    if-eq v0, p1, :cond_0

    iget v0, p0, LO/x;->b:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, LO/x;->b(I)I

    move-result v0

    if-ne v0, p1, :cond_1

    :cond_0
    return-void

    :cond_1
    iget v0, p0, LO/x;->b:I

    invoke-virtual {p0, p1}, LO/x;->a(I)V

    :goto_0
    if-lez v0, :cond_2

    add-int/lit8 v1, v0, 0x1

    ushr-int/lit8 v1, v1, 0x1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p0, v1}, LO/x;->b(I)I

    move-result v2

    if-le p1, v2, :cond_2

    invoke-virtual {p0, v0, v2}, LO/x;->e(II)V

    move v0, v1

    goto :goto_0

    :cond_2
    invoke-virtual {p0, v0, p1}, LO/x;->e(II)V

    return-void
.end method

.method public static i(Lv0/F0;Ljava/util/List;Lv0/x;)V
    .locals 5

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_3

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lv0/a;

    invoke-virtual {p0, v2}, Lv0/F0;->c(Lv0/a;)I

    move-result v2

    invoke-virtual {p0, v2}, Lv0/F0;->r(I)I

    move-result v3

    iget-object v4, p0, Lv0/F0;->b:[I

    invoke-virtual {p0, v4, v3}, Lv0/F0;->M([II)I

    move-result v3

    iget-object v4, p0, Lv0/F0;->b:[I

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {p0, v2}, Lv0/F0;->r(I)I

    move-result v2

    invoke-virtual {p0, v4, v2}, Lv0/F0;->g([II)I

    move-result v2

    if-ge v3, v2, :cond_0

    invoke-virtual {p0, v3}, Lv0/F0;->h(I)I

    move-result v2

    iget-object v3, p0, Lv0/F0;->c:[Ljava/lang/Object;

    aget-object v2, v3, v2

    goto :goto_1

    :cond_0
    sget-object v2, Lv0/n;->a:Lv0/U;

    :goto_1
    instance-of v3, v2, Lv0/p0;

    if-eqz v3, :cond_1

    check-cast v2, Lv0/p0;

    goto :goto_2

    :cond_1
    const/4 v2, 0x0

    :goto_2
    if-eqz v2, :cond_2

    iput-object p2, v2, Lv0/p0;->a:Lv0/x;

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method public static final j(LX4/A;Lv0/r;)Lv0/Y;
    .locals 7

    sget-object v0, LB4/j;->I:LB4/j;

    invoke-virtual {p0}, LX4/A;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {p1, p0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    or-int/2addr v2, v3

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    sget-object v4, Lv0/n;->a:Lv0/U;

    const/4 v5, 0x0

    if-nez v2, :cond_0

    if-ne v3, v4, :cond_1

    :cond_0
    new-instance v3, Lv0/Q0;

    invoke-direct {v3, v0, p0, v5}, Lv0/Q0;-><init>(LB4/i;LX4/N;LB4/d;)V

    invoke-virtual {p1, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1
    check-cast v3, LK4/e;

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v4, :cond_2

    invoke-static {v1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v2

    invoke-virtual {p1, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2
    check-cast v2, Lv0/Y;

    invoke-virtual {p1, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v1, :cond_3

    if-ne v6, v4, :cond_4

    :cond_3
    new-instance v6, Lv0/N0;

    invoke-direct {v6, v3, v2, v5}, Lv0/N0;-><init>(LK4/e;Lv0/Y;LB4/d;)V

    invoke-virtual {p1, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_4
    check-cast v6, LK4/e;

    invoke-static {p0, v0, v6, p1}, Lv0/b;->f(Ljava/lang/Object;Ljava/lang/Object;LK4/e;Lv0/r;)V

    return-object v2
.end method

.method public static final k(Lv0/r;)LU4/w;
    .locals 1

    iget-object p0, p0, Lv0/r;->R:LB4/i;

    new-instance v0, Lv0/A0;

    invoke-direct {v0, p0}, Lv0/A0;-><init>(LB4/i;)V

    return-object v0
.end method

.method public static final l()Lx0/b;
    .locals 3

    sget-object v0, Lv0/L0;->b:LB/d;

    invoke-virtual {v0}, LB/d;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lx0/b;

    if-nez v1, :cond_0

    new-instance v1, Lx0/b;

    const/4 v2, 0x0

    new-array v2, v2, [LF0/x;

    invoke-direct {v1, v2}, Lx0/b;-><init>([Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, LB/d;->B(Ljava/lang/Object;)V

    :cond_0
    return-object v1
.end method

.method public static final m(LK4/a;)Lv0/E;
    .locals 2

    sget-object v0, Lv0/L0;->a:LB/d;

    new-instance v0, Lv0/E;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lv0/E;-><init>(LK4/a;Lv0/U;)V

    return-object v0
.end method

.method public static final n(Lv0/r;)I
    .locals 2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-wide v0, p0, Lv0/r;->T:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result p0

    return p0
.end method

.method public static final o(Lv0/r;)J
    .locals 2

    iget-wide v0, p0, Lv0/r;->T:J

    return-wide v0
.end method

.method public static final p(LB4/i;)Lv0/V;
    .locals 1

    sget-object v0, Lv0/U;->J:Lv0/U;

    invoke-interface {p0, v0}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object p0

    check-cast p0, Lv0/V;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "A MonotonicFrameClock is not available in this CoroutineContext. Callers should supply an appropriate MonotonicFrameClock using withContext."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static q(Lv0/F0;ILv0/F0;ZZZ)Ljava/util/List;
    .locals 22

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    invoke-virtual/range {p0 .. p1}, Lv0/F0;->t(I)I

    move-result v3

    add-int v4, v1, v3

    invoke-virtual/range {p0 .. p1}, Lv0/F0;->f(I)I

    move-result v5

    invoke-virtual {v0, v4}, Lv0/F0;->f(I)I

    move-result v6

    sub-int v7, v6, v5

    const/4 v8, 0x1

    if-ltz v1, :cond_0

    iget-object v10, v0, Lv0/F0;->b:[I

    invoke-virtual/range {p0 .. p1}, Lv0/F0;->r(I)I

    move-result v11

    mul-int/lit8 v11, v11, 0x5

    add-int/2addr v11, v8

    aget v10, v10, v11

    const/high16 v11, 0xc000000

    and-int/2addr v10, v11

    if-eqz v10, :cond_0

    move v10, v8

    goto :goto_0

    :cond_0
    const/4 v10, 0x0

    :goto_0
    invoke-virtual {v2, v3}, Lv0/F0;->v(I)V

    iget v11, v2, Lv0/F0;->t:I

    invoke-virtual {v2, v7, v11}, Lv0/F0;->w(II)V

    iget v11, v0, Lv0/F0;->g:I

    if-ge v11, v4, :cond_1

    invoke-virtual {v0, v4}, Lv0/F0;->A(I)V

    :cond_1
    iget v11, v0, Lv0/F0;->k:I

    if-ge v11, v6, :cond_2

    invoke-virtual {v0, v6, v4}, Lv0/F0;->B(II)V

    :cond_2
    iget-object v6, v2, Lv0/F0;->b:[I

    iget v11, v2, Lv0/F0;->t:I

    iget-object v12, v0, Lv0/F0;->b:[I

    mul-int/lit8 v13, v11, 0x5

    mul-int/lit8 v14, v1, 0x5

    mul-int/lit8 v15, v4, 0x5

    invoke-static {v13, v14, v15, v12, v6}, Ly4/k;->e(III[I[I)V

    iget-object v12, v2, Lv0/F0;->c:[Ljava/lang/Object;

    iget v14, v2, Lv0/F0;->i:I

    iget-object v15, v0, Lv0/F0;->c:[Ljava/lang/Object;

    invoke-static {v15, v5, v12, v14, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v15, v2, Lv0/F0;->v:I

    add-int/lit8 v16, v13, 0x2

    aput v15, v6, v16

    sub-int v16, v11, v1

    add-int v9, v11, v3

    invoke-virtual {v2, v6, v11}, Lv0/F0;->g([II)I

    move-result v17

    sub-int v17, v14, v17

    iget v8, v2, Lv0/F0;->m:I

    move/from16 v18, v8

    iget v8, v2, Lv0/F0;->l:I

    array-length v12, v12

    move/from16 v19, v10

    move/from16 v10, v18

    move/from16 v18, v14

    move v14, v11

    :goto_1
    if-ge v14, v9, :cond_6

    if-eq v14, v11, :cond_3

    mul-int/lit8 v20, v14, 0x5

    add-int/lit8 v20, v20, 0x2

    aget v21, v6, v20

    add-int v21, v21, v16

    aput v21, v6, v20

    :cond_3
    invoke-virtual {v2, v6, v14}, Lv0/F0;->g([II)I

    move-result v20

    move/from16 v21, v11

    add-int v11, v20, v17

    if-ge v10, v14, :cond_4

    move/from16 v20, v9

    const/4 v9, 0x0

    goto :goto_2

    :cond_4
    move/from16 v20, v9

    iget v9, v2, Lv0/F0;->k:I

    :goto_2
    invoke-static {v11, v9, v8, v12}, Lv0/F0;->i(IIII)I

    move-result v9

    mul-int/lit8 v11, v14, 0x5

    add-int/lit8 v11, v11, 0x4

    aput v9, v6, v11

    if-ne v14, v10, :cond_5

    add-int/lit8 v10, v10, 0x1

    :cond_5
    add-int/lit8 v14, v14, 0x1

    move/from16 v9, v20

    move/from16 v11, v21

    goto :goto_1

    :cond_6
    move/from16 v20, v9

    iput v10, v2, Lv0/F0;->m:I

    iget-object v8, v0, Lv0/F0;->d:Ljava/util/ArrayList;

    invoke-virtual/range {p0 .. p0}, Lv0/F0;->p()I

    move-result v9

    invoke-static {v8, v1, v9}, Lv0/E0;->b(Ljava/util/ArrayList;II)I

    move-result v8

    iget-object v9, v0, Lv0/F0;->d:Ljava/util/ArrayList;

    invoke-virtual/range {p0 .. p0}, Lv0/F0;->p()I

    move-result v10

    invoke-static {v9, v4, v10}, Lv0/E0;->b(Ljava/util/ArrayList;II)I

    move-result v4

    if-ge v8, v4, :cond_8

    iget-object v9, v0, Lv0/F0;->d:Ljava/util/ArrayList;

    new-instance v10, Ljava/util/ArrayList;

    sub-int v11, v4, v8

    invoke-direct {v10, v11}, Ljava/util/ArrayList;-><init>(I)V

    move v11, v8

    :goto_3
    if-ge v11, v4, :cond_7

    invoke-virtual {v9, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lv0/a;

    iget v14, v12, Lv0/a;->a:I

    add-int v14, v14, v16

    iput v14, v12, Lv0/a;->a:I

    invoke-virtual {v10, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v11, v11, 0x1

    goto :goto_3

    :cond_7
    iget-object v11, v2, Lv0/F0;->d:Ljava/util/ArrayList;

    iget v12, v2, Lv0/F0;->t:I

    invoke-virtual/range {p2 .. p2}, Lv0/F0;->p()I

    move-result v14

    invoke-static {v11, v12, v14}, Lv0/E0;->b(Ljava/util/ArrayList;II)I

    move-result v11

    iget-object v12, v2, Lv0/F0;->d:Ljava/util/ArrayList;

    invoke-virtual {v12, v11, v10}, Ljava/util/ArrayList;->addAll(ILjava/util/Collection;)Z

    invoke-virtual {v9, v8, v4}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->clear()V

    goto :goto_4

    :cond_8
    sget-object v10, Ly4/s;->I:Ly4/s;

    :goto_4
    invoke-interface {v10}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_9

    iget-object v4, v0, Lv0/F0;->e:Ljava/util/HashMap;

    iget-object v8, v2, Lv0/F0;->e:Ljava/util/HashMap;

    if-eqz v4, :cond_9

    if-eqz v8, :cond_9

    invoke-interface {v10}, Ljava/util/Collection;->size()I

    move-result v8

    const/4 v9, 0x0

    :goto_5
    if-ge v9, v8, :cond_9

    invoke-interface {v10, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lv0/a;

    invoke-virtual {v4, v11}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lv0/M;

    add-int/lit8 v9, v9, 0x1

    goto :goto_5

    :cond_9
    iget v4, v2, Lv0/F0;->v:I

    invoke-virtual {v2, v15}, Lv0/F0;->N(I)Lv0/M;

    iget-object v4, v0, Lv0/F0;->b:[I

    invoke-virtual {v0, v4, v1}, Lv0/F0;->D([II)I

    move-result v4

    if-nez p5, :cond_a

    const/4 v9, 0x0

    goto :goto_7

    :cond_a
    if-eqz p3, :cond_e

    if-ltz v4, :cond_b

    const/4 v9, 0x1

    goto :goto_6

    :cond_b
    const/4 v9, 0x0

    :goto_6
    if-eqz v9, :cond_c

    invoke-virtual/range {p0 .. p0}, Lv0/F0;->O()V

    iget v3, v0, Lv0/F0;->t:I

    sub-int/2addr v4, v3

    invoke-virtual {v0, v4}, Lv0/F0;->a(I)V

    invoke-virtual/range {p0 .. p0}, Lv0/F0;->O()V

    :cond_c
    iget v3, v0, Lv0/F0;->t:I

    sub-int/2addr v1, v3

    invoke-virtual {v0, v1}, Lv0/F0;->a(I)V

    invoke-virtual/range {p0 .. p0}, Lv0/F0;->G()Z

    move-result v1

    if-eqz v9, :cond_d

    invoke-virtual/range {p0 .. p0}, Lv0/F0;->L()V

    invoke-virtual/range {p0 .. p0}, Lv0/F0;->j()V

    invoke-virtual/range {p0 .. p0}, Lv0/F0;->L()V

    invoke-virtual/range {p0 .. p0}, Lv0/F0;->j()V

    :cond_d
    move v9, v1

    goto :goto_7

    :cond_e
    invoke-virtual {v0, v1, v3}, Lv0/F0;->H(II)Z

    move-result v9

    const/4 v3, 0x1

    sub-int/2addr v1, v3

    invoke-virtual {v0, v5, v7, v1}, Lv0/F0;->I(III)V

    :goto_7
    if-eqz v9, :cond_f

    const-string v0, "Unexpectedly removed anchors"

    invoke-static {v0}, Lv0/s;->c(Ljava/lang/String;)V

    :cond_f
    iget v0, v2, Lv0/F0;->o:I

    const/4 v1, 0x1

    add-int/2addr v13, v1

    aget v3, v6, v13

    const/high16 v4, 0x40000000    # 2.0f

    and-int/2addr v4, v3

    if-eqz v4, :cond_10

    move v8, v1

    goto :goto_8

    :cond_10
    const v1, 0x3ffffff

    and-int v8, v3, v1

    :goto_8
    add-int/2addr v0, v8

    iput v0, v2, Lv0/F0;->o:I

    if-eqz p4, :cond_11

    move/from16 v11, v20

    iput v11, v2, Lv0/F0;->t:I

    add-int v14, v18, v7

    iput v14, v2, Lv0/F0;->i:I

    :cond_11
    if-eqz v19, :cond_12

    invoke-virtual {v2, v15}, Lv0/F0;->S(I)V

    :cond_12
    return-object v10
.end method

.method public static final r(J)Lv0/e0;
    .locals 1

    new-instance v0, Lv0/e0;

    invoke-direct {v0, p0, p1}, Lv0/e0;-><init>(J)V

    return-object v0
.end method

.method public static final s()LF0/v;
    .locals 1

    new-instance v0, LF0/v;

    invoke-direct {v0}, LF0/v;-><init>()V

    return-object v0
.end method

.method public static t(Ljava/lang/Object;)Lv0/g0;
    .locals 2

    sget-object v0, Lv0/U;->N:Lv0/U;

    new-instance v1, Lv0/g0;

    invoke-direct {v1, p0, v0}, Lv0/g0;-><init>(Ljava/lang/Object;Lv0/K0;)V

    return-object v1
.end method

.method public static final u(LK4/e;Ljava/lang/Object;Lv0/r;)Lv0/Y;
    .locals 4

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lv0/n;->a:Lv0/U;

    if-ne v0, v1, :cond_0

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    invoke-virtual {p2, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_0
    check-cast v0, Lv0/Y;

    sget-object p1, Lx4/n;->a:Lx4/n;

    invoke-virtual {p2, p0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v2, :cond_1

    if-ne v3, v1, :cond_2

    :cond_1
    new-instance v3, Lv0/M0;

    const/4 v1, 0x0

    invoke-direct {v3, p0, v0, v1}, Lv0/M0;-><init>(LK4/e;Lv0/Y;LB4/d;)V

    invoke-virtual {p2, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2
    check-cast v3, LK4/e;

    invoke-static {v3, p1, p2}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    return-object v0
.end method

.method public static final v(Lv0/l0;Lv0/o0;)Ljava/lang/Object;
    .locals 1

    const-string v0, "null cannot be cast to non-null type androidx.compose.runtime.CompositionLocal<kotlin.Any?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lv0/o0;->b()Lv0/W0;

    move-result-object v0

    :cond_0
    check-cast v0, Lv0/W0;

    invoke-interface {v0, p0}, Lv0/W0;->a(Lv0/l0;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final w(Lv0/r;)Lv0/q;
    .locals 10

    sget-object v0, Lv0/s;->e:Lv0/a0;

    const/16 v1, 0xce

    invoke-virtual {p0, v1, v0}, Lv0/r;->X(ILv0/a0;)V

    iget-boolean v0, p0, Lv0/r;->S:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lv0/r;->I:Lv0/F0;

    invoke-static {v0}, Lv0/F0;->y(Lv0/F0;)V

    :cond_0
    invoke-virtual {p0}, Lv0/r;->G()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Lv0/p;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    check-cast v0, Lv0/p;

    goto :goto_0

    :cond_1
    move-object v0, v2

    :goto_0
    if-nez v0, :cond_4

    new-instance v0, Lv0/p;

    new-instance v1, Lv0/q;

    iget-wide v5, p0, Lv0/r;->T:J

    iget-boolean v7, p0, Lv0/r;->q:Z

    iget-boolean v8, p0, Lv0/r;->C:Z

    iget-object v3, p0, Lv0/r;->h:Lv0/x;

    if-eqz v3, :cond_2

    goto :goto_1

    :cond_2
    move-object v3, v2

    :goto_1
    if-eqz v3, :cond_3

    iget-object v2, v3, Lv0/x;->b0:LV/H0;

    :cond_3
    move-object v9, v2

    move-object v3, v1

    move-object v4, p0

    invoke-direct/range {v3 .. v9}, Lv0/q;-><init>(Lv0/r;JZZLV/H0;)V

    invoke-direct {v0, v1}, Lv0/p;-><init>(Lv0/q;)V

    invoke-virtual {p0, v0}, Lv0/r;->l0(Ljava/lang/Object;)V

    :cond_4
    invoke-virtual {p0}, Lv0/r;->l()Lv0/l0;

    move-result-object v1

    iget-object v0, v0, Lv0/p;->I:Lv0/q;

    iget-object v2, v0, Lv0/q;->f:Lv0/g0;

    invoke-virtual {v2, v1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lv0/r;->p(Z)V

    return-object v0
.end method

.method public static final x(Ljava/lang/Object;Lv0/r;)Lv0/Y;
    .locals 2

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lv0/n;->a:Lv0/U;

    if-ne v0, v1, :cond_0

    invoke-static {p0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    invoke-virtual {p1, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_0
    check-cast v0, Lv0/Y;

    invoke-interface {v0, p0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    return-object v0
.end method

.method public static final y(LK4/e;Ljava/lang/Object;Lv0/r;)V
    .locals 1

    iget-boolean v0, p2, Lv0/r;->S:Z

    if-nez v0, :cond_0

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    invoke-virtual {p2, p1}, Lv0/r;->k0(Ljava/lang/Object;)V

    invoke-virtual {p2, p0, p1}, Lv0/r;->b(LK4/e;Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method public static final z(LK4/a;)LX4/l;
    .locals 2

    new-instance v0, Lv0/R0;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lv0/R0;-><init>(LK4/a;LB4/d;)V

    new-instance p0, LX4/l;

    invoke-direct {p0, v0}, LX4/l;-><init>(LK4/e;)V

    return-object p0
.end method
