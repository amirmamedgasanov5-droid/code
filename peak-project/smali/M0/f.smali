.class public abstract LM0/f;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:[I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x2

    new-array v0, v0, [I

    sput-object v0, LM0/f;->a:[I

    return-void
.end method

.method public static final A(LM0/v;ILK4/c;)Ljava/lang/Object;
    .locals 12

    iget-object v0, p0, LH0/p;->I:LH0/p;

    iget-boolean v0, v0, LH0/p;->V:Z

    if-nez v0, :cond_0

    const-string v0, "visitAncestors called on an unattached node"

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, LH0/p;->I:LH0/p;

    iget-object v0, v0, LH0/p;->M:LH0/p;

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v1

    :goto_0
    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-eqz v1, :cond_b

    iget-object v5, v1, Lg1/I;->m0:Lg1/f0;

    iget-object v5, v5, Lg1/f0;->f:LH0/p;

    iget v5, v5, LH0/p;->L:I

    and-int/lit16 v5, v5, 0x400

    if-eqz v5, :cond_9

    :goto_1
    if-eqz v0, :cond_9

    iget v5, v0, LH0/p;->K:I

    and-int/lit16 v5, v5, 0x400

    if-eqz v5, :cond_8

    move-object v5, v0

    move-object v6, v4

    :goto_2
    if-eqz v5, :cond_8

    instance-of v7, v5, LM0/v;

    if-eqz v7, :cond_1

    goto :goto_5

    :cond_1
    iget v7, v5, LH0/p;->K:I

    and-int/lit16 v7, v7, 0x400

    if-eqz v7, :cond_7

    instance-of v7, v5, Lg1/n;

    if-eqz v7, :cond_7

    move-object v7, v5

    check-cast v7, Lg1/n;

    iget-object v7, v7, Lg1/n;->X:LH0/p;

    move v8, v3

    :goto_3
    if-eqz v7, :cond_6

    iget v9, v7, LH0/p;->K:I

    and-int/lit16 v9, v9, 0x400

    if-eqz v9, :cond_5

    add-int/lit8 v8, v8, 0x1

    if-ne v8, v2, :cond_2

    move-object v5, v7

    goto :goto_4

    :cond_2
    if-nez v6, :cond_3

    new-instance v6, Lx0/b;

    const/16 v9, 0x10

    new-array v9, v9, [LH0/p;

    invoke-direct {v6, v9}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_3
    if-eqz v5, :cond_4

    invoke-virtual {v6, v5}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v5, v4

    :cond_4
    invoke-virtual {v6, v7}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_5
    :goto_4
    iget-object v7, v7, LH0/p;->N:LH0/p;

    goto :goto_3

    :cond_6
    if-ne v8, v2, :cond_7

    goto :goto_2

    :cond_7
    invoke-static {v6}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v5

    goto :goto_2

    :cond_8
    iget-object v0, v0, LH0/p;->M:LH0/p;

    goto :goto_1

    :cond_9
    invoke-virtual {v1}, Lg1/I;->u()Lg1/I;

    move-result-object v1

    if-eqz v1, :cond_a

    iget-object v0, v1, Lg1/I;->m0:Lg1/f0;

    if-eqz v0, :cond_a

    iget-object v0, v0, Lg1/f0;->e:Lg1/D0;

    goto :goto_0

    :cond_a
    move-object v0, v4

    goto :goto_0

    :cond_b
    move-object v5, v4

    :goto_5
    check-cast v5, LM0/v;

    if-eqz v5, :cond_c

    sget-object v0, Le1/f;->a:Lf1/f;

    invoke-interface {v5, v0}, Lf1/d;->q(Lf1/f;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lb0/n;

    invoke-interface {p0, v0}, Lf1/d;->q(Lf1/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lb0/n;

    invoke-static {v1, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    return-object v4

    :cond_c
    sget-object v0, Le1/f;->a:Lf1/f;

    invoke-interface {p0, v0}, Lf1/d;->q(Lf1/f;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lb0/n;

    if-eqz p0, :cond_1e

    const/4 v0, 0x5

    invoke-static {p1, v0}, LM0/d;->a(II)Z

    move-result v1

    const/4 v5, 0x2

    if-eqz v1, :cond_d

    goto :goto_6

    :cond_d
    const/4 v0, 0x6

    invoke-static {p1, v0}, LM0/d;->a(II)Z

    move-result v1

    if-eqz v1, :cond_e

    goto :goto_6

    :cond_e
    const/4 v0, 0x3

    invoke-static {p1, v0}, LM0/d;->a(II)Z

    move-result v1

    if-eqz v1, :cond_f

    goto :goto_6

    :cond_f
    const/4 v0, 0x4

    invoke-static {p1, v0}, LM0/d;->a(II)Z

    move-result v1

    if-eqz v1, :cond_10

    goto :goto_6

    :cond_10
    invoke-static {p1, v2}, LM0/d;->a(II)Z

    move-result v0

    if-eqz v0, :cond_11

    move v0, v5

    goto :goto_6

    :cond_11
    invoke-static {p1, v5}, LM0/d;->a(II)Z

    move-result p1

    if-eqz p1, :cond_1d

    move v0, v2

    :goto_6
    iget-object p1, p0, Lb0/n;->W:La0/e;

    iget-object p1, p1, La0/e;->a:La0/s;

    invoke-virtual {p1}, La0/s;->g()La0/n;

    move-result-object p1

    iget p1, p1, La0/n;->n:I

    if-lez p1, :cond_1c

    iget-object p1, p0, Lb0/n;->W:La0/e;

    iget-object p1, p1, La0/e;->a:La0/s;

    invoke-virtual {p1}, La0/s;->g()La0/n;

    move-result-object p1

    iget-object p1, p1, La0/n;->k:Ljava/lang/Object;

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1c

    iget-boolean p1, p0, LH0/p;->V:Z

    if-nez p1, :cond_12

    goto/16 :goto_e

    :cond_12
    invoke-virtual {p0, v0}, Lb0/n;->l1(I)Z

    move-result p1

    if-eqz p1, :cond_13

    iget-object p1, p0, Lb0/n;->W:La0/e;

    iget-object v1, p1, La0/e;->a:La0/s;

    invoke-virtual {v1}, La0/s;->g()La0/n;

    move-result-object v1

    iget v1, v1, La0/n;->n:I

    sub-int/2addr v1, v2

    iget-object v6, p1, La0/e;->a:La0/s;

    invoke-virtual {v6}, La0/s;->g()La0/n;

    move-result-object v6

    iget-object v6, v6, La0/n;->k:Ljava/lang/Object;

    invoke-static {v6}, Ly4/l;->x(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, La0/o;

    iget v6, v6, La0/o;->a:I

    iget p1, p1, La0/e;->b:I

    add-int/2addr v6, p1

    invoke-static {v1, v6}, Ljava/lang/Math;->min(II)I

    move-result p1

    goto :goto_7

    :cond_13
    iget-object p1, p0, Lb0/n;->W:La0/e;

    iget-object v1, p1, La0/e;->a:La0/s;

    iget-object v1, v1, La0/s;->e:LR0/a;

    iget-object v1, v1, LR0/a;->b:Ljava/lang/Object;

    check-cast v1, Lv0/d0;

    invoke-virtual {v1}, Lv0/d0;->h()I

    move-result v1

    iget p1, p1, La0/e;->b:I

    sub-int/2addr v1, p1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result p1

    :goto_7
    new-instance v1, Lkotlin/jvm/internal/u;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iget-object v6, p0, Lb0/n;->X:Lh4/c;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v7, Lb0/k;

    invoke-direct {v7, p1, p1}, Lb0/k;-><init>(II)V

    iget-object p1, v6, Lh4/c;->J:Ljava/lang/Object;

    check-cast p1, Lx0/b;

    invoke-virtual {p1, v7}, Lx0/b;->b(Ljava/lang/Object;)V

    iput-object v7, v1, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    iget-object p1, p0, Lb0/n;->W:La0/e;

    iget-object p1, p1, La0/e;->a:La0/s;

    invoke-virtual {p1}, La0/s;->g()La0/n;

    move-result-object v6

    iget-object v6, v6, La0/n;->k:Ljava/lang/Object;

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_14

    move v2, v3

    goto :goto_b

    :cond_14
    invoke-virtual {p1}, La0/s;->g()La0/n;

    move-result-object v6

    iget-object v7, v6, La0/n;->p:LV/v0;

    sget-object v8, LV/v0;->I:LV/v0;

    if-ne v7, v8, :cond_15

    invoke-virtual {v6}, La0/n;->g()J

    move-result-wide v6

    const-wide v8, 0xffffffffL

    and-long/2addr v6, v8

    :goto_8
    long-to-int v6, v6

    goto :goto_9

    :cond_15
    invoke-virtual {v6}, La0/n;->g()J

    move-result-wide v6

    const/16 v8, 0x20

    shr-long/2addr v6, v8

    goto :goto_8

    :goto_9
    invoke-virtual {p1}, La0/s;->g()La0/n;

    move-result-object p1

    iget-object v7, p1, La0/n;->k:Ljava/lang/Object;

    invoke-interface {v7}, Ljava/util/Collection;->size()I

    move-result v8

    move v9, v3

    move v10, v9

    :goto_a
    if-ge v9, v8, :cond_16

    invoke-interface {v7, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, La0/o;

    iget v11, v11, La0/o;->q:I

    add-int/2addr v10, v11

    add-int/lit8 v9, v9, 0x1

    goto :goto_a

    :cond_16
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    div-int/2addr v10, v7

    iget p1, p1, La0/n;->r:I

    add-int/2addr v10, p1

    if-nez v10, :cond_17

    goto :goto_b

    :cond_17
    div-int/2addr v6, v10

    if-ge v6, v2, :cond_18

    goto :goto_b

    :cond_18
    move v2, v6

    :goto_b
    mul-int/2addr v2, v5

    iget-object p1, p0, Lb0/n;->W:La0/e;

    iget-object p1, p1, La0/e;->a:La0/s;

    invoke-virtual {p1}, La0/s;->g()La0/n;

    move-result-object p1

    iget p1, p1, La0/n;->n:I

    if-le v2, p1, :cond_19

    move v2, p1

    :cond_19
    :goto_c
    if-nez v4, :cond_1b

    iget-object p1, v1, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    check-cast p1, Lb0/k;

    invoke-virtual {p0, p1, v0}, Lb0/n;->k1(Lb0/k;I)Z

    move-result p1

    if-eqz p1, :cond_1b

    if-ge v3, v2, :cond_1b

    iget-object p1, v1, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    check-cast p1, Lb0/k;

    iget v4, p1, Lb0/k;->a:I

    invoke-virtual {p0, v0}, Lb0/n;->l1(I)Z

    move-result v5

    iget p1, p1, Lb0/k;->b:I

    if-eqz v5, :cond_1a

    add-int/lit8 p1, p1, 0x1

    goto :goto_d

    :cond_1a
    add-int/lit8 v4, v4, -0x1

    :goto_d
    iget-object v5, p0, Lb0/n;->X:Lh4/c;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v6, Lb0/k;

    invoke-direct {v6, v4, p1}, Lb0/k;-><init>(II)V

    iget-object p1, v5, Lh4/c;->J:Ljava/lang/Object;

    check-cast p1, Lx0/b;

    invoke-virtual {p1, v6}, Lx0/b;->b(Ljava/lang/Object;)V

    iget-object p1, p0, Lb0/n;->X:Lh4/c;

    iget-object v4, v1, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    check-cast v4, Lb0/k;

    iget-object p1, p1, Lh4/c;->J:Ljava/lang/Object;

    check-cast p1, Lx0/b;

    invoke-virtual {p1, v4}, Lx0/b;->k(Ljava/lang/Object;)Z

    iput-object v6, v1, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object p1

    invoke-virtual {p1}, Lg1/I;->k()V

    new-instance p1, Lb0/m;

    invoke-direct {p1, p0, v1, v0}, Lb0/m;-><init>(Lb0/n;Lkotlin/jvm/internal/u;I)V

    invoke-interface {p2, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    goto :goto_c

    :cond_1b
    iget-object p1, p0, Lb0/n;->X:Lh4/c;

    iget-object p2, v1, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    check-cast p2, Lb0/k;

    iget-object p1, p1, Lh4/c;->J:Ljava/lang/Object;

    check-cast p1, Lx0/b;

    invoke-virtual {p1, p2}, Lx0/b;->k(Ljava/lang/Object;)Z

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object p0

    invoke-virtual {p0}, Lg1/I;->k()V

    goto :goto_f

    :cond_1c
    :goto_e
    sget-object p0, Lb0/n;->a0:Lb0/l;

    invoke-interface {p2, p0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    move-object v4, p0

    goto :goto_f

    :cond_1d
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Unsupported direction for beyond bounds layout"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1e
    :goto_f
    return-object v4
.end method

.method public static final B(ILG1/i;LM0/v;LN0/c;)Z
    .locals 10

    new-instance v0, Lx0/b;

    const/16 v1, 0x10

    new-array v2, v1, [LM0/v;

    invoke-direct {v0, v2}, Lx0/b;-><init>([Ljava/lang/Object;)V

    iget-object v2, p2, LH0/p;->I:LH0/p;

    iget-boolean v2, v2, LH0/p;->V:Z

    if-nez v2, :cond_0

    const-string v2, "visitChildren called on an unattached node"

    invoke-static {v2}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_0
    new-instance v2, Lx0/b;

    new-array v3, v1, [LH0/p;

    invoke-direct {v2, v3}, Lx0/b;-><init>([Ljava/lang/Object;)V

    iget-object p2, p2, LH0/p;->I:LH0/p;

    iget-object v3, p2, LH0/p;->N:LH0/p;

    if-nez v3, :cond_1

    invoke-static {v2, p2}, Lg1/f;->b(Lx0/b;LH0/p;)V

    goto :goto_0

    :cond_1
    invoke-virtual {v2, v3}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_2
    :goto_0
    iget p2, v2, Lx0/b;->K:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz p2, :cond_c

    add-int/lit8 p2, p2, -0x1

    invoke-virtual {v2, p2}, Lx0/b;->l(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, LH0/p;

    iget v5, p2, LH0/p;->L:I

    and-int/lit16 v5, v5, 0x400

    if-nez v5, :cond_3

    invoke-static {v2, p2}, Lg1/f;->b(Lx0/b;LH0/p;)V

    goto :goto_0

    :cond_3
    :goto_1
    if-eqz p2, :cond_2

    iget v5, p2, LH0/p;->K:I

    and-int/lit16 v5, v5, 0x400

    if-eqz v5, :cond_b

    const/4 v5, 0x0

    move-object v6, v5

    :goto_2
    if-eqz p2, :cond_2

    instance-of v7, p2, LM0/v;

    if-eqz v7, :cond_4

    check-cast p2, LM0/v;

    iget-boolean v7, p2, LH0/p;->V:Z

    if-eqz v7, :cond_a

    invoke-virtual {v0, p2}, Lx0/b;->b(Ljava/lang/Object;)V

    goto :goto_5

    :cond_4
    iget v7, p2, LH0/p;->K:I

    and-int/lit16 v7, v7, 0x400

    if-eqz v7, :cond_a

    instance-of v7, p2, Lg1/n;

    if-eqz v7, :cond_a

    move-object v7, p2

    check-cast v7, Lg1/n;

    iget-object v7, v7, Lg1/n;->X:LH0/p;

    move v8, v4

    :goto_3
    if-eqz v7, :cond_9

    iget v9, v7, LH0/p;->K:I

    and-int/lit16 v9, v9, 0x400

    if-eqz v9, :cond_8

    add-int/lit8 v8, v8, 0x1

    if-ne v8, v3, :cond_5

    move-object p2, v7

    goto :goto_4

    :cond_5
    if-nez v6, :cond_6

    new-instance v6, Lx0/b;

    new-array v9, v1, [LH0/p;

    invoke-direct {v6, v9}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_6
    if-eqz p2, :cond_7

    invoke-virtual {v6, p2}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object p2, v5

    :cond_7
    invoke-virtual {v6, v7}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_8
    :goto_4
    iget-object v7, v7, LH0/p;->N:LH0/p;

    goto :goto_3

    :cond_9
    if-ne v8, v3, :cond_a

    goto :goto_2

    :cond_a
    :goto_5
    invoke-static {v6}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object p2

    goto :goto_2

    :cond_b
    iget-object p2, p2, LH0/p;->N:LH0/p;

    goto :goto_1

    :cond_c
    :goto_6
    iget p2, v0, Lx0/b;->K:I

    if-eqz p2, :cond_10

    invoke-static {v0, p3, p0}, LM0/f;->h(Lx0/b;LN0/c;I)LM0/v;

    move-result-object p2

    if-nez p2, :cond_d

    return v4

    :cond_d
    invoke-virtual {p2}, LM0/v;->l1()LM0/p;

    move-result-object v1

    iget-boolean v1, v1, LM0/p;->a:Z

    if-eqz v1, :cond_e

    invoke-virtual {p1, p2}, LG1/i;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    :cond_e
    invoke-static {p0, p1, p2, p3}, LM0/f;->l(ILG1/i;LM0/v;LN0/c;)Z

    move-result v1

    if-eqz v1, :cond_f

    return v3

    :cond_f
    invoke-virtual {v0, p2}, Lx0/b;->k(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_10
    return v4
.end method

.method public static final C(LM0/v;LM0/v;ILG1/i;)Z
    .locals 12

    invoke-virtual {p0}, LM0/v;->m1()LM0/u;

    move-result-object v0

    sget-object v1, LM0/u;->J:LM0/u;

    if-ne v0, v1, :cond_23

    const/16 v0, 0x10

    new-array v1, v0, [LM0/v;

    iget-object v2, p0, LH0/p;->I:LH0/p;

    iget-boolean v2, v2, LH0/p;->V:Z

    if-nez v2, :cond_0

    const-string v2, "visitChildren called on an unattached node"

    invoke-static {v2}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_0
    new-instance v2, Lx0/b;

    new-array v3, v0, [LH0/p;

    invoke-direct {v2, v3}, Lx0/b;-><init>([Ljava/lang/Object;)V

    iget-object v3, p0, LH0/p;->I:LH0/p;

    iget-object v4, v3, LH0/p;->N:LH0/p;

    const/4 v5, 0x0

    if-nez v4, :cond_1

    invoke-static {v2, v3}, Lg1/f;->b(Lx0/b;LH0/p;)V

    :goto_0
    move v3, v5

    goto :goto_1

    :cond_1
    invoke-virtual {v2, v4}, Lx0/b;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    :goto_1
    iget v4, v2, Lx0/b;->K:I

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v4, :cond_d

    add-int/lit8 v4, v4, -0x1

    invoke-virtual {v2, v4}, Lx0/b;->l(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LH0/p;

    iget v8, v4, LH0/p;->L:I

    and-int/lit16 v8, v8, 0x400

    if-nez v8, :cond_3

    invoke-static {v2, v4}, Lg1/f;->b(Lx0/b;LH0/p;)V

    goto :goto_1

    :cond_3
    :goto_2
    if-eqz v4, :cond_2

    iget v8, v4, LH0/p;->K:I

    and-int/lit16 v8, v8, 0x400

    if-eqz v8, :cond_c

    move-object v8, v7

    :goto_3
    if-eqz v4, :cond_2

    instance-of v9, v4, LM0/v;

    if-eqz v9, :cond_5

    check-cast v4, LM0/v;

    add-int/lit8 v9, v3, 0x1

    array-length v10, v1

    if-ge v10, v9, :cond_4

    array-length v10, v1

    mul-int/lit8 v11, v10, 0x2

    invoke-static {v9, v11}, Ljava/lang/Math;->max(II)I

    move-result v11

    new-array v11, v11, [Ljava/lang/Object;

    invoke-static {v1, v5, v11, v5, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object v1, v11

    :cond_4
    aput-object v4, v1, v3

    move v3, v9

    goto :goto_6

    :cond_5
    iget v9, v4, LH0/p;->K:I

    and-int/lit16 v9, v9, 0x400

    if-eqz v9, :cond_b

    instance-of v9, v4, Lg1/n;

    if-eqz v9, :cond_b

    move-object v9, v4

    check-cast v9, Lg1/n;

    iget-object v9, v9, Lg1/n;->X:LH0/p;

    move v10, v5

    :goto_4
    if-eqz v9, :cond_a

    iget v11, v9, LH0/p;->K:I

    and-int/lit16 v11, v11, 0x400

    if-eqz v11, :cond_9

    add-int/lit8 v10, v10, 0x1

    if-ne v10, v6, :cond_6

    move-object v4, v9

    goto :goto_5

    :cond_6
    if-nez v8, :cond_7

    new-instance v8, Lx0/b;

    new-array v11, v0, [LH0/p;

    invoke-direct {v8, v11}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_7
    if-eqz v4, :cond_8

    invoke-virtual {v8, v4}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v4, v7

    :cond_8
    invoke-virtual {v8, v9}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_9
    :goto_5
    iget-object v9, v9, LH0/p;->N:LH0/p;

    goto :goto_4

    :cond_a
    if-ne v10, v6, :cond_b

    goto :goto_3

    :cond_b
    :goto_6
    invoke-static {v8}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v4

    goto :goto_3

    :cond_c
    iget-object v4, v4, LH0/p;->N:LH0/p;

    goto :goto_2

    :cond_d
    sget-object v2, LM0/w;->I:LM0/w;

    invoke-static {v1, v2, v5, v3}, Ly4/k;->r([Ljava/lang/Object;Ljava/util/Comparator;II)V

    invoke-static {p2, v6}, LM0/d;->a(II)Z

    move-result v2

    if-eqz v2, :cond_10

    invoke-static {v5, v3}, LO3/y3;->j(II)LP4/e;

    move-result-object v2

    iget v3, v2, LP4/c;->I:I

    iget v2, v2, LP4/c;->J:I

    if-gt v3, v2, :cond_13

    move v4, v5

    :goto_7
    if-eqz v4, :cond_e

    aget-object v8, v1, v3

    check-cast v8, LM0/v;

    invoke-static {v8}, LM0/f;->s(LM0/v;)Z

    move-result v9

    if-eqz v9, :cond_e

    invoke-static {v8, p3}, LM0/f;->k(LM0/v;LG1/i;)Z

    move-result v8

    if-eqz v8, :cond_e

    return v6

    :cond_e
    aget-object v8, v1, v3

    invoke-static {v8, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_f

    move v4, v6

    :cond_f
    if-eq v3, v2, :cond_13

    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    :cond_10
    const/4 v2, 0x2

    invoke-static {p2, v2}, LM0/d;->a(II)Z

    move-result v2

    if-eqz v2, :cond_22

    invoke-static {v5, v3}, LO3/y3;->j(II)LP4/e;

    move-result-object v2

    iget v3, v2, LP4/c;->I:I

    iget v2, v2, LP4/c;->J:I

    if-gt v3, v2, :cond_13

    move v4, v5

    :goto_8
    if-eqz v4, :cond_11

    aget-object v8, v1, v2

    check-cast v8, LM0/v;

    invoke-static {v8}, LM0/f;->s(LM0/v;)Z

    move-result v9

    if-eqz v9, :cond_11

    invoke-static {v8, p3}, LM0/f;->a(LM0/v;LG1/i;)Z

    move-result v8

    if-eqz v8, :cond_11

    return v6

    :cond_11
    aget-object v8, v1, v2

    invoke-static {v8, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_12

    move v4, v6

    :cond_12
    if-eq v2, v3, :cond_13

    add-int/lit8 v2, v2, -0x1

    goto :goto_8

    :cond_13
    invoke-static {p2, v6}, LM0/d;->a(II)Z

    move-result p1

    if-nez p1, :cond_21

    invoke-virtual {p0}, LM0/v;->l1()LM0/p;

    move-result-object p1

    iget-boolean p1, p1, LM0/p;->a:Z

    if-eqz p1, :cond_21

    iget-object p1, p0, LH0/p;->I:LH0/p;

    iget-boolean p1, p1, LH0/p;->V:Z

    if-nez p1, :cond_14

    const-string p1, "visitAncestors called on an unattached node"

    invoke-static {p1}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_14
    iget-object p1, p0, LH0/p;->I:LH0/p;

    iget-object p1, p1, LH0/p;->M:LH0/p;

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object p2

    :goto_9
    if-eqz p2, :cond_1f

    iget-object v1, p2, Lg1/I;->m0:Lg1/f0;

    iget-object v1, v1, Lg1/f0;->f:LH0/p;

    iget v1, v1, LH0/p;->L:I

    and-int/lit16 v1, v1, 0x400

    if-eqz v1, :cond_1d

    :goto_a
    if-eqz p1, :cond_1d

    iget v1, p1, LH0/p;->K:I

    and-int/lit16 v1, v1, 0x400

    if-eqz v1, :cond_1c

    move-object v1, p1

    move-object v2, v7

    :goto_b
    if-eqz v1, :cond_1c

    instance-of v3, v1, LM0/v;

    if-eqz v3, :cond_15

    move-object v7, v1

    goto :goto_e

    :cond_15
    iget v3, v1, LH0/p;->K:I

    and-int/lit16 v3, v3, 0x400

    if-eqz v3, :cond_1b

    instance-of v3, v1, Lg1/n;

    if-eqz v3, :cond_1b

    move-object v3, v1

    check-cast v3, Lg1/n;

    iget-object v3, v3, Lg1/n;->X:LH0/p;

    move v4, v5

    :goto_c
    if-eqz v3, :cond_1a

    iget v8, v3, LH0/p;->K:I

    and-int/lit16 v8, v8, 0x400

    if-eqz v8, :cond_19

    add-int/lit8 v4, v4, 0x1

    if-ne v4, v6, :cond_16

    move-object v1, v3

    goto :goto_d

    :cond_16
    if-nez v2, :cond_17

    new-instance v2, Lx0/b;

    new-array v8, v0, [LH0/p;

    invoke-direct {v2, v8}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_17
    if-eqz v1, :cond_18

    invoke-virtual {v2, v1}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v1, v7

    :cond_18
    invoke-virtual {v2, v3}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_19
    :goto_d
    iget-object v3, v3, LH0/p;->N:LH0/p;

    goto :goto_c

    :cond_1a
    if-ne v4, v6, :cond_1b

    goto :goto_b

    :cond_1b
    invoke-static {v2}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v1

    goto :goto_b

    :cond_1c
    iget-object p1, p1, LH0/p;->M:LH0/p;

    goto :goto_a

    :cond_1d
    invoke-virtual {p2}, Lg1/I;->u()Lg1/I;

    move-result-object p2

    if-eqz p2, :cond_1e

    iget-object p1, p2, Lg1/I;->m0:Lg1/f0;

    if-eqz p1, :cond_1e

    iget-object p1, p1, Lg1/f0;->e:Lg1/D0;

    goto :goto_9

    :cond_1e
    move-object p1, v7

    goto :goto_9

    :cond_1f
    :goto_e
    if-nez v7, :cond_20

    goto :goto_f

    :cond_20
    invoke-virtual {p3, p0}, LG1/i;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    :cond_21
    :goto_f
    return v5

    :cond_22
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "This function should only be used for 1-D focus search"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_23
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "This function should only be used within a parent that has focus."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static final D(I)Ljava/lang/Integer;
    .locals 3

    const/4 v0, 0x5

    invoke-static {p0, v0}, LM0/d;->a(II)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 p0, 0x21

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 v0, 0x6

    invoke-static {p0, v0}, LM0/d;->a(II)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 p0, 0x82

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    goto :goto_0

    :cond_1
    const/4 v0, 0x3

    invoke-static {p0, v0}, LM0/d;->a(II)Z

    move-result v0

    if-eqz v0, :cond_2

    const/16 p0, 0x11

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    goto :goto_0

    :cond_2
    const/4 v0, 0x4

    invoke-static {p0, v0}, LM0/d;->a(II)Z

    move-result v0

    if-eqz v0, :cond_3

    const/16 p0, 0x42

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    goto :goto_0

    :cond_3
    const/4 v0, 0x1

    invoke-static {p0, v0}, LM0/d;->a(II)Z

    move-result v1

    const/4 v2, 0x2

    if-eqz v1, :cond_4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    goto :goto_0

    :cond_4
    invoke-static {p0, v2}, LM0/d;->a(II)Z

    move-result p0

    if-eqz p0, :cond_5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    goto :goto_0

    :cond_5
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static final E(I)LM0/d;
    .locals 2

    const/4 v0, 0x2

    const/4 v1, 0x1

    if-eq p0, v1, :cond_5

    if-eq p0, v0, :cond_4

    const/16 v0, 0x11

    if-eq p0, v0, :cond_3

    const/16 v0, 0x21

    if-eq p0, v0, :cond_2

    const/16 v0, 0x42

    if-eq p0, v0, :cond_1

    const/16 v0, 0x82

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    new-instance p0, LM0/d;

    const/4 v0, 0x6

    invoke-direct {p0, v0}, LM0/d;-><init>(I)V

    goto :goto_0

    :cond_1
    new-instance p0, LM0/d;

    const/4 v0, 0x4

    invoke-direct {p0, v0}, LM0/d;-><init>(I)V

    goto :goto_0

    :cond_2
    new-instance p0, LM0/d;

    const/4 v0, 0x5

    invoke-direct {p0, v0}, LM0/d;-><init>(I)V

    goto :goto_0

    :cond_3
    new-instance p0, LM0/d;

    const/4 v0, 0x3

    invoke-direct {p0, v0}, LM0/d;-><init>(I)V

    goto :goto_0

    :cond_4
    new-instance p0, LM0/d;

    invoke-direct {p0, v1}, LM0/d;-><init>(I)V

    goto :goto_0

    :cond_5
    new-instance p0, LM0/d;

    invoke-direct {p0, v0}, LM0/d;-><init>(I)V

    :goto_0
    return-object p0
.end method

.method public static final F(ILG1/i;LM0/v;LN0/c;)Ljava/lang/Boolean;
    .locals 6

    invoke-virtual {p2}, LM0/v;->m1()LM0/u;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    if-eqz v0, :cond_d

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eq v0, v3, :cond_3

    if-eq v0, v2, :cond_d

    if-ne v0, v1, :cond_2

    invoke-virtual {p2}, LM0/v;->l1()LM0/p;

    move-result-object v0

    iget-boolean v0, v0, LM0/p;->a:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1, p2}, LG1/i;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    goto :goto_0

    :cond_0
    if-nez p3, :cond_1

    invoke-static {p2, p0, p1}, LM0/f;->i(LM0/v;ILK4/c;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    goto :goto_0

    :cond_1
    invoke-static {p0, p1, p2, p3}, LM0/f;->B(ILG1/i;LM0/v;LN0/c;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    :goto_0
    return-object p0

    :cond_2
    new-instance p0, LD2/c;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    :cond_3
    invoke-static {p2}, LM0/f;->n(LM0/v;)LM0/v;

    move-result-object v0

    const-string v4, "ActiveParent must have a focusedChild"

    if-eqz v0, :cond_c

    invoke-virtual {v0}, LM0/v;->m1()LM0/u;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Enum;->ordinal()I

    move-result v5

    if-eqz v5, :cond_a

    if-eq v5, v3, :cond_5

    if-eq v5, v2, :cond_a

    if-eq v5, v1, :cond_4

    new-instance p0, LD2/c;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    :cond_4
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_5
    invoke-static {p0, p1, v0, p3}, LM0/f;->F(ILG1/i;LM0/v;LN0/c;)Ljava/lang/Boolean;

    move-result-object v1

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    return-object v1

    :cond_6
    if-nez p3, :cond_9

    invoke-virtual {v0}, LM0/v;->m1()LM0/u;

    move-result-object p3

    sget-object v1, LM0/u;->J:LM0/u;

    if-ne p3, v1, :cond_8

    invoke-static {v0}, LM0/f;->g(LM0/v;)LM0/v;

    move-result-object p3

    if-eqz p3, :cond_7

    invoke-static {p3}, LM0/f;->j(LM0/v;)LN0/c;

    move-result-object p3

    goto :goto_1

    :cond_7
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_8
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Searching for active node in inactive hierarchy"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_9
    :goto_1
    invoke-static {p0, p1, p2, p3}, LM0/f;->l(ILG1/i;LM0/v;LN0/c;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :cond_a
    if-nez p3, :cond_b

    invoke-static {v0}, LM0/f;->j(LM0/v;)LN0/c;

    move-result-object p3

    :cond_b
    invoke-static {p0, p1, p2, p3}, LM0/f;->l(ILG1/i;LM0/v;LN0/c;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :cond_c
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_d
    invoke-static {p2, p0, p1}, LM0/f;->i(LM0/v;ILK4/c;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static final a(LM0/v;LG1/i;)Z
    .locals 7

    invoke-virtual {p0}, LM0/v;->m1()LM0/u;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    if-eqz v0, :cond_8

    const/4 v1, 0x3

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eq v0, v4, :cond_3

    if-eq v0, v3, :cond_8

    if-ne v0, v1, :cond_2

    invoke-static {p0, p1}, LM0/f;->x(LM0/v;LG1/i;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, LM0/v;->l1()LM0/p;

    move-result-object v0

    iget-boolean v0, v0, LM0/p;->a:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1, p0}, LG1/i;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    goto :goto_0

    :cond_0
    move p0, v2

    :goto_0
    if-eqz p0, :cond_9

    :cond_1
    :goto_1
    move v2, v4

    goto :goto_2

    :cond_2
    new-instance p0, LD2/c;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    :cond_3
    invoke-static {p0}, LM0/f;->n(LM0/v;)LM0/v;

    move-result-object v0

    const-string v5, "ActiveParent must have a focusedChild"

    if-eqz v0, :cond_7

    invoke-virtual {v0}, LM0/v;->m1()LM0/u;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Enum;->ordinal()I

    move-result v6

    if-eqz v6, :cond_6

    if-eq v6, v4, :cond_5

    if-eq v6, v3, :cond_6

    if-eq v6, v1, :cond_4

    new-instance p0, LD2/c;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    :cond_4
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_5
    invoke-static {v0, p1}, LM0/f;->a(LM0/v;LG1/i;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {p0, v0, v3, p1}, LM0/f;->m(LM0/v;LM0/v;ILG1/i;)Z

    move-result p0

    if-nez p0, :cond_1

    invoke-virtual {v0}, LM0/v;->l1()LM0/p;

    move-result-object p0

    iget-boolean p0, p0, LM0/p;->a:Z

    if-eqz p0, :cond_9

    invoke-virtual {p1, v0}, LG1/i;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_9

    goto :goto_1

    :cond_6
    invoke-static {p0, v0, v3, p1}, LM0/f;->m(LM0/v;LM0/v;ILG1/i;)Z

    move-result v2

    goto :goto_2

    :cond_7
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_8
    invoke-static {p0, p1}, LM0/f;->x(LM0/v;LG1/i;)Z

    move-result v2

    :cond_9
    :goto_2
    return v2
.end method

.method public static final b(LN0/c;LN0/c;LN0/c;I)Z
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    invoke-static {v3, v2, v0}, LM0/f;->c(ILN0/c;LN0/c;)Z

    move-result v4

    if-nez v4, :cond_e

    invoke-static {v3, v1, v0}, LM0/f;->c(ILN0/c;LN0/c;)Z

    move-result v4

    if-nez v4, :cond_0

    goto/16 :goto_4

    :cond_0
    const/4 v4, 0x3

    invoke-static {v3, v4}, LM0/d;->a(II)Z

    move-result v6

    const-string v8, "This function should only be used for 2-D focus search"

    const/4 v9, 0x6

    const/4 v10, 0x5

    const/4 v11, 0x4

    iget v12, v2, LN0/c;->b:F

    iget v13, v2, LN0/c;->d:F

    iget v14, v2, LN0/c;->a:F

    iget v2, v2, LN0/c;->c:F

    iget v15, v0, LN0/c;->d:F

    iget v5, v0, LN0/c;->b:F

    iget v7, v0, LN0/c;->c:F

    iget v0, v0, LN0/c;->a:F

    if-eqz v6, :cond_1

    cmpl-float v6, v0, v2

    if-ltz v6, :cond_d

    goto :goto_0

    :cond_1
    invoke-static {v3, v11}, LM0/d;->a(II)Z

    move-result v6

    if-eqz v6, :cond_2

    cmpg-float v6, v7, v14

    if-gtz v6, :cond_d

    goto :goto_0

    :cond_2
    invoke-static {v3, v10}, LM0/d;->a(II)Z

    move-result v6

    if-eqz v6, :cond_3

    cmpl-float v6, v5, v13

    if-ltz v6, :cond_d

    goto :goto_0

    :cond_3
    invoke-static {v3, v9}, LM0/d;->a(II)Z

    move-result v6

    if-eqz v6, :cond_11

    cmpg-float v6, v15, v12

    if-gtz v6, :cond_d

    :goto_0
    invoke-static {v3, v4}, LM0/d;->a(II)Z

    move-result v6

    if-nez v6, :cond_d

    invoke-static {v3, v11}, LM0/d;->a(II)Z

    move-result v6

    if-eqz v6, :cond_4

    goto :goto_3

    :cond_4
    invoke-static {v3, v4}, LM0/d;->a(II)Z

    move-result v6

    if-eqz v6, :cond_5

    iget v1, v1, LN0/c;->c:F

    sub-float v1, v0, v1

    goto :goto_1

    :cond_5
    invoke-static {v3, v11}, LM0/d;->a(II)Z

    move-result v6

    if-eqz v6, :cond_6

    iget v1, v1, LN0/c;->a:F

    sub-float/2addr v1, v7

    goto :goto_1

    :cond_6
    invoke-static {v3, v10}, LM0/d;->a(II)Z

    move-result v6

    if-eqz v6, :cond_7

    iget v1, v1, LN0/c;->d:F

    sub-float v1, v5, v1

    goto :goto_1

    :cond_7
    invoke-static {v3, v9}, LM0/d;->a(II)Z

    move-result v6

    if-eqz v6, :cond_10

    iget v1, v1, LN0/c;->b:F

    sub-float/2addr v1, v15

    :goto_1
    const/4 v6, 0x0

    cmpg-float v16, v1, v6

    if-gez v16, :cond_8

    move v1, v6

    :cond_8
    invoke-static {v3, v4}, LM0/d;->a(II)Z

    move-result v4

    if-eqz v4, :cond_9

    sub-float/2addr v0, v14

    goto :goto_2

    :cond_9
    invoke-static {v3, v11}, LM0/d;->a(II)Z

    move-result v0

    if-eqz v0, :cond_a

    sub-float v0, v2, v7

    goto :goto_2

    :cond_a
    invoke-static {v3, v10}, LM0/d;->a(II)Z

    move-result v0

    if-eqz v0, :cond_b

    sub-float v0, v5, v12

    goto :goto_2

    :cond_b
    invoke-static {v3, v9}, LM0/d;->a(II)Z

    move-result v0

    if-eqz v0, :cond_f

    sub-float v0, v13, v15

    :goto_2
    const/high16 v2, 0x3f800000    # 1.0f

    cmpg-float v3, v0, v2

    if-gez v3, :cond_c

    move v0, v2

    :cond_c
    cmpg-float v0, v1, v0

    if-gez v0, :cond_e

    :cond_d
    :goto_3
    const/4 v5, 0x1

    goto :goto_5

    :cond_e
    :goto_4
    const/4 v5, 0x0

    goto :goto_5

    :cond_f
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v8}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_10
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v8}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_11
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v8}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :goto_5
    return v5
.end method

.method public static final c(ILN0/c;LN0/c;)Z
    .locals 3

    const/4 v0, 0x3

    invoke-static {p0, v0}, LM0/d;->a(II)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_3

    const/4 v0, 0x4

    invoke-static {p0, v0}, LM0/d;->a(II)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    :cond_0
    const/4 v0, 0x5

    invoke-static {p0, v0}, LM0/d;->a(II)Z

    move-result v0

    if-nez v0, :cond_2

    const/4 v0, 0x6

    invoke-static {p0, v0}, LM0/d;->a(II)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "This function should only be used for 2-D focus search"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    :goto_0
    iget p0, p2, LN0/c;->a:F

    iget v0, p1, LN0/c;->c:F

    cmpl-float p0, v0, p0

    if-lez p0, :cond_4

    iget p0, p1, LN0/c;->a:F

    iget p1, p2, LN0/c;->c:F

    cmpg-float p0, p0, p1

    if-gez p0, :cond_4

    :goto_1
    move v1, v2

    goto :goto_3

    :cond_3
    :goto_2
    iget p0, p2, LN0/c;->b:F

    iget v0, p1, LN0/c;->d:F

    cmpl-float p0, v0, p0

    if-lez p0, :cond_4

    iget p0, p1, LN0/c;->b:F

    iget p1, p2, LN0/c;->d:F

    cmpg-float p0, p0, p1

    if-gez p0, :cond_4

    goto :goto_1

    :cond_4
    :goto_3
    return v1
.end method

.method public static final d(Landroid/view/View;Lh1/v;)LN0/c;
    .locals 5

    sget-object v0, LM0/f;->a:[I

    invoke-virtual {p0, v0}, Landroid/view/View;->getLocationInWindow([I)V

    const/4 v1, 0x0

    aget v2, v0, v1

    const/4 v3, 0x1

    aget v4, v0, v3

    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationInWindow([I)V

    aget p1, v0, v1

    aget v0, v0, v3

    sub-int/2addr v2, p1

    int-to-float p1, v2

    sub-int/2addr v4, v0

    int-to-float v0, v4

    new-instance v1, LN0/c;

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v2, p1

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    int-to-float p0, p0

    add-float/2addr p0, v0

    invoke-direct {v1, p1, v0, v2, p0}, LN0/c;-><init>(FFFF)V

    return-object v1
.end method

.method public static final e(LM0/v;Z)Z
    .locals 5

    invoke-virtual {p0}, LM0/v;->m1()LM0/u;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    sget-object v1, LM0/u;->L:LM0/u;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_5

    if-eq v0, v3, :cond_2

    const/4 v4, 0x2

    if-eq v0, v4, :cond_1

    const/4 p0, 0x3

    if-ne v0, p0, :cond_0

    :goto_0
    move p1, v3

    goto :goto_2

    :cond_0
    new-instance p0, LD2/c;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    :cond_1
    if-eqz p1, :cond_6

    invoke-static {p0}, Lg1/f;->z(Lg1/m;)Lg1/s0;

    move-result-object v0

    check-cast v0, Lh1/v;

    invoke-virtual {v0}, Lh1/v;->getFocusOwner()LM0/j;

    move-result-object v0

    check-cast v0, LM0/m;

    invoke-virtual {v0, v2}, LM0/m;->g(LM0/v;)V

    sget-object v0, LM0/u;->K:LM0/u;

    invoke-virtual {p0, v0, v1}, LM0/v;->k1(LM0/u;LM0/u;)V

    goto :goto_2

    :cond_2
    invoke-static {p0}, LM0/f;->n(LM0/v;)LM0/v;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-static {v0, p1}, LM0/f;->e(LM0/v;Z)Z

    move-result p1

    goto :goto_1

    :cond_3
    move p1, v3

    :goto_1
    if-eqz p1, :cond_4

    sget-object p1, LM0/u;->J:LM0/u;

    invoke-virtual {p0, p1, v1}, LM0/v;->k1(LM0/u;LM0/u;)V

    goto :goto_0

    :cond_4
    const/4 p1, 0x0

    goto :goto_2

    :cond_5
    invoke-static {p0}, Lg1/f;->z(Lg1/m;)Lg1/s0;

    move-result-object p1

    check-cast p1, Lh1/v;

    invoke-virtual {p1}, Lh1/v;->getFocusOwner()LM0/j;

    move-result-object p1

    check-cast p1, LM0/m;

    invoke-virtual {p1, v2}, LM0/m;->g(LM0/v;)V

    sget-object p1, LM0/u;->I:LM0/u;

    invoke-virtual {p0, p1, v1}, LM0/v;->k1(LM0/u;LM0/u;)V

    goto :goto_0

    :cond_6
    :goto_2
    return p1
.end method

.method public static final f(LM0/v;Lx0/b;)V
    .locals 8

    iget-object v0, p0, LH0/p;->I:LH0/p;

    iget-boolean v0, v0, LH0/p;->V:Z

    if-nez v0, :cond_0

    const-string v0, "visitChildren called on an unattached node"

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_0
    new-instance v0, Lx0/b;

    const/16 v1, 0x10

    new-array v2, v1, [LH0/p;

    invoke-direct {v0, v2}, Lx0/b;-><init>([Ljava/lang/Object;)V

    iget-object p0, p0, LH0/p;->I:LH0/p;

    iget-object v2, p0, LH0/p;->N:LH0/p;

    if-nez v2, :cond_1

    invoke-static {v0, p0}, Lg1/f;->b(Lx0/b;LH0/p;)V

    goto :goto_0

    :cond_1
    invoke-virtual {v0, v2}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_2
    :goto_0
    iget p0, v0, Lx0/b;->K:I

    if-eqz p0, :cond_e

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {v0, p0}, Lx0/b;->l(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, LH0/p;

    iget v2, p0, LH0/p;->L:I

    and-int/lit16 v2, v2, 0x400

    if-nez v2, :cond_3

    invoke-static {v0, p0}, Lg1/f;->b(Lx0/b;LH0/p;)V

    goto :goto_0

    :cond_3
    :goto_1
    if-eqz p0, :cond_2

    iget v2, p0, LH0/p;->K:I

    and-int/lit16 v2, v2, 0x400

    if-eqz v2, :cond_d

    const/4 v2, 0x0

    move-object v3, v2

    :goto_2
    if-eqz p0, :cond_2

    instance-of v4, p0, LM0/v;

    if-eqz v4, :cond_6

    check-cast p0, LM0/v;

    iget-boolean v4, p0, LH0/p;->V:Z

    if-eqz v4, :cond_c

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v4

    iget-boolean v4, v4, Lg1/I;->x0:Z

    if-eqz v4, :cond_4

    goto :goto_5

    :cond_4
    invoke-virtual {p0}, LM0/v;->l1()LM0/p;

    move-result-object v4

    iget-boolean v4, v4, LM0/p;->a:Z

    if-eqz v4, :cond_5

    invoke-virtual {p1, p0}, Lx0/b;->b(Ljava/lang/Object;)V

    goto :goto_5

    :cond_5
    invoke-static {p0, p1}, LM0/f;->f(LM0/v;Lx0/b;)V

    goto :goto_5

    :cond_6
    iget v4, p0, LH0/p;->K:I

    and-int/lit16 v4, v4, 0x400

    if-eqz v4, :cond_c

    instance-of v4, p0, Lg1/n;

    if-eqz v4, :cond_c

    move-object v4, p0

    check-cast v4, Lg1/n;

    iget-object v4, v4, Lg1/n;->X:LH0/p;

    const/4 v5, 0x0

    :goto_3
    const/4 v6, 0x1

    if-eqz v4, :cond_b

    iget v7, v4, LH0/p;->K:I

    and-int/lit16 v7, v7, 0x400

    if-eqz v7, :cond_a

    add-int/lit8 v5, v5, 0x1

    if-ne v5, v6, :cond_7

    move-object p0, v4

    goto :goto_4

    :cond_7
    if-nez v3, :cond_8

    new-instance v3, Lx0/b;

    new-array v6, v1, [LH0/p;

    invoke-direct {v3, v6}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_8
    if-eqz p0, :cond_9

    invoke-virtual {v3, p0}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object p0, v2

    :cond_9
    invoke-virtual {v3, v4}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_a
    :goto_4
    iget-object v4, v4, LH0/p;->N:LH0/p;

    goto :goto_3

    :cond_b
    if-ne v5, v6, :cond_c

    goto :goto_2

    :cond_c
    :goto_5
    invoke-static {v3}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object p0

    goto :goto_2

    :cond_d
    iget-object p0, p0, LH0/p;->N:LH0/p;

    goto :goto_1

    :cond_e
    return-void
.end method

.method public static final g(LM0/v;)LM0/v;
    .locals 1

    invoke-static {p0}, Lg1/f;->z(Lg1/m;)Lg1/s0;

    move-result-object p0

    check-cast p0, Lh1/v;

    invoke-virtual {p0}, Lh1/v;->getFocusOwner()LM0/j;

    move-result-object p0

    check-cast p0, LM0/m;

    iget-object p0, p0, LM0/m;->h:LM0/v;

    if-eqz p0, :cond_0

    iget-boolean v0, p0, LH0/p;->V:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static final h(Lx0/b;LN0/c;I)LM0/v;
    .locals 7

    const/4 v0, 0x3

    invoke-static {p2, v0}, LM0/d;->a(II)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    iget v0, p1, LN0/c;->c:F

    iget v3, p1, LN0/c;->a:F

    sub-float/2addr v0, v3

    int-to-float v2, v2

    add-float/2addr v0, v2

    invoke-virtual {p1, v0, v1}, LN0/c;->h(FF)LN0/c;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x4

    invoke-static {p2, v0}, LM0/d;->a(II)Z

    move-result v0

    if-eqz v0, :cond_1

    iget v0, p1, LN0/c;->c:F

    iget v3, p1, LN0/c;->a:F

    sub-float/2addr v0, v3

    int-to-float v2, v2

    add-float/2addr v0, v2

    neg-float v0, v0

    invoke-virtual {p1, v0, v1}, LN0/c;->h(FF)LN0/c;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x5

    invoke-static {p2, v0}, LM0/d;->a(II)Z

    move-result v0

    if-eqz v0, :cond_2

    iget v0, p1, LN0/c;->d:F

    iget v3, p1, LN0/c;->b:F

    sub-float/2addr v0, v3

    int-to-float v2, v2

    add-float/2addr v0, v2

    invoke-virtual {p1, v1, v0}, LN0/c;->h(FF)LN0/c;

    move-result-object v0

    goto :goto_0

    :cond_2
    const/4 v0, 0x6

    invoke-static {p2, v0}, LM0/d;->a(II)Z

    move-result v0

    if-eqz v0, :cond_5

    iget v0, p1, LN0/c;->d:F

    iget v3, p1, LN0/c;->b:F

    sub-float/2addr v0, v3

    int-to-float v2, v2

    add-float/2addr v0, v2

    neg-float v0, v0

    invoke-virtual {p1, v1, v0}, LN0/c;->h(FF)LN0/c;

    move-result-object v0

    :goto_0
    iget-object v1, p0, Lx0/b;->I:[Ljava/lang/Object;

    iget p0, p0, Lx0/b;->K:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_1
    if-ge v3, p0, :cond_4

    aget-object v4, v1, v3

    check-cast v4, LM0/v;

    invoke-static {v4}, LM0/f;->s(LM0/v;)Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-static {v4}, LM0/f;->j(LM0/v;)LN0/c;

    move-result-object v5

    invoke-static {v5, v0, p1, p2}, LM0/f;->p(LN0/c;LN0/c;LN0/c;I)Z

    move-result v6

    if-eqz v6, :cond_3

    move-object v2, v4

    move-object v0, v5

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_4
    return-object v2

    :cond_5
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "This function should only be used for 2-D focus search"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static final i(LM0/v;ILK4/c;)Z
    .locals 4

    new-instance v0, Lx0/b;

    const/16 v1, 0x10

    new-array v1, v1, [LM0/v;

    invoke-direct {v0, v1}, Lx0/b;-><init>([Ljava/lang/Object;)V

    invoke-static {p0, v0}, LM0/f;->f(LM0/v;Lx0/b;)V

    iget v1, v0, Lx0/b;->K:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-gt v1, v2, :cond_2

    if-nez v1, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    iget-object p0, v0, Lx0/b;->I:[Ljava/lang/Object;

    aget-object p0, p0, v3

    :goto_0
    check-cast p0, LM0/v;

    if-eqz p0, :cond_1

    invoke-interface {p2, p0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    :cond_1
    return v3

    :cond_2
    const/4 v1, 0x7

    invoke-static {p1, v1}, LM0/d;->a(II)Z

    move-result v1

    const/4 v2, 0x4

    if-eqz v1, :cond_3

    move p1, v2

    :cond_3
    invoke-static {p1, v2}, LM0/d;->a(II)Z

    move-result v1

    if-nez v1, :cond_7

    const/4 v1, 0x6

    invoke-static {p1, v1}, LM0/d;->a(II)Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_2

    :cond_4
    const/4 v1, 0x3

    invoke-static {p1, v1}, LM0/d;->a(II)Z

    move-result v1

    if-nez v1, :cond_6

    const/4 v1, 0x5

    invoke-static {p1, v1}, LM0/d;->a(II)Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_1

    :cond_5
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "This function should only be used for 2-D focus search"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6
    :goto_1
    invoke-static {p0}, LM0/f;->j(LM0/v;)LN0/c;

    move-result-object p0

    new-instance v1, LN0/c;

    iget v2, p0, LN0/c;->d:F

    iget p0, p0, LN0/c;->c:F

    invoke-direct {v1, p0, v2, p0, v2}, LN0/c;-><init>(FFFF)V

    goto :goto_3

    :cond_7
    :goto_2
    invoke-static {p0}, LM0/f;->j(LM0/v;)LN0/c;

    move-result-object p0

    new-instance v1, LN0/c;

    iget v2, p0, LN0/c;->b:F

    iget p0, p0, LN0/c;->a:F

    invoke-direct {v1, p0, v2, p0, v2}, LN0/c;-><init>(FFFF)V

    :goto_3
    invoke-static {v0, v1, p1}, LM0/f;->h(Lx0/b;LN0/c;I)LM0/v;

    move-result-object p0

    if-eqz p0, :cond_8

    invoke-interface {p2, p0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    :cond_8
    return v3
.end method

.method public static final j(LM0/v;)LN0/c;
    .locals 2

    iget-object p0, p0, LH0/p;->P:Lg1/j0;

    if-eqz p0, :cond_0

    invoke-static {p0}, Le1/d0;->i(Le1/v;)Le1/v;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, p0, v1}, Le1/v;->g0(Le1/v;Z)LN0/c;

    move-result-object p0

    goto :goto_0

    :cond_0
    sget-object p0, LN0/c;->e:LN0/c;

    :goto_0
    return-object p0
.end method

.method public static final k(LM0/v;LG1/i;)Z
    .locals 3

    invoke-virtual {p0}, LM0/v;->m1()LM0/u;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    if-eqz v0, :cond_5

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_5

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    invoke-virtual {p0}, LM0/v;->l1()LM0/p;

    move-result-object v0

    iget-boolean v0, v0, LM0/p;->a:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1, p0}, LG1/i;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    goto :goto_0

    :cond_0
    invoke-static {p0, p1}, LM0/f;->y(LM0/v;LG1/i;)Z

    move-result v1

    goto :goto_0

    :cond_1
    new-instance p0, LD2/c;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    :cond_2
    invoke-static {p0}, LM0/f;->n(LM0/v;)LM0/v;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-static {v0, p1}, LM0/f;->k(LM0/v;LG1/i;)Z

    move-result v2

    if-nez v2, :cond_6

    invoke-static {p0, v0, v1, p1}, LM0/f;->m(LM0/v;LM0/v;ILG1/i;)Z

    move-result p0

    if-eqz p0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    goto :goto_0

    :cond_4
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "ActiveParent must have a focusedChild"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_5
    invoke-static {p0, p1}, LM0/f;->y(LM0/v;LG1/i;)Z

    move-result v1

    :cond_6
    :goto_0
    return v1
.end method

.method public static final l(ILG1/i;LM0/v;LN0/c;)Z
    .locals 8

    invoke-static {p0, p1, p2, p3}, LM0/f;->B(ILG1/i;LM0/v;LN0/c;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    invoke-static {p2}, Lg1/f;->z(Lg1/m;)Lg1/s0;

    move-result-object v0

    check-cast v0, Lh1/v;

    invoke-virtual {v0}, Lh1/v;->getFocusOwner()LM0/j;

    move-result-object v0

    check-cast v0, LM0/m;

    iget-object v2, v0, LM0/m;->h:LM0/v;

    new-instance v0, LM0/x;

    const/4 v7, 0x1

    move-object v1, v0

    move-object v3, p2

    move-object v4, p3

    move v5, p0

    move-object v6, p1

    invoke-direct/range {v1 .. v7}, LM0/x;-><init>(LM0/v;LM0/v;Ljava/lang/Object;ILG1/i;I)V

    invoke-static {p2, p0, v0}, LM0/f;->A(LM0/v;ILK4/c;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static final m(LM0/v;LM0/v;ILG1/i;)Z
    .locals 8

    invoke-static {p0, p1, p2, p3}, LM0/f;->C(LM0/v;LM0/v;ILG1/i;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    invoke-static {p0}, Lg1/f;->z(Lg1/m;)Lg1/s0;

    move-result-object v0

    check-cast v0, Lh1/v;

    invoke-virtual {v0}, Lh1/v;->getFocusOwner()LM0/j;

    move-result-object v0

    check-cast v0, LM0/m;

    iget-object v2, v0, LM0/m;->h:LM0/v;

    new-instance v0, LM0/x;

    const/4 v7, 0x0

    move-object v1, v0

    move-object v3, p0

    move-object v4, p1

    move v5, p2

    move-object v6, p3

    invoke-direct/range {v1 .. v7}, LM0/x;-><init>(LM0/v;LM0/v;Ljava/lang/Object;ILG1/i;I)V

    invoke-static {p0, p2, v0}, LM0/f;->A(LM0/v;ILK4/c;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static final n(LM0/v;)LM0/v;
    .locals 8

    iget-object v0, p0, LH0/p;->I:LH0/p;

    iget-boolean v0, v0, LH0/p;->V:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    if-nez v0, :cond_1

    const-string v0, "visitChildren called on an unattached node"

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_1
    new-instance v0, Lx0/b;

    const/16 v2, 0x10

    new-array v3, v2, [LH0/p;

    invoke-direct {v0, v3}, Lx0/b;-><init>([Ljava/lang/Object;)V

    iget-object p0, p0, LH0/p;->I:LH0/p;

    iget-object v3, p0, LH0/p;->N:LH0/p;

    if-nez v3, :cond_2

    invoke-static {v0, p0}, Lg1/f;->b(Lx0/b;LH0/p;)V

    goto :goto_0

    :cond_2
    invoke-virtual {v0, v3}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_3
    :goto_0
    iget p0, v0, Lx0/b;->K:I

    if-eqz p0, :cond_f

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {v0, p0}, Lx0/b;->l(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, LH0/p;

    iget v3, p0, LH0/p;->L:I

    and-int/lit16 v3, v3, 0x400

    if-nez v3, :cond_4

    invoke-static {v0, p0}, Lg1/f;->b(Lx0/b;LH0/p;)V

    goto :goto_0

    :cond_4
    :goto_1
    if-eqz p0, :cond_3

    iget v3, p0, LH0/p;->K:I

    and-int/lit16 v3, v3, 0x400

    if-eqz v3, :cond_e

    move-object v3, v1

    :goto_2
    if-eqz p0, :cond_3

    instance-of v4, p0, LM0/v;

    const/4 v5, 0x1

    if-eqz v4, :cond_7

    check-cast p0, LM0/v;

    iget-object v4, p0, LH0/p;->I:LH0/p;

    iget-boolean v4, v4, LH0/p;->V:Z

    if-eqz v4, :cond_d

    invoke-virtual {p0}, LM0/v;->m1()LM0/u;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    if-eqz v4, :cond_6

    if-eq v4, v5, :cond_6

    const/4 v5, 0x2

    if-eq v4, v5, :cond_6

    const/4 p0, 0x3

    if-ne v4, p0, :cond_5

    goto :goto_5

    :cond_5
    new-instance p0, LD2/c;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    :cond_6
    return-object p0

    :cond_7
    iget v4, p0, LH0/p;->K:I

    and-int/lit16 v4, v4, 0x400

    if-eqz v4, :cond_d

    instance-of v4, p0, Lg1/n;

    if-eqz v4, :cond_d

    move-object v4, p0

    check-cast v4, Lg1/n;

    iget-object v4, v4, Lg1/n;->X:LH0/p;

    const/4 v6, 0x0

    :goto_3
    if-eqz v4, :cond_c

    iget v7, v4, LH0/p;->K:I

    and-int/lit16 v7, v7, 0x400

    if-eqz v7, :cond_b

    add-int/lit8 v6, v6, 0x1

    if-ne v6, v5, :cond_8

    move-object p0, v4

    goto :goto_4

    :cond_8
    if-nez v3, :cond_9

    new-instance v3, Lx0/b;

    new-array v7, v2, [LH0/p;

    invoke-direct {v3, v7}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_9
    if-eqz p0, :cond_a

    invoke-virtual {v3, p0}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object p0, v1

    :cond_a
    invoke-virtual {v3, v4}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_b
    :goto_4
    iget-object v4, v4, LH0/p;->N:LH0/p;

    goto :goto_3

    :cond_c
    if-ne v6, v5, :cond_d

    goto :goto_2

    :cond_d
    :goto_5
    invoke-static {v3}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object p0

    goto :goto_2

    :cond_e
    iget-object p0, p0, LH0/p;->N:LH0/p;

    goto :goto_1

    :cond_f
    return-object v1
.end method

.method public static final o(I)Z
    .locals 2

    const/4 v0, 0x1

    invoke-static {p0, v0}, LM0/d;->a(II)Z

    move-result v1

    if-nez v1, :cond_1

    const/4 v1, 0x2

    invoke-static {p0, v1}, LM0/d;->a(II)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    return v0
.end method

.method public static final p(LN0/c;LN0/c;LN0/c;I)Z
    .locals 5

    invoke-static {p3, p0, p2}, LM0/f;->q(ILN0/c;LN0/c;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {p3, p1, p2}, LM0/f;->q(ILN0/c;LN0/c;)Z

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_1

    :goto_0
    move v1, v2

    goto :goto_1

    :cond_1
    invoke-static {p2, p0, p1, p3}, LM0/f;->b(LN0/c;LN0/c;LN0/c;I)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    invoke-static {p2, p1, p0, p3}, LM0/f;->b(LN0/c;LN0/c;LN0/c;I)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_1

    :cond_3
    invoke-static {p3, p2, p0}, LM0/f;->r(ILN0/c;LN0/c;)J

    move-result-wide v3

    invoke-static {p3, p2, p1}, LM0/f;->r(ILN0/c;LN0/c;)J

    move-result-wide p0

    cmp-long p0, v3, p0

    if-gez p0, :cond_4

    goto :goto_0

    :cond_4
    :goto_1
    return v1
.end method

.method public static final q(ILN0/c;LN0/c;)Z
    .locals 5

    const/4 v0, 0x3

    invoke-static {p0, v0}, LM0/d;->a(II)Z

    move-result v0

    iget v1, p1, LN0/c;->a:F

    iget v2, p1, LN0/c;->c:F

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v0, :cond_1

    iget p0, p2, LN0/c;->c:F

    cmpl-float p0, p0, v2

    iget p1, p2, LN0/c;->a:F

    if-gtz p0, :cond_0

    cmpl-float p0, p1, v2

    if-ltz p0, :cond_7

    :cond_0
    cmpl-float p0, p1, v1

    if-lez p0, :cond_7

    :goto_0
    move v3, v4

    goto :goto_1

    :cond_1
    const/4 v0, 0x4

    invoke-static {p0, v0}, LM0/d;->a(II)Z

    move-result v0

    if-eqz v0, :cond_3

    iget p0, p2, LN0/c;->a:F

    cmpg-float p0, p0, v1

    iget p1, p2, LN0/c;->c:F

    if-ltz p0, :cond_2

    cmpg-float p0, p1, v1

    if-gtz p0, :cond_7

    :cond_2
    cmpg-float p0, p1, v2

    if-gez p0, :cond_7

    goto :goto_0

    :cond_3
    const/4 v0, 0x5

    invoke-static {p0, v0}, LM0/d;->a(II)Z

    move-result v0

    iget v1, p1, LN0/c;->b:F

    iget p1, p1, LN0/c;->d:F

    if-eqz v0, :cond_5

    iget p0, p2, LN0/c;->d:F

    cmpl-float p0, p0, p1

    iget p2, p2, LN0/c;->b:F

    if-gtz p0, :cond_4

    cmpl-float p0, p2, p1

    if-ltz p0, :cond_7

    :cond_4
    cmpl-float p0, p2, v1

    if-lez p0, :cond_7

    goto :goto_0

    :cond_5
    const/4 v0, 0x6

    invoke-static {p0, v0}, LM0/d;->a(II)Z

    move-result p0

    if-eqz p0, :cond_8

    iget p0, p2, LN0/c;->b:F

    cmpg-float p0, p0, v1

    iget p2, p2, LN0/c;->d:F

    if-ltz p0, :cond_6

    cmpg-float p0, p2, v1

    if-gtz p0, :cond_7

    :cond_6
    cmpg-float p0, p2, p1

    if-gez p0, :cond_7

    goto :goto_0

    :cond_7
    :goto_1
    return v3

    :cond_8
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "This function should only be used for 2-D focus search"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static final r(ILN0/c;LN0/c;)J
    .locals 11

    const/4 v0, 0x3

    invoke-static {p0, v0}, LM0/d;->a(II)Z

    move-result v1

    iget v2, p2, LN0/c;->b:F

    iget v3, p2, LN0/c;->d:F

    iget v4, p2, LN0/c;->a:F

    iget p2, p2, LN0/c;->c:F

    const-string v5, "This function should only be used for 2-D focus search"

    const/4 v6, 0x6

    const/4 v7, 0x5

    const/4 v8, 0x4

    if-eqz v1, :cond_0

    iget v1, p1, LN0/c;->a:F

    sub-float/2addr v1, p2

    goto :goto_0

    :cond_0
    invoke-static {p0, v8}, LM0/d;->a(II)Z

    move-result v1

    if-eqz v1, :cond_1

    iget v1, p1, LN0/c;->c:F

    sub-float v1, v4, v1

    goto :goto_0

    :cond_1
    invoke-static {p0, v7}, LM0/d;->a(II)Z

    move-result v1

    if-eqz v1, :cond_2

    iget v1, p1, LN0/c;->b:F

    sub-float/2addr v1, v3

    goto :goto_0

    :cond_2
    invoke-static {p0, v6}, LM0/d;->a(II)Z

    move-result v1

    if-eqz v1, :cond_8

    iget v1, p1, LN0/c;->d:F

    sub-float v1, v2, v1

    :goto_0
    const/4 v9, 0x0

    cmpg-float v10, v1, v9

    if-gez v10, :cond_3

    move v1, v9

    :cond_3
    float-to-long v9, v1

    invoke-static {p0, v0}, LM0/d;->a(II)Z

    move-result v0

    const/4 v1, 0x2

    if-nez v0, :cond_7

    invoke-static {p0, v8}, LM0/d;->a(II)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_2

    :cond_4
    invoke-static {p0, v7}, LM0/d;->a(II)Z

    move-result v0

    if-nez v0, :cond_6

    invoke-static {p0, v6}, LM0/d;->a(II)Z

    move-result p0

    if-eqz p0, :cond_5

    goto :goto_1

    :cond_5
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6
    :goto_1
    iget p0, p1, LN0/c;->c:F

    iget p1, p1, LN0/c;->a:F

    sub-float/2addr p0, p1

    int-to-float v0, v1

    div-float/2addr p0, v0

    add-float/2addr p0, p1

    sub-float/2addr p2, v4

    div-float/2addr p2, v0

    add-float/2addr p2, v4

    sub-float/2addr p0, p2

    goto :goto_3

    :cond_7
    :goto_2
    iget p0, p1, LN0/c;->d:F

    iget p1, p1, LN0/c;->b:F

    sub-float/2addr p0, p1

    int-to-float p2, v1

    div-float/2addr p0, p2

    add-float/2addr p0, p1

    sub-float/2addr v3, v2

    div-float/2addr v3, p2

    add-float/2addr v3, v2

    sub-float/2addr p0, v3

    :goto_3
    float-to-long p0, p0

    const/16 p2, 0xd

    int-to-long v0, p2

    mul-long/2addr v0, v9

    mul-long/2addr v0, v9

    mul-long/2addr p0, p0

    add-long/2addr p0, v0

    return-wide p0

    :cond_8
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static final s(LM0/v;)Z
    .locals 2

    iget-object v0, p0, LH0/p;->P:Lg1/j0;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lg1/j0;->W:Lg1/I;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lg1/I;->I()Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object p0, p0, LH0/p;->P:Lg1/j0;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lg1/j0;->W:Lg1/I;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lg1/I;->H()Z

    move-result p0

    if-ne p0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static final t(LM0/v;I)LM0/b;
    .locals 6

    invoke-virtual {p0}, LM0/v;->m1()LM0/u;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    sget-object v1, LM0/b;->I:LM0/b;

    if-eqz v0, :cond_9

    sget-object v2, LM0/b;->J:LM0/b;

    const/4 v3, 0x1

    if-eq v0, v3, :cond_2

    const/4 p0, 0x2

    if-eq v0, p0, :cond_1

    const/4 p0, 0x3

    if-ne v0, p0, :cond_0

    goto/16 :goto_3

    :cond_0
    new-instance p0, LD2/c;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    :cond_1
    :goto_0
    move-object v1, v2

    goto :goto_3

    :cond_2
    invoke-static {p0}, LM0/f;->n(LM0/v;)LM0/v;

    move-result-object v0

    if-eqz v0, :cond_8

    invoke-static {v0, p1}, LM0/f;->t(LM0/v;I)LM0/b;

    move-result-object v0

    if-ne v0, v1, :cond_3

    const/4 v0, 0x0

    :cond_3
    if-nez v0, :cond_7

    iget-boolean v0, p0, LM0/v;->Y:Z

    if-nez v0, :cond_9

    iput-boolean v3, p0, LM0/v;->Y:Z

    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, LM0/v;->l1()LM0/p;

    move-result-object v3

    new-instance v4, LM0/a;

    invoke-direct {v4, p1}, LM0/a;-><init>(I)V

    invoke-static {p0}, Lg1/f;->z(Lg1/m;)Lg1/s0;

    move-result-object p1

    check-cast p1, Lh1/v;

    invoke-virtual {p1}, Lh1/v;->getFocusOwner()LM0/j;

    move-result-object p1

    move-object v5, p1

    check-cast v5, LM0/m;

    iget-object v5, v5, LM0/m;->h:LM0/v;

    iget-object v3, v3, LM0/p;->k:Lkotlin/jvm/internal/l;

    invoke-interface {v3, v4}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast p1, LM0/m;

    iget-object p1, p1, LM0/m;->h:LM0/v;

    iget-boolean v3, v4, LM0/a;->b:Z

    if-eqz v3, :cond_4

    sget-object p1, LM0/r;->b:LM0/r;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_1
    iput-boolean v0, p0, LM0/v;->Y:Z

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_2

    :cond_4
    if-eq v5, p1, :cond_6

    if-eqz p1, :cond_6

    :try_start_1
    sget-object p1, LM0/r;->d:LM0/r;

    sget-object v1, LM0/r;->c:LM0/r;

    if-ne p1, v1, :cond_5

    goto :goto_1

    :cond_5
    sget-object v1, LM0/b;->K:LM0/b;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_6
    iput-boolean v0, p0, LM0/v;->Y:Z

    goto :goto_3

    :goto_2
    iput-boolean v0, p0, LM0/v;->Y:Z

    throw p1

    :cond_7
    move-object v1, v0

    goto :goto_3

    :cond_8
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "ActiveParent with no focused child"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_9
    :goto_3
    return-object v1
.end method

.method public static final u(LM0/v;I)LM0/b;
    .locals 4

    iget-boolean v0, p0, LM0/v;->Z:Z

    if-nez v0, :cond_3

    const/4 v0, 0x1

    iput-boolean v0, p0, LM0/v;->Z:Z

    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, LM0/v;->l1()LM0/p;

    move-result-object v1

    new-instance v2, LM0/a;

    invoke-direct {v2, p1}, LM0/a;-><init>(I)V

    invoke-static {p0}, Lg1/f;->z(Lg1/m;)Lg1/s0;

    move-result-object p1

    check-cast p1, Lh1/v;

    invoke-virtual {p1}, Lh1/v;->getFocusOwner()LM0/j;

    move-result-object p1

    move-object v3, p1

    check-cast v3, LM0/m;

    iget-object v3, v3, LM0/m;->h:LM0/v;

    iget-object v1, v1, LM0/p;->j:Lkotlin/jvm/internal/l;

    invoke-interface {v1, v2}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast p1, LM0/m;

    iget-object p1, p1, LM0/m;->h:LM0/v;

    iget-boolean v1, v2, LM0/a;->b:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sget-object v2, LM0/b;->J:LM0/b;

    if-eqz v1, :cond_0

    :try_start_1
    sget-object p1, LM0/r;->b:LM0/r;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    iput-boolean v0, p0, LM0/v;->Z:Z

    return-object v2

    :catchall_0
    move-exception p1

    goto :goto_0

    :cond_0
    if-eq v3, p1, :cond_2

    if-eqz p1, :cond_2

    :try_start_2
    sget-object p1, LM0/r;->d:LM0/r;

    sget-object v1, LM0/r;->c:LM0/r;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-ne p1, v1, :cond_1

    iput-boolean v0, p0, LM0/v;->Z:Z

    return-object v2

    :cond_1
    :try_start_3
    sget-object p1, LM0/b;->K:LM0/b;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    iput-boolean v0, p0, LM0/v;->Z:Z

    return-object p1

    :cond_2
    iput-boolean v0, p0, LM0/v;->Z:Z

    goto :goto_1

    :goto_0
    iput-boolean v0, p0, LM0/v;->Z:Z

    throw p1

    :cond_3
    :goto_1
    sget-object p0, LM0/b;->I:LM0/b;

    return-object p0
.end method

.method public static final v(LM0/v;I)LM0/b;
    .locals 11

    invoke-virtual {p0}, LM0/v;->m1()LM0/u;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    sget-object v1, LM0/b;->I:LM0/b;

    if-eqz v0, :cond_16

    const/4 v2, 0x1

    if-eq v0, v2, :cond_14

    const/4 v3, 0x2

    if-eq v0, v3, :cond_16

    const/4 v4, 0x3

    if-ne v0, v4, :cond_13

    iget-object v0, p0, LH0/p;->I:LH0/p;

    iget-boolean v0, v0, LH0/p;->V:Z

    if-nez v0, :cond_0

    const-string v0, "visitAncestors called on an unattached node"

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, LH0/p;->I:LH0/p;

    iget-object v0, v0, LH0/p;->M:LH0/p;

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object p0

    :goto_0
    const/4 v5, 0x0

    if-eqz p0, :cond_b

    iget-object v6, p0, Lg1/I;->m0:Lg1/f0;

    iget-object v6, v6, Lg1/f0;->f:LH0/p;

    iget v6, v6, LH0/p;->L:I

    and-int/lit16 v6, v6, 0x400

    if-eqz v6, :cond_9

    :goto_1
    if-eqz v0, :cond_9

    iget v6, v0, LH0/p;->K:I

    and-int/lit16 v6, v6, 0x400

    if-eqz v6, :cond_8

    move-object v6, v0

    move-object v7, v5

    :goto_2
    if-eqz v6, :cond_8

    instance-of v8, v6, LM0/v;

    if-eqz v8, :cond_1

    goto :goto_5

    :cond_1
    iget v8, v6, LH0/p;->K:I

    and-int/lit16 v8, v8, 0x400

    if-eqz v8, :cond_7

    instance-of v8, v6, Lg1/n;

    if-eqz v8, :cond_7

    move-object v8, v6

    check-cast v8, Lg1/n;

    iget-object v8, v8, Lg1/n;->X:LH0/p;

    const/4 v9, 0x0

    :goto_3
    if-eqz v8, :cond_6

    iget v10, v8, LH0/p;->K:I

    and-int/lit16 v10, v10, 0x400

    if-eqz v10, :cond_5

    add-int/lit8 v9, v9, 0x1

    if-ne v9, v2, :cond_2

    move-object v6, v8

    goto :goto_4

    :cond_2
    if-nez v7, :cond_3

    new-instance v7, Lx0/b;

    const/16 v10, 0x10

    new-array v10, v10, [LH0/p;

    invoke-direct {v7, v10}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_3
    if-eqz v6, :cond_4

    invoke-virtual {v7, v6}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v6, v5

    :cond_4
    invoke-virtual {v7, v8}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_5
    :goto_4
    iget-object v8, v8, LH0/p;->N:LH0/p;

    goto :goto_3

    :cond_6
    if-ne v9, v2, :cond_7

    goto :goto_2

    :cond_7
    invoke-static {v7}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v6

    goto :goto_2

    :cond_8
    iget-object v0, v0, LH0/p;->M:LH0/p;

    goto :goto_1

    :cond_9
    invoke-virtual {p0}, Lg1/I;->u()Lg1/I;

    move-result-object p0

    if-eqz p0, :cond_a

    iget-object v0, p0, Lg1/I;->m0:Lg1/f0;

    if-eqz v0, :cond_a

    iget-object v0, v0, Lg1/f0;->e:Lg1/D0;

    goto :goto_0

    :cond_a
    move-object v0, v5

    goto :goto_0

    :cond_b
    move-object v6, v5

    :goto_5
    check-cast v6, LM0/v;

    if-nez v6, :cond_c

    return-object v1

    :cond_c
    invoke-virtual {v6}, LM0/v;->m1()LM0/u;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    if-eqz p0, :cond_11

    if-eq p0, v2, :cond_10

    if-eq p0, v3, :cond_f

    if-ne p0, v4, :cond_e

    invoke-static {v6, p1}, LM0/f;->v(LM0/v;I)LM0/b;

    move-result-object p0

    if-ne p0, v1, :cond_d

    goto :goto_6

    :cond_d
    move-object v5, p0

    :goto_6
    if-nez v5, :cond_12

    invoke-static {v6, p1}, LM0/f;->u(LM0/v;I)LM0/b;

    move-result-object v5

    goto :goto_7

    :cond_e
    new-instance p0, LD2/c;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    :cond_f
    sget-object v5, LM0/b;->J:LM0/b;

    goto :goto_7

    :cond_10
    invoke-static {v6, p1}, LM0/f;->v(LM0/v;I)LM0/b;

    move-result-object v5

    goto :goto_7

    :cond_11
    invoke-static {v6, p1}, LM0/f;->u(LM0/v;I)LM0/b;

    move-result-object v5

    :cond_12
    :goto_7
    return-object v5

    :cond_13
    new-instance p0, LD2/c;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    :cond_14
    invoke-static {p0}, LM0/f;->n(LM0/v;)LM0/v;

    move-result-object p0

    if-eqz p0, :cond_15

    invoke-static {p0, p1}, LM0/f;->t(LM0/v;I)LM0/b;

    move-result-object p0

    return-object p0

    :cond_15
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "ActiveParent with no focused child"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_16
    return-object v1
.end method

.method public static final w(LM0/v;)Z
    .locals 16

    move-object/from16 v0, p0

    invoke-static/range {p0 .. p0}, Lg1/f;->z(Lg1/m;)Lg1/s0;

    move-result-object v1

    check-cast v1, Lh1/v;

    invoke-virtual {v1}, Lh1/v;->getFocusOwner()LM0/j;

    move-result-object v1

    check-cast v1, LM0/m;

    iget-object v2, v1, LM0/m;->h:LM0/v;

    invoke-virtual/range {p0 .. p0}, LM0/v;->m1()LM0/u;

    move-result-object v3

    const/4 v4, 0x1

    if-ne v2, v0, :cond_0

    invoke-virtual {v0, v3, v3}, LM0/v;->k1(LM0/u;LM0/u;)V

    return v4

    :cond_0
    const/4 v5, 0x0

    const/4 v6, 0x0

    if-nez v2, :cond_1

    invoke-static/range {p0 .. p0}, Lg1/f;->z(Lg1/m;)Lg1/s0;

    move-result-object v7

    check-cast v7, Lh1/v;

    invoke-virtual {v7}, Lh1/v;->getFocusOwner()LM0/j;

    move-result-object v7

    check-cast v7, LM0/m;

    iget-object v7, v7, LM0/m;->a:Lh1/v;

    invoke-virtual {v7, v6, v6}, Lh1/v;->C(LM0/d;LN0/c;)Z

    move-result v7

    if-nez v7, :cond_1

    return v5

    :cond_1
    const-string v7, "visitAncestors called on an unattached node"

    const/16 v8, 0x10

    if-eqz v2, :cond_d

    new-instance v9, Lx0/b;

    new-array v10, v8, [LM0/v;

    invoke-direct {v9, v10}, Lx0/b;-><init>([Ljava/lang/Object;)V

    iget-object v10, v2, LH0/p;->I:LH0/p;

    iget-boolean v10, v10, LH0/p;->V:Z

    if-nez v10, :cond_2

    invoke-static {v7}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_2
    iget-object v10, v2, LH0/p;->I:LH0/p;

    iget-object v10, v10, LH0/p;->M:LH0/p;

    invoke-static {v2}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v11

    :goto_0
    if-eqz v11, :cond_e

    iget-object v12, v11, Lg1/I;->m0:Lg1/f0;

    iget-object v12, v12, Lg1/f0;->f:LH0/p;

    iget v12, v12, LH0/p;->L:I

    and-int/lit16 v12, v12, 0x400

    if-eqz v12, :cond_b

    :goto_1
    if-eqz v10, :cond_b

    iget v12, v10, LH0/p;->K:I

    and-int/lit16 v12, v12, 0x400

    if-eqz v12, :cond_a

    move-object v13, v6

    move-object v12, v10

    :goto_2
    if-eqz v12, :cond_a

    instance-of v14, v12, LM0/v;

    if-eqz v14, :cond_3

    check-cast v12, LM0/v;

    invoke-virtual {v9, v12}, Lx0/b;->b(Ljava/lang/Object;)V

    goto :goto_6

    :cond_3
    iget v14, v12, LH0/p;->K:I

    and-int/lit16 v14, v14, 0x400

    if-eqz v14, :cond_9

    instance-of v14, v12, Lg1/n;

    if-eqz v14, :cond_9

    move-object v14, v12

    check-cast v14, Lg1/n;

    iget-object v14, v14, Lg1/n;->X:LH0/p;

    move v15, v5

    :goto_3
    if-eqz v14, :cond_8

    iget v6, v14, LH0/p;->K:I

    and-int/lit16 v6, v6, 0x400

    if-eqz v6, :cond_7

    add-int/lit8 v15, v15, 0x1

    if-ne v15, v4, :cond_4

    move-object v12, v14

    goto :goto_4

    :cond_4
    if-nez v13, :cond_5

    new-instance v13, Lx0/b;

    new-array v6, v8, [LH0/p;

    invoke-direct {v13, v6}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_5
    if-eqz v12, :cond_6

    invoke-virtual {v13, v12}, Lx0/b;->b(Ljava/lang/Object;)V

    const/4 v12, 0x0

    :cond_6
    invoke-virtual {v13, v14}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_7
    :goto_4
    iget-object v14, v14, LH0/p;->N:LH0/p;

    const/4 v6, 0x0

    goto :goto_3

    :cond_8
    if-ne v15, v4, :cond_9

    :goto_5
    const/4 v6, 0x0

    goto :goto_2

    :cond_9
    :goto_6
    invoke-static {v13}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v12

    goto :goto_5

    :cond_a
    iget-object v10, v10, LH0/p;->M:LH0/p;

    const/4 v6, 0x0

    goto :goto_1

    :cond_b
    invoke-virtual {v11}, Lg1/I;->u()Lg1/I;

    move-result-object v11

    if-eqz v11, :cond_c

    iget-object v6, v11, Lg1/I;->m0:Lg1/f0;

    if-eqz v6, :cond_c

    iget-object v6, v6, Lg1/f0;->e:Lg1/D0;

    move-object v10, v6

    goto :goto_7

    :cond_c
    const/4 v10, 0x0

    :goto_7
    const/4 v6, 0x0

    goto :goto_0

    :cond_d
    const/4 v9, 0x0

    :cond_e
    new-array v6, v8, [LM0/v;

    iget-object v10, v0, LH0/p;->I:LH0/p;

    iget-boolean v10, v10, LH0/p;->V:Z

    if-nez v10, :cond_f

    invoke-static {v7}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_f
    iget-object v7, v0, LH0/p;->I:LH0/p;

    iget-object v7, v7, LH0/p;->M:LH0/p;

    invoke-static/range {p0 .. p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v10

    move v11, v4

    move v12, v5

    :goto_8
    if-eqz v10, :cond_1f

    iget-object v13, v10, Lg1/I;->m0:Lg1/f0;

    iget-object v13, v13, Lg1/f0;->f:LH0/p;

    iget v13, v13, LH0/p;->L:I

    and-int/lit16 v13, v13, 0x400

    if-eqz v13, :cond_1d

    :goto_9
    if-eqz v7, :cond_1d

    iget v13, v7, LH0/p;->K:I

    and-int/lit16 v13, v13, 0x400

    if-eqz v13, :cond_1c

    move-object v13, v7

    const/4 v14, 0x0

    :goto_a
    if-eqz v13, :cond_1c

    instance-of v15, v13, LM0/v;

    if-eqz v15, :cond_15

    check-cast v13, LM0/v;

    if-eqz v9, :cond_10

    invoke-virtual {v9, v13}, Lx0/b;->k(Ljava/lang/Object;)Z

    move-result v15

    invoke-static {v15}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v15

    goto :goto_b

    :cond_10
    const/4 v15, 0x0

    :goto_b
    if-eqz v15, :cond_11

    invoke-virtual {v15}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v15

    if-nez v15, :cond_13

    :cond_11
    add-int/lit8 v15, v12, 0x1

    array-length v8, v6

    if-ge v8, v15, :cond_12

    array-length v8, v6

    mul-int/lit8 v4, v8, 0x2

    invoke-static {v15, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v6, v5, v4, v5, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object v6, v4

    :cond_12
    aput-object v13, v6, v12

    move v12, v15

    :cond_13
    if-ne v13, v2, :cond_14

    move v11, v5

    :cond_14
    const/16 v15, 0x10

    goto :goto_10

    :cond_15
    iget v4, v13, LH0/p;->K:I

    and-int/lit16 v4, v4, 0x400

    if-eqz v4, :cond_14

    instance-of v4, v13, Lg1/n;

    if-eqz v4, :cond_14

    move-object v4, v13

    check-cast v4, Lg1/n;

    iget-object v4, v4, Lg1/n;->X:LH0/p;

    move v8, v5

    :goto_c
    if-eqz v4, :cond_1a

    iget v15, v4, LH0/p;->K:I

    and-int/lit16 v15, v15, 0x400

    if-eqz v15, :cond_16

    add-int/lit8 v8, v8, 0x1

    const/4 v15, 0x1

    if-ne v8, v15, :cond_17

    move-object v13, v4

    :cond_16
    const/16 v15, 0x10

    goto :goto_e

    :cond_17
    if-nez v14, :cond_18

    new-instance v14, Lx0/b;

    const/16 v15, 0x10

    new-array v5, v15, [LH0/p;

    invoke-direct {v14, v5}, Lx0/b;-><init>([Ljava/lang/Object;)V

    goto :goto_d

    :cond_18
    const/16 v15, 0x10

    :goto_d
    if-eqz v13, :cond_19

    invoke-virtual {v14, v13}, Lx0/b;->b(Ljava/lang/Object;)V

    const/4 v13, 0x0

    :cond_19
    invoke-virtual {v14, v4}, Lx0/b;->b(Ljava/lang/Object;)V

    :goto_e
    iget-object v4, v4, LH0/p;->N:LH0/p;

    const/4 v5, 0x0

    goto :goto_c

    :cond_1a
    const/4 v4, 0x1

    const/16 v15, 0x10

    if-ne v8, v4, :cond_1b

    move v8, v15

    :goto_f
    const/4 v5, 0x0

    goto :goto_a

    :cond_1b
    :goto_10
    invoke-static {v14}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v13

    move v8, v15

    const/4 v4, 0x1

    goto :goto_f

    :cond_1c
    move v15, v8

    iget-object v7, v7, LH0/p;->M:LH0/p;

    move v8, v15

    const/4 v4, 0x1

    const/4 v5, 0x0

    goto/16 :goto_9

    :cond_1d
    move v15, v8

    invoke-virtual {v10}, Lg1/I;->u()Lg1/I;

    move-result-object v10

    if-eqz v10, :cond_1e

    iget-object v4, v10, Lg1/I;->m0:Lg1/f0;

    if-eqz v4, :cond_1e

    iget-object v4, v4, Lg1/f0;->e:Lg1/D0;

    move-object v7, v4

    goto :goto_11

    :cond_1e
    const/4 v7, 0x0

    :goto_11
    move v8, v15

    const/4 v4, 0x1

    const/4 v5, 0x0

    goto/16 :goto_8

    :cond_1f
    if-eqz v11, :cond_20

    if-eqz v2, :cond_20

    const/4 v4, 0x0

    invoke-static {v2, v4}, LM0/f;->e(LM0/v;Z)Z

    move-result v5

    if-nez v5, :cond_20

    return v4

    :cond_20
    new-instance v4, LH1/G;

    const/4 v5, 0x1

    invoke-direct {v4, v5, v0}, LH1/G;-><init>(ILjava/lang/Object;)V

    invoke-static {v0, v4}, Lg1/f;->t(LH0/p;LK4/a;)V

    invoke-virtual/range {p0 .. p0}, LM0/v;->m1()LM0/u;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    if-eqz v4, :cond_23

    const/4 v5, 0x1

    if-eq v4, v5, :cond_22

    const/4 v5, 0x2

    if-eq v4, v5, :cond_23

    const/4 v5, 0x3

    if-ne v4, v5, :cond_21

    goto :goto_12

    :cond_21
    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :cond_22
    :goto_12
    invoke-static/range {p0 .. p0}, Lg1/f;->z(Lg1/m;)Lg1/s0;

    move-result-object v4

    check-cast v4, Lh1/v;

    invoke-virtual {v4}, Lh1/v;->getFocusOwner()LM0/j;

    move-result-object v4

    check-cast v4, LM0/m;

    invoke-virtual {v4, v0}, LM0/m;->g(LM0/v;)V

    :cond_23
    sget-object v4, LM0/u;->L:LM0/u;

    sget-object v5, LM0/u;->J:LM0/u;

    if-eqz v9, :cond_25

    iget v7, v9, Lx0/b;->K:I

    const/4 v8, 0x1

    sub-int/2addr v7, v8

    iget-object v8, v9, Lx0/b;->I:[Ljava/lang/Object;

    array-length v9, v8

    if-ge v7, v9, :cond_25

    :goto_13
    if-ltz v7, :cond_25

    aget-object v9, v8, v7

    check-cast v9, LM0/v;

    iget-object v10, v1, LM0/m;->h:LM0/v;

    if-eq v10, v0, :cond_24

    const/4 v10, 0x0

    return v10

    :cond_24
    invoke-virtual {v9, v5, v4}, LM0/v;->k1(LM0/u;LM0/u;)V

    add-int/lit8 v7, v7, -0x1

    goto :goto_13

    :cond_25
    const/4 v7, 0x1

    sub-int/2addr v12, v7

    array-length v7, v6

    sget-object v8, LM0/u;->I:LM0/u;

    if-ge v12, v7, :cond_28

    :goto_14
    if-ltz v12, :cond_28

    aget-object v7, v6, v12

    check-cast v7, LM0/v;

    iget-object v9, v1, LM0/m;->h:LM0/v;

    if-eq v9, v0, :cond_26

    const/4 v9, 0x0

    return v9

    :cond_26
    if-ne v7, v2, :cond_27

    move-object v9, v8

    goto :goto_15

    :cond_27
    move-object v9, v4

    :goto_15
    invoke-virtual {v7, v9, v5}, LM0/v;->k1(LM0/u;LM0/u;)V

    add-int/lit8 v12, v12, -0x1

    goto :goto_14

    :cond_28
    iget-object v2, v1, LM0/m;->h:LM0/v;

    if-eq v2, v0, :cond_29

    const/4 v2, 0x0

    return v2

    :cond_29
    const/4 v2, 0x0

    invoke-virtual {v0, v3, v8}, LM0/v;->k1(LM0/u;LM0/u;)V

    iget-object v1, v1, LM0/m;->h:LM0/v;

    if-eq v1, v0, :cond_2a

    return v2

    :cond_2a
    const/4 v0, 0x1

    return v0
.end method

.method public static final x(LM0/v;LG1/i;)Z
    .locals 11

    const/16 v0, 0x10

    new-array v1, v0, [LM0/v;

    iget-object v2, p0, LH0/p;->I:LH0/p;

    iget-boolean v2, v2, LH0/p;->V:Z

    if-nez v2, :cond_0

    const-string v2, "visitChildren called on an unattached node"

    invoke-static {v2}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_0
    new-instance v2, Lx0/b;

    new-array v3, v0, [LH0/p;

    invoke-direct {v2, v3}, Lx0/b;-><init>([Ljava/lang/Object;)V

    iget-object p0, p0, LH0/p;->I:LH0/p;

    iget-object v3, p0, LH0/p;->N:LH0/p;

    const/4 v4, 0x0

    if-nez v3, :cond_1

    invoke-static {v2, p0}, Lg1/f;->b(Lx0/b;LH0/p;)V

    :goto_0
    move p0, v4

    goto :goto_1

    :cond_1
    invoke-virtual {v2, v3}, Lx0/b;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    :goto_1
    iget v3, v2, Lx0/b;->K:I

    const/4 v5, 0x1

    if-eqz v3, :cond_d

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v2, v3}, Lx0/b;->l(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LH0/p;

    iget v6, v3, LH0/p;->L:I

    and-int/lit16 v6, v6, 0x400

    if-nez v6, :cond_3

    invoke-static {v2, v3}, Lg1/f;->b(Lx0/b;LH0/p;)V

    goto :goto_1

    :cond_3
    :goto_2
    if-eqz v3, :cond_2

    iget v6, v3, LH0/p;->K:I

    and-int/lit16 v6, v6, 0x400

    if-eqz v6, :cond_c

    const/4 v6, 0x0

    move-object v7, v6

    :goto_3
    if-eqz v3, :cond_2

    instance-of v8, v3, LM0/v;

    if-eqz v8, :cond_5

    check-cast v3, LM0/v;

    add-int/lit8 v8, p0, 0x1

    array-length v9, v1

    if-ge v9, v8, :cond_4

    array-length v9, v1

    mul-int/lit8 v10, v9, 0x2

    invoke-static {v8, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    new-array v10, v10, [Ljava/lang/Object;

    invoke-static {v1, v4, v10, v4, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object v1, v10

    :cond_4
    aput-object v3, v1, p0

    move p0, v8

    goto :goto_6

    :cond_5
    iget v8, v3, LH0/p;->K:I

    and-int/lit16 v8, v8, 0x400

    if-eqz v8, :cond_b

    instance-of v8, v3, Lg1/n;

    if-eqz v8, :cond_b

    move-object v8, v3

    check-cast v8, Lg1/n;

    iget-object v8, v8, Lg1/n;->X:LH0/p;

    move v9, v4

    :goto_4
    if-eqz v8, :cond_a

    iget v10, v8, LH0/p;->K:I

    and-int/lit16 v10, v10, 0x400

    if-eqz v10, :cond_9

    add-int/lit8 v9, v9, 0x1

    if-ne v9, v5, :cond_6

    move-object v3, v8

    goto :goto_5

    :cond_6
    if-nez v7, :cond_7

    new-instance v7, Lx0/b;

    new-array v10, v0, [LH0/p;

    invoke-direct {v7, v10}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_7
    if-eqz v3, :cond_8

    invoke-virtual {v7, v3}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v3, v6

    :cond_8
    invoke-virtual {v7, v8}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_9
    :goto_5
    iget-object v8, v8, LH0/p;->N:LH0/p;

    goto :goto_4

    :cond_a
    if-ne v9, v5, :cond_b

    goto :goto_3

    :cond_b
    :goto_6
    invoke-static {v7}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v3

    goto :goto_3

    :cond_c
    iget-object v3, v3, LH0/p;->N:LH0/p;

    goto :goto_2

    :cond_d
    sget-object v0, LM0/w;->I:LM0/w;

    invoke-static {v1, v0, v4, p0}, Ly4/k;->r([Ljava/lang/Object;Ljava/util/Comparator;II)V

    sub-int/2addr p0, v5

    array-length v0, v1

    if-ge p0, v0, :cond_f

    :goto_7
    if-ltz p0, :cond_f

    aget-object v0, v1, p0

    check-cast v0, LM0/v;

    invoke-static {v0}, LM0/f;->s(LM0/v;)Z

    move-result v2

    if-eqz v2, :cond_e

    invoke-static {v0, p1}, LM0/f;->a(LM0/v;LG1/i;)Z

    move-result v0

    if-eqz v0, :cond_e

    return v5

    :cond_e
    add-int/lit8 p0, p0, -0x1

    goto :goto_7

    :cond_f
    return v4
.end method

.method public static final y(LM0/v;LG1/i;)Z
    .locals 11

    const/16 v0, 0x10

    new-array v1, v0, [LM0/v;

    iget-object v2, p0, LH0/p;->I:LH0/p;

    iget-boolean v2, v2, LH0/p;->V:Z

    if-nez v2, :cond_0

    const-string v2, "visitChildren called on an unattached node"

    invoke-static {v2}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_0
    new-instance v2, Lx0/b;

    new-array v3, v0, [LH0/p;

    invoke-direct {v2, v3}, Lx0/b;-><init>([Ljava/lang/Object;)V

    iget-object p0, p0, LH0/p;->I:LH0/p;

    iget-object v3, p0, LH0/p;->N:LH0/p;

    const/4 v4, 0x0

    if-nez v3, :cond_1

    invoke-static {v2, p0}, Lg1/f;->b(Lx0/b;LH0/p;)V

    :goto_0
    move p0, v4

    goto :goto_1

    :cond_1
    invoke-virtual {v2, v3}, Lx0/b;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    :goto_1
    iget v3, v2, Lx0/b;->K:I

    const/4 v5, 0x1

    if-eqz v3, :cond_d

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v2, v3}, Lx0/b;->l(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LH0/p;

    iget v6, v3, LH0/p;->L:I

    and-int/lit16 v6, v6, 0x400

    if-nez v6, :cond_3

    invoke-static {v2, v3}, Lg1/f;->b(Lx0/b;LH0/p;)V

    goto :goto_1

    :cond_3
    :goto_2
    if-eqz v3, :cond_2

    iget v6, v3, LH0/p;->K:I

    and-int/lit16 v6, v6, 0x400

    if-eqz v6, :cond_c

    const/4 v6, 0x0

    move-object v7, v6

    :goto_3
    if-eqz v3, :cond_2

    instance-of v8, v3, LM0/v;

    if-eqz v8, :cond_5

    check-cast v3, LM0/v;

    add-int/lit8 v8, p0, 0x1

    array-length v9, v1

    if-ge v9, v8, :cond_4

    array-length v9, v1

    mul-int/lit8 v10, v9, 0x2

    invoke-static {v8, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    new-array v10, v10, [Ljava/lang/Object;

    invoke-static {v1, v4, v10, v4, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object v1, v10

    :cond_4
    aput-object v3, v1, p0

    move p0, v8

    goto :goto_6

    :cond_5
    iget v8, v3, LH0/p;->K:I

    and-int/lit16 v8, v8, 0x400

    if-eqz v8, :cond_b

    instance-of v8, v3, Lg1/n;

    if-eqz v8, :cond_b

    move-object v8, v3

    check-cast v8, Lg1/n;

    iget-object v8, v8, Lg1/n;->X:LH0/p;

    move v9, v4

    :goto_4
    if-eqz v8, :cond_a

    iget v10, v8, LH0/p;->K:I

    and-int/lit16 v10, v10, 0x400

    if-eqz v10, :cond_9

    add-int/lit8 v9, v9, 0x1

    if-ne v9, v5, :cond_6

    move-object v3, v8

    goto :goto_5

    :cond_6
    if-nez v7, :cond_7

    new-instance v7, Lx0/b;

    new-array v10, v0, [LH0/p;

    invoke-direct {v7, v10}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_7
    if-eqz v3, :cond_8

    invoke-virtual {v7, v3}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v3, v6

    :cond_8
    invoke-virtual {v7, v8}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_9
    :goto_5
    iget-object v8, v8, LH0/p;->N:LH0/p;

    goto :goto_4

    :cond_a
    if-ne v9, v5, :cond_b

    goto :goto_3

    :cond_b
    :goto_6
    invoke-static {v7}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v3

    goto :goto_3

    :cond_c
    iget-object v3, v3, LH0/p;->N:LH0/p;

    goto :goto_2

    :cond_d
    sget-object v0, LM0/w;->I:LM0/w;

    invoke-static {v1, v0, v4, p0}, Ly4/k;->r([Ljava/lang/Object;Ljava/util/Comparator;II)V

    move v0, v4

    :goto_7
    if-ge v0, p0, :cond_f

    aget-object v2, v1, v0

    check-cast v2, LM0/v;

    invoke-static {v2}, LM0/f;->s(LM0/v;)Z

    move-result v3

    if-eqz v3, :cond_e

    invoke-static {v2, p1}, LM0/f;->k(LM0/v;LG1/i;)Z

    move-result v2

    if-eqz v2, :cond_e

    move v4, v5

    goto :goto_8

    :cond_e
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    :cond_f
    :goto_8
    return v4
.end method

.method public static final z(Landroid/view/View;Ljava/lang/Integer;Landroid/graphics/Rect;)Z
    .locals 3

    if-nez p1, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    move-result p0

    goto/16 :goto_1

    :cond_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-nez v0, :cond_1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1, p2}, Landroid/view/View;->requestFocus(ILandroid/graphics/Rect;)Z

    move-result p0

    goto/16 :goto_1

    :cond_1
    move-object v0, p0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/View;->isFocused()Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 p0, 0x1

    goto/16 :goto_1

    :cond_2
    invoke-virtual {v0}, Landroid/view/View;->isFocusable()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {v0}, Landroid/view/ViewGroup;->hasFocus()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-virtual {v0, p0, p2}, Landroid/view/ViewGroup;->requestFocus(ILandroid/graphics/Rect;)Z

    move-result p0

    goto :goto_1

    :cond_3
    instance-of v1, p0, Lh1/v;

    if-eqz v1, :cond_4

    check-cast p0, Lh1/v;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1, p2}, Lh1/v;->requestFocus(ILandroid/graphics/Rect;)Z

    move-result p0

    goto :goto_1

    :cond_4
    if-eqz p2, :cond_6

    invoke-static {}, Landroid/view/FocusFinder;->getInstance()Landroid/view/FocusFinder;

    move-result-object p0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p0, v0, p2, v1}, Landroid/view/FocusFinder;->findNextFocusFromRect(Landroid/view/ViewGroup;Landroid/graphics/Rect;I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_5

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1, p2}, Landroid/view/View;->requestFocus(ILandroid/graphics/Rect;)Z

    move-result p0

    goto :goto_1

    :cond_5
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-virtual {v0, p0, p2}, Landroid/view/ViewGroup;->requestFocus(ILandroid/graphics/Rect;)Z

    move-result p0

    goto :goto_1

    :cond_6
    invoke-virtual {v0}, Landroid/view/ViewGroup;->hasFocus()Z

    move-result p2

    if-eqz p2, :cond_7

    invoke-virtual {v0}, Landroid/view/ViewGroup;->findFocus()Landroid/view/View;

    move-result-object p2

    goto :goto_0

    :cond_7
    const/4 p2, 0x0

    :goto_0
    invoke-static {}, Landroid/view/FocusFinder;->getInstance()Landroid/view/FocusFinder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v1, v0, p2, v2}, Landroid/view/FocusFinder;->findNextFocus(Landroid/view/ViewGroup;Landroid/view/View;I)Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_8

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-virtual {p2, p0}, Landroid/view/View;->requestFocus(I)Z

    move-result p0

    goto :goto_1

    :cond_8
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/view/View;->requestFocus(I)Z

    move-result p0

    :goto_1
    return p0
.end method
