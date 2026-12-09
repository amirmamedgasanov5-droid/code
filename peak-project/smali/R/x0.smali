.class public final LR/x0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LG0/a;

.field public final b:LR/x0;

.field public final c:Ljava/lang/String;

.field public final d:Lv0/g0;

.field public final e:Lv0/g0;

.field public final f:Lv0/e0;

.field public final g:Lv0/e0;

.field public final h:Lv0/g0;

.field public final i:LF0/v;

.field public final j:LF0/v;

.field public final k:Lv0/g0;

.field public final l:Lv0/E;


# direct methods
.method public constructor <init>(LG0/a;LR/x0;Ljava/lang/String;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LR/x0;->a:LG0/a;

    iput-object p2, p0, LR/x0;->b:LR/x0;

    iput-object p3, p0, LR/x0;->c:Ljava/lang/String;

    invoke-virtual {p1}, LG0/a;->o()Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p2

    iput-object p2, p0, LR/x0;->d:Lv0/g0;

    new-instance p2, LR/t0;

    invoke-virtual {p1}, LG0/a;->o()Ljava/lang/Object;

    move-result-object p3

    invoke-virtual {p1}, LG0/a;->o()Ljava/lang/Object;

    move-result-object v0

    invoke-direct {p2, p3, v0}, LR/t0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {p2}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p2

    iput-object p2, p0, LR/x0;->e:Lv0/g0;

    new-instance p2, Lv0/e0;

    const-wide/16 v0, 0x0

    invoke-direct {p2, v0, v1}, Lv0/e0;-><init>(J)V

    iput-object p2, p0, LR/x0;->f:Lv0/e0;

    new-instance p2, Lv0/e0;

    const-wide/high16 v0, -0x8000000000000000L

    invoke-direct {p2, v0, v1}, Lv0/e0;-><init>(J)V

    iput-object p2, p0, LR/x0;->g:Lv0/e0;

    sget-object p2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p2}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p3

    iput-object p3, p0, LR/x0;->h:Lv0/g0;

    new-instance p3, LF0/v;

    invoke-direct {p3}, LF0/v;-><init>()V

    iput-object p3, p0, LR/x0;->i:LF0/v;

    new-instance p3, LF0/v;

    invoke-direct {p3}, LF0/v;-><init>()V

    iput-object p3, p0, LR/x0;->j:LF0/v;

    invoke-static {p2}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p2

    iput-object p2, p0, LR/x0;->k:Lv0/g0;

    new-instance p2, LR/p0;

    const/4 p3, 0x1

    invoke-direct {p2, p0, p3}, LR/p0;-><init>(LR/x0;I)V

    invoke-static {p2}, Lv0/b;->m(LK4/a;)Lv0/E;

    move-result-object p2

    iput-object p2, p0, LR/x0;->l:Lv0/E;

    invoke-virtual {p1, p0}, LG0/a;->r(LR/x0;)V

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;Lv0/r;I)V
    .locals 7

    const v0, -0x59064cff

    invoke-virtual {p2, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p3, 0x6

    if-nez v0, :cond_2

    and-int/lit8 v0, p3, 0x8

    if-nez v0, :cond_0

    invoke-virtual {p2, p1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_0

    :cond_0
    invoke-virtual {p2, p1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    :goto_0
    if-eqz v0, :cond_1

    const/4 v0, 0x4

    goto :goto_1

    :cond_1
    const/4 v0, 0x2

    :goto_1
    or-int/2addr v0, p3

    goto :goto_2

    :cond_2
    move v0, p3

    :goto_2
    and-int/lit8 v1, p3, 0x30

    const/16 v2, 0x20

    if-nez v1, :cond_4

    invoke-virtual {p2, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    move v1, v2

    goto :goto_3

    :cond_3
    const/16 v1, 0x10

    :goto_3
    or-int/2addr v0, v1

    :cond_4
    and-int/lit8 v1, v0, 0x13

    const/4 v3, 0x1

    const/16 v4, 0x12

    const/4 v5, 0x0

    if-eq v1, v4, :cond_5

    move v1, v3

    goto :goto_4

    :cond_5
    move v1, v5

    :goto_4
    and-int/lit8 v4, v0, 0x1

    invoke-virtual {p2, v4, v1}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_f

    invoke-virtual {p0}, LR/x0;->g()Z

    move-result v1

    if-nez v1, :cond_e

    const v1, 0x1bc87041

    invoke-virtual {p2, v1}, Lv0/r;->Z(I)V

    invoke-virtual {p0, p1}, LR/x0;->p(Ljava/lang/Object;)V

    and-int/lit8 v0, v0, 0x70

    if-ne v0, v2, :cond_6

    move v1, v3

    goto :goto_5

    :cond_6
    move v1, v5

    :goto_5
    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    sget-object v6, Lv0/n;->a:Lv0/U;

    if-nez v1, :cond_7

    if-ne v4, v6, :cond_8

    :cond_7
    new-instance v1, LR/p0;

    const/4 v4, 0x0

    invoke-direct {v1, p0, v4}, LR/p0;-><init>(LR/x0;I)V

    invoke-static {v1}, Lv0/b;->m(LK4/a;)Lv0/E;

    move-result-object v4

    invoke-virtual {p2, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_8
    check-cast v4, Lv0/T0;

    invoke-interface {v4}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_d

    const v1, 0x1bceaa74    # 3.4189994E-22f

    invoke-virtual {p2, v1}, Lv0/r;->Z(I)V

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v6, :cond_9

    invoke-static {p2}, Lv0/b;->k(Lv0/r;)LU4/w;

    move-result-object v1

    invoke-virtual {p2, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_9
    check-cast v1, LU4/w;

    invoke-virtual {p2, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    if-ne v0, v2, :cond_a

    goto :goto_6

    :cond_a
    move v3, v5

    :goto_6
    or-int v0, v4, v3

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v0, :cond_b

    if-ne v2, v6, :cond_c

    :cond_b
    new-instance v2, LL2/n;

    const/4 v0, 0x5

    invoke-direct {v2, v1, v0, p0}, LL2/n;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {p2, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_c
    check-cast v2, LK4/c;

    invoke-static {v1, p0, v2, p2}, Lv0/b;->d(Ljava/lang/Object;Ljava/lang/Object;LK4/c;Lv0/r;)V

    invoke-virtual {p2, v5}, Lv0/r;->p(Z)V

    goto :goto_7

    :cond_d
    const v0, 0x1be1a041

    invoke-virtual {p2, v0}, Lv0/r;->Z(I)V

    invoke-virtual {p2, v5}, Lv0/r;->p(Z)V

    :goto_7
    invoke-virtual {p2, v5}, Lv0/r;->p(Z)V

    goto :goto_8

    :cond_e
    const v0, 0x1be1c701

    invoke-virtual {p2, v0}, Lv0/r;->Z(I)V

    invoke-virtual {p2, v5}, Lv0/r;->p(Z)V

    goto :goto_8

    :cond_f
    invoke-virtual {p2}, Lv0/r;->U()V

    :goto_8
    invoke-virtual {p2}, Lv0/r;->t()Lv0/p0;

    move-result-object p2

    if-eqz p2, :cond_10

    new-instance v0, LD0/e;

    const/4 v1, 0x4

    invoke-direct {v0, p0, p1, p3, v1}, LD0/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;II)V

    iput-object v0, p2, Lv0/p0;->d:LK4/e;

    :cond_10
    return-void
.end method

.method public final b()J
    .locals 8

    iget-object v0, p0, LR/x0;->i:LF0/v;

    invoke-virtual {v0}, LF0/v;->size()I

    move-result v1

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v1, :cond_0

    invoke-virtual {v0, v5}, LF0/v;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, LR/u0;

    iget-object v6, v6, LR/u0;->T:Lv0/e0;

    invoke-virtual {v6}, Lv0/e0;->h()J

    move-result-wide v6

    invoke-static {v2, v3, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_0
    iget-object v0, p0, LR/x0;->j:LF0/v;

    invoke-virtual {v0}, LF0/v;->size()I

    move-result v1

    :goto_1
    if-ge v4, v1, :cond_1

    invoke-virtual {v0, v4}, LF0/v;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, LR/x0;

    invoke-virtual {v5}, LR/x0;->b()J

    move-result-wide v5

    invoke-static {v2, v3, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    return-wide v2
.end method

.method public final c()V
    .locals 6

    iget-object v0, p0, LR/x0;->i:LF0/v;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LR/u0;

    const/4 v5, 0x0

    iput-object v5, v4, LR/u0;->N:LR/o0;

    iput-object v5, v4, LR/u0;->M:LR/V;

    iput-boolean v2, v4, LR/u0;->Q:Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    iget-object v0, p0, LR/x0;->j:LF0/v;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v1

    :goto_1
    if-ge v2, v1, :cond_1

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LR/x0;

    invoke-virtual {v3}, LR/x0;->c()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method public final d()Z
    .locals 5

    iget-object v0, p0, LR/x0;->i:LF0/v;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LR/u0;

    iget-object v4, v4, LR/u0;->M:LR/V;

    if-eqz v4, :cond_0

    goto :goto_2

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    iget-object v0, p0, LR/x0;->j:LF0/v;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v1

    move v3, v2

    :goto_1
    if-ge v3, v1, :cond_3

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LR/x0;

    invoke-virtual {v4}, LR/x0;->d()Z

    move-result v4

    if-eqz v4, :cond_2

    :goto_2
    const/4 v2, 0x1

    goto :goto_3

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    :goto_3
    return v2
.end method

.method public final e()J
    .locals 2

    iget-object v0, p0, LR/x0;->b:LR/x0;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, LR/x0;->e()J

    move-result-wide v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, LR/x0;->f:Lv0/e0;

    invoke-virtual {v0}, Lv0/e0;->h()J

    move-result-wide v0

    :goto_0
    return-wide v0
.end method

.method public final f()LR/s0;
    .locals 1

    iget-object v0, p0, LR/x0;->e:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LR/s0;

    return-object v0
.end method

.method public final g()Z
    .locals 1

    iget-object v0, p0, LR/x0;->k:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public final h(JZ)V
    .locals 10

    iget-object v0, p0, LR/x0;->g:Lv0/e0;

    invoke-virtual {v0}, Lv0/e0;->h()J

    move-result-wide v1

    const-wide/high16 v3, -0x8000000000000000L

    cmp-long v1, v1, v3

    iget-object v2, p0, LR/x0;->a:LG0/a;

    if-nez v1, :cond_0

    invoke-virtual {v0, p1, p2}, Lv0/e0;->i(J)V

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v1, v2, LG0/a;->I:Ljava/lang/Object;

    check-cast v1, Lv0/g0;

    invoke-virtual {v1, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    iget-object v0, v2, LG0/a;->I:Ljava/lang/Object;

    check-cast v0, Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v1, v2, LG0/a;->I:Ljava/lang/Object;

    check-cast v1, Lv0/g0;

    invoke-virtual {v1, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    :cond_1
    :goto_0
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iget-object v1, p0, LR/x0;->h:Lv0/g0;

    invoke-virtual {v1, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iget-object v0, p0, LR/x0;->i:LF0/v;

    invoke-virtual {v0}, LF0/v;->size()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    move v4, v3

    :goto_1
    if-ge v4, v1, :cond_5

    invoke-virtual {v0, v4}, LF0/v;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, LR/u0;

    iget-object v6, v5, LR/u0;->O:Lv0/g0;

    invoke-virtual {v6}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    iget-object v7, v5, LR/u0;->O:Lv0/g0;

    if-nez v6, :cond_3

    if-eqz p3, :cond_2

    invoke-virtual {v5}, LR/u0;->b()LR/o0;

    move-result-object v6

    invoke-virtual {v6}, LR/o0;->d()J

    move-result-wide v8

    goto :goto_2

    :cond_2
    move-wide v8, p1

    :goto_2
    invoke-virtual {v5}, LR/u0;->b()LR/o0;

    move-result-object v6

    invoke-virtual {v6, v8, v9}, LR/o0;->c(J)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, LR/u0;->e(Ljava/lang/Object;)V

    invoke-virtual {v5}, LR/u0;->b()LR/o0;

    move-result-object v6

    invoke-virtual {v6, v8, v9}, LR/o0;->h(J)LR/r;

    move-result-object v6

    iput-object v6, v5, LR/u0;->S:LR/r;

    invoke-virtual {v5}, LR/u0;->b()LR/o0;

    move-result-object v5

    invoke-interface {v5, v8, v9}, LR/h;->g(J)Z

    move-result v5

    if-eqz v5, :cond_3

    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v7, v5}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    :cond_3
    invoke-virtual {v7}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-nez v5, :cond_4

    move v2, v3

    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_5
    iget-object v0, p0, LR/x0;->j:LF0/v;

    invoke-virtual {v0}, LF0/v;->size()I

    move-result v1

    move v4, v3

    :goto_3
    if-ge v4, v1, :cond_8

    invoke-virtual {v0, v4}, LF0/v;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, LR/x0;

    iget-object v6, v5, LR/x0;->d:Lv0/g0;

    invoke-virtual {v6}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v6

    iget-object v7, v5, LR/x0;->a:LG0/a;

    invoke-virtual {v7}, LG0/a;->o()Ljava/lang/Object;

    move-result-object v8

    invoke-static {v6, v8}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6

    invoke-virtual {v5, p1, p2, p3}, LR/x0;->h(JZ)V

    :cond_6
    iget-object v5, v5, LR/x0;->d:Lv0/g0;

    invoke-virtual {v5}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v7}, LG0/a;->o()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v5, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_7

    move v2, v3

    :cond_7
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_8
    if-eqz v2, :cond_9

    invoke-virtual {p0}, LR/x0;->i()V

    :cond_9
    return-void
.end method

.method public final i()V
    .locals 4

    iget-object v0, p0, LR/x0;->g:Lv0/e0;

    const-wide/high16 v1, -0x8000000000000000L

    invoke-virtual {v0, v1, v2}, Lv0/e0;->i(J)V

    iget-object v0, p0, LR/x0;->a:LG0/a;

    instance-of v1, v0, LR/L;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, LR/L;

    iget-object v2, p0, LR/x0;->d:Lv0/g0;

    invoke-virtual {v2}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, LR/L;->q(Ljava/lang/Object;)V

    :cond_0
    const-wide/16 v1, 0x0

    invoke-virtual {p0, v1, v2}, LR/x0;->n(J)V

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iget-object v0, v0, LG0/a;->I:Ljava/lang/Object;

    check-cast v0, Lv0/g0;

    invoke-virtual {v0, v1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iget-object v0, p0, LR/x0;->j:LF0/v;

    invoke-virtual {v0}, LF0/v;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    invoke-virtual {v0, v2}, LF0/v;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LR/x0;

    invoke-virtual {v3}, LR/x0;->i()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public final j(F)V
    .locals 8

    iget-object v0, p0, LR/x0;->i:LF0/v;

    invoke-virtual {v0}, LF0/v;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_4

    invoke-virtual {v0, v3}, LF0/v;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LR/u0;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/high16 v5, -0x3f800000    # -4.0f

    cmpg-float v5, p1, v5

    if-nez v5, :cond_0

    goto :goto_1

    :cond_0
    const/high16 v6, -0x3f600000    # -5.0f

    cmpg-float v6, p1, v6

    if-nez v6, :cond_3

    :goto_1
    iget-object v6, v4, LR/u0;->N:LR/o0;

    if-eqz v6, :cond_1

    invoke-virtual {v4}, LR/u0;->b()LR/o0;

    move-result-object v7

    iget-object v6, v6, LR/o0;->c:Ljava/lang/Object;

    invoke-virtual {v7, v6}, LR/o0;->a(Ljava/lang/Object;)V

    const/4 v6, 0x0

    iput-object v6, v4, LR/u0;->M:LR/V;

    iput-object v6, v4, LR/u0;->N:LR/o0;

    :cond_1
    if-nez v5, :cond_2

    invoke-virtual {v4}, LR/u0;->b()LR/o0;

    move-result-object v5

    iget-object v5, v5, LR/o0;->d:Ljava/lang/Object;

    goto :goto_2

    :cond_2
    invoke-virtual {v4}, LR/u0;->b()LR/o0;

    move-result-object v5

    iget-object v5, v5, LR/o0;->c:Ljava/lang/Object;

    :goto_2
    invoke-virtual {v4}, LR/u0;->b()LR/o0;

    move-result-object v6

    invoke-virtual {v6, v5}, LR/o0;->a(Ljava/lang/Object;)V

    invoke-virtual {v4}, LR/u0;->b()LR/o0;

    move-result-object v6

    invoke-virtual {v6, v5}, LR/o0;->i(Ljava/lang/Object;)V

    invoke-virtual {v4, v5}, LR/u0;->e(Ljava/lang/Object;)V

    invoke-virtual {v4}, LR/u0;->b()LR/o0;

    move-result-object v5

    invoke-virtual {v5}, LR/o0;->d()J

    move-result-wide v5

    iget-object v4, v4, LR/u0;->T:Lv0/e0;

    invoke-virtual {v4, v5, v6}, Lv0/e0;->i(J)V

    goto :goto_3

    :cond_3
    iget-object v4, v4, LR/u0;->P:Lv0/c0;

    invoke-virtual {v4, p1}, Lv0/c0;->i(F)V

    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    iget-object v0, p0, LR/x0;->j:LF0/v;

    invoke-virtual {v0}, LF0/v;->size()I

    move-result v1

    :goto_4
    if-ge v2, v1, :cond_5

    invoke-virtual {v0, v2}, LF0/v;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LR/x0;

    invoke-virtual {v3, p1}, LR/x0;->j(F)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_5
    return-void
.end method

.method public final k(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 5

    iget-object v0, p0, LR/x0;->g:Lv0/e0;

    const-wide/high16 v1, -0x8000000000000000L

    invoke-virtual {v0, v1, v2}, Lv0/e0;->i(J)V

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iget-object v1, p0, LR/x0;->a:LG0/a;

    iget-object v2, v1, LG0/a;->I:Ljava/lang/Object;

    check-cast v2, Lv0/g0;

    invoke-virtual {v2, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    invoke-virtual {p0}, LR/x0;->g()Z

    move-result v0

    iget-object v2, p0, LR/x0;->d:Lv0/g0;

    if-eqz v0, :cond_0

    invoke-virtual {v1}, LG0/a;->o()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {v2}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, p2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    :cond_0
    invoke-virtual {v1}, LG0/a;->o()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    instance-of v0, v1, LR/L;

    if-eqz v0, :cond_1

    check-cast v1, LR/L;

    invoke-virtual {v1, p1}, LR/L;->q(Ljava/lang/Object;)V

    :cond_1
    invoke-virtual {v2, p2}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v1, p0, LR/x0;->k:Lv0/g0;

    invoke-virtual {v1, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    new-instance v0, LR/t0;

    invoke-direct {v0, p1, p2}, LR/t0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object p1, p0, LR/x0;->e:Lv0/g0;

    invoke-virtual {p1, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    :cond_2
    iget-object p1, p0, LR/x0;->j:LF0/v;

    invoke-virtual {p1}, LF0/v;->size()I

    move-result p2

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, p2, :cond_4

    invoke-virtual {p1, v1}, LF0/v;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LR/x0;

    const-string v3, "null cannot be cast to non-null type androidx.compose.animation.core.Transition<kotlin.Any>"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2}, LR/x0;->g()Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object v3, v2, LR/x0;->a:LG0/a;

    invoke-virtual {v3}, LG0/a;->o()Ljava/lang/Object;

    move-result-object v3

    iget-object v4, v2, LR/x0;->d:Lv0/g0;

    invoke-virtual {v4}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, LR/x0;->k(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    iget-object p1, p0, LR/x0;->i:LF0/v;

    invoke-virtual {p1}, LF0/v;->size()I

    move-result p2

    :goto_1
    if-ge v0, p2, :cond_5

    invoke-virtual {p1, v0}, LF0/v;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LR/u0;

    const-wide/16 v2, 0x0

    invoke-virtual {v1, v2, v3}, LR/u0;->c(J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_5
    return-void
.end method

.method public final l(J)V
    .locals 6

    iget-object v0, p0, LR/x0;->g:Lv0/e0;

    invoke-virtual {v0}, Lv0/e0;->h()J

    move-result-wide v1

    const-wide/high16 v3, -0x8000000000000000L

    cmp-long v1, v1, v3

    if-nez v1, :cond_0

    invoke-virtual {v0, p1, p2}, Lv0/e0;->i(J)V

    :cond_0
    invoke-virtual {p0, p1, p2}, LR/x0;->n(J)V

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iget-object v1, p0, LR/x0;->h:Lv0/g0;

    invoke-virtual {v1, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iget-object v0, p0, LR/x0;->i:LF0/v;

    invoke-virtual {v0}, LF0/v;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    invoke-virtual {v0, v3}, LF0/v;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LR/u0;

    invoke-virtual {v4, p1, p2}, LR/u0;->c(J)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    iget-object v0, p0, LR/x0;->j:LF0/v;

    invoke-virtual {v0}, LF0/v;->size()I

    move-result v1

    :goto_1
    if-ge v2, v1, :cond_3

    invoke-virtual {v0, v2}, LF0/v;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LR/x0;

    iget-object v4, v3, LR/x0;->d:Lv0/g0;

    invoke-virtual {v4}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v4

    iget-object v5, v3, LR/x0;->a:LG0/a;

    invoke-virtual {v5}, LG0/a;->o()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    invoke-virtual {v3, p1, p2}, LR/x0;->l(J)V

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_3
    return-void
.end method

.method public final m(LR/V;)V
    .locals 12

    iget-object v0, p0, LR/x0;->i:LF0/v;

    invoke-virtual {v0}, LF0/v;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    invoke-virtual {v0, v3}, LF0/v;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LR/u0;

    invoke-virtual {v4}, LR/u0;->b()LR/o0;

    move-result-object v5

    iget-object v5, v5, LR/o0;->c:Ljava/lang/Object;

    invoke-virtual {v4}, LR/u0;->b()LR/o0;

    move-result-object v6

    iget-object v6, v6, LR/o0;->d:Ljava/lang/Object;

    invoke-static {v5, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    invoke-virtual {v4}, LR/u0;->b()LR/o0;

    move-result-object v5

    iput-object v5, v4, LR/u0;->N:LR/o0;

    iput-object p1, v4, LR/u0;->M:LR/V;

    :cond_0
    new-instance v5, LR/o0;

    iget-object v6, v4, LR/u0;->R:Lv0/g0;

    invoke-virtual {v6}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v6}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v10

    iget-object v6, v4, LR/u0;->S:LR/r;

    invoke-virtual {v6}, LR/r;->c()LR/r;

    move-result-object v11

    iget-object v8, v4, LR/u0;->I:LR/E0;

    iget-object v7, v4, LR/u0;->V:LR/i0;

    move-object v6, v5

    invoke-direct/range {v6 .. v11}, LR/o0;-><init>(LR/l;LR/E0;Ljava/lang/Object;Ljava/lang/Object;LR/r;)V

    iget-object v6, v4, LR/u0;->L:Lv0/g0;

    invoke-virtual {v6, v5}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v4}, LR/u0;->b()LR/o0;

    move-result-object v5

    invoke-virtual {v5}, LR/o0;->d()J

    move-result-wide v5

    iget-object v7, v4, LR/u0;->T:Lv0/e0;

    invoke-virtual {v7, v5, v6}, Lv0/e0;->i(J)V

    const/4 v5, 0x1

    iput-boolean v5, v4, LR/u0;->Q:Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    iget-object v0, p0, LR/x0;->j:LF0/v;

    invoke-virtual {v0}, LF0/v;->size()I

    move-result v1

    :goto_1
    if-ge v2, v1, :cond_2

    invoke-virtual {v0, v2}, LF0/v;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LR/x0;

    invoke-virtual {v3, p1}, LR/x0;->m(LR/V;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method public final n(J)V
    .locals 1

    iget-object v0, p0, LR/x0;->b:LR/x0;

    if-nez v0, :cond_0

    iget-object v0, p0, LR/x0;->f:Lv0/e0;

    invoke-virtual {v0, p1, p2}, Lv0/e0;->i(J)V

    :cond_0
    return-void
.end method

.method public final o()V
    .locals 12

    iget-object v0, p0, LR/x0;->i:LF0/v;

    invoke-virtual {v0}, LF0/v;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_6

    invoke-virtual {v0, v3}, LF0/v;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LR/u0;

    iget-object v5, v4, LR/u0;->M:LR/V;

    if-nez v5, :cond_0

    goto :goto_3

    :cond_0
    iget-object v6, v4, LR/u0;->N:LR/o0;

    if-nez v6, :cond_1

    goto :goto_3

    :cond_1
    iget-wide v7, v5, LR/V;->g:J

    long-to-double v7, v7

    iget v9, v5, LR/V;->d:F

    float-to-double v9, v9

    mul-double/2addr v7, v9

    invoke-static {v7, v8}, LM4/a;->g(D)J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, LR/o0;->c(J)Ljava/lang/Object;

    move-result-object v6

    iget-boolean v9, v4, LR/u0;->Q:Z

    if-eqz v9, :cond_2

    invoke-virtual {v4}, LR/u0;->b()LR/o0;

    move-result-object v9

    invoke-virtual {v9, v6}, LR/o0;->i(Ljava/lang/Object;)V

    :cond_2
    invoke-virtual {v4}, LR/u0;->b()LR/o0;

    move-result-object v9

    invoke-virtual {v9, v6}, LR/o0;->a(Ljava/lang/Object;)V

    invoke-virtual {v4}, LR/u0;->b()LR/o0;

    move-result-object v9

    invoke-virtual {v9}, LR/o0;->d()J

    move-result-wide v9

    iget-object v11, v4, LR/u0;->T:Lv0/e0;

    invoke-virtual {v11, v9, v10}, Lv0/e0;->i(J)V

    iget-object v9, v4, LR/u0;->P:Lv0/c0;

    invoke-virtual {v9}, Lv0/c0;->h()F

    move-result v9

    const/high16 v10, -0x40000000    # -2.0f

    cmpg-float v9, v9, v10

    if-nez v9, :cond_3

    goto :goto_1

    :cond_3
    iget-boolean v9, v4, LR/u0;->Q:Z

    if-eqz v9, :cond_4

    :goto_1
    invoke-virtual {v4, v6}, LR/u0;->e(Ljava/lang/Object;)V

    goto :goto_2

    :cond_4
    iget-object v6, v4, LR/u0;->W:LR/x0;

    invoke-virtual {v6}, LR/x0;->e()J

    move-result-wide v9

    invoke-virtual {v4, v9, v10}, LR/u0;->c(J)V

    :goto_2
    iget-wide v9, v5, LR/V;->g:J

    cmp-long v6, v7, v9

    if-ltz v6, :cond_5

    const/4 v5, 0x0

    iput-object v5, v4, LR/u0;->M:LR/V;

    iput-object v5, v4, LR/u0;->N:LR/o0;

    goto :goto_3

    :cond_5
    iput-boolean v2, v5, LR/V;->c:Z

    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_6
    iget-object v0, p0, LR/x0;->j:LF0/v;

    invoke-virtual {v0}, LF0/v;->size()I

    move-result v1

    :goto_4
    if-ge v2, v1, :cond_7

    invoke-virtual {v0, v2}, LF0/v;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LR/x0;

    invoke-virtual {v3}, LR/x0;->o()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_7
    return-void
.end method

.method public final p(Ljava/lang/Object;)V
    .locals 4

    iget-object v0, p0, LR/x0;->d:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    new-instance v1, LR/t0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-direct {v1, v2, p1}, LR/t0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v2, p0, LR/x0;->e:Lv0/g0;

    invoke-virtual {v2, v1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iget-object v1, p0, LR/x0;->a:LG0/a;

    invoke-virtual {v1}, LG0/a;->o()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, LG0/a;->q(Ljava/lang/Object;)V

    :cond_0
    invoke-virtual {v0, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iget-object p1, p0, LR/x0;->g:Lv0/e0;

    invoke-virtual {p1}, Lv0/e0;->h()J

    move-result-wide v0

    const-wide/high16 v2, -0x8000000000000000L

    cmp-long p1, v0, v2

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v0, p0, LR/x0;->h:Lv0/g0;

    invoke-virtual {v0, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    :goto_0
    iget-object p1, p0, LR/x0;->i:LF0/v;

    invoke-virtual {p1}, LF0/v;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_1
    if-ge v1, v0, :cond_2

    invoke-virtual {p1, v1}, LF0/v;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LR/u0;

    iget-object v2, v2, LR/u0;->P:Lv0/c0;

    const/high16 v3, -0x40000000    # -2.0f

    invoke-virtual {v2, v3}, Lv0/c0;->i(F)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 6

    iget-object v0, p0, LR/x0;->i:LF0/v;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v1

    const-string v2, "Transition animation values: "

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    invoke-virtual {v0, v3}, LF0/v;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LR/u0;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-object v2
.end method
