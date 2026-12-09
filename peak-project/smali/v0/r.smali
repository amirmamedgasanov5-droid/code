.class public final Lv0/r;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public A:I

.field public B:I

.field public C:Z

.field public final D:LF0/x;

.field public final E:Ljava/util/ArrayList;

.field public F:Z

.field public G:Lv0/B0;

.field public H:Lv0/C0;

.field public I:Lv0/F0;

.field public J:Z

.field public K:Lv0/l0;

.field public L:Lw0/a;

.field public final M:Lw0/b;

.field public N:Lv0/a;

.field public O:Lw0/c;

.field public P:LD/c;

.field public final Q:LG0/d;

.field public final R:LB4/i;

.field public S:Z

.field public T:J

.field public U:Lv0/w;

.field public final a:Lg1/H0;

.field public final b:Lv0/u;

.field public final c:Lv0/C0;

.field public final d:LO/O;

.field public final e:Lw0/a;

.field public final f:Lw0/a;

.field public final g:LV/H0;

.field public final h:Lv0/x;

.field public final i:Ljava/util/ArrayList;

.field public j:Lv0/k0;

.field public k:I

.field public l:I

.field public m:I

.field public final n:Lg1/v;

.field public o:[I

.field public p:LO/w;

.field public q:Z

.field public r:Z

.field public final s:Ljava/util/ArrayList;

.field public final t:Lg1/v;

.field public u:Lv0/l0;

.field public v:LO/y;

.field public w:Z

.field public final x:Lg1/v;

.field public y:Z

.field public z:I


# direct methods
.method public constructor <init>(Lg1/H0;Lv0/u;Lv0/C0;LO/O;Lw0/a;Lw0/a;LV/H0;Lv0/x;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv0/r;->a:Lg1/H0;

    iput-object p2, p0, Lv0/r;->b:Lv0/u;

    iput-object p3, p0, Lv0/r;->c:Lv0/C0;

    iput-object p4, p0, Lv0/r;->d:LO/O;

    iput-object p5, p0, Lv0/r;->e:Lw0/a;

    iput-object p6, p0, Lv0/r;->f:Lw0/a;

    iput-object p7, p0, Lv0/r;->g:LV/H0;

    iput-object p8, p0, Lv0/r;->h:Lv0/x;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lv0/r;->i:Ljava/util/ArrayList;

    new-instance p1, Lg1/v;

    invoke-direct {p1}, Lg1/v;-><init>()V

    iput-object p1, p0, Lv0/r;->n:Lg1/v;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lv0/r;->s:Ljava/util/ArrayList;

    new-instance p1, Lg1/v;

    invoke-direct {p1}, Lg1/v;-><init>()V

    iput-object p1, p0, Lv0/r;->t:Lg1/v;

    sget-object p1, LD0/k;->L:LD0/k;

    iput-object p1, p0, Lv0/r;->u:Lv0/l0;

    new-instance p1, Lg1/v;

    invoke-direct {p1}, Lg1/v;-><init>()V

    iput-object p1, p0, Lv0/r;->x:Lg1/v;

    const/4 p1, -0x1

    iput p1, p0, Lv0/r;->z:I

    invoke-virtual {p2}, Lv0/u;->f()Z

    move-result p1

    const/4 p4, 0x1

    const/4 p6, 0x0

    if-nez p1, :cond_1

    invoke-virtual {p2}, Lv0/u;->d()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    move p1, p6

    goto :goto_1

    :cond_1
    :goto_0
    move p1, p4

    :goto_1
    iput-boolean p1, p0, Lv0/r;->C:Z

    new-instance p1, LF0/x;

    const/4 p7, 0x1

    invoke-direct {p1, p7, p0}, LF0/x;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Lv0/r;->D:LF0/x;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lv0/r;->E:Ljava/util/ArrayList;

    invoke-virtual {p3}, Lv0/C0;->e()Lv0/B0;

    move-result-object p1

    invoke-virtual {p1}, Lv0/B0;->c()V

    iput-object p1, p0, Lv0/r;->G:Lv0/B0;

    new-instance p1, Lv0/C0;

    invoke-direct {p1}, Lv0/C0;-><init>()V

    invoke-virtual {p2}, Lv0/u;->f()Z

    move-result p3

    if-eqz p3, :cond_2

    invoke-virtual {p1}, Lv0/C0;->c()V

    :cond_2
    invoke-virtual {p2}, Lv0/u;->d()Z

    move-result p3

    if-eqz p3, :cond_3

    new-instance p3, LO/y;

    invoke-direct {p3}, LO/y;-><init>()V

    iput-object p3, p1, Lv0/C0;->S:LO/y;

    :cond_3
    iput-object p1, p0, Lv0/r;->H:Lv0/C0;

    invoke-virtual {p1}, Lv0/C0;->g()Lv0/F0;

    move-result-object p1

    invoke-virtual {p1, p4}, Lv0/F0;->e(Z)V

    iput-object p1, p0, Lv0/r;->I:Lv0/F0;

    new-instance p1, Lw0/b;

    invoke-direct {p1, p0, p5}, Lw0/b;-><init>(Lv0/r;Lw0/a;)V

    iput-object p1, p0, Lv0/r;->M:Lw0/b;

    iget-object p1, p0, Lv0/r;->H:Lv0/C0;

    invoke-virtual {p1}, Lv0/C0;->e()Lv0/B0;

    move-result-object p1

    :try_start_0
    invoke-virtual {p1, p6}, Lv0/B0;->a(I)Lv0/a;

    move-result-object p3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p1}, Lv0/B0;->c()V

    iput-object p3, p0, Lv0/r;->N:Lv0/a;

    new-instance p1, Lw0/c;

    invoke-direct {p1}, Lw0/c;-><init>()V

    iput-object p1, p0, Lv0/r;->O:Lw0/c;

    new-instance p1, LG0/d;

    invoke-direct {p1, p0}, LG0/d;-><init>(Lv0/r;)V

    iput-object p1, p0, Lv0/r;->Q:LG0/d;

    invoke-virtual {p2}, Lv0/u;->j()LB4/i;

    move-result-object p1

    invoke-virtual {p0}, Lv0/r;->B()LG0/d;

    move-result-object p2

    if-eqz p2, :cond_4

    goto :goto_2

    :cond_4
    sget-object p2, LB4/j;->I:LB4/j;

    :goto_2
    invoke-interface {p1, p2}, LB4/i;->u(LB4/i;)LB4/i;

    move-result-object p1

    iput-object p1, p0, Lv0/r;->R:LB4/i;

    return-void

    :catchall_0
    move-exception p2

    invoke-virtual {p1}, Lv0/B0;->c()V

    throw p2
.end method

.method public static final Q(Lv0/r;IIZI)I
    .locals 9

    iget-object v0, p0, Lv0/r;->G:Lv0/B0;

    invoke-virtual {v0, p2}, Lv0/B0;->j(I)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_6

    invoke-virtual {v0, p2}, Lv0/B0;->i(I)I

    move-result p1

    iget-object p3, v0, Lv0/B0;->b:[I

    invoke-virtual {v0, p3, p2}, Lv0/B0;->p([II)Ljava/lang/Object;

    move-result-object p3

    const/16 p4, 0xce

    if-ne p1, p4, :cond_4

    sget-object p1, Lv0/s;->e:Lv0/a0;

    invoke-static {p3, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-virtual {v0, p2, v2}, Lv0/B0;->h(II)Ljava/lang/Object;

    move-result-object p1

    instance-of p3, p1, Lv0/p;

    if-eqz p3, :cond_0

    check-cast p1, Lv0/p;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_3

    iget-object p1, p1, Lv0/p;->I:Lv0/q;

    iget-object p1, p1, Lv0/q;->e:Ljava/util/LinkedHashSet;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lv0/r;

    iget-object p4, p3, Lv0/r;->c:Lv0/C0;

    iget v1, p4, Lv0/C0;->J:I

    if-lez v1, :cond_2

    iget-object p4, p4, Lv0/C0;->I:[I

    aget p4, p4, v3

    const/high16 v1, 0x4000000

    and-int/2addr p4, v1

    if-eqz p4, :cond_2

    iget-object p4, p3, Lv0/r;->h:Lv0/x;

    iget-object v1, p4, Lv0/x;->L:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    invoke-virtual {p4}, Lv0/x;->p()V

    iget-object v4, p4, Lv0/x;->V:LO/L;

    invoke-static {}, LP3/d5;->b()LO/L;

    move-result-object v5

    iput-object v5, p4, Lv0/x;->V:LO/L;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    :try_start_1
    iget-object v5, p4, Lv0/x;->d0:Lv0/r;

    invoke-virtual {v5, v4}, Lv0/r;->g0(LO/L;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    monitor-exit v1

    new-instance p4, Lw0/a;

    invoke-direct {p4}, Lw0/a;-><init>()V

    iput-object p4, p3, Lv0/r;->L:Lw0/a;

    iget-object v1, p3, Lv0/r;->c:Lv0/C0;

    invoke-virtual {v1}, Lv0/C0;->e()Lv0/B0;

    move-result-object v1

    :try_start_2
    iput-object v1, p3, Lv0/r;->G:Lv0/B0;

    iget-object v4, p3, Lv0/r;->M:Lw0/b;

    iget-object v5, v4, Lw0/b;->b:Lw0/a;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :try_start_3
    iput-object p4, v4, Lw0/b;->b:Lw0/a;

    invoke-virtual {p3, v2}, Lv0/r;->P(I)V

    iget-object p4, p3, Lv0/r;->M:Lw0/b;

    invoke-virtual {p4}, Lw0/b;->c()V

    iget-boolean v6, p4, Lw0/b;->c:Z

    if-eqz v6, :cond_1

    iget-object v6, p4, Lw0/b;->b:Lw0/a;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v7, Lw0/C;->c:Lw0/C;

    iget-object v6, v6, Lw0/a;->a:Lw0/L;

    invoke-virtual {v6, v7}, Lw0/L;->e(Lw0/J;)V

    iget-boolean v6, p4, Lw0/b;->c:Z

    if-eqz v6, :cond_1

    invoke-virtual {p4, v2}, Lw0/b;->e(Z)V

    invoke-virtual {p4, v2}, Lw0/b;->e(Z)V

    iget-object v6, p4, Lw0/b;->b:Lw0/a;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v7, Lw0/m;->c:Lw0/m;

    iget-object v6, v6, Lw0/a;->a:Lw0/L;

    invoke-virtual {v6, v7}, Lw0/L;->e(Lw0/J;)V

    iput-boolean v2, p4, Lw0/b;->c:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :cond_1
    :try_start_4
    iput-object v5, v4, Lw0/b;->b:Lw0/a;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    invoke-virtual {v1}, Lv0/B0;->c()V

    goto :goto_2

    :catchall_0
    move-exception p0

    :try_start_5
    iput-object v5, v4, Lw0/b;->b:Lw0/a;

    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_1
    move-exception p0

    invoke-virtual {v1}, Lv0/B0;->c()V

    throw p0

    :catchall_2
    move-exception p0

    :try_start_6
    iput-object v4, p4, Lv0/x;->V:LO/L;

    throw p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    :catchall_3
    move-exception p0

    monitor-exit v1

    throw p0

    :cond_2
    :goto_2
    iget-object p4, p0, Lv0/r;->b:Lv0/u;

    iget-object p3, p3, Lv0/r;->h:Lv0/x;

    invoke-virtual {p4, p3}, Lv0/u;->q(Lv0/x;)V

    goto/16 :goto_1

    :cond_3
    invoke-virtual {v0, p2}, Lv0/B0;->o(I)I

    move-result v3

    goto/16 :goto_7

    :cond_4
    invoke-virtual {v0, p2}, Lv0/B0;->l(I)Z

    move-result p0

    if-eqz p0, :cond_5

    goto/16 :goto_7

    :cond_5
    invoke-virtual {v0, p2}, Lv0/B0;->o(I)I

    move-result v3

    goto/16 :goto_7

    :cond_6
    invoke-virtual {v0, p2}, Lv0/B0;->d(I)Z

    move-result v1

    if-eqz v1, :cond_e

    iget-object v1, v0, Lv0/B0;->b:[I

    mul-int/lit8 v4, p2, 0x5

    add-int/lit8 v4, v4, 0x3

    aget v1, v1, v4

    add-int/2addr v1, p2

    add-int/lit8 v4, p2, 0x1

    move v5, v2

    :goto_3
    if-ge v4, v1, :cond_c

    invoke-virtual {v0, v4}, Lv0/B0;->l(I)Z

    move-result v6

    if-eqz v6, :cond_7

    iget-object v7, p0, Lv0/r;->M:Lw0/b;

    invoke-virtual {v7}, Lw0/b;->d()V

    iget-object v7, p0, Lv0/r;->M:Lw0/b;

    invoke-virtual {v0, v4}, Lv0/B0;->n(I)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v7}, Lw0/b;->d()V

    iget-object v7, v7, Lw0/b;->h:Ljava/util/ArrayList;

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_7
    if-nez v6, :cond_9

    if-eqz p3, :cond_8

    goto :goto_4

    :cond_8
    move v7, v2

    goto :goto_5

    :cond_9
    :goto_4
    move v7, v3

    :goto_5
    if-eqz v6, :cond_a

    move v8, v2

    goto :goto_6

    :cond_a
    add-int v8, p4, v5

    :goto_6
    invoke-static {p0, p1, v4, v7, v8}, Lv0/r;->Q(Lv0/r;IIZI)I

    move-result v7

    add-int/2addr v5, v7

    if-eqz v6, :cond_b

    iget-object v6, p0, Lv0/r;->M:Lw0/b;

    invoke-virtual {v6}, Lw0/b;->d()V

    iget-object v6, p0, Lv0/r;->M:Lw0/b;

    invoke-virtual {v6}, Lw0/b;->b()V

    :cond_b
    iget-object v6, v0, Lv0/B0;->b:[I

    mul-int/lit8 v7, v4, 0x5

    add-int/lit8 v7, v7, 0x3

    aget v6, v6, v7

    add-int/2addr v4, v6

    goto :goto_3

    :cond_c
    invoke-virtual {v0, p2}, Lv0/B0;->l(I)Z

    move-result p0

    if-eqz p0, :cond_d

    goto :goto_7

    :cond_d
    move v3, v5

    goto :goto_7

    :cond_e
    invoke-virtual {v0, p2}, Lv0/B0;->l(I)Z

    move-result p0

    if-eqz p0, :cond_f

    goto :goto_7

    :cond_f
    invoke-virtual {v0, p2}, Lv0/B0;->o(I)I

    move-result v3

    :goto_7
    return v3
.end method


# virtual methods
.method public final A()Z
    .locals 1

    invoke-virtual {p0}, Lv0/r;->D()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lv0/r;->w:Z

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lv0/r;->z()Lv0/p0;

    move-result-object v0

    if-eqz v0, :cond_0

    iget v0, v0, Lv0/p0;->b:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public final B()LG0/d;
    .locals 1

    iget-boolean v0, p0, Lv0/r;->C:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lv0/r;->Q:LG0/d;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public final C()Z
    .locals 1

    iget-boolean v0, p0, Lv0/r;->S:Z

    return v0
.end method

.method public final D()Z
    .locals 1

    iget-boolean v0, p0, Lv0/r;->S:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lv0/r;->y:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lv0/r;->w:Z

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lv0/r;->z()Lv0/p0;

    move-result-object v0

    if-eqz v0, :cond_1

    iget v0, v0, Lv0/p0;->b:I

    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x0

    :goto_1
    return v0
.end method

.method public final E(Ljava/util/ArrayList;)V
    .locals 4

    iget-object v0, p0, Lv0/r;->f:Lw0/a;

    iget-object v1, p0, Lv0/r;->M:Lw0/b;

    iget-object v2, v1, Lw0/b;->b:Lw0/a;

    :try_start_0
    iput-object v0, v1, Lw0/b;->b:Lw0/a;

    sget-object v3, Lw0/A;->c:Lw0/A;

    iget-object v0, v0, Lw0/a;->a:Lw0/L;

    invoke-virtual {v0, v3}, Lw0/L;->e(Lw0/J;)V

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v0

    const/4 v3, 0x0

    if-gtz v0, :cond_0

    iget-object p1, v1, Lw0/b;->b:Lw0/a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lw0/n;->c:Lw0/n;

    iget-object p1, p1, Lw0/a;->a:Lw0/L;

    invoke-virtual {p1, v0}, Lw0/L;->e(Lw0/J;)V

    iput v3, v1, Lw0/b;->f:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iput-object v2, v1, Lw0/b;->b:Lw0/a;

    return-void

    :cond_0
    :try_start_1
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lx4/f;

    iget-object v0, p1, Lx4/f;->I:Ljava/lang/Object;

    check-cast v0, Lv0/X;

    iget-object p1, p1, Lx4/f;->J:Ljava/lang/Object;

    check-cast p1, Lv0/X;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p1, 0x0

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p1

    iput-object v2, v1, Lw0/b;->b:Lw0/a;

    throw p1
.end method

.method public final F(Lv0/l0;Ljava/lang/Object;)V
    .locals 8

    const v0, 0x78cc281

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v1, v2}, Lv0/r;->V(Ljava/lang/Object;ILjava/lang/Object;I)V

    invoke-virtual {p0}, Lv0/r;->G()Ljava/lang/Object;

    invoke-virtual {p0, p2}, Lv0/r;->l0(Ljava/lang/Object;)V

    iget-wide v3, p0, Lv0/r;->T:J

    int-to-long v5, v0

    :try_start_0
    iput-wide v5, p0, Lv0/r;->T:J

    iget-boolean v0, p0, Lv0/r;->S:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lv0/r;->I:Lv0/F0;

    invoke-static {v0}, Lv0/F0;->y(Lv0/F0;)V

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_2

    :cond_0
    :goto_0
    iget-boolean v0, p0, Lv0/r;->S:Z

    const/4 v5, 0x1

    if-eqz v0, :cond_2

    :cond_1
    move v0, v2

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lv0/r;->G:Lv0/B0;

    invoke-virtual {v0}, Lv0/B0;->f()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    move v0, v5

    :goto_1
    if-eqz v0, :cond_3

    invoke-virtual {p0, p1}, Lv0/r;->M(Lv0/l0;)V

    :cond_3
    sget-object v6, Lv0/s;->c:Lv0/a0;

    const/16 v7, 0xca

    invoke-virtual {p0, v6, v7, p1, v2}, Lv0/r;->V(Ljava/lang/Object;ILjava/lang/Object;I)V

    iput-object v1, p0, Lv0/r;->K:Lv0/l0;

    iget-boolean p1, p0, Lv0/r;->w:Z

    iput-boolean v0, p0, Lv0/r;->w:Z

    new-instance v0, LY/F;

    const/4 v6, 0x4

    invoke-direct {v0, v6, p2}, LY/F;-><init>(ILjava/lang/Object;)V

    new-instance p2, LD0/g;

    const v6, 0x12d6006f

    invoke-direct {p2, v6, v0, v5}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    invoke-static {p0, p2}, LD0/m;->c(Lv0/r;LK4/e;)V

    iput-boolean p1, p0, Lv0/r;->w:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p0, v2}, Lv0/r;->p(Z)V

    iput-object v1, p0, Lv0/r;->K:Lv0/l0;

    iput-wide v3, p0, Lv0/r;->T:J

    invoke-virtual {p0, v2}, Lv0/r;->p(Z)V

    return-void

    :goto_2
    :try_start_1
    new-instance p2, Lv0/o;

    const/4 v0, 0x2

    invoke-direct {p2, v0, p0}, Lv0/o;-><init>(ILv0/r;)V

    invoke-static {p1, p2}, LO3/K;->a(Ljava/lang/Throwable;LK4/a;)Z

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception p1

    invoke-virtual {p0, v2}, Lv0/r;->p(Z)V

    iput-object v1, p0, Lv0/r;->K:Lv0/l0;

    iput-wide v3, p0, Lv0/r;->T:J

    invoke-virtual {p0, v2}, Lv0/r;->p(Z)V

    throw p1
.end method

.method public final G()Ljava/lang/Object;
    .locals 3

    iget-boolean v0, p0, Lv0/r;->S:Z

    sget-object v1, Lv0/n;->a:Lv0/U;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lv0/r;->r:Z

    if-eqz v0, :cond_2

    const-string v0, "A call to createNode(), emitNode() or useNode() expected"

    invoke-static {v0}, Lv0/s;->c(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lv0/r;->G:Lv0/B0;

    invoke-virtual {v0}, Lv0/B0;->m()Ljava/lang/Object;

    move-result-object v0

    iget-boolean v2, p0, Lv0/r;->y:Z

    if-eqz v2, :cond_1

    instance-of v2, v0, Lv0/p;

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    move-object v1, v0

    :cond_2
    :goto_0
    return-object v1
.end method

.method public final H()Ljava/util/List;
    .locals 6

    iget-object v0, p0, Lv0/r;->b:Lv0/u;

    invoke-virtual {v0}, Lv0/u;->h()Lv0/t;

    move-result-object v1

    instance-of v2, v1, Lv0/x;

    if-eqz v2, :cond_0

    check-cast v1, Lv0/x;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    sget-object v2, Ly4/s;->I:Ly4/s;

    if-nez v1, :cond_1

    return-object v2

    :cond_1
    iget-object v1, v1, Lv0/x;->N:Lv0/C0;

    invoke-virtual {v1}, Lv0/C0;->e()Lv0/B0;

    move-result-object v3

    :try_start_0
    iget v4, v3, Lv0/B0;->c:I

    const/4 v5, 0x0

    invoke-static {v3, v0, v5, v4}, LO3/J;->b(Lv0/B0;Lv0/u;II)Ljava/lang/Integer;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    invoke-virtual {v3}, Lv0/B0;->c()V

    if-eqz v0, :cond_2

    invoke-virtual {v1}, Lv0/C0;->e()Lv0/B0;

    move-result-object v1

    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1, v0, v2}, LO3/J;->c(Lv0/B0;ILjava/lang/Integer;)Ljava/util/ArrayList;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-virtual {v1}, Lv0/B0;->c()V

    goto :goto_1

    :catchall_0
    move-exception v0

    invoke-virtual {v1}, Lv0/B0;->c()V

    throw v0

    :cond_2
    :goto_1
    return-object v2

    :catchall_1
    move-exception v0

    invoke-virtual {v3}, Lv0/B0;->c()V

    throw v0
.end method

.method public final I(I)I
    .locals 3

    iget-object v0, p0, Lv0/r;->G:Lv0/B0;

    invoke-virtual {v0, p1}, Lv0/B0;->q(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    const/4 v1, 0x0

    :goto_0
    if-ge v0, p1, :cond_1

    iget-object v2, p0, Lv0/r;->G:Lv0/B0;

    invoke-virtual {v2, v0}, Lv0/B0;->k(I)Z

    move-result v2

    if-nez v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    :cond_0
    iget-object v2, p0, Lv0/r;->G:Lv0/B0;

    iget-object v2, v2, Lv0/B0;->b:[I

    invoke-static {v2, v0}, Lv0/E0;->a([II)I

    move-result v2

    add-int/2addr v0, v2

    goto :goto_0

    :cond_1
    return v1
.end method

.method public final J(Lv0/x;Lv0/x;Ljava/lang/Integer;Ljava/util/List;LK4/a;)Ljava/lang/Object;
    .locals 8

    iget-boolean v0, p0, Lv0/r;->F:Z

    iget v1, p0, Lv0/r;->k:I

    const/4 v2, 0x1

    :try_start_0
    iput-boolean v2, p0, Lv0/r;->F:Z

    const/4 v2, 0x0

    iput v2, p0, Lv0/r;->k:I

    invoke-interface {p4}, Ljava/util/Collection;->size()I

    move-result v3

    move v4, v2

    :goto_0
    const/4 v5, 0x0

    if-ge v4, v3, :cond_1

    invoke-interface {p4, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lx4/f;

    iget-object v7, v6, Lx4/f;->I:Ljava/lang/Object;

    check-cast v7, Lv0/p0;

    iget-object v6, v6, Lx4/f;->J:Ljava/lang/Object;

    if-eqz v6, :cond_0

    invoke-virtual {p0, v7, v6}, Lv0/r;->f0(Lv0/p0;Ljava/lang/Object;)Z

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_4

    :cond_0
    invoke-virtual {p0, v7, v5}, Lv0/r;->f0(Lv0/p0;Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    if-eqz p1, :cond_4

    if-eqz p3, :cond_2

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    goto :goto_2

    :cond_2
    const/4 p3, -0x1

    :goto_2
    if-eqz p2, :cond_3

    invoke-virtual {p2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_3

    if-ltz p3, :cond_3

    iput-object p2, p1, Lv0/x;->Z:Lv0/x;

    iput p3, p1, Lv0/x;->a0:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-interface {p5}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    iput-object v5, p1, Lv0/x;->Z:Lv0/x;

    iput v2, p1, Lv0/x;->a0:I

    goto :goto_3

    :catchall_1
    move-exception p2

    iput-object v5, p1, Lv0/x;->Z:Lv0/x;

    iput v2, p1, Lv0/x;->a0:I

    throw p2

    :cond_3
    invoke-interface {p5}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object p2

    :goto_3
    if-nez p2, :cond_5

    :cond_4
    invoke-interface {p5}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object p2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_5
    iput-boolean v0, p0, Lv0/r;->F:Z

    iput v1, p0, Lv0/r;->k:I

    return-object p2

    :goto_4
    iput-boolean v0, p0, Lv0/r;->F:Z

    iput v1, p0, Lv0/r;->k:I

    throw p1
.end method

.method public final K()V
    .locals 37

    move-object/from16 v1, p0

    iget-boolean v0, v1, Lv0/r;->F:Z

    const/4 v2, 0x1

    iput-boolean v2, v1, Lv0/r;->F:Z

    iget-object v3, v1, Lv0/r;->G:Lv0/B0;

    iget v4, v3, Lv0/B0;->i:I

    iget-object v5, v3, Lv0/B0;->b:[I

    mul-int/lit8 v6, v4, 0x5

    const/4 v7, 0x3

    add-int/2addr v6, v7

    aget v5, v5, v6

    add-int/2addr v5, v4

    iget v8, v1, Lv0/r;->k:I

    iget-wide v9, v1, Lv0/r;->T:J

    iget v11, v1, Lv0/r;->l:I

    iget v12, v1, Lv0/r;->m:I

    iget-object v13, v1, Lv0/r;->s:Ljava/util/ArrayList;

    iget v3, v3, Lv0/B0;->g:I

    invoke-static {v3, v13}, Lv0/s;->e(ILjava/util/ArrayList;)I

    move-result v3

    if-gez v3, :cond_0

    add-int/lit8 v3, v3, 0x1

    neg-int v3, v3

    :cond_0
    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v14

    if-ge v3, v14, :cond_1

    invoke-virtual {v13, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lv0/N;

    iget v14, v3, Lv0/N;->b:I

    if-ge v14, v5, :cond_1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    move v2, v4

    const/16 v16, 0x0

    :goto_1
    if-eqz v3, :cond_2a

    iget v15, v3, Lv0/N;->b:I

    invoke-static {v15, v13}, Lv0/s;->e(ILjava/util/ArrayList;)I

    move-result v14

    if-ltz v14, :cond_2

    invoke-virtual {v13, v14}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lv0/N;

    :cond_2
    iget-object v14, v3, Lv0/N;->c:Ljava/lang/Object;

    const-wide/16 v17, 0x80

    const-wide/16 v19, 0xff

    const-wide v21, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    const/16 v23, 0x7

    iget-object v3, v3, Lv0/N;->a:Lv0/p0;

    if-nez v14, :cond_5

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :goto_2
    move/from16 v24, v0

    :cond_3
    move/from16 v28, v5

    move/from16 v27, v6

    move/from16 v32, v8

    move/from16 v26, v11

    move/from16 v25, v12

    move-object/from16 v29, v13

    :cond_4
    :goto_3
    const/4 v0, 0x1

    goto/16 :goto_a

    :cond_5
    iget-object v7, v3, Lv0/p0;->g:LO/L;

    if-nez v7, :cond_6

    goto :goto_2

    :cond_6
    move/from16 v24, v0

    instance-of v0, v14, Lv0/E;

    if-eqz v0, :cond_7

    check-cast v14, Lv0/E;

    invoke-static {v14, v7}, Lv0/p0;->a(Lv0/E;LO/L;)Z

    move-result v0

    move/from16 v28, v5

    move/from16 v27, v6

    move/from16 v32, v8

    move/from16 v26, v11

    move/from16 v25, v12

    move-object/from16 v29, v13

    goto/16 :goto_a

    :cond_7
    instance-of v0, v14, LO/M;

    if-eqz v0, :cond_3

    check-cast v14, LO/M;

    invoke-virtual {v14}, LO/M;->h()Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object v0, v14, LO/M;->b:[Ljava/lang/Object;

    iget-object v14, v14, LO/M;->a:[J

    move/from16 v25, v12

    array-length v12, v14

    add-int/lit8 v12, v12, -0x2

    move/from16 v28, v5

    move/from16 v27, v6

    if-ltz v12, :cond_c

    move/from16 v26, v11

    const/4 v11, 0x0

    :goto_4
    aget-wide v5, v14, v11

    move-object/from16 v29, v13

    move-object/from16 v30, v14

    not-long v13, v5

    shl-long v13, v13, v23

    and-long/2addr v13, v5

    and-long v13, v13, v21

    cmp-long v13, v13, v21

    if-eqz v13, :cond_b

    sub-int v13, v11, v12

    not-int v13, v13

    ushr-int/lit8 v13, v13, 0x1f

    const/16 v14, 0x8

    rsub-int/lit8 v13, v13, 0x8

    const/4 v14, 0x0

    :goto_5
    if-ge v14, v13, :cond_a

    and-long v31, v5, v19

    cmp-long v31, v31, v17

    if-gez v31, :cond_9

    shl-int/lit8 v31, v11, 0x3

    add-int v31, v31, v14

    move/from16 v32, v8

    aget-object v8, v0, v31

    move-object/from16 v31, v0

    instance-of v0, v8, Lv0/E;

    if-eqz v0, :cond_4

    check-cast v8, Lv0/E;

    invoke-static {v8, v7}, Lv0/p0;->a(Lv0/E;LO/L;)Z

    move-result v0

    if-eqz v0, :cond_8

    goto :goto_3

    :cond_8
    :goto_6
    const/16 v0, 0x8

    goto :goto_7

    :cond_9
    move-object/from16 v31, v0

    move/from16 v32, v8

    goto :goto_6

    :goto_7
    shr-long/2addr v5, v0

    add-int/lit8 v14, v14, 0x1

    move-object/from16 v0, v31

    move/from16 v8, v32

    goto :goto_5

    :cond_a
    move-object/from16 v31, v0

    move/from16 v32, v8

    const/16 v0, 0x8

    if-ne v13, v0, :cond_e

    goto :goto_8

    :cond_b
    move-object/from16 v31, v0

    move/from16 v32, v8

    :goto_8
    if-eq v11, v12, :cond_e

    add-int/lit8 v11, v11, 0x1

    move-object/from16 v13, v29

    move-object/from16 v14, v30

    move-object/from16 v0, v31

    move/from16 v8, v32

    goto :goto_4

    :cond_c
    move/from16 v32, v8

    move/from16 v26, v11

    goto :goto_9

    :cond_d
    move/from16 v28, v5

    move/from16 v27, v6

    move/from16 v32, v8

    move/from16 v26, v11

    move/from16 v25, v12

    :goto_9
    move-object/from16 v29, v13

    :cond_e
    const/4 v0, 0x0

    :goto_a
    if-eqz v0, :cond_21

    iget-object v0, v1, Lv0/r;->G:Lv0/B0;

    invoke-virtual {v0, v15}, Lv0/B0;->r(I)V

    iget-object v0, v1, Lv0/r;->G:Lv0/B0;

    iget v0, v0, Lv0/B0;->g:I

    invoke-virtual {v1, v2, v0, v4}, Lv0/r;->N(III)V

    iget-object v2, v1, Lv0/r;->G:Lv0/B0;

    invoke-virtual {v2, v0}, Lv0/B0;->q(I)I

    move-result v2

    :goto_b
    if-eq v2, v4, :cond_f

    iget-object v5, v1, Lv0/r;->G:Lv0/B0;

    invoke-virtual {v5, v2}, Lv0/B0;->l(I)Z

    move-result v5

    if-nez v5, :cond_f

    iget-object v5, v1, Lv0/r;->G:Lv0/B0;

    invoke-virtual {v5, v2}, Lv0/B0;->q(I)I

    move-result v2

    goto :goto_b

    :cond_f
    iget-object v5, v1, Lv0/r;->G:Lv0/B0;

    invoke-virtual {v5, v2}, Lv0/B0;->l(I)Z

    move-result v5

    if-eqz v5, :cond_10

    const/4 v5, 0x0

    goto :goto_c

    :cond_10
    move/from16 v5, v32

    :goto_c
    if-ne v2, v0, :cond_12

    :cond_11
    const/4 v12, 0x3

    goto :goto_f

    :cond_12
    invoke-virtual {v1, v2}, Lv0/r;->m0(I)I

    move-result v6

    iget-object v7, v1, Lv0/r;->G:Lv0/B0;

    invoke-virtual {v7, v0}, Lv0/B0;->o(I)I

    move-result v7

    sub-int/2addr v6, v7

    add-int/2addr v6, v5

    :cond_13
    if-ge v5, v6, :cond_11

    if-eq v2, v15, :cond_11

    add-int/lit8 v2, v2, 0x1

    :goto_d
    if-ge v2, v15, :cond_11

    iget-object v7, v1, Lv0/r;->G:Lv0/B0;

    iget-object v8, v7, Lv0/B0;->b:[I

    mul-int/lit8 v11, v2, 0x5

    const/4 v12, 0x3

    add-int/2addr v11, v12

    aget v8, v8, v11

    add-int/2addr v8, v2

    if-lt v15, v8, :cond_13

    invoke-virtual {v7, v2}, Lv0/B0;->l(I)Z

    move-result v7

    if-eqz v7, :cond_14

    const/4 v2, 0x1

    goto :goto_e

    :cond_14
    invoke-virtual {v1, v2}, Lv0/r;->m0(I)I

    move-result v2

    :goto_e
    add-int/2addr v5, v2

    move v2, v8

    goto :goto_d

    :goto_f
    iput v5, v1, Lv0/r;->k:I

    invoke-virtual {v1, v0}, Lv0/r;->I(I)I

    move-result v2

    iput v2, v1, Lv0/r;->m:I

    iget-object v2, v1, Lv0/r;->G:Lv0/B0;

    invoke-virtual {v2, v0}, Lv0/B0;->q(I)I

    move-result v2

    const/4 v5, 0x0

    int-to-long v6, v5

    move v8, v12

    const/4 v5, 0x0

    :goto_10
    if-ltz v2, :cond_1d

    if-ne v2, v4, :cond_15

    invoke-static {v9, v10, v5}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v13

    :goto_11
    xor-long/2addr v6, v13

    goto/16 :goto_15

    :cond_15
    iget-object v11, v1, Lv0/r;->G:Lv0/B0;

    invoke-virtual {v11, v2}, Lv0/B0;->k(I)Z

    move-result v13

    iget-object v14, v11, Lv0/B0;->b:[I

    if-eqz v13, :cond_18

    invoke-virtual {v11, v14, v2}, Lv0/B0;->p([II)Ljava/lang/Object;

    move-result-object v11

    if-eqz v11, :cond_17

    instance-of v13, v11, Ljava/lang/Enum;

    if-eqz v13, :cond_16

    check-cast v11, Ljava/lang/Enum;

    invoke-virtual {v11}, Ljava/lang/Enum;->ordinal()I

    move-result v11

    goto :goto_13

    :cond_16
    invoke-virtual {v11}, Ljava/lang/Object;->hashCode()I

    move-result v11

    goto :goto_13

    :cond_17
    const/4 v11, 0x0

    goto :goto_13

    :cond_18
    invoke-virtual {v11, v2}, Lv0/B0;->i(I)I

    move-result v13

    const/16 v15, 0xcf

    if-ne v13, v15, :cond_1a

    invoke-virtual {v11, v14, v2}, Lv0/B0;->b([II)Ljava/lang/Object;

    move-result-object v11

    if-eqz v11, :cond_1a

    sget-object v14, Lv0/n;->a:Lv0/U;

    invoke-virtual {v11, v14}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_19

    goto :goto_12

    :cond_19
    invoke-virtual {v11}, Ljava/lang/Object;->hashCode()I

    move-result v13

    :cond_1a
    :goto_12
    move v11, v13

    :goto_13
    const v13, 0x78cc281

    if-ne v11, v13, :cond_1b

    int-to-long v13, v11

    invoke-static {v13, v14, v5}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v13

    goto :goto_11

    :cond_1b
    iget-object v13, v1, Lv0/r;->G:Lv0/B0;

    invoke-virtual {v13, v2}, Lv0/B0;->k(I)Z

    move-result v13

    if-eqz v13, :cond_1c

    const/4 v13, 0x0

    goto :goto_14

    :cond_1c
    invoke-virtual {v1, v2}, Lv0/r;->I(I)I

    move-result v13

    :goto_14
    int-to-long v14, v11

    invoke-static {v14, v15, v8}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v14

    xor-long/2addr v6, v14

    int-to-long v13, v13

    invoke-static {v13, v14, v5}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v13

    xor-long/2addr v6, v13

    add-int/lit8 v8, v8, 0x6

    rem-int/lit8 v8, v8, 0x40

    add-int/lit8 v5, v5, 0x6

    rem-int/lit8 v5, v5, 0x40

    iget-object v11, v1, Lv0/r;->G:Lv0/B0;

    invoke-virtual {v11, v2}, Lv0/B0;->q(I)I

    move-result v2

    goto :goto_10

    :cond_1d
    :goto_15
    iput-wide v6, v1, Lv0/r;->T:J

    const/4 v5, 0x0

    iput-object v5, v1, Lv0/r;->K:Lv0/l0;

    iget-object v2, v3, Lv0/p0;->d:LK4/e;

    if-eqz v2, :cond_20

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v2, v1, v6}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iput-object v5, v1, Lv0/r;->K:Lv0/l0;

    iget-object v2, v1, Lv0/r;->G:Lv0/B0;

    iget-object v3, v2, Lv0/B0;->b:[I

    aget v3, v3, v27

    add-int/2addr v3, v4

    iget v6, v2, Lv0/B0;->g:I

    if-lt v6, v4, :cond_1e

    if-gt v6, v3, :cond_1e

    const/4 v7, 0x1

    goto :goto_16

    :cond_1e
    const/4 v7, 0x0

    :goto_16
    if-nez v7, :cond_1f

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Index "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " is not a parent of "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lv0/s;->c(Ljava/lang/String;)V

    :cond_1f
    iput v4, v2, Lv0/B0;->i:I

    iput v3, v2, Lv0/B0;->h:I

    const/4 v3, 0x0

    iput v3, v2, Lv0/B0;->l:I

    iput v3, v2, Lv0/B0;->m:I

    move v2, v0

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/16 v16, 0x1

    goto/16 :goto_20

    :cond_20
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Invalid restart scope"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_21
    const/4 v5, 0x0

    const/4 v12, 0x3

    iget-object v0, v1, Lv0/r;->E:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v6, v1, Lv0/r;->g:LV/H0;

    invoke-virtual {v6}, LV/H0;->b()V

    iget-object v6, v3, Lv0/p0;->a:Lv0/x;

    if-eqz v6, :cond_26

    iget-object v7, v3, Lv0/p0;->f:LO/D;

    if-eqz v7, :cond_26

    const/4 v8, 0x1

    invoke-virtual {v3, v8}, Lv0/p0;->e(Z)V

    :try_start_0
    iget-object v8, v7, LO/D;->b:[Ljava/lang/Object;

    iget-object v11, v7, LO/D;->c:[I

    iget-object v7, v7, LO/D;->a:[J

    array-length v13, v7

    add-int/lit8 v13, v13, -0x2

    if-ltz v13, :cond_24

    move-object v15, v6

    const/4 v14, 0x0

    :goto_17
    aget-wide v5, v7, v14

    move/from16 v30, v13

    not-long v12, v5

    shl-long v12, v12, v23

    and-long/2addr v12, v5

    and-long v12, v12, v21

    cmp-long v12, v12, v21

    if-eqz v12, :cond_25

    sub-int v12, v14, v30

    not-int v12, v12

    ushr-int/lit8 v12, v12, 0x1f

    const/16 v13, 0x8

    rsub-int/lit8 v12, v12, 0x8

    move-wide/from16 v33, v5

    const/4 v5, 0x0

    :goto_18
    if-ge v5, v12, :cond_23

    and-long v35, v33, v19

    cmp-long v6, v35, v17

    if-gez v6, :cond_22

    shl-int/lit8 v6, v14, 0x3

    add-int/2addr v6, v5

    aget-object v13, v8, v6

    aget v6, v11, v6

    move-object v6, v15

    invoke-virtual {v6, v13}, Lv0/x;->z(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_19
    const/16 v13, 0x8

    goto :goto_1a

    :catchall_0
    move-exception v0

    const/4 v5, 0x0

    goto :goto_1e

    :cond_22
    move-object v6, v15

    goto :goto_19

    :goto_1a
    shr-long v33, v33, v13

    add-int/lit8 v5, v5, 0x1

    move-object v15, v6

    goto :goto_18

    :cond_23
    move-object v6, v15

    const/16 v13, 0x8

    if-ne v12, v13, :cond_24

    :goto_1b
    move/from16 v5, v30

    goto :goto_1c

    :cond_24
    const/4 v5, 0x0

    goto :goto_1d

    :cond_25
    move-object v6, v15

    const/16 v13, 0x8

    goto :goto_1b

    :goto_1c
    if-eq v14, v5, :cond_24

    add-int/lit8 v14, v14, 0x1

    move v13, v5

    move-object v15, v6

    const/4 v12, 0x3

    goto :goto_17

    :goto_1d
    invoke-virtual {v3, v5}, Lv0/p0;->e(Z)V

    goto :goto_1f

    :goto_1e
    invoke-virtual {v3, v5}, Lv0/p0;->e(Z)V

    throw v0

    :cond_26
    const/4 v5, 0x0

    :goto_1f
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v6, 0x1

    sub-int/2addr v3, v6

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :goto_20
    iget-object v0, v1, Lv0/r;->G:Lv0/B0;

    iget v0, v0, Lv0/B0;->g:I

    move-object/from16 v3, v29

    invoke-static {v0, v3}, Lv0/s;->e(ILjava/util/ArrayList;)I

    move-result v0

    if-gez v0, :cond_27

    add-int/lit8 v0, v0, 0x1

    neg-int v0, v0

    :cond_27
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v0, v7, :cond_28

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lv0/N;

    iget v7, v0, Lv0/N;->b:I

    move/from16 v8, v28

    if-ge v7, v8, :cond_29

    goto :goto_21

    :cond_28
    move/from16 v8, v28

    :cond_29
    const/4 v0, 0x0

    :goto_21
    move-object v13, v3

    move v5, v8

    move/from16 v12, v25

    move/from16 v11, v26

    move/from16 v6, v27

    move/from16 v8, v32

    const/4 v7, 0x3

    move-object v3, v0

    move/from16 v0, v24

    goto/16 :goto_1

    :cond_2a
    move/from16 v24, v0

    move/from16 v32, v8

    move/from16 v26, v11

    move/from16 v25, v12

    if-eqz v16, :cond_2b

    invoke-virtual {v1, v2, v4, v4}, Lv0/r;->N(III)V

    iget-object v0, v1, Lv0/r;->G:Lv0/B0;

    invoke-virtual {v0}, Lv0/B0;->t()V

    invoke-virtual {v1, v4}, Lv0/r;->m0(I)I

    move-result v0

    add-int v8, v32, v0

    iput v8, v1, Lv0/r;->k:I

    add-int v11, v26, v0

    iput v11, v1, Lv0/r;->l:I

    move/from16 v0, v25

    iput v0, v1, Lv0/r;->m:I

    goto :goto_22

    :cond_2b
    invoke-virtual/range {p0 .. p0}, Lv0/r;->T()V

    :goto_22
    iput-wide v9, v1, Lv0/r;->T:J

    move/from16 v0, v24

    iput-boolean v0, v1, Lv0/r;->F:Z

    return-void
.end method

.method public final L()V
    .locals 9

    iget-object v0, p0, Lv0/r;->G:Lv0/B0;

    iget v0, v0, Lv0/B0;->g:I

    invoke-virtual {p0, v0}, Lv0/r;->P(I)V

    iget-object v0, p0, Lv0/r;->M:Lw0/b;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lw0/b;->e(Z)V

    iget-object v2, v0, Lw0/b;->a:Lv0/r;

    iget-object v3, v2, Lv0/r;->G:Lv0/B0;

    iget v4, v3, Lv0/B0;->c:I

    if-lez v4, :cond_1

    iget v4, v3, Lv0/B0;->i:I

    iget-object v5, v0, Lw0/b;->d:Lg1/v;

    const/4 v6, -0x2

    invoke-virtual {v5, v6}, Lg1/v;->a(I)I

    move-result v6

    if-eq v6, v4, :cond_1

    iget-boolean v6, v0, Lw0/b;->c:Z

    const/4 v7, 0x1

    if-nez v6, :cond_0

    iget-boolean v6, v0, Lw0/b;->e:Z

    if-eqz v6, :cond_0

    invoke-virtual {v0, v1}, Lw0/b;->e(Z)V

    iget-object v6, v0, Lw0/b;->b:Lw0/a;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v8, Lw0/q;->c:Lw0/q;

    iget-object v6, v6, Lw0/a;->a:Lw0/L;

    invoke-virtual {v6, v8}, Lw0/L;->e(Lw0/J;)V

    iput-boolean v7, v0, Lw0/b;->c:Z

    :cond_0
    if-lez v4, :cond_1

    invoke-virtual {v3, v4}, Lv0/B0;->a(I)Lv0/a;

    move-result-object v3

    invoke-virtual {v5, v4}, Lg1/v;->c(I)V

    invoke-virtual {v0, v1}, Lw0/b;->e(Z)V

    iget-object v4, v0, Lw0/b;->b:Lw0/a;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v5, Lw0/p;->c:Lw0/p;

    iget-object v4, v4, Lw0/a;->a:Lw0/L;

    invoke-virtual {v4, v5}, Lw0/L;->e(Lw0/J;)V

    invoke-static {v4, v1, v3}, LP3/W4;->a(Lw0/L;ILjava/lang/Object;)V

    iput-boolean v7, v0, Lw0/b;->c:Z

    :cond_1
    iget-object v1, v0, Lw0/b;->b:Lw0/a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lw0/y;->c:Lw0/y;

    iget-object v1, v1, Lw0/a;->a:Lw0/L;

    invoke-virtual {v1, v3}, Lw0/L;->e(Lw0/J;)V

    iget v1, v0, Lw0/b;->f:I

    iget-object v2, v2, Lv0/r;->G:Lv0/B0;

    iget-object v3, v2, Lv0/B0;->b:[I

    iget v2, v2, Lv0/B0;->g:I

    mul-int/lit8 v2, v2, 0x5

    add-int/lit8 v2, v2, 0x3

    aget v2, v3, v2

    add-int/2addr v2, v1

    iput v2, v0, Lw0/b;->f:I

    return-void
.end method

.method public final M(Lv0/l0;)V
    .locals 2

    iget-object v0, p0, Lv0/r;->v:LO/y;

    if-nez v0, :cond_0

    new-instance v0, LO/y;

    invoke-direct {v0}, LO/y;-><init>()V

    iput-object v0, p0, Lv0/r;->v:LO/y;

    :cond_0
    iget-object v1, p0, Lv0/r;->G:Lv0/B0;

    iget v1, v1, Lv0/B0;->g:I

    invoke-virtual {v0, v1, p1}, LO/y;->h(ILjava/lang/Object;)V

    return-void
.end method

.method public final N(III)V
    .locals 6

    iget-object v0, p0, Lv0/r;->G:Lv0/B0;

    if-ne p1, p2, :cond_0

    :goto_0
    move p3, p1

    goto/16 :goto_6

    :cond_0
    if-eq p1, p3, :cond_9

    if-ne p2, p3, :cond_1

    goto/16 :goto_6

    :cond_1
    invoke-virtual {v0, p1}, Lv0/B0;->q(I)I

    move-result v1

    if-ne v1, p2, :cond_2

    move p3, p2

    goto/16 :goto_6

    :cond_2
    invoke-virtual {v0, p2}, Lv0/B0;->q(I)I

    move-result v1

    if-ne v1, p1, :cond_3

    goto :goto_0

    :cond_3
    invoke-virtual {v0, p1}, Lv0/B0;->q(I)I

    move-result v1

    invoke-virtual {v0, p2}, Lv0/B0;->q(I)I

    move-result v2

    if-ne v1, v2, :cond_4

    invoke-virtual {v0, p1}, Lv0/B0;->q(I)I

    move-result p3

    goto :goto_6

    :cond_4
    const/4 v1, 0x0

    move v2, p1

    move v3, v1

    :goto_1
    if-lez v2, :cond_5

    if-eq v2, p3, :cond_5

    invoke-virtual {v0, v2}, Lv0/B0;->q(I)I

    move-result v2

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_5
    move v2, p2

    move v4, v1

    :goto_2
    if-lez v2, :cond_6

    if-eq v2, p3, :cond_6

    invoke-virtual {v0, v2}, Lv0/B0;->q(I)I

    move-result v2

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_6
    sub-int p3, v3, v4

    move v5, p1

    move v2, v1

    :goto_3
    if-ge v2, p3, :cond_7

    invoke-virtual {v0, v5}, Lv0/B0;->q(I)I

    move-result v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_7
    sub-int/2addr v4, v3

    move p3, p2

    :goto_4
    if-ge v1, v4, :cond_8

    invoke-virtual {v0, p3}, Lv0/B0;->q(I)I

    move-result p3

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_8
    move v1, p3

    move p3, v5

    :goto_5
    if-eq p3, v1, :cond_9

    invoke-virtual {v0, p3}, Lv0/B0;->q(I)I

    move-result p3

    invoke-virtual {v0, v1}, Lv0/B0;->q(I)I

    move-result v1

    goto :goto_5

    :cond_9
    :goto_6
    if-lez p1, :cond_b

    if-eq p1, p3, :cond_b

    invoke-virtual {v0, p1}, Lv0/B0;->l(I)Z

    move-result v1

    if-eqz v1, :cond_a

    iget-object v1, p0, Lv0/r;->M:Lw0/b;

    invoke-virtual {v1}, Lw0/b;->b()V

    :cond_a
    invoke-virtual {v0, p1}, Lv0/B0;->q(I)I

    move-result p1

    goto :goto_6

    :cond_b
    invoke-virtual {p0, p2, p3}, Lv0/r;->o(II)V

    return-void
.end method

.method public final O()Ljava/lang/Object;
    .locals 3

    iget-boolean v0, p0, Lv0/r;->S:Z

    sget-object v1, Lv0/n;->a:Lv0/U;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lv0/r;->r:Z

    if-eqz v0, :cond_3

    const-string v0, "A call to createNode(), emitNode() or useNode() expected"

    invoke-static {v0}, Lv0/s;->c(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lv0/r;->G:Lv0/B0;

    invoke-virtual {v0}, Lv0/B0;->m()Ljava/lang/Object;

    move-result-object v0

    iget-boolean v2, p0, Lv0/r;->y:Z

    if-eqz v2, :cond_1

    instance-of v2, v0, Lv0/p;

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    instance-of v1, v0, Lv0/y0;

    if-eqz v1, :cond_2

    check-cast v0, Lv0/y0;

    iget-object v1, v0, Lv0/y0;->a:Lv0/x0;

    goto :goto_0

    :cond_2
    move-object v1, v0

    :cond_3
    :goto_0
    return-object v1
.end method

.method public final P(I)V
    .locals 4

    iget-object v0, p0, Lv0/r;->G:Lv0/B0;

    invoke-virtual {v0, p1}, Lv0/B0;->l(I)Z

    move-result v0

    iget-object v1, p0, Lv0/r;->M:Lw0/b;

    if-eqz v0, :cond_0

    invoke-virtual {v1}, Lw0/b;->d()V

    iget-object v2, p0, Lv0/r;->G:Lv0/B0;

    invoke-virtual {v2, p1}, Lv0/B0;->n(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1}, Lw0/b;->d()V

    iget-object v3, v1, Lw0/b;->h:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    const/4 v2, 0x0

    invoke-static {p0, p1, p1, v0, v2}, Lv0/r;->Q(Lv0/r;IIZI)I

    invoke-virtual {v1}, Lw0/b;->d()V

    if-eqz v0, :cond_1

    invoke-virtual {v1}, Lw0/b;->b()V

    :cond_1
    return-void
.end method

.method public final R(IZ)Z
    .locals 2

    const/4 v0, 0x1

    and-int/2addr p1, v0

    const/4 v1, 0x0

    if-nez p1, :cond_3

    iget-boolean p1, p0, Lv0/r;->S:Z

    if-nez p1, :cond_0

    iget-boolean p1, p0, Lv0/r;->y:Z

    if-eqz p1, :cond_3

    :cond_0
    iget-object p1, p0, Lv0/r;->P:LD/c;

    if-nez p1, :cond_1

    return v0

    :cond_1
    invoke-virtual {p0}, Lv0/r;->z()Lv0/p0;

    move-result-object p2

    if-nez p2, :cond_2

    return v0

    :cond_2
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return v0

    :cond_3
    if-nez p2, :cond_5

    invoke-virtual {p0}, Lv0/r;->D()Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    :cond_4
    move v0, v1

    :cond_5
    :goto_0
    return v0
.end method

.method public final S()V
    .locals 16

    move-object/from16 v0, p0

    iget-object v1, v0, Lv0/r;->s:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    iget v1, v0, Lv0/r;->l:I

    iget-object v2, v0, Lv0/r;->G:Lv0/B0;

    invoke-virtual {v2}, Lv0/B0;->s()I

    move-result v2

    add-int/2addr v2, v1

    iput v2, v0, Lv0/r;->l:I

    goto/16 :goto_8

    :cond_0
    iget-object v1, v0, Lv0/r;->G:Lv0/B0;

    invoke-virtual {v1}, Lv0/B0;->g()I

    move-result v2

    iget v3, v1, Lv0/B0;->g:I

    iget v4, v1, Lv0/B0;->h:I

    iget-object v6, v1, Lv0/B0;->b:[I

    if-ge v3, v4, :cond_1

    invoke-virtual {v1, v6, v3}, Lv0/B0;->p([II)Ljava/lang/Object;

    move-result-object v3

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    invoke-virtual {v1}, Lv0/B0;->f()Ljava/lang/Object;

    move-result-object v4

    iget v7, v0, Lv0/r;->m:I

    sget-object v8, Lv0/n;->a:Lv0/U;

    const/16 v9, 0xcf

    const/4 v10, 0x0

    const/4 v11, 0x3

    if-nez v3, :cond_3

    if-eqz v4, :cond_2

    if-ne v2, v9, :cond_2

    invoke-virtual {v4, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_2

    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v12

    iget-wide v13, v0, Lv0/r;->T:J

    invoke-static {v13, v14, v11}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v13

    move-object v15, v6

    int-to-long v5, v12

    xor-long/2addr v5, v13

    invoke-static {v5, v6, v11}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v5

    int-to-long v12, v7

    xor-long/2addr v5, v12

    iput-wide v5, v0, Lv0/r;->T:J

    goto :goto_3

    :cond_2
    move-object v15, v6

    iget-wide v5, v0, Lv0/r;->T:J

    invoke-static {v5, v6, v11}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v5

    int-to-long v12, v2

    xor-long/2addr v5, v12

    invoke-static {v5, v6, v11}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v5

    int-to-long v12, v7

    :goto_1
    xor-long/2addr v5, v12

    iput-wide v5, v0, Lv0/r;->T:J

    goto :goto_3

    :cond_3
    move-object v15, v6

    instance-of v5, v3, Ljava/lang/Enum;

    if-eqz v5, :cond_4

    move-object v5, v3

    check-cast v5, Ljava/lang/Enum;

    invoke-virtual {v5}, Ljava/lang/Enum;->ordinal()I

    move-result v5

    :goto_2
    iget-wide v12, v0, Lv0/r;->T:J

    invoke-static {v12, v13, v11}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v12

    int-to-long v5, v5

    xor-long/2addr v5, v12

    invoke-static {v5, v6, v11}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v5

    int-to-long v12, v10

    goto :goto_1

    :cond_4
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v5

    goto :goto_2

    :goto_3
    iget v5, v1, Lv0/B0;->g:I

    mul-int/lit8 v5, v5, 0x5

    const/4 v6, 0x1

    add-int/2addr v5, v6

    aget v5, v15, v5

    const/high16 v12, 0x40000000    # 2.0f

    and-int/2addr v5, v12

    if-eqz v5, :cond_5

    :goto_4
    const/4 v5, 0x0

    goto :goto_5

    :cond_5
    move v6, v10

    goto :goto_4

    :goto_5
    invoke-virtual {v0, v5, v6}, Lv0/r;->Y(Ljava/lang/Object;Z)V

    invoke-virtual/range {p0 .. p0}, Lv0/r;->K()V

    invoke-virtual {v1}, Lv0/B0;->e()V

    if-nez v3, :cond_7

    if-eqz v4, :cond_6

    if-ne v2, v9, :cond_6

    invoke-virtual {v4, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v1

    iget-wide v2, v0, Lv0/r;->T:J

    int-to-long v4, v7

    xor-long/2addr v2, v4

    invoke-static {v2, v3, v11}, Ljava/lang/Long;->rotateRight(JI)J

    move-result-wide v2

    int-to-long v4, v1

    xor-long v1, v2, v4

    invoke-static {v1, v2, v11}, Ljava/lang/Long;->rotateRight(JI)J

    move-result-wide v1

    iput-wide v1, v0, Lv0/r;->T:J

    goto :goto_8

    :cond_6
    iget-wide v3, v0, Lv0/r;->T:J

    int-to-long v5, v7

    xor-long/2addr v3, v5

    invoke-static {v3, v4, v11}, Ljava/lang/Long;->rotateRight(JI)J

    move-result-wide v3

    int-to-long v1, v2

    xor-long/2addr v1, v3

    :goto_6
    invoke-static {v1, v2, v11}, Ljava/lang/Long;->rotateRight(JI)J

    move-result-wide v1

    iput-wide v1, v0, Lv0/r;->T:J

    goto :goto_8

    :cond_7
    instance-of v1, v3, Ljava/lang/Enum;

    if-eqz v1, :cond_8

    check-cast v3, Ljava/lang/Enum;

    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    :goto_7
    iget-wide v2, v0, Lv0/r;->T:J

    int-to-long v4, v10

    xor-long/2addr v2, v4

    invoke-static {v2, v3, v11}, Ljava/lang/Long;->rotateRight(JI)J

    move-result-wide v2

    int-to-long v4, v1

    xor-long v1, v2, v4

    goto :goto_6

    :cond_8
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v1

    goto :goto_7

    :goto_8
    return-void
.end method

.method public final T()V
    .locals 3

    iget-object v0, p0, Lv0/r;->G:Lv0/B0;

    iget v1, v0, Lv0/B0;->i:I

    if-ltz v1, :cond_0

    mul-int/lit8 v1, v1, 0x5

    add-int/lit8 v1, v1, 0x1

    iget-object v2, v0, Lv0/B0;->b:[I

    aget v1, v2, v1

    const v2, 0x3ffffff

    and-int/2addr v1, v2

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iput v1, p0, Lv0/r;->l:I

    invoke-virtual {v0}, Lv0/B0;->t()V

    return-void
.end method

.method public final U()V
    .locals 3

    iget v0, p0, Lv0/r;->l:I

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "No nodes can be emitted before calling skipAndEndGroup"

    invoke-static {v0}, Lv0/s;->c(Ljava/lang/String;)V

    :goto_0
    iget-boolean v0, p0, Lv0/r;->S:Z

    if-nez v0, :cond_4

    invoke-virtual {p0}, Lv0/r;->z()Lv0/p0;

    move-result-object v0

    if-eqz v0, :cond_2

    iget v1, v0, Lv0/p0;->b:I

    and-int/lit16 v2, v1, 0x80

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    or-int/lit8 v1, v1, 0x10

    iput v1, v0, Lv0/p0;->b:I

    :cond_2
    :goto_1
    iget-object v0, p0, Lv0/r;->s:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lv0/r;->T()V

    goto :goto_2

    :cond_3
    invoke-virtual {p0}, Lv0/r;->K()V

    :cond_4
    :goto_2
    return-void
.end method

.method public final V(Ljava/lang/Object;ILjava/lang/Object;I)V
    .locals 27

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    iget-boolean v5, v0, Lv0/r;->r:Z

    if-eqz v5, :cond_0

    const-string v5, "A call to createNode(), emitNode() or useNode() expected"

    invoke-static {v5}, Lv0/s;->c(Ljava/lang/String;)V

    :cond_0
    iget v5, v0, Lv0/r;->m:I

    sget-object v6, Lv0/n;->a:Lv0/U;

    const/4 v7, 0x3

    const/4 v8, 0x0

    if-nez v1, :cond_2

    if-eqz v3, :cond_1

    const/16 v9, 0xcf

    if-ne v2, v9, :cond_1

    invoke-virtual {v3, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1

    invoke-virtual/range {p3 .. p3}, Ljava/lang/Object;->hashCode()I

    move-result v9

    iget-wide v10, v0, Lv0/r;->T:J

    invoke-static {v10, v11, v7}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v10

    int-to-long v12, v9

    xor-long v9, v10, v12

    invoke-static {v9, v10, v7}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v9

    int-to-long v11, v5

    xor-long/2addr v9, v11

    iput-wide v9, v0, Lv0/r;->T:J

    goto :goto_2

    :cond_1
    iget-wide v9, v0, Lv0/r;->T:J

    invoke-static {v9, v10, v7}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v9

    int-to-long v11, v2

    xor-long/2addr v9, v11

    invoke-static {v9, v10, v7}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v9

    int-to-long v11, v5

    :goto_0
    xor-long/2addr v9, v11

    iput-wide v9, v0, Lv0/r;->T:J

    goto :goto_2

    :cond_2
    instance-of v5, v1, Ljava/lang/Enum;

    if-eqz v5, :cond_3

    move-object v5, v1

    check-cast v5, Ljava/lang/Enum;

    invoke-virtual {v5}, Ljava/lang/Enum;->ordinal()I

    move-result v5

    :goto_1
    iget-wide v9, v0, Lv0/r;->T:J

    invoke-static {v9, v10, v7}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v9

    int-to-long v11, v5

    xor-long/2addr v9, v11

    invoke-static {v9, v10, v7}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v9

    int-to-long v11, v8

    goto :goto_0

    :cond_3
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->hashCode()I

    move-result v5

    goto :goto_1

    :goto_2
    const/4 v5, 0x1

    if-nez v1, :cond_4

    iget v7, v0, Lv0/r;->m:I

    add-int/2addr v7, v5

    iput v7, v0, Lv0/r;->m:I

    :cond_4
    if-eqz v4, :cond_5

    move v7, v5

    goto :goto_3

    :cond_5
    move v7, v8

    :goto_3
    iget-boolean v9, v0, Lv0/r;->S:Z

    const/4 v10, -0x2

    const/4 v11, 0x0

    const/4 v12, -0x1

    if-eqz v9, :cond_b

    iget-object v4, v0, Lv0/r;->G:Lv0/B0;

    iget v9, v4, Lv0/B0;->k:I

    add-int/2addr v9, v5

    iput v9, v4, Lv0/B0;->k:I

    iget-object v4, v0, Lv0/r;->I:Lv0/F0;

    iget v9, v4, Lv0/F0;->t:I

    if-eqz v7, :cond_6

    invoke-virtual {v4, v2, v6, v6, v5}, Lv0/F0;->P(ILjava/lang/Object;Ljava/lang/Object;Z)V

    goto :goto_4

    :cond_6
    if-eqz v3, :cond_8

    if-nez v1, :cond_7

    move-object v1, v6

    :cond_7
    invoke-virtual {v4, v2, v1, v3, v8}, Lv0/F0;->P(ILjava/lang/Object;Ljava/lang/Object;Z)V

    goto :goto_4

    :cond_8
    if-nez v1, :cond_9

    move-object v1, v6

    :cond_9
    invoke-virtual {v4, v2, v1, v6, v8}, Lv0/F0;->P(ILjava/lang/Object;Ljava/lang/Object;Z)V

    :goto_4
    iget-object v1, v0, Lv0/r;->j:Lv0/k0;

    if-eqz v1, :cond_a

    new-instance v3, Lv0/Q;

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    sub-int/2addr v10, v9

    invoke-direct {v3, v4, v2, v10, v12}, Lv0/Q;-><init>(Ljava/lang/Object;III)V

    iget v2, v0, Lv0/r;->k:I

    iget v4, v1, Lv0/k0;->b:I

    sub-int/2addr v2, v4

    new-instance v4, Lv0/K;

    invoke-direct {v4, v12, v2, v8}, Lv0/K;-><init>(III)V

    iget-object v2, v1, Lv0/k0;->e:LO/y;

    invoke-virtual {v2, v10, v4}, LO/y;->h(ILjava/lang/Object;)V

    iget-object v1, v1, Lv0/k0;->d:Ljava/util/ArrayList;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_a
    invoke-virtual {v0, v7, v11}, Lv0/r;->w(ZLv0/k0;)V

    return-void

    :cond_b
    if-eq v4, v5, :cond_c

    goto :goto_5

    :cond_c
    iget-boolean v4, v0, Lv0/r;->y:Z

    if-eqz v4, :cond_d

    move v4, v5

    goto :goto_6

    :cond_d
    :goto_5
    move v4, v8

    :goto_6
    iget-object v9, v0, Lv0/r;->j:Lv0/k0;

    if-nez v9, :cond_13

    iget-object v9, v0, Lv0/r;->G:Lv0/B0;

    invoke-virtual {v9}, Lv0/B0;->g()I

    move-result v9

    if-nez v4, :cond_f

    if-ne v9, v2, :cond_f

    iget-object v9, v0, Lv0/r;->G:Lv0/B0;

    iget v13, v9, Lv0/B0;->g:I

    iget v14, v9, Lv0/B0;->h:I

    if-ge v13, v14, :cond_e

    iget-object v14, v9, Lv0/B0;->b:[I

    invoke-virtual {v9, v14, v13}, Lv0/B0;->p([II)Ljava/lang/Object;

    move-result-object v9

    goto :goto_7

    :cond_e
    move-object v9, v11

    :goto_7
    invoke-static {v1, v9}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_f

    invoke-virtual {v0, v3, v7}, Lv0/r;->Y(Ljava/lang/Object;Z)V

    goto :goto_b

    :cond_f
    new-instance v9, Lv0/k0;

    iget-object v13, v0, Lv0/r;->G:Lv0/B0;

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    iget v15, v13, Lv0/B0;->k:I

    if-lez v15, :cond_10

    goto :goto_a

    :cond_10
    iget v15, v13, Lv0/B0;->g:I

    :goto_8
    iget v12, v13, Lv0/B0;->h:I

    if-ge v15, v12, :cond_12

    new-instance v12, Lv0/Q;

    mul-int/lit8 v17, v15, 0x5

    iget-object v11, v13, Lv0/B0;->b:[I

    aget v10, v11, v17

    invoke-virtual {v13, v11, v15}, Lv0/B0;->p([II)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v18, v17, 0x1

    aget v18, v11, v18

    const/high16 v19, 0x40000000    # 2.0f

    and-int v19, v18, v19

    if-eqz v19, :cond_11

    const/4 v8, 0x1

    goto :goto_9

    :cond_11
    const v19, 0x3ffffff

    and-int v18, v18, v19

    move/from16 v8, v18

    :goto_9
    invoke-direct {v12, v5, v10, v15, v8}, Lv0/Q;-><init>(Ljava/lang/Object;III)V

    invoke-virtual {v14, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v17, v17, 0x3

    aget v5, v11, v17

    add-int/2addr v15, v5

    const/4 v5, 0x1

    const/4 v8, 0x0

    const/4 v10, -0x2

    const/4 v11, 0x0

    goto :goto_8

    :cond_12
    :goto_a
    iget v5, v0, Lv0/r;->k:I

    invoke-direct {v9, v5, v14}, Lv0/k0;-><init>(ILjava/util/ArrayList;)V

    iput-object v9, v0, Lv0/r;->j:Lv0/k0;

    :cond_13
    :goto_b
    iget-object v5, v0, Lv0/r;->j:Lv0/k0;

    if-eqz v5, :cond_32

    if-eqz v1, :cond_14

    new-instance v8, Lv0/P;

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-direct {v8, v9, v1}, Lv0/P;-><init>(Ljava/lang/Integer;Ljava/lang/Object;)V

    goto :goto_c

    :cond_14
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    :goto_c
    iget-object v9, v5, Lv0/k0;->f:Lx4/k;

    invoke-virtual {v9}, Lx4/k;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lx0/a;

    iget-object v9, v9, Lx0/a;->a:LO/L;

    invoke-virtual {v9, v8}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    if-nez v10, :cond_15

    const/4 v12, 0x0

    goto :goto_d

    :cond_15
    instance-of v11, v10, LO/H;

    if-eqz v11, :cond_17

    check-cast v10, LO/H;

    const/4 v11, 0x0

    invoke-virtual {v10, v11}, LO/H;->j(I)Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v10}, LO/H;->g()Z

    move-result v11

    if-eqz v11, :cond_16

    invoke-virtual {v9, v8}, LO/L;->k(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_16
    iget v11, v10, LO/H;->b:I

    const/4 v13, 0x1

    if-ne v11, v13, :cond_18

    invoke-virtual {v10}, LO/H;->d()Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v9, v8, v10}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_d

    :cond_17
    invoke-virtual {v9, v8}, LO/L;->k(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v12, v10

    :cond_18
    :goto_d
    check-cast v12, Lv0/Q;

    iget-object v8, v5, Lv0/k0;->d:Ljava/util/ArrayList;

    iget-object v9, v5, Lv0/k0;->e:LO/y;

    iget v10, v5, Lv0/k0;->b:I

    if-nez v4, :cond_2b

    if-eqz v12, :cond_2b

    invoke-virtual {v8, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget v1, v12, Lv0/Q;->c:I

    invoke-virtual {v9, v1}, LO/m;->b(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lv0/K;

    if-eqz v2, :cond_19

    iget v2, v2, Lv0/K;->b:I

    goto :goto_e

    :cond_19
    const/4 v2, -0x1

    :goto_e
    add-int/2addr v2, v10

    iput v2, v0, Lv0/r;->k:I

    invoke-virtual {v9, v1}, LO/m;->b(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lv0/K;

    if-eqz v2, :cond_1a

    iget v12, v2, Lv0/K;->a:I

    goto :goto_f

    :cond_1a
    const/4 v12, -0x1

    :goto_f
    iget v2, v5, Lv0/k0;->c:I

    sub-int v4, v12, v2

    const/4 v8, 0x7

    const/16 v15, 0x8

    if-le v12, v2, :cond_21

    iget-object v5, v9, LO/m;->c:[Ljava/lang/Object;

    iget-object v6, v9, LO/m;->a:[J

    array-length v9, v6

    add-int/lit8 v9, v9, -0x2

    if-ltz v9, :cond_20

    const/4 v10, 0x0

    :goto_10
    aget-wide v13, v6, v10

    move-object/from16 v18, v6

    move v11, v7

    not-long v6, v13

    shl-long/2addr v6, v8

    and-long/2addr v6, v13

    const-wide v20, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long v6, v6, v20

    cmp-long v6, v6, v20

    if-eqz v6, :cond_1f

    sub-int v6, v10, v9

    not-int v6, v6

    ushr-int/lit8 v6, v6, 0x1f

    rsub-int/lit8 v6, v6, 0x8

    const/4 v7, 0x0

    :goto_11
    if-ge v7, v6, :cond_1e

    const-wide/16 v16, 0xff

    and-long v22, v13, v16

    const-wide/16 v24, 0x80

    cmp-long v22, v22, v24

    if-gez v22, :cond_1d

    shl-int/lit8 v22, v10, 0x3

    add-int v22, v22, v7

    aget-object v22, v5, v22

    move-object/from16 v8, v22

    check-cast v8, Lv0/K;

    iget v15, v8, Lv0/K;->a:I

    if-ne v15, v12, :cond_1b

    iput v2, v8, Lv0/K;->a:I

    goto :goto_12

    :cond_1b
    if-gt v2, v15, :cond_1c

    if-ge v15, v12, :cond_1c

    add-int/lit8 v15, v15, 0x1

    iput v15, v8, Lv0/K;->a:I

    :cond_1c
    :goto_12
    const/16 v8, 0x8

    goto :goto_13

    :cond_1d
    move v8, v15

    :goto_13
    shr-long/2addr v13, v8

    add-int/lit8 v7, v7, 0x1

    move v15, v8

    const/4 v8, 0x7

    goto :goto_11

    :cond_1e
    move v8, v15

    if-ne v6, v8, :cond_27

    :cond_1f
    if-eq v10, v9, :cond_27

    add-int/lit8 v10, v10, 0x1

    move v7, v11

    move-object/from16 v6, v18

    const/4 v8, 0x7

    const/16 v15, 0x8

    goto :goto_10

    :cond_20
    move v11, v7

    goto/16 :goto_1a

    :cond_21
    move v11, v7

    if-le v2, v12, :cond_27

    iget-object v5, v9, LO/m;->c:[Ljava/lang/Object;

    iget-object v6, v9, LO/m;->a:[J

    array-length v7, v6

    add-int/lit8 v7, v7, -0x2

    if-ltz v7, :cond_27

    const/4 v8, 0x0

    :goto_14
    aget-wide v9, v6, v8

    not-long v13, v9

    const/4 v15, 0x7

    shl-long/2addr v13, v15

    and-long/2addr v13, v9

    const-wide v20, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long v13, v13, v20

    cmp-long v13, v13, v20

    if-eqz v13, :cond_26

    sub-int v13, v8, v7

    not-int v13, v13

    ushr-int/lit8 v13, v13, 0x1f

    const/16 v14, 0x8

    rsub-int/lit8 v13, v13, 0x8

    const/4 v14, 0x0

    :goto_15
    if-ge v14, v13, :cond_25

    const-wide/16 v16, 0xff

    and-long v23, v9, v16

    const-wide/16 v25, 0x80

    cmp-long v18, v23, v25

    if-gez v18, :cond_24

    shl-int/lit8 v18, v8, 0x3

    add-int v18, v18, v14

    aget-object v18, v5, v18

    move-object/from16 v15, v18

    check-cast v15, Lv0/K;

    move-object/from16 v18, v5

    iget v5, v15, Lv0/K;->a:I

    if-ne v5, v12, :cond_22

    iput v2, v15, Lv0/K;->a:I

    goto :goto_17

    :cond_22
    move-object/from16 v23, v6

    add-int/lit8 v6, v12, 0x1

    if-gt v6, v5, :cond_23

    if-ge v5, v2, :cond_23

    add-int/lit8 v5, v5, -0x1

    iput v5, v15, Lv0/K;->a:I

    :cond_23
    :goto_16
    const/16 v5, 0x8

    goto :goto_18

    :cond_24
    move-object/from16 v18, v5

    :goto_17
    move-object/from16 v23, v6

    goto :goto_16

    :goto_18
    shr-long/2addr v9, v5

    add-int/lit8 v14, v14, 0x1

    move-object/from16 v5, v18

    move-object/from16 v6, v23

    const/4 v15, 0x7

    goto :goto_15

    :cond_25
    move-object/from16 v18, v5

    move-object/from16 v23, v6

    const/16 v5, 0x8

    const-wide/16 v16, 0xff

    const-wide/16 v25, 0x80

    if-ne v13, v5, :cond_27

    goto :goto_19

    :cond_26
    move-object/from16 v18, v5

    move-object/from16 v23, v6

    const/16 v5, 0x8

    const-wide/16 v16, 0xff

    const-wide/16 v25, 0x80

    :goto_19
    if-eq v8, v7, :cond_27

    add-int/lit8 v8, v8, 0x1

    move-object/from16 v5, v18

    move-object/from16 v6, v23

    goto :goto_14

    :cond_27
    :goto_1a
    iget-object v2, v0, Lv0/r;->M:Lw0/b;

    iget v5, v2, Lw0/b;->f:I

    iget-object v6, v2, Lw0/b;->a:Lv0/r;

    iget-object v7, v6, Lv0/r;->G:Lv0/B0;

    iget v7, v7, Lv0/B0;->g:I

    sub-int v7, v1, v7

    add-int/2addr v7, v5

    iput v7, v2, Lw0/b;->f:I

    iget-object v5, v0, Lv0/r;->G:Lv0/B0;

    invoke-virtual {v5, v1}, Lv0/B0;->r(I)V

    if-lez v4, :cond_2a

    const/4 v1, 0x0

    invoke-virtual {v2, v1}, Lw0/b;->e(Z)V

    iget-object v1, v6, Lv0/r;->G:Lv0/B0;

    iget v5, v1, Lv0/B0;->c:I

    if-lez v5, :cond_29

    iget v5, v1, Lv0/B0;->i:I

    iget-object v6, v2, Lw0/b;->d:Lg1/v;

    const/4 v7, -0x2

    invoke-virtual {v6, v7}, Lg1/v;->a(I)I

    move-result v7

    if-eq v7, v5, :cond_29

    iget-boolean v7, v2, Lw0/b;->c:Z

    if-nez v7, :cond_28

    iget-boolean v7, v2, Lw0/b;->e:Z

    if-eqz v7, :cond_28

    const/4 v7, 0x0

    invoke-virtual {v2, v7}, Lw0/b;->e(Z)V

    iget-object v7, v2, Lw0/b;->b:Lw0/a;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v8, Lw0/q;->c:Lw0/q;

    iget-object v7, v7, Lw0/a;->a:Lw0/L;

    invoke-virtual {v7, v8}, Lw0/L;->e(Lw0/J;)V

    const/4 v7, 0x1

    iput-boolean v7, v2, Lw0/b;->c:Z

    :cond_28
    if-lez v5, :cond_29

    invoke-virtual {v1, v5}, Lv0/B0;->a(I)Lv0/a;

    move-result-object v1

    invoke-virtual {v6, v5}, Lg1/v;->c(I)V

    const/4 v5, 0x0

    invoke-virtual {v2, v5}, Lw0/b;->e(Z)V

    iget-object v6, v2, Lw0/b;->b:Lw0/a;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v7, Lw0/p;->c:Lw0/p;

    iget-object v6, v6, Lw0/a;->a:Lw0/L;

    invoke-virtual {v6, v7}, Lw0/L;->e(Lw0/J;)V

    invoke-static {v6, v5, v1}, LP3/W4;->a(Lw0/L;ILjava/lang/Object;)V

    const/4 v1, 0x1

    iput-boolean v1, v2, Lw0/b;->c:Z

    :cond_29
    iget-object v1, v2, Lw0/b;->b:Lw0/a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lw0/u;->c:Lw0/u;

    iget-object v1, v1, Lw0/a;->a:Lw0/L;

    invoke-virtual {v1, v2}, Lw0/L;->e(Lw0/J;)V

    iget-object v2, v1, Lw0/L;->c:[I

    iget v5, v1, Lw0/L;->d:I

    iget-object v6, v1, Lw0/L;->a:[Lw0/J;

    iget v1, v1, Lw0/L;->b:I

    const/4 v7, 0x1

    sub-int/2addr v1, v7

    aget-object v1, v6, v1

    iget v1, v1, Lw0/J;->a:I

    sub-int/2addr v5, v1

    aput v4, v2, v5

    :cond_2a
    move v5, v11

    invoke-virtual {v0, v3, v5}, Lv0/r;->Y(Ljava/lang/Object;Z)V

    :goto_1b
    const/4 v4, 0x0

    goto/16 :goto_1e

    :cond_2b
    move v5, v7

    iget-object v4, v0, Lv0/r;->G:Lv0/B0;

    iget v7, v4, Lv0/B0;->k:I

    const/4 v11, 0x1

    add-int/2addr v7, v11

    iput v7, v4, Lv0/B0;->k:I

    iput-boolean v11, v0, Lv0/r;->S:Z

    const/4 v4, 0x0

    iput-object v4, v0, Lv0/r;->K:Lv0/l0;

    iget-object v4, v0, Lv0/r;->I:Lv0/F0;

    iget-boolean v4, v4, Lv0/F0;->w:Z

    if-eqz v4, :cond_2c

    iget-object v4, v0, Lv0/r;->H:Lv0/C0;

    invoke-virtual {v4}, Lv0/C0;->g()Lv0/F0;

    move-result-object v4

    iput-object v4, v0, Lv0/r;->I:Lv0/F0;

    invoke-virtual {v4}, Lv0/F0;->L()V

    const/4 v4, 0x0

    iput-boolean v4, v0, Lv0/r;->J:Z

    const/4 v4, 0x0

    iput-object v4, v0, Lv0/r;->K:Lv0/l0;

    :cond_2c
    iget-object v4, v0, Lv0/r;->I:Lv0/F0;

    invoke-virtual {v4}, Lv0/F0;->d()V

    iget-object v4, v0, Lv0/r;->I:Lv0/F0;

    iget v7, v4, Lv0/F0;->t:I

    if-eqz v5, :cond_2d

    const/4 v11, 0x1

    invoke-virtual {v4, v2, v6, v6, v11}, Lv0/F0;->P(ILjava/lang/Object;Ljava/lang/Object;Z)V

    goto :goto_1c

    :cond_2d
    if-eqz v3, :cond_2f

    if-nez v1, :cond_2e

    move-object v1, v6

    :cond_2e
    const/4 v11, 0x0

    invoke-virtual {v4, v2, v1, v3, v11}, Lv0/F0;->P(ILjava/lang/Object;Ljava/lang/Object;Z)V

    goto :goto_1c

    :cond_2f
    const/4 v11, 0x0

    if-nez v1, :cond_30

    move-object v1, v6

    :cond_30
    invoke-virtual {v4, v2, v1, v6, v11}, Lv0/F0;->P(ILjava/lang/Object;Ljava/lang/Object;Z)V

    :goto_1c
    iget-object v1, v0, Lv0/r;->I:Lv0/F0;

    invoke-virtual {v1, v7}, Lv0/F0;->b(I)Lv0/a;

    move-result-object v1

    iput-object v1, v0, Lv0/r;->N:Lv0/a;

    new-instance v1, Lv0/Q;

    const/4 v3, -0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v6, -0x2

    sub-int/2addr v6, v7

    invoke-direct {v1, v4, v2, v6, v3}, Lv0/Q;-><init>(Ljava/lang/Object;III)V

    iget v2, v0, Lv0/r;->k:I

    sub-int/2addr v2, v10

    new-instance v4, Lv0/K;

    const/4 v7, 0x0

    invoke-direct {v4, v3, v2, v7}, Lv0/K;-><init>(III)V

    invoke-virtual {v9, v6, v4}, LO/y;->h(ILjava/lang/Object;)V

    invoke-virtual {v8, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v11, Lv0/k0;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    if-eqz v5, :cond_31

    move v8, v7

    goto :goto_1d

    :cond_31
    iget v8, v0, Lv0/r;->k:I

    :goto_1d
    invoke-direct {v11, v8, v1}, Lv0/k0;-><init>(ILjava/util/ArrayList;)V

    goto :goto_1f

    :cond_32
    move v5, v7

    goto :goto_1b

    :goto_1e
    move-object v11, v4

    :goto_1f
    invoke-virtual {v0, v5, v11}, Lv0/r;->w(ZLv0/k0;)V

    return-void
.end method

.method public final W()V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/16 v2, -0x7f

    invoke-virtual {p0, v0, v2, v0, v1}, Lv0/r;->V(Ljava/lang/Object;ILjava/lang/Object;I)V

    return-void
.end method

.method public final X(ILv0/a0;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p0, p2, p1, v1, v0}, Lv0/r;->V(Ljava/lang/Object;ILjava/lang/Object;I)V

    return-void
.end method

.method public final Y(Ljava/lang/Object;Z)V
    .locals 2

    if-eqz p2, :cond_1

    iget-object p1, p0, Lv0/r;->G:Lv0/B0;

    iget p2, p1, Lv0/B0;->k:I

    if-gtz p2, :cond_3

    iget p2, p1, Lv0/B0;->g:I

    mul-int/lit8 p2, p2, 0x5

    add-int/lit8 p2, p2, 0x1

    iget-object v0, p1, Lv0/B0;->b:[I

    aget p2, v0, p2

    const/high16 v0, 0x40000000    # 2.0f

    and-int/2addr p2, v0

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    const-string p2, "Expected a node group"

    invoke-static {p2}, Lv0/m0;->a(Ljava/lang/String;)V

    :goto_0
    invoke-virtual {p1}, Lv0/B0;->u()V

    goto :goto_1

    :cond_1
    if-eqz p1, :cond_2

    iget-object p2, p0, Lv0/r;->G:Lv0/B0;

    invoke-virtual {p2}, Lv0/B0;->f()Ljava/lang/Object;

    move-result-object p2

    if-eq p2, p1, :cond_2

    iget-object p2, p0, Lv0/r;->M:Lw0/b;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Lw0/b;->e(Z)V

    iget-object p2, p2, Lw0/b;->b:Lw0/a;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lw0/F;->c:Lw0/F;

    iget-object p2, p2, Lw0/a;->a:Lw0/L;

    invoke-virtual {p2, v1}, Lw0/L;->e(Lw0/J;)V

    invoke-static {p2, v0, p1}, LP3/W4;->a(Lw0/L;ILjava/lang/Object;)V

    :cond_2
    iget-object p1, p0, Lv0/r;->G:Lv0/B0;

    invoke-virtual {p1}, Lv0/B0;->u()V

    :cond_3
    :goto_1
    return-void
.end method

.method public final Z(I)V
    .locals 9

    iget-object v0, p0, Lv0/r;->j:Lv0/k0;

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p0, v2, p1, v2, v1}, Lv0/r;->V(Ljava/lang/Object;ILjava/lang/Object;I)V

    return-void

    :cond_0
    iget-boolean v0, p0, Lv0/r;->r:Z

    if-eqz v0, :cond_1

    const-string v0, "A call to createNode(), emitNode() or useNode() expected"

    invoke-static {v0}, Lv0/s;->c(Ljava/lang/String;)V

    :cond_1
    iget v0, p0, Lv0/r;->m:I

    iget-wide v3, p0, Lv0/r;->T:J

    const/4 v5, 0x3

    invoke-static {v3, v4, v5}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v3

    int-to-long v6, p1

    xor-long/2addr v3, v6

    invoke-static {v3, v4, v5}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v3

    int-to-long v5, v0

    xor-long/2addr v3, v5

    iput-wide v3, p0, Lv0/r;->T:J

    iget v0, p0, Lv0/r;->m:I

    const/4 v3, 0x1

    add-int/2addr v0, v3

    iput v0, p0, Lv0/r;->m:I

    iget-object v0, p0, Lv0/r;->G:Lv0/B0;

    iget-boolean v4, p0, Lv0/r;->S:Z

    sget-object v5, Lv0/n;->a:Lv0/U;

    if-eqz v4, :cond_2

    iget v4, v0, Lv0/B0;->k:I

    add-int/2addr v4, v3

    iput v4, v0, Lv0/B0;->k:I

    iget-object v0, p0, Lv0/r;->I:Lv0/F0;

    invoke-virtual {v0, p1, v5, v5, v1}, Lv0/F0;->P(ILjava/lang/Object;Ljava/lang/Object;Z)V

    invoke-virtual {p0, v1, v2}, Lv0/r;->w(ZLv0/k0;)V

    return-void

    :cond_2
    invoke-virtual {v0}, Lv0/B0;->g()I

    move-result v4

    if-ne v4, p1, :cond_4

    iget v4, v0, Lv0/B0;->g:I

    iget v6, v0, Lv0/B0;->h:I

    if-ge v4, v6, :cond_3

    mul-int/lit8 v4, v4, 0x5

    add-int/2addr v4, v3

    iget-object v6, v0, Lv0/B0;->b:[I

    aget v4, v6, v4

    const/high16 v6, 0x20000000

    and-int/2addr v4, v6

    if-eqz v4, :cond_3

    goto :goto_0

    :cond_3
    invoke-virtual {v0}, Lv0/B0;->u()V

    invoke-virtual {p0, v1, v2}, Lv0/r;->w(ZLv0/k0;)V

    return-void

    :cond_4
    :goto_0
    iget v4, v0, Lv0/B0;->k:I

    if-lez v4, :cond_5

    goto :goto_1

    :cond_5
    iget v4, v0, Lv0/B0;->g:I

    iget v6, v0, Lv0/B0;->h:I

    if-ne v4, v6, :cond_6

    goto :goto_1

    :cond_6
    iget v6, p0, Lv0/r;->k:I

    invoke-virtual {p0}, Lv0/r;->L()V

    invoke-virtual {v0}, Lv0/B0;->s()I

    move-result v7

    iget-object v8, p0, Lv0/r;->M:Lw0/b;

    invoke-virtual {v8, v6, v7}, Lw0/b;->f(II)V

    iget-object v6, p0, Lv0/r;->s:Ljava/util/ArrayList;

    iget v7, v0, Lv0/B0;->g:I

    invoke-static {v6, v4, v7}, Lv0/s;->a(Ljava/util/ArrayList;II)V

    :goto_1
    iget v4, v0, Lv0/B0;->k:I

    add-int/2addr v4, v3

    iput v4, v0, Lv0/B0;->k:I

    iput-boolean v3, p0, Lv0/r;->S:Z

    iput-object v2, p0, Lv0/r;->K:Lv0/l0;

    iget-object v0, p0, Lv0/r;->I:Lv0/F0;

    iget-boolean v0, v0, Lv0/F0;->w:Z

    if-eqz v0, :cond_7

    iget-object v0, p0, Lv0/r;->H:Lv0/C0;

    invoke-virtual {v0}, Lv0/C0;->g()Lv0/F0;

    move-result-object v0

    iput-object v0, p0, Lv0/r;->I:Lv0/F0;

    invoke-virtual {v0}, Lv0/F0;->L()V

    iput-boolean v1, p0, Lv0/r;->J:Z

    iput-object v2, p0, Lv0/r;->K:Lv0/l0;

    :cond_7
    iget-object v0, p0, Lv0/r;->I:Lv0/F0;

    invoke-virtual {v0}, Lv0/F0;->d()V

    iget v3, v0, Lv0/F0;->t:I

    invoke-virtual {v0, p1, v5, v5, v1}, Lv0/F0;->P(ILjava/lang/Object;Ljava/lang/Object;Z)V

    invoke-virtual {v0, v3}, Lv0/F0;->b(I)Lv0/a;

    move-result-object p1

    iput-object p1, p0, Lv0/r;->N:Lv0/a;

    invoke-virtual {p0, v1, v2}, Lv0/r;->w(ZLv0/k0;)V

    return-void
.end method

.method public final a()V
    .locals 4

    invoke-virtual {p0}, Lv0/r;->i()V

    iget-object v0, p0, Lv0/r;->i:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lv0/r;->n:Lg1/v;

    const/4 v1, 0x0

    iput v1, v0, Lg1/v;->b:I

    iget-object v0, p0, Lv0/r;->t:Lg1/v;

    iput v1, v0, Lg1/v;->b:I

    iget-object v0, p0, Lv0/r;->x:Lg1/v;

    iput v1, v0, Lg1/v;->b:I

    const/4 v0, 0x0

    iput-object v0, p0, Lv0/r;->v:LO/y;

    iget-object v0, p0, Lv0/r;->O:Lw0/c;

    iget-object v2, v0, Lw0/c;->b:Lw0/L;

    invoke-virtual {v2}, Lw0/L;->a()V

    iget-object v0, v0, Lw0/c;->a:Lw0/L;

    invoke-virtual {v0}, Lw0/L;->a()V

    int-to-long v2, v1

    iput-wide v2, p0, Lv0/r;->T:J

    iput v1, p0, Lv0/r;->A:I

    iput-boolean v1, p0, Lv0/r;->r:Z

    iput-boolean v1, p0, Lv0/r;->S:Z

    iput-boolean v1, p0, Lv0/r;->y:Z

    iput-boolean v1, p0, Lv0/r;->F:Z

    const/4 v0, -0x1

    iput v0, p0, Lv0/r;->z:I

    iget-object v0, p0, Lv0/r;->G:Lv0/B0;

    iget-boolean v1, v0, Lv0/B0;->f:Z

    if-nez v1, :cond_0

    invoke-virtual {v0}, Lv0/B0;->c()V

    :cond_0
    iget-object v0, p0, Lv0/r;->I:Lv0/F0;

    iget-boolean v0, v0, Lv0/F0;->w:Z

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lv0/r;->x()V

    :cond_1
    return-void
.end method

.method public final a0(I)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v0, v1}, Lv0/r;->V(Ljava/lang/Object;ILjava/lang/Object;I)V

    return-void
.end method

.method public final b(LK4/e;Ljava/lang/Object;)V
    .locals 6

    iget-boolean v0, p0, Lv0/r;->S:Z

    const/4 v1, 0x1

    const/4 v2, 0x2

    const-string v3, "null cannot be cast to non-null type @[ExtensionFunctionType] kotlin.Function2<kotlin.Any?, kotlin.Any?, kotlin.Unit>"

    const/4 v4, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lv0/r;->O:Lw0/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v5, Lw0/G;->c:Lw0/G;

    iget-object v0, v0, Lw0/c;->a:Lw0/L;

    invoke-virtual {v0, v5}, Lw0/L;->e(Lw0/J;)V

    invoke-static {v0, v4, p2}, LP3/W4;->a(Lw0/L;ILjava/lang/Object;)V

    invoke-static {p1, v3}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2, p1}, Lkotlin/jvm/internal/x;->c(ILjava/lang/Object;)V

    check-cast p1, LK4/e;

    invoke-static {v0, v1, p1}, LP3/W4;->a(Lw0/L;ILjava/lang/Object;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lv0/r;->M:Lw0/b;

    invoke-virtual {v0}, Lw0/b;->c()V

    iget-object v0, v0, Lw0/b;->b:Lw0/a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v5, Lw0/G;->c:Lw0/G;

    iget-object v0, v0, Lw0/a;->a:Lw0/L;

    invoke-virtual {v0, v5}, Lw0/L;->e(Lw0/J;)V

    invoke-static {p1, v3}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2, p1}, Lkotlin/jvm/internal/x;->c(ILjava/lang/Object;)V

    check-cast p1, LK4/e;

    invoke-static {v0, v4, p2, v1, p1}, LP3/W4;->b(Lw0/L;ILjava/lang/Object;ILjava/lang/Object;)V

    :goto_0
    return-void
.end method

.method public final b0(I)Lv0/r;
    .locals 6

    invoke-virtual {p0, p1}, Lv0/r;->Z(I)V

    iget-boolean p1, p0, Lv0/r;->S:Z

    iget-object v0, p0, Lv0/r;->g:LV/H0;

    iget-object v1, p0, Lv0/r;->E:Ljava/util/ArrayList;

    const-string v2, "null cannot be cast to non-null type androidx.compose.runtime.CompositionImpl"

    iget-object v3, p0, Lv0/r;->h:Lv0/x;

    if-eqz p1, :cond_0

    new-instance p1, Lv0/p0;

    invoke-static {v3, v2}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p1, v3}, Lv0/p0;-><init>(Lv0/x;)V

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0, p1}, Lv0/r;->l0(Ljava/lang/Object;)V

    iget v1, p0, Lv0/r;->B:I

    iput v1, p1, Lv0/p0;->e:I

    iget v1, p1, Lv0/p0;->b:I

    and-int/lit8 v1, v1, -0x11

    iput v1, p1, Lv0/p0;->b:I

    invoke-virtual {v0}, LV/H0;->b()V

    goto/16 :goto_6

    :cond_0
    iget-object p1, p0, Lv0/r;->s:Ljava/util/ArrayList;

    iget-object v4, p0, Lv0/r;->G:Lv0/B0;

    iget v4, v4, Lv0/B0;->i:I

    invoke-static {v4, p1}, Lv0/s;->e(ILjava/util/ArrayList;)I

    move-result v4

    if-ltz v4, :cond_1

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lv0/N;

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    iget-object v4, p0, Lv0/r;->G:Lv0/B0;

    invoke-virtual {v4}, Lv0/B0;->m()Ljava/lang/Object;

    move-result-object v4

    sget-object v5, Lv0/n;->a:Lv0/U;

    invoke-static {v4, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    new-instance v4, Lv0/p0;

    invoke-static {v3, v2}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v4, v3}, Lv0/p0;-><init>(Lv0/x;)V

    invoke-virtual {p0, v4}, Lv0/r;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    const-string v2, "null cannot be cast to non-null type androidx.compose.runtime.RecomposeScopeImpl"

    invoke-static {v4, v2}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Lv0/p0;

    :goto_1
    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez p1, :cond_6

    iget p1, v4, Lv0/p0;->b:I

    and-int/lit8 v5, p1, 0x40

    if-eqz v5, :cond_3

    move v5, v3

    goto :goto_2

    :cond_3
    move v5, v2

    :goto_2
    if-eqz v5, :cond_4

    and-int/lit8 p1, p1, -0x41

    iput p1, v4, Lv0/p0;->b:I

    :cond_4
    if-eqz v5, :cond_5

    goto :goto_3

    :cond_5
    move p1, v2

    goto :goto_4

    :cond_6
    :goto_3
    move p1, v3

    :goto_4
    iget v5, v4, Lv0/p0;->b:I

    if-eqz p1, :cond_7

    or-int/lit8 p1, v5, 0x8

    goto :goto_5

    :cond_7
    and-int/lit8 p1, v5, -0x9

    :goto_5
    iput p1, v4, Lv0/p0;->b:I

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget p1, p0, Lv0/r;->B:I

    iput p1, v4, Lv0/p0;->e:I

    iget p1, v4, Lv0/p0;->b:I

    and-int/lit8 p1, p1, -0x11

    iput p1, v4, Lv0/p0;->b:I

    invoke-virtual {v0}, LV/H0;->b()V

    iget p1, v4, Lv0/p0;->b:I

    and-int/lit16 v0, p1, 0x100

    if-eqz v0, :cond_8

    and-int/lit16 p1, p1, -0x101

    or-int/lit16 p1, p1, 0x200

    iput p1, v4, Lv0/p0;->b:I

    iget-object p1, p0, Lv0/r;->M:Lw0/b;

    iget-object p1, p1, Lw0/b;->b:Lw0/a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lw0/D;->c:Lw0/D;

    iget-object p1, p1, Lw0/a;->a:Lw0/L;

    invoke-virtual {p1, v0}, Lw0/L;->e(Lw0/J;)V

    invoke-static {p1, v2, v4}, LP3/W4;->a(Lw0/L;ILjava/lang/Object;)V

    iget-boolean p1, p0, Lv0/r;->y:Z

    if-nez p1, :cond_8

    iget p1, v4, Lv0/p0;->b:I

    and-int/lit16 v0, p1, 0x80

    if-eqz v0, :cond_8

    iput-boolean v3, p0, Lv0/r;->y:Z

    or-int/lit16 p1, p1, 0x400

    iput p1, v4, Lv0/p0;->b:I

    :cond_8
    :goto_6
    return-object p0
.end method

.method public final c(F)Z
    .locals 2

    invoke-virtual {p0}, Lv0/r;->G()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Ljava/lang/Float;

    if-eqz v1, :cond_0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    cmpg-float v0, p1, v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p0, p1}, Lv0/r;->l0(Ljava/lang/Object;)V

    const/4 p1, 0x1

    return p1
.end method

.method public final c0(Ljava/lang/Object;)V
    .locals 3

    iget-boolean v0, p0, Lv0/r;->S:Z

    const/16 v1, 0xcf

    if-nez v0, :cond_0

    iget-object v0, p0, Lv0/r;->G:Lv0/B0;

    invoke-virtual {v0}, Lv0/B0;->g()I

    move-result v0

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lv0/r;->G:Lv0/B0;

    invoke-virtual {v0}, Lv0/B0;->f()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, Lv0/r;->z:I

    if-gez v0, :cond_0

    iget-object v0, p0, Lv0/r;->G:Lv0/B0;

    iget v0, v0, Lv0/B0;->g:I

    iput v0, p0, Lv0/r;->z:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lv0/r;->y:Z

    :cond_0
    const/4 v0, 0x0

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, p1, v2}, Lv0/r;->V(Ljava/lang/Object;ILjava/lang/Object;I)V

    return-void
.end method

.method public final d(I)Z
    .locals 2

    invoke-virtual {p0}, Lv0/r;->G()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    if-ne p1, v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Lv0/r;->l0(Ljava/lang/Object;)V

    const/4 p1, 0x1

    return p1
.end method

.method public final d0()V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x2

    const/16 v2, 0x7d

    invoke-virtual {p0, v0, v2, v0, v1}, Lv0/r;->V(Ljava/lang/Object;ILjava/lang/Object;I)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lv0/r;->r:Z

    return-void
.end method

.method public final e(J)Z
    .locals 2

    invoke-virtual {p0}, Lv0/r;->G()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Ljava/lang/Long;

    if-eqz v1, :cond_0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    cmp-long v0, p1, v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, p1}, Lv0/r;->l0(Ljava/lang/Object;)V

    const/4 p1, 0x1

    return p1
.end method

.method public final e0()V
    .locals 7

    const/4 v0, 0x0

    iput v0, p0, Lv0/r;->m:I

    iget-object v1, p0, Lv0/r;->c:Lv0/C0;

    invoke-virtual {v1}, Lv0/C0;->e()Lv0/B0;

    move-result-object v1

    iput-object v1, p0, Lv0/r;->G:Lv0/B0;

    const/16 v1, 0x64

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1, v2, v0}, Lv0/r;->V(Ljava/lang/Object;ILjava/lang/Object;I)V

    iget-object v1, p0, Lv0/r;->b:Lv0/u;

    invoke-virtual {v1}, Lv0/u;->r()V

    invoke-virtual {v1}, Lv0/u;->i()Lv0/l0;

    move-result-object v3

    iget-boolean v4, p0, Lv0/r;->w:Z

    iget-object v5, p0, Lv0/r;->x:Lg1/v;

    invoke-virtual {v5, v4}, Lg1/v;->c(I)V

    invoke-virtual {p0, v3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    iput-boolean v4, p0, Lv0/r;->w:Z

    iput-object v2, p0, Lv0/r;->K:Lv0/l0;

    iget-boolean v4, p0, Lv0/r;->q:Z

    if-nez v4, :cond_0

    invoke-virtual {v1}, Lv0/u;->e()Z

    move-result v4

    iput-boolean v4, p0, Lv0/r;->q:Z

    :cond_0
    iget-boolean v4, p0, Lv0/r;->C:Z

    if-nez v4, :cond_1

    invoke-virtual {v1}, Lv0/u;->f()Z

    move-result v4

    iput-boolean v4, p0, Lv0/r;->C:Z

    :cond_1
    iget-boolean v4, p0, Lv0/r;->C:Z

    if-eqz v4, :cond_2

    sget-object v4, LG0/e;->a:Lv0/U0;

    const-string v5, "null cannot be cast to non-null type androidx.compose.runtime.CompositionLocal<kotlin.Any?>"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v5, Lv0/V0;

    invoke-virtual {p0}, Lv0/r;->B()LG0/d;

    move-result-object v6

    invoke-direct {v5, v6}, Lv0/V0;-><init>(Ljava/lang/Object;)V

    check-cast v3, LD0/k;

    invoke-virtual {v3, v4, v5}, LD0/k;->b(Lv0/o0;Lv0/W0;)LD0/k;

    move-result-object v3

    :cond_2
    iput-object v3, p0, Lv0/r;->u:Lv0/l0;

    sget-object v4, LG0/g;->a:Lv0/U0;

    invoke-static {v3, v4}, Lv0/b;->v(Lv0/l0;Lv0/o0;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Set;

    if-eqz v3, :cond_4

    iget-object v4, p0, Lv0/r;->U:Lv0/w;

    if-nez v4, :cond_3

    new-instance v4, Lv0/w;

    iget-object v5, p0, Lv0/r;->h:Lv0/x;

    invoke-direct {v4, v5}, Lv0/w;-><init>(Lv0/t;)V

    iput-object v4, p0, Lv0/r;->U:Lv0/w;

    :cond_3
    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    invoke-virtual {v1, v3}, Lv0/u;->n(Ljava/util/Set;)V

    :cond_4
    invoke-virtual {v1}, Lv0/u;->g()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    invoke-virtual {p0, v2, v1, v2, v0}, Lv0/r;->V(Ljava/lang/Object;ILjava/lang/Object;I)V

    return-void
.end method

.method public final f(Ljava/lang/Object;)Z
    .locals 1

    invoke-virtual {p0}, Lv0/r;->G()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0, p1}, Lv0/r;->l0(Ljava/lang/Object;)V

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final f0(Lv0/p0;Ljava/lang/Object;)Z
    .locals 6

    iget-object v0, p1, Lv0/p0;->c:Lv0/a;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-object v2, p0, Lv0/r;->G:Lv0/B0;

    iget-object v2, v2, Lv0/B0;->a:Lv0/C0;

    invoke-virtual {v2, v0}, Lv0/C0;->b(Lv0/a;)I

    move-result v0

    iget-boolean v2, p0, Lv0/r;->F:Z

    if-eqz v2, :cond_6

    iget-object v2, p0, Lv0/r;->G:Lv0/B0;

    iget v2, v2, Lv0/B0;->g:I

    if-lt v0, v2, :cond_6

    iget-object v1, p0, Lv0/r;->s:Ljava/util/ArrayList;

    invoke-static {v0, v1}, Lv0/s;->e(ILjava/util/ArrayList;)I

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-gez v2, :cond_2

    add-int/2addr v2, v3

    neg-int v2, v2

    instance-of v5, p2, Lv0/E;

    if-eqz v5, :cond_1

    goto :goto_0

    :cond_1
    move-object p2, v4

    :goto_0
    new-instance v4, Lv0/N;

    invoke-direct {v4, p1, v0, p2}, Lv0/N;-><init>(Lv0/p0;ILjava/lang/Object;)V

    invoke-virtual {v1, v2, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto :goto_1

    :cond_2
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lv0/N;

    instance-of v0, p2, Lv0/E;

    if-eqz v0, :cond_5

    iget-object v0, p1, Lv0/N;->c:Ljava/lang/Object;

    if-nez v0, :cond_3

    iput-object p2, p1, Lv0/N;->c:Ljava/lang/Object;

    goto :goto_1

    :cond_3
    instance-of v1, v0, LO/M;

    if-eqz v1, :cond_4

    check-cast v0, LO/M;

    invoke-virtual {v0, p2}, LO/M;->a(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_4
    sget-object v1, LO/U;->a:LO/M;

    new-instance v1, LO/M;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, LO/M;-><init>(I)V

    invoke-virtual {v1, v0}, LO/M;->k(Ljava/lang/Object;)V

    invoke-virtual {v1, p2}, LO/M;->k(Ljava/lang/Object;)V

    iput-object v1, p1, Lv0/N;->c:Ljava/lang/Object;

    goto :goto_1

    :cond_5
    iput-object v4, p1, Lv0/N;->c:Ljava/lang/Object;

    :goto_1
    return v3

    :cond_6
    return v1
.end method

.method public final g(Z)Z
    .locals 2

    invoke-virtual {p0}, Lv0/r;->G()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Ljava/lang/Boolean;

    if-eqz v1, :cond_0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-ne p1, v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, p1}, Lv0/r;->l0(Ljava/lang/Object;)V

    const/4 p1, 0x1

    return p1
.end method

.method public final g0(LO/L;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lv0/r;->s:Ljava/util/ArrayList;

    invoke-static {v2}, LP3/v5;->c(Ljava/util/List;)I

    move-result v3

    :goto_0
    const/4 v4, -0x1

    if-ge v4, v3, :cond_2

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lv0/N;

    iget-object v5, v4, Lv0/N;->a:Lv0/p0;

    iget-object v5, v5, Lv0/p0;->c:Lv0/a;

    if-eqz v5, :cond_0

    invoke-virtual {v5}, Lv0/a;->a()Z

    move-result v6

    if-eqz v6, :cond_0

    iget v6, v4, Lv0/N;->b:I

    iget v5, v5, Lv0/a;->a:I

    if-eq v6, v5, :cond_1

    iput v5, v4, Lv0/N;->b:I

    goto :goto_1

    :cond_0
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :cond_1
    :goto_1
    add-int/lit8 v3, v3, -0x1

    goto :goto_0

    :cond_2
    iget-object v3, v1, LO/L;->b:[Ljava/lang/Object;

    iget-object v4, v1, LO/L;->c:[Ljava/lang/Object;

    iget-object v1, v1, LO/L;->a:[J

    array-length v5, v1

    add-int/lit8 v5, v5, -0x2

    if-ltz v5, :cond_7

    const/4 v7, 0x0

    :goto_2
    aget-wide v8, v1, v7

    not-long v10, v8

    const/4 v12, 0x7

    shl-long/2addr v10, v12

    and-long/2addr v10, v8

    const-wide v12, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v10, v12

    cmp-long v10, v10, v12

    if-eqz v10, :cond_6

    sub-int v10, v7, v5

    not-int v10, v10

    ushr-int/lit8 v10, v10, 0x1f

    const/16 v11, 0x8

    rsub-int/lit8 v10, v10, 0x8

    const/4 v12, 0x0

    :goto_3
    if-ge v12, v10, :cond_5

    const-wide/16 v13, 0xff

    and-long/2addr v13, v8

    const-wide/16 v15, 0x80

    cmp-long v13, v13, v15

    if-gez v13, :cond_4

    shl-int/lit8 v13, v7, 0x3

    add-int/2addr v13, v12

    aget-object v14, v3, v13

    aget-object v13, v4, v13

    const-string v15, "null cannot be cast to non-null type androidx.compose.runtime.RecomposeScopeImpl"

    invoke-static {v14, v15}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v14, Lv0/p0;

    iget-object v15, v14, Lv0/p0;->c:Lv0/a;

    if-eqz v15, :cond_4

    iget v15, v15, Lv0/a;->a:I

    sget-object v6, Lv0/U;->M:Lv0/U;

    if-ne v13, v6, :cond_3

    const/4 v13, 0x0

    :cond_3
    new-instance v6, Lv0/N;

    invoke-direct {v6, v14, v15, v13}, Lv0/N;-><init>(Lv0/p0;ILjava/lang/Object;)V

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_4
    shr-long/2addr v8, v11

    add-int/lit8 v12, v12, 0x1

    goto :goto_3

    :cond_5
    if-ne v10, v11, :cond_7

    :cond_6
    if-eq v7, v5, :cond_7

    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_7
    sget-object v1, Lv0/s;->f:LR1/b;

    invoke-static {v2, v1}, Ly4/p;->l(Ljava/util/List;Ljava/util/Comparator;)V

    return-void
.end method

.method public final h(Ljava/lang/Object;)Z
    .locals 1

    invoke-virtual {p0}, Lv0/r;->G()Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p1, :cond_0

    invoke-virtual {p0, p1}, Lv0/r;->l0(Ljava/lang/Object;)V

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final h0(II)V
    .locals 4

    invoke-virtual {p0, p1}, Lv0/r;->m0(I)I

    move-result v0

    if-eq v0, p2, :cond_3

    if-gez p1, :cond_1

    iget-object v0, p0, Lv0/r;->p:LO/w;

    if-nez v0, :cond_0

    new-instance v0, LO/w;

    invoke-direct {v0}, LO/w;-><init>()V

    iput-object v0, p0, Lv0/r;->p:LO/w;

    :cond_0
    invoke-virtual {v0, p1, p2}, LO/w;->f(II)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lv0/r;->o:[I

    if-nez v0, :cond_2

    iget-object v0, p0, Lv0/r;->G:Lv0/B0;

    iget v0, v0, Lv0/B0;->c:I

    new-array v1, v0, [I

    const/4 v2, 0x0

    const/4 v3, -0x1

    invoke-static {v1, v2, v0, v3}, Ljava/util/Arrays;->fill([IIII)V

    iput-object v1, p0, Lv0/r;->o:[I

    move-object v0, v1

    :cond_2
    aput p2, v0, p1

    :cond_3
    :goto_0
    return-void
.end method

.method public final i()V
    .locals 4

    const/4 v0, 0x0

    iput-object v0, p0, Lv0/r;->j:Lv0/k0;

    const/4 v1, 0x0

    iput v1, p0, Lv0/r;->k:I

    iput v1, p0, Lv0/r;->l:I

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lv0/r;->T:J

    iput-boolean v1, p0, Lv0/r;->r:Z

    iget-object v2, p0, Lv0/r;->M:Lw0/b;

    iput-boolean v1, v2, Lw0/b;->c:Z

    iget-object v3, v2, Lw0/b;->d:Lg1/v;

    iput v1, v3, Lg1/v;->b:I

    iput v1, v2, Lw0/b;->f:I

    const/4 v3, 0x1

    iput-boolean v3, v2, Lw0/b;->e:Z

    iput v1, v2, Lw0/b;->g:I

    iget-object v3, v2, Lw0/b;->h:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    const/4 v3, -0x1

    iput v3, v2, Lw0/b;->i:I

    iput v3, v2, Lw0/b;->j:I

    iput v3, v2, Lw0/b;->k:I

    iput v1, v2, Lw0/b;->l:I

    iget-object v1, p0, Lv0/r;->E:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    iput-object v0, p0, Lv0/r;->o:[I

    iput-object v0, p0, Lv0/r;->p:LO/w;

    return-void
.end method

.method public final i0(II)V
    .locals 6

    invoke-virtual {p0, p1}, Lv0/r;->m0(I)I

    move-result v0

    if-eq v0, p2, :cond_3

    sub-int/2addr p2, v0

    iget-object v0, p0, Lv0/r;->i:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_0
    const/4 v2, -0x1

    if-eq p1, v2, :cond_3

    invoke-virtual {p0, p1}, Lv0/r;->m0(I)I

    move-result v3

    add-int/2addr v3, p2

    invoke-virtual {p0, p1, v3}, Lv0/r;->h0(II)V

    move v4, v1

    :goto_1
    if-ge v2, v4, :cond_1

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lv0/k0;

    if-eqz v5, :cond_0

    invoke-virtual {v5, p1, v3}, Lv0/k0;->a(II)Z

    move-result v5

    if-eqz v5, :cond_0

    add-int/lit8 v4, v4, -0x1

    move v1, v4

    goto :goto_2

    :cond_0
    add-int/lit8 v4, v4, -0x1

    goto :goto_1

    :cond_1
    :goto_2
    if-gez p1, :cond_2

    iget-object p1, p0, Lv0/r;->G:Lv0/B0;

    iget p1, p1, Lv0/B0;->i:I

    goto :goto_0

    :cond_2
    iget-object v2, p0, Lv0/r;->G:Lv0/B0;

    invoke-virtual {v2, p1}, Lv0/B0;->l(I)Z

    move-result v2

    if-nez v2, :cond_3

    iget-object v2, p0, Lv0/r;->G:Lv0/B0;

    invoke-virtual {v2, p1}, Lv0/B0;->q(I)I

    move-result p1

    goto :goto_0

    :cond_3
    return-void
.end method

.method public final j(Lv0/o0;)Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lv0/r;->l()Lv0/l0;

    move-result-object v0

    invoke-static {v0, p1}, Lv0/b;->v(Lv0/l0;Lv0/o0;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final j0(Lv0/l0;LD0/k;)LD0/k;
    .locals 2

    check-cast p1, LD0/k;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, LD0/j;

    invoke-direct {v0, p1}, LD0/j;-><init>(LD0/k;)V

    invoke-virtual {v0, p2}, LD0/j;->putAll(Ljava/util/Map;)V

    invoke-virtual {v0}, LD0/j;->a()LD0/k;

    move-result-object p1

    sget-object v0, Lv0/s;->d:Lv0/a0;

    const/16 v1, 0xcc

    invoke-virtual {p0, v1, v0}, Lv0/r;->X(ILv0/a0;)V

    invoke-virtual {p0}, Lv0/r;->G()Ljava/lang/Object;

    invoke-virtual {p0, p1}, Lv0/r;->l0(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lv0/r;->G()Ljava/lang/Object;

    invoke-virtual {p0, p2}, Lv0/r;->l0(Ljava/lang/Object;)V

    const/4 p2, 0x0

    invoke-virtual {p0, p2}, Lv0/r;->p(Z)V

    return-object p1
.end method

.method public final k(LK4/a;)V
    .locals 9

    iget-boolean v0, p0, Lv0/r;->r:Z

    if-nez v0, :cond_0

    const-string v0, "A call to createNode(), emitNode() or useNode() expected was not expected"

    invoke-static {v0}, Lv0/s;->c(Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lv0/r;->r:Z

    iget-boolean v1, p0, Lv0/r;->S:Z

    if-nez v1, :cond_1

    const-string v1, "createNode() can only be called when inserting"

    invoke-static {v1}, Lv0/s;->c(Ljava/lang/String;)V

    :cond_1
    iget-object v1, p0, Lv0/r;->n:Lg1/v;

    iget-object v2, v1, Lg1/v;->a:[I

    iget v1, v1, Lg1/v;->b:I

    const/4 v3, 0x1

    sub-int/2addr v1, v3

    aget v1, v2, v1

    iget-object v2, p0, Lv0/r;->I:Lv0/F0;

    iget v4, v2, Lv0/F0;->v:I

    invoke-virtual {v2, v4}, Lv0/F0;->b(I)Lv0/a;

    move-result-object v2

    iget v4, p0, Lv0/r;->l:I

    add-int/2addr v4, v3

    iput v4, p0, Lv0/r;->l:I

    iget-object v4, p0, Lv0/r;->O:Lw0/c;

    sget-object v5, Lw0/r;->d:Lw0/r;

    iget-object v6, v4, Lw0/c;->a:Lw0/L;

    invoke-virtual {v6, v5}, Lw0/L;->e(Lw0/J;)V

    invoke-static {v6, v0, p1}, LP3/W4;->a(Lw0/L;ILjava/lang/Object;)V

    iget-object p1, v6, Lw0/L;->c:[I

    iget v5, v6, Lw0/L;->d:I

    iget-object v7, v6, Lw0/L;->a:[Lw0/J;

    iget v8, v6, Lw0/L;->b:I

    sub-int/2addr v8, v3

    aget-object v7, v7, v8

    iget v7, v7, Lw0/J;->a:I

    sub-int/2addr v5, v7

    aput v1, p1, v5

    invoke-static {v6, v3, v2}, LP3/W4;->a(Lw0/L;ILjava/lang/Object;)V

    sget-object p1, Lw0/r;->e:Lw0/r;

    iget-object v4, v4, Lw0/c;->b:Lw0/L;

    invoke-virtual {v4, p1}, Lw0/L;->e(Lw0/J;)V

    iget-object p1, v4, Lw0/L;->c:[I

    iget v5, v4, Lw0/L;->d:I

    iget-object v6, v4, Lw0/L;->a:[Lw0/J;

    iget v7, v4, Lw0/L;->b:I

    sub-int/2addr v7, v3

    aget-object v3, v6, v7

    iget v3, v3, Lw0/J;->a:I

    sub-int/2addr v5, v3

    aput v1, p1, v5

    invoke-static {v4, v0, v2}, LP3/W4;->a(Lw0/L;ILjava/lang/Object;)V

    return-void
.end method

.method public final k0(Ljava/lang/Object;)V
    .locals 7

    instance-of v0, p1, Lv0/x0;

    if-eqz v0, :cond_5

    new-instance v0, Lv0/y0;

    move-object v1, p1

    check-cast v1, Lv0/x0;

    iget-boolean v2, p0, Lv0/r;->S:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    iget-object v2, p0, Lv0/r;->I:Lv0/F0;

    iget v4, v2, Lv0/F0;->t:I

    iget v5, v2, Lv0/F0;->v:I

    add-int/lit8 v5, v5, 0x1

    if-le v4, v5, :cond_3

    add-int/lit8 v4, v4, -0x1

    iget-object v3, v2, Lv0/F0;->b:[I

    invoke-virtual {v2, v3, v4}, Lv0/F0;->D([II)I

    move-result v2

    :goto_0
    move v6, v4

    move v4, v2

    move v2, v6

    iget-object v3, p0, Lv0/r;->I:Lv0/F0;

    iget v5, v3, Lv0/F0;->v:I

    if-eq v4, v5, :cond_0

    if-ltz v4, :cond_0

    iget-object v2, v3, Lv0/F0;->b:[I

    invoke-virtual {v3, v2, v4}, Lv0/F0;->D([II)I

    move-result v2

    goto :goto_0

    :cond_0
    invoke-virtual {v3, v2}, Lv0/F0;->b(I)Lv0/a;

    move-result-object v3

    goto :goto_2

    :cond_1
    iget-object v2, p0, Lv0/r;->G:Lv0/B0;

    iget v4, v2, Lv0/B0;->g:I

    iget v5, v2, Lv0/B0;->i:I

    add-int/lit8 v5, v5, 0x1

    if-le v4, v5, :cond_3

    add-int/lit8 v4, v4, -0x1

    invoke-virtual {v2, v4}, Lv0/B0;->q(I)I

    move-result v2

    :goto_1
    move v6, v4

    move v4, v2

    move v2, v6

    iget-object v3, p0, Lv0/r;->G:Lv0/B0;

    iget v5, v3, Lv0/B0;->i:I

    if-eq v4, v5, :cond_2

    if-ltz v4, :cond_2

    invoke-virtual {v3, v4}, Lv0/B0;->q(I)I

    move-result v2

    goto :goto_1

    :cond_2
    invoke-virtual {v3, v2}, Lv0/B0;->a(I)Lv0/a;

    move-result-object v3

    :cond_3
    :goto_2
    invoke-direct {v0, v1, v3}, Lv0/y0;-><init>(Lv0/x0;Lv0/a;)V

    iget-boolean v1, p0, Lv0/r;->S:Z

    if-eqz v1, :cond_4

    iget-object v1, p0, Lv0/r;->M:Lw0/b;

    iget-object v1, v1, Lw0/b;->b:Lw0/a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lw0/w;->c:Lw0/w;

    iget-object v1, v1, Lw0/a;->a:Lw0/L;

    invoke-virtual {v1, v2}, Lw0/L;->e(Lw0/J;)V

    const/4 v2, 0x0

    invoke-static {v1, v2, v0}, LP3/W4;->a(Lw0/L;ILjava/lang/Object;)V

    :cond_4
    iget-object v1, p0, Lv0/r;->d:LO/O;

    invoke-virtual {v1, p1}, LO/O;->add(Ljava/lang/Object;)Z

    move-object p1, v0

    :cond_5
    invoke-virtual {p0, p1}, Lv0/r;->l0(Ljava/lang/Object;)V

    return-void
.end method

.method public final l()Lv0/l0;
    .locals 7

    iget-object v0, p0, Lv0/r;->K:Lv0/l0;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    iget-object v0, p0, Lv0/r;->G:Lv0/B0;

    iget v0, v0, Lv0/B0;->i:I

    iget-boolean v1, p0, Lv0/r;->S:Z

    sget-object v2, Lv0/s;->c:Lv0/a0;

    const-string v3, "null cannot be cast to non-null type androidx.compose.runtime.PersistentCompositionLocalMap"

    const/16 v4, 0xca

    if-eqz v1, :cond_2

    iget-boolean v1, p0, Lv0/r;->J:Z

    if-eqz v1, :cond_2

    iget-object v1, p0, Lv0/r;->I:Lv0/F0;

    iget v1, v1, Lv0/F0;->v:I

    :goto_0
    if-lez v1, :cond_2

    iget-object v5, p0, Lv0/r;->I:Lv0/F0;

    iget-object v6, v5, Lv0/F0;->b:[I

    invoke-virtual {v5, v1}, Lv0/F0;->r(I)I

    move-result v5

    mul-int/lit8 v5, v5, 0x5

    aget v5, v6, v5

    if-ne v5, v4, :cond_1

    iget-object v5, p0, Lv0/r;->I:Lv0/F0;

    invoke-virtual {v5, v1}, Lv0/F0;->s(I)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    iget-object v0, p0, Lv0/r;->I:Lv0/F0;

    invoke-virtual {v0, v1}, Lv0/F0;->q(I)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, v3}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lv0/l0;

    iput-object v0, p0, Lv0/r;->K:Lv0/l0;

    goto :goto_4

    :cond_1
    iget-object v5, p0, Lv0/r;->I:Lv0/F0;

    iget-object v6, v5, Lv0/F0;->b:[I

    invoke-virtual {v5, v6, v1}, Lv0/F0;->D([II)I

    move-result v1

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lv0/r;->G:Lv0/B0;

    iget v1, v1, Lv0/B0;->c:I

    if-lez v1, :cond_6

    :goto_1
    if-lez v0, :cond_6

    iget-object v1, p0, Lv0/r;->G:Lv0/B0;

    invoke-virtual {v1, v0}, Lv0/B0;->i(I)I

    move-result v1

    if-ne v1, v4, :cond_5

    iget-object v1, p0, Lv0/r;->G:Lv0/B0;

    iget-object v5, v1, Lv0/B0;->b:[I

    invoke-virtual {v1, v5, v0}, Lv0/B0;->p([II)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, p0, Lv0/r;->v:LO/y;

    if-eqz v1, :cond_4

    invoke-virtual {v1, v0}, LO/m;->b(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lv0/l0;

    if-nez v1, :cond_3

    goto :goto_2

    :cond_3
    move-object v0, v1

    goto :goto_3

    :cond_4
    :goto_2
    iget-object v1, p0, Lv0/r;->G:Lv0/B0;

    iget-object v2, v1, Lv0/B0;->b:[I

    invoke-virtual {v1, v2, v0}, Lv0/B0;->b([II)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, v3}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lv0/l0;

    :goto_3
    iput-object v0, p0, Lv0/r;->K:Lv0/l0;

    goto :goto_4

    :cond_5
    iget-object v1, p0, Lv0/r;->G:Lv0/B0;

    invoke-virtual {v1, v0}, Lv0/B0;->q(I)I

    move-result v0

    goto :goto_1

    :cond_6
    iget-object v0, p0, Lv0/r;->u:Lv0/l0;

    iput-object v0, p0, Lv0/r;->K:Lv0/l0;

    :goto_4
    return-object v0
.end method

.method public final l0(Ljava/lang/Object;)V
    .locals 6

    iget-boolean v0, p0, Lv0/r;->S:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lv0/r;->I:Lv0/F0;

    iget v1, v0, Lv0/F0;->n:I

    if-lez v1, :cond_2

    iget v1, v0, Lv0/F0;->i:I

    iget v2, v0, Lv0/F0;->k:I

    if-eq v1, v2, :cond_2

    iget-object v1, v0, Lv0/F0;->s:LO/y;

    if-nez v1, :cond_0

    new-instance v1, LO/y;

    invoke-direct {v1}, LO/y;-><init>()V

    :cond_0
    iput-object v1, v0, Lv0/F0;->s:LO/y;

    iget v0, v0, Lv0/F0;->v:I

    invoke-virtual {v1, v0}, LO/m;->b(I)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_1

    new-instance v2, LO/H;

    invoke-direct {v2}, LO/H;-><init>()V

    invoke-virtual {v1, v0, v2}, LO/y;->h(ILjava/lang/Object;)V

    :cond_1
    check-cast v2, LO/H;

    invoke-virtual {v2, p1}, LO/H;->a(Ljava/lang/Object;)V

    goto/16 :goto_0

    :cond_2
    invoke-virtual {v0, p1}, Lv0/F0;->E(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    :cond_3
    iget-object v0, p0, Lv0/r;->G:Lv0/B0;

    iget-boolean v1, v0, Lv0/B0;->n:Z

    iget-object v2, p0, Lv0/r;->M:Lw0/b;

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v1, :cond_5

    iget v1, v0, Lv0/B0;->l:I

    iget-object v5, v0, Lv0/B0;->b:[I

    iget v0, v0, Lv0/B0;->i:I

    invoke-static {v5, v0}, Lv0/E0;->c([II)I

    move-result v0

    sub-int/2addr v1, v0

    sub-int/2addr v1, v4

    iget-object v0, v2, Lw0/b;->a:Lv0/r;

    iget-object v0, v0, Lv0/r;->G:Lv0/B0;

    iget v0, v0, Lv0/B0;->i:I

    iget v5, v2, Lw0/b;->f:I

    sub-int/2addr v0, v5

    if-gez v0, :cond_4

    iget-object v0, p0, Lv0/r;->G:Lv0/B0;

    iget v5, v0, Lv0/B0;->i:I

    invoke-virtual {v0, v5}, Lv0/B0;->a(I)Lv0/a;

    move-result-object v0

    iget-object v2, v2, Lw0/b;->b:Lw0/a;

    sget-object v5, Lw0/r;->f:Lw0/r;

    iget-object v2, v2, Lw0/a;->a:Lw0/L;

    invoke-virtual {v2, v5}, Lw0/L;->e(Lw0/J;)V

    invoke-static {v2, v3, p1, v4, v0}, LP3/W4;->b(Lw0/L;ILjava/lang/Object;ILjava/lang/Object;)V

    iget-object p1, v2, Lw0/L;->c:[I

    iget v0, v2, Lw0/L;->d:I

    iget-object v3, v2, Lw0/L;->a:[Lw0/J;

    iget v2, v2, Lw0/L;->b:I

    sub-int/2addr v2, v4

    aget-object v2, v3, v2

    iget v2, v2, Lw0/J;->a:I

    sub-int/2addr v0, v2

    aput v1, p1, v0

    goto :goto_0

    :cond_4
    invoke-virtual {v2, v4}, Lw0/b;->e(Z)V

    iget-object v0, v2, Lw0/b;->b:Lw0/a;

    sget-object v2, Lw0/r;->g:Lw0/r;

    iget-object v0, v0, Lw0/a;->a:Lw0/L;

    invoke-virtual {v0, v2}, Lw0/L;->e(Lw0/J;)V

    invoke-static {v0, v3, p1}, LP3/W4;->a(Lw0/L;ILjava/lang/Object;)V

    iget-object p1, v0, Lw0/L;->c:[I

    iget v2, v0, Lw0/L;->d:I

    iget-object v3, v0, Lw0/L;->a:[Lw0/J;

    iget v0, v0, Lw0/L;->b:I

    sub-int/2addr v0, v4

    aget-object v0, v3, v0

    iget v0, v0, Lw0/J;->a:I

    sub-int/2addr v2, v0

    aput v1, p1, v2

    goto :goto_0

    :cond_5
    iget v1, v0, Lv0/B0;->i:I

    invoke-virtual {v0, v1}, Lv0/B0;->a(I)Lv0/a;

    move-result-object v0

    iget-object v1, v2, Lw0/b;->b:Lw0/a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lw0/e;->c:Lw0/e;

    iget-object v1, v1, Lw0/a;->a:Lw0/L;

    invoke-virtual {v1, v2}, Lw0/L;->e(Lw0/J;)V

    invoke-static {v1, v3, v0, v4, p1}, LP3/W4;->b(Lw0/L;ILjava/lang/Object;ILjava/lang/Object;)V

    :goto_0
    return-void
.end method

.method public final m()Ljava/util/List;
    .locals 6

    iget-boolean v0, p0, Lv0/r;->C:Z

    sget-object v1, Ly4/s;->I:Ly4/s;

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v2, p0, Lv0/r;->I:Lv0/F0;

    iget v3, v2, Lv0/F0;->t:I

    const/4 v4, 0x0

    invoke-static {v2, v4, v3, v4}, LO3/J;->a(Lv0/F0;Ljava/lang/Object;ILjava/lang/Integer;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v2, p0, Lv0/r;->G:Lv0/B0;

    iget-boolean v3, v2, Lv0/B0;->f:Z

    if-nez v3, :cond_2

    iget v3, v2, Lv0/B0;->c:I

    if-eqz v3, :cond_2

    new-instance v1, LG0/j;

    invoke-direct {v1, v2}, LG0/j;-><init>(Ljava/lang/Object;)V

    iget v3, v2, Lv0/B0;->i:I

    iget v4, v2, Lv0/B0;->l:I

    iget-object v5, v2, Lv0/B0;->b:[I

    invoke-static {v5, v3}, Lv0/E0;->c([II)I

    move-result v5

    sub-int/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    :goto_0
    if-ltz v3, :cond_1

    iget-object v5, v2, Lv0/B0;->a:Lv0/C0;

    invoke-virtual {v5, v3}, Lv0/C0;->i(I)Lv0/M;

    move-result-object v5

    invoke-virtual {v1, v5, v4}, LG0/a;->p(Lv0/M;Ljava/lang/Object;)V

    invoke-virtual {v2, v3}, Lv0/B0;->a(I)Lv0/a;

    move-result-object v4

    invoke-virtual {v2, v3}, Lv0/B0;->q(I)I

    move-result v3

    goto :goto_0

    :cond_1
    iget-object v1, v1, LG0/a;->I:Ljava/lang/Object;

    check-cast v1, Ljava/util/ArrayList;

    :cond_2
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {p0}, Lv0/r;->H()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    return-object v0
.end method

.method public final m0(I)I
    .locals 3

    if-gez p1, :cond_2

    iget-object v0, p0, Lv0/r;->p:LO/w;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, LO/w;->c(I)I

    move-result v2

    if-ltz v2, :cond_1

    invoke-virtual {v0, p1}, LO/w;->c(I)I

    move-result v1

    if-ltz v1, :cond_0

    iget-object p1, v0, LO/w;->c:[I

    aget v1, p1, v1

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Cannot find value for key "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LP/a;->e(Ljava/lang/String;)V

    const/4 p1, 0x0

    throw p1

    :cond_1
    :goto_0
    return v1

    :cond_2
    iget-object v0, p0, Lv0/r;->o:[I

    if-eqz v0, :cond_3

    aget v0, v0, p1

    if-ltz v0, :cond_3

    return v0

    :cond_3
    iget-object v0, p0, Lv0/r;->G:Lv0/B0;

    invoke-virtual {v0, p1}, Lv0/B0;->o(I)I

    move-result p1

    return p1
.end method

.method public final n(LO/L;LK4/e;)V
    .locals 7

    const-string v0, "Check failed"

    iget-object v1, p0, Lv0/r;->s:Ljava/util/ArrayList;

    iget-boolean v2, p0, Lv0/r;->F:Z

    if-eqz v2, :cond_0

    const-string v2, "Reentrant composition is not supported"

    invoke-static {v2}, Lv0/s;->c(Ljava/lang/String;)V

    :cond_0
    iget-object v2, p0, Lv0/r;->g:LV/H0;

    invoke-virtual {v2}, LV/H0;->b()V

    const-string v2, "Compose:recompose"

    invoke-static {v2}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    :try_start_0
    invoke-static {}, LF0/q;->k()LF0/h;

    move-result-object v2

    invoke-virtual {v2}, LF0/h;->g()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    iput v2, p0, Lv0/r;->B:I

    const/4 v2, 0x0

    iput-object v2, p0, Lv0/r;->v:LO/y;

    invoke-virtual {p0, p1}, Lv0/r;->g0(LO/L;)V

    const/4 p1, 0x0

    iput p1, p0, Lv0/r;->k:I

    const/4 v2, 0x1

    iput-boolean v2, p0, Lv0/r;->F:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    invoke-virtual {p0}, Lv0/r;->e0()V

    invoke-virtual {p0}, Lv0/r;->G()Ljava/lang/Object;

    move-result-object v3

    if-eq v3, p2, :cond_1

    if-eqz p2, :cond_1

    move-object v4, p2

    check-cast v4, Ljava/lang/Object;

    invoke-virtual {p0, p2}, Lv0/r;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :catchall_0
    move-exception p2

    goto :goto_3

    :cond_1
    :goto_0
    iget-object v4, p0, Lv0/r;->D:LF0/x;

    invoke-static {}, Lv0/b;->l()Lx0/b;

    move-result-object v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v5, v4}, Lx0/b;->b(Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    sget-object v4, Lv0/s;->a:Lv0/a0;

    const/16 v6, 0xc8

    if-eqz p2, :cond_2

    :try_start_3
    invoke-virtual {p0, v6, v4}, Lv0/r;->X(ILv0/a0;)V

    invoke-static {p0, p2}, LD0/m;->c(Lv0/r;LK4/e;)V

    invoke-virtual {p0, p1}, Lv0/r;->p(Z)V

    goto :goto_1

    :cond_2
    iget-boolean p2, p0, Lv0/r;->w:Z

    if-eqz p2, :cond_3

    if-eqz v3, :cond_3

    sget-object p2, Lv0/n;->a:Lv0/U;

    invoke-virtual {v3, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    invoke-virtual {p0, v6, v4}, Lv0/r;->X(ILv0/a0;)V

    const/4 p2, 0x2

    invoke-static {p2, v3}, Lkotlin/jvm/internal/x;->c(ILjava/lang/Object;)V

    check-cast v3, LK4/e;

    invoke-static {p0, v3}, LD0/m;->c(Lv0/r;LK4/e;)V

    invoke-virtual {p0, p1}, Lv0/r;->p(Z)V

    goto :goto_1

    :catchall_1
    move-exception p2

    goto :goto_2

    :cond_3
    invoke-virtual {p0}, Lv0/r;->S()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :goto_1
    :try_start_4
    iget p2, v5, Lx0/b;->K:I

    sub-int/2addr p2, v2

    invoke-virtual {v5, p2}, Lx0/b;->l(I)Ljava/lang/Object;

    invoke-virtual {p0}, Lv0/r;->v()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    iput-boolean p1, p0, Lv0/r;->F:Z

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    iget-object p1, p0, Lv0/r;->I:Lv0/F0;

    iget-boolean p1, p1, Lv0/F0;->w:Z

    if-nez p1, :cond_4

    invoke-static {v0}, Lv0/s;->c(Ljava/lang/String;)V

    :cond_4
    invoke-virtual {p0}, Lv0/r;->x()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-void

    :catchall_2
    move-exception p1

    goto :goto_4

    :goto_2
    :try_start_6
    iget v3, v5, Lx0/b;->K:I

    sub-int/2addr v3, v2

    invoke-virtual {v5, v3}, Lx0/b;->l(I)Ljava/lang/Object;

    throw p2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    :goto_3
    :try_start_7
    new-instance v2, Lv0/o;

    const/4 v3, 0x1

    invoke-direct {v2, v3, p0}, Lv0/o;-><init>(ILv0/r;)V

    invoke-static {p2, v2}, LO3/K;->a(Ljava/lang/Throwable;LK4/a;)Z

    throw p2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    :catchall_3
    move-exception p2

    :try_start_8
    iput-boolean p1, p0, Lv0/r;->F:Z

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {p0}, Lv0/r;->a()V

    iget-object p1, p0, Lv0/r;->I:Lv0/F0;

    iget-boolean p1, p1, Lv0/F0;->w:Z

    if-nez p1, :cond_5

    invoke-static {v0}, Lv0/s;->c(Ljava/lang/String;)V

    :cond_5
    invoke-virtual {p0}, Lv0/r;->x()V

    throw p2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    :goto_4
    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw p1
.end method

.method public final n0()V
    .locals 3

    iget-boolean v0, p0, Lv0/r;->r:Z

    if-nez v0, :cond_0

    const-string v0, "A call to createNode(), emitNode() or useNode() expected was not expected"

    invoke-static {v0}, Lv0/s;->c(Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lv0/r;->r:Z

    iget-boolean v0, p0, Lv0/r;->S:Z

    if-eqz v0, :cond_1

    const-string v0, "useNode() called while inserting"

    invoke-static {v0}, Lv0/s;->c(Ljava/lang/String;)V

    :cond_1
    iget-object v0, p0, Lv0/r;->G:Lv0/B0;

    iget v1, v0, Lv0/B0;->i:I

    invoke-virtual {v0, v1}, Lv0/B0;->n(I)Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Lv0/r;->M:Lw0/b;

    invoke-virtual {v1}, Lw0/b;->d()V

    iget-object v2, v1, Lw0/b;->h:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-boolean v2, p0, Lv0/r;->y:Z

    if-eqz v2, :cond_2

    instance-of v2, v0, Lv0/j;

    if-eqz v2, :cond_2

    invoke-virtual {v1}, Lw0/b;->c()V

    iget-object v1, v1, Lw0/b;->b:Lw0/a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, v0, Lv0/j;

    if-eqz v0, :cond_2

    sget-object v0, Lw0/I;->c:Lw0/I;

    iget-object v1, v1, Lw0/a;->a:Lw0/L;

    invoke-virtual {v1, v0}, Lw0/L;->e(Lw0/J;)V

    :cond_2
    return-void
.end method

.method public final o(II)V
    .locals 1

    if-lez p1, :cond_0

    if-eq p1, p2, :cond_0

    iget-object v0, p0, Lv0/r;->G:Lv0/B0;

    invoke-virtual {v0, p1}, Lv0/B0;->q(I)I

    move-result v0

    invoke-virtual {p0, v0, p2}, Lv0/r;->o(II)V

    iget-object p2, p0, Lv0/r;->G:Lv0/B0;

    invoke-virtual {p2, p1}, Lv0/B0;->l(I)Z

    move-result p2

    if-eqz p2, :cond_0

    iget-object p2, p0, Lv0/r;->G:Lv0/B0;

    invoke-virtual {p2, p1}, Lv0/B0;->n(I)Ljava/lang/Object;

    move-result-object p1

    iget-object p2, p0, Lv0/r;->M:Lw0/b;

    invoke-virtual {p2}, Lw0/b;->d()V

    iget-object p2, p2, Lw0/b;->h:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public final p(Z)V
    .locals 37

    move-object/from16 v0, p0

    iget-object v1, v0, Lv0/r;->n:Lg1/v;

    iget-object v2, v1, Lg1/v;->a:[I

    iget v3, v1, Lg1/v;->b:I

    add-int/lit8 v3, v3, -0x2

    aget v2, v2, v3

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    iget-boolean v4, v0, Lv0/r;->S:Z

    sget-object v5, Lv0/n;->a:Lv0/U;

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/16 v8, 0xcf

    if-eqz v4, :cond_3

    iget-object v4, v0, Lv0/r;->I:Lv0/F0;

    iget v9, v4, Lv0/F0;->v:I

    iget-object v10, v4, Lv0/F0;->b:[I

    invoke-virtual {v4, v9}, Lv0/F0;->r(I)I

    move-result v4

    mul-int/lit8 v4, v4, 0x5

    aget v4, v10, v4

    iget-object v10, v0, Lv0/r;->I:Lv0/F0;

    invoke-virtual {v10, v9}, Lv0/F0;->s(I)Ljava/lang/Object;

    move-result-object v10

    iget-object v11, v0, Lv0/r;->I:Lv0/F0;

    invoke-virtual {v11, v9}, Lv0/F0;->q(I)Ljava/lang/Object;

    move-result-object v9

    if-nez v10, :cond_1

    if-eqz v9, :cond_0

    if-ne v4, v8, :cond_0

    invoke-virtual {v9, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    invoke-virtual {v9}, Ljava/lang/Object;->hashCode()I

    move-result v4

    iget-wide v8, v0, Lv0/r;->T:J

    int-to-long v10, v2

    xor-long/2addr v8, v10

    invoke-static {v8, v9, v6}, Ljava/lang/Long;->rotateRight(JI)J

    move-result-wide v8

    int-to-long v4, v4

    xor-long/2addr v4, v8

    invoke-static {v4, v5, v6}, Ljava/lang/Long;->rotateRight(JI)J

    move-result-wide v4

    iput-wide v4, v0, Lv0/r;->T:J

    goto/16 :goto_4

    :cond_0
    iget-wide v8, v0, Lv0/r;->T:J

    int-to-long v10, v2

    xor-long/2addr v8, v10

    invoke-static {v8, v9, v6}, Ljava/lang/Long;->rotateRight(JI)J

    move-result-wide v8

    int-to-long v4, v4

    xor-long/2addr v4, v8

    :goto_0
    invoke-static {v4, v5, v6}, Ljava/lang/Long;->rotateRight(JI)J

    move-result-wide v4

    iput-wide v4, v0, Lv0/r;->T:J

    goto/16 :goto_4

    :cond_1
    instance-of v2, v10, Ljava/lang/Enum;

    if-eqz v2, :cond_2

    check-cast v10, Ljava/lang/Enum;

    invoke-virtual {v10}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    :goto_1
    iget-wide v4, v0, Lv0/r;->T:J

    int-to-long v8, v7

    xor-long/2addr v4, v8

    invoke-static {v4, v5, v6}, Ljava/lang/Long;->rotateRight(JI)J

    move-result-wide v4

    int-to-long v8, v2

    xor-long/2addr v4, v8

    goto :goto_0

    :cond_2
    invoke-virtual {v10}, Ljava/lang/Object;->hashCode()I

    move-result v2

    goto :goto_1

    :cond_3
    iget-object v4, v0, Lv0/r;->G:Lv0/B0;

    iget v9, v4, Lv0/B0;->i:I

    invoke-virtual {v4, v9}, Lv0/B0;->i(I)I

    move-result v4

    iget-object v10, v0, Lv0/r;->G:Lv0/B0;

    iget-object v11, v10, Lv0/B0;->b:[I

    invoke-virtual {v10, v11, v9}, Lv0/B0;->p([II)Ljava/lang/Object;

    move-result-object v10

    iget-object v11, v0, Lv0/r;->G:Lv0/B0;

    iget-object v12, v11, Lv0/B0;->b:[I

    invoke-virtual {v11, v12, v9}, Lv0/B0;->b([II)Ljava/lang/Object;

    move-result-object v9

    if-nez v10, :cond_5

    if-eqz v9, :cond_4

    if-ne v4, v8, :cond_4

    invoke-virtual {v9, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4

    invoke-virtual {v9}, Ljava/lang/Object;->hashCode()I

    move-result v4

    iget-wide v8, v0, Lv0/r;->T:J

    int-to-long v10, v2

    xor-long/2addr v8, v10

    invoke-static {v8, v9, v6}, Ljava/lang/Long;->rotateRight(JI)J

    move-result-wide v8

    int-to-long v4, v4

    xor-long/2addr v4, v8

    invoke-static {v4, v5, v6}, Ljava/lang/Long;->rotateRight(JI)J

    move-result-wide v4

    iput-wide v4, v0, Lv0/r;->T:J

    goto :goto_4

    :cond_4
    iget-wide v8, v0, Lv0/r;->T:J

    int-to-long v10, v2

    xor-long/2addr v8, v10

    invoke-static {v8, v9, v6}, Ljava/lang/Long;->rotateRight(JI)J

    move-result-wide v8

    int-to-long v4, v4

    xor-long/2addr v4, v8

    :goto_2
    invoke-static {v4, v5, v6}, Ljava/lang/Long;->rotateRight(JI)J

    move-result-wide v4

    iput-wide v4, v0, Lv0/r;->T:J

    goto :goto_4

    :cond_5
    instance-of v2, v10, Ljava/lang/Enum;

    if-eqz v2, :cond_6

    check-cast v10, Ljava/lang/Enum;

    invoke-virtual {v10}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    :goto_3
    iget-wide v4, v0, Lv0/r;->T:J

    int-to-long v8, v7

    xor-long/2addr v4, v8

    invoke-static {v4, v5, v6}, Ljava/lang/Long;->rotateRight(JI)J

    move-result-wide v4

    int-to-long v8, v2

    xor-long/2addr v4, v8

    goto :goto_2

    :cond_6
    invoke-virtual {v10}, Ljava/lang/Object;->hashCode()I

    move-result v2

    goto :goto_3

    :goto_4
    iget v2, v0, Lv0/r;->l:I

    iget-object v4, v0, Lv0/r;->j:Lv0/k0;

    iget-object v5, v0, Lv0/r;->s:Ljava/util/ArrayList;

    iget-object v9, v0, Lv0/r;->M:Lw0/b;

    if-eqz v4, :cond_23

    iget-object v10, v4, Lv0/k0;->a:Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v11

    if-lez v11, :cond_23

    iget-object v11, v4, Lv0/k0;->d:Ljava/util/ArrayList;

    new-instance v12, Ljava/util/HashSet;

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v13

    invoke-direct {v12, v13}, Ljava/util/HashSet;-><init>(I)V

    invoke-interface {v11}, Ljava/util/Collection;->size()I

    move-result v13

    move v14, v7

    :goto_5
    if-ge v14, v13, :cond_7

    invoke-interface {v11, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    invoke-virtual {v12, v15}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v14, v14, 0x1

    goto :goto_5

    :cond_7
    new-instance v13, Ljava/util/LinkedHashSet;

    invoke-direct {v13}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v14

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v15

    move v3, v7

    move v8, v3

    move/from16 v16, v8

    :goto_6
    if-ge v8, v15, :cond_21

    invoke-virtual {v10, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v6, v17

    check-cast v6, Lv0/Q;

    invoke-virtual {v12, v6}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v17

    iget-object v7, v4, Lv0/k0;->e:LO/y;

    move-object/from16 v19, v12

    iget v12, v4, Lv0/k0;->b:I

    if-nez v17, :cond_9

    move/from16 v17, v15

    iget v15, v6, Lv0/Q;->c:I

    invoke-virtual {v7, v15}, LO/m;->b(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lv0/K;

    if-eqz v7, :cond_8

    iget v7, v7, Lv0/K;->b:I

    goto :goto_7

    :cond_8
    const/4 v7, -0x1

    :goto_7
    add-int/2addr v7, v12

    iget v12, v6, Lv0/Q;->d:I

    invoke-virtual {v9, v7, v12}, Lw0/b;->f(II)V

    iget v6, v6, Lv0/Q;->c:I

    const/4 v7, 0x0

    invoke-virtual {v4, v6, v7}, Lv0/k0;->a(II)Z

    iget v7, v9, Lw0/b;->f:I

    iget-object v12, v9, Lw0/b;->a:Lv0/r;

    iget-object v12, v12, Lv0/r;->G:Lv0/B0;

    iget v12, v12, Lv0/B0;->g:I

    sub-int v12, v6, v12

    add-int/2addr v12, v7

    iput v12, v9, Lw0/b;->f:I

    iget-object v7, v0, Lv0/r;->G:Lv0/B0;

    invoke-virtual {v7, v6}, Lv0/B0;->r(I)V

    invoke-virtual/range {p0 .. p0}, Lv0/r;->L()V

    iget-object v7, v0, Lv0/r;->G:Lv0/B0;

    invoke-virtual {v7}, Lv0/B0;->s()I

    iget-object v7, v0, Lv0/r;->G:Lv0/B0;

    iget-object v7, v7, Lv0/B0;->b:[I

    mul-int/lit8 v12, v6, 0x5

    const/4 v15, 0x3

    add-int/2addr v12, v15

    aget v7, v7, v12

    add-int/2addr v7, v6

    invoke-static {v5, v6, v7}, Lv0/s;->a(Ljava/util/ArrayList;II)V

    :goto_8
    add-int/lit8 v8, v8, 0x1

    move v6, v15

    move/from16 v15, v17

    :goto_9
    move-object/from16 v12, v19

    const/4 v7, 0x0

    goto :goto_6

    :cond_9
    move/from16 v17, v15

    const/4 v15, 0x3

    invoke-interface {v13, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v18

    if-eqz v18, :cond_a

    goto :goto_8

    :cond_a
    if-ge v3, v14, :cond_20

    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v18

    move-object/from16 v15, v18

    check-cast v15, Lv0/Q;

    if-eq v15, v6, :cond_1d

    iget v6, v15, Lv0/Q;->c:I

    invoke-virtual {v7, v6}, LO/m;->b(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lv0/K;

    if-eqz v6, :cond_b

    iget v6, v6, Lv0/K;->b:I

    goto :goto_a

    :cond_b
    const/4 v6, -0x1

    :goto_a
    invoke-interface {v13, v15}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-object/from16 v18, v4

    move/from16 v4, v16

    if-eq v6, v4, :cond_1c

    move-object/from16 v16, v11

    iget v11, v15, Lv0/Q;->c:I

    invoke-virtual {v7, v11}, LO/m;->b(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lv0/K;

    if-eqz v11, :cond_c

    iget v11, v11, Lv0/K;->c:I

    :goto_b
    move-object/from16 v20, v13

    goto :goto_c

    :cond_c
    iget v11, v15, Lv0/Q;->d:I

    goto :goto_b

    :goto_c
    add-int v13, v6, v12

    add-int/2addr v12, v4

    if-lez v11, :cond_f

    move/from16 v21, v14

    iget v14, v9, Lw0/b;->l:I

    if-lez v14, :cond_d

    move-object/from16 v22, v5

    iget v5, v9, Lw0/b;->j:I

    move-object/from16 v23, v1

    sub-int v1, v13, v14

    if-ne v5, v1, :cond_e

    iget v1, v9, Lw0/b;->k:I

    sub-int v5, v12, v14

    if-ne v1, v5, :cond_e

    add-int/2addr v14, v11

    iput v14, v9, Lw0/b;->l:I

    goto :goto_d

    :cond_d
    move-object/from16 v23, v1

    move-object/from16 v22, v5

    :cond_e
    invoke-virtual {v9}, Lw0/b;->d()V

    iput v13, v9, Lw0/b;->j:I

    iput v12, v9, Lw0/b;->k:I

    iput v11, v9, Lw0/b;->l:I

    goto :goto_d

    :cond_f
    move-object/from16 v23, v1

    move-object/from16 v22, v5

    move/from16 v21, v14

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :goto_d
    const-wide/16 v24, 0xff

    const/4 v1, 0x7

    const-wide v26, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    if-le v6, v4, :cond_16

    iget-object v14, v7, LO/m;->c:[Ljava/lang/Object;

    iget-object v12, v7, LO/m;->a:[J

    array-length v13, v12

    add-int/lit8 v13, v13, -0x2

    if-ltz v13, :cond_15

    move-object/from16 v30, v9

    move-object/from16 v31, v10

    const/4 v5, 0x0

    :goto_e
    aget-wide v9, v12, v5

    move/from16 v32, v2

    move/from16 v33, v3

    not-long v2, v9

    shl-long/2addr v2, v1

    and-long/2addr v2, v9

    and-long v2, v2, v26

    cmp-long v2, v2, v26

    if-eqz v2, :cond_14

    sub-int v2, v5, v13

    not-int v2, v2

    ushr-int/lit8 v2, v2, 0x1f

    const/16 v3, 0x8

    rsub-int/lit8 v2, v2, 0x8

    const/4 v3, 0x0

    :goto_f
    if-ge v3, v2, :cond_13

    and-long v34, v9, v24

    const-wide/16 v28, 0x80

    cmp-long v34, v34, v28

    if-gez v34, :cond_12

    shl-int/lit8 v34, v5, 0x3

    add-int v34, v34, v3

    aget-object v34, v14, v34

    move-object/from16 v1, v34

    check-cast v1, Lv0/K;

    move-object/from16 v34, v12

    iget v12, v1, Lv0/K;->b:I

    move-object/from16 v36, v14

    if-gt v6, v12, :cond_10

    add-int v14, v6, v11

    if-ge v12, v14, :cond_10

    sub-int/2addr v12, v6

    add-int/2addr v12, v4

    iput v12, v1, Lv0/K;->b:I

    goto :goto_10

    :cond_10
    if-gt v4, v12, :cond_11

    if-ge v12, v6, :cond_11

    add-int/2addr v12, v11

    iput v12, v1, Lv0/K;->b:I

    :cond_11
    :goto_10
    const/16 v1, 0x8

    goto :goto_11

    :cond_12
    move-object/from16 v34, v12

    move-object/from16 v36, v14

    goto :goto_10

    :goto_11
    shr-long/2addr v9, v1

    add-int/lit8 v3, v3, 0x1

    move-object/from16 v12, v34

    move-object/from16 v14, v36

    const/4 v1, 0x7

    goto :goto_f

    :cond_13
    move-object/from16 v34, v12

    move-object/from16 v36, v14

    const/16 v1, 0x8

    if-ne v2, v1, :cond_1e

    goto :goto_12

    :cond_14
    move-object/from16 v34, v12

    move-object/from16 v36, v14

    :goto_12
    if-eq v5, v13, :cond_1e

    add-int/lit8 v5, v5, 0x1

    move/from16 v2, v32

    move/from16 v3, v33

    move-object/from16 v12, v34

    move-object/from16 v14, v36

    const/4 v1, 0x7

    goto :goto_e

    :cond_15
    move/from16 v32, v2

    move/from16 v33, v3

    move-object/from16 v30, v9

    move-object/from16 v31, v10

    goto/16 :goto_18

    :cond_16
    move/from16 v32, v2

    move/from16 v33, v3

    move-object/from16 v30, v9

    move-object/from16 v31, v10

    if-le v4, v6, :cond_1e

    iget-object v1, v7, LO/m;->c:[Ljava/lang/Object;

    iget-object v2, v7, LO/m;->a:[J

    array-length v3, v2

    add-int/lit8 v3, v3, -0x2

    if-ltz v3, :cond_1e

    const/4 v5, 0x0

    :goto_13
    aget-wide v9, v2, v5

    not-long v12, v9

    const/4 v14, 0x7

    shl-long/2addr v12, v14

    and-long/2addr v12, v9

    and-long v12, v12, v26

    cmp-long v12, v12, v26

    if-eqz v12, :cond_1b

    sub-int v12, v5, v3

    not-int v12, v12

    ushr-int/lit8 v12, v12, 0x1f

    const/16 v13, 0x8

    rsub-int/lit8 v12, v12, 0x8

    const/4 v13, 0x0

    :goto_14
    if-ge v13, v12, :cond_1a

    and-long v34, v9, v24

    const-wide/16 v28, 0x80

    cmp-long v34, v34, v28

    if-gez v34, :cond_19

    shl-int/lit8 v34, v5, 0x3

    add-int v34, v34, v13

    aget-object v34, v1, v34

    move-object/from16 v14, v34

    check-cast v14, Lv0/K;

    move-object/from16 v34, v1

    iget v1, v14, Lv0/K;->b:I

    move-object/from16 v36, v2

    if-gt v6, v1, :cond_17

    add-int v2, v6, v11

    if-ge v1, v2, :cond_17

    sub-int/2addr v1, v6

    add-int/2addr v1, v4

    iput v1, v14, Lv0/K;->b:I

    goto :goto_15

    :cond_17
    add-int/lit8 v2, v6, 0x1

    if-gt v2, v1, :cond_18

    if-ge v1, v4, :cond_18

    sub-int/2addr v1, v11

    iput v1, v14, Lv0/K;->b:I

    :cond_18
    :goto_15
    const/16 v1, 0x8

    goto :goto_16

    :cond_19
    move-object/from16 v34, v1

    move-object/from16 v36, v2

    goto :goto_15

    :goto_16
    shr-long/2addr v9, v1

    add-int/lit8 v13, v13, 0x1

    move-object/from16 v1, v34

    move-object/from16 v2, v36

    const/4 v14, 0x7

    goto :goto_14

    :cond_1a
    move-object/from16 v34, v1

    move-object/from16 v36, v2

    const/16 v1, 0x8

    const-wide/16 v28, 0x80

    if-ne v12, v1, :cond_1e

    goto :goto_17

    :cond_1b
    move-object/from16 v34, v1

    move-object/from16 v36, v2

    const/16 v1, 0x8

    const-wide/16 v28, 0x80

    :goto_17
    if-eq v5, v3, :cond_1e

    add-int/lit8 v5, v5, 0x1

    move-object/from16 v1, v34

    move-object/from16 v2, v36

    goto :goto_13

    :cond_1c
    move-object/from16 v23, v1

    move/from16 v32, v2

    move/from16 v33, v3

    move-object/from16 v22, v5

    move-object/from16 v30, v9

    move-object/from16 v31, v10

    move-object/from16 v16, v11

    move-object/from16 v20, v13

    move/from16 v21, v14

    goto :goto_18

    :cond_1d
    move-object/from16 v23, v1

    move/from16 v32, v2

    move/from16 v33, v3

    move-object/from16 v18, v4

    move-object/from16 v22, v5

    move-object/from16 v30, v9

    move-object/from16 v31, v10

    move-object/from16 v20, v13

    move/from16 v21, v14

    move/from16 v4, v16

    move-object/from16 v16, v11

    add-int/lit8 v8, v8, 0x1

    :cond_1e
    :goto_18
    add-int/lit8 v3, v33, 0x1

    iget v1, v15, Lv0/Q;->c:I

    invoke-virtual {v7, v1}, LO/m;->b(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lv0/K;

    if-eqz v1, :cond_1f

    iget v1, v1, Lv0/K;->c:I

    goto :goto_19

    :cond_1f
    iget v1, v15, Lv0/Q;->d:I

    :goto_19
    add-int/2addr v1, v4

    move-object/from16 v11, v16

    move/from16 v15, v17

    move-object/from16 v4, v18

    move-object/from16 v12, v19

    move-object/from16 v13, v20

    move/from16 v14, v21

    move-object/from16 v5, v22

    move-object/from16 v9, v30

    move-object/from16 v10, v31

    move/from16 v2, v32

    const/4 v6, 0x3

    const/4 v7, 0x0

    move/from16 v16, v1

    move-object/from16 v1, v23

    goto/16 :goto_6

    :cond_20
    move/from16 v33, v3

    move-object/from16 v18, v4

    move/from16 v4, v16

    move v6, v15

    move/from16 v15, v17

    move-object/from16 v4, v18

    goto/16 :goto_9

    :cond_21
    move-object/from16 v23, v1

    move/from16 v32, v2

    move-object/from16 v22, v5

    move-object/from16 v30, v9

    move-object/from16 v31, v10

    invoke-virtual/range {v30 .. v30}, Lw0/b;->d()V

    invoke-virtual/range {v31 .. v31}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_22

    iget-object v1, v0, Lv0/r;->G:Lv0/B0;

    iget v2, v1, Lv0/B0;->h:I

    move-object/from16 v3, v30

    iget v4, v3, Lw0/b;->f:I

    iget-object v5, v3, Lw0/b;->a:Lv0/r;

    iget-object v5, v5, Lv0/r;->G:Lv0/B0;

    iget v5, v5, Lv0/B0;->g:I

    sub-int/2addr v2, v5

    add-int/2addr v2, v4

    iput v2, v3, Lw0/b;->f:I

    invoke-virtual {v1}, Lv0/B0;->t()V

    goto :goto_1a

    :cond_22
    move-object/from16 v3, v30

    goto :goto_1a

    :cond_23
    move-object/from16 v23, v1

    move/from16 v32, v2

    move-object/from16 v22, v5

    move-object v3, v9

    :goto_1a
    iget-boolean v1, v0, Lv0/r;->S:Z

    const/4 v2, -0x2

    if-nez v1, :cond_27

    iget-object v4, v0, Lv0/r;->G:Lv0/B0;

    iget v5, v4, Lv0/B0;->m:I

    iget v4, v4, Lv0/B0;->l:I

    sub-int/2addr v5, v4

    if-lez v5, :cond_27

    if-lez v5, :cond_26

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lw0/b;->e(Z)V

    iget-object v4, v3, Lw0/b;->a:Lv0/r;

    iget-object v4, v4, Lv0/r;->G:Lv0/B0;

    iget v6, v4, Lv0/B0;->c:I

    if-lez v6, :cond_25

    iget v6, v4, Lv0/B0;->i:I

    iget-object v7, v3, Lw0/b;->d:Lg1/v;

    invoke-virtual {v7, v2}, Lg1/v;->a(I)I

    move-result v8

    if-eq v8, v6, :cond_25

    iget-boolean v8, v3, Lw0/b;->c:Z

    if-nez v8, :cond_24

    iget-boolean v8, v3, Lw0/b;->e:Z

    if-eqz v8, :cond_24

    const/4 v8, 0x0

    invoke-virtual {v3, v8}, Lw0/b;->e(Z)V

    iget-object v8, v3, Lw0/b;->b:Lw0/a;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v9, Lw0/q;->c:Lw0/q;

    iget-object v8, v8, Lw0/a;->a:Lw0/L;

    invoke-virtual {v8, v9}, Lw0/L;->e(Lw0/J;)V

    const/4 v8, 0x1

    iput-boolean v8, v3, Lw0/b;->c:Z

    :cond_24
    if-lez v6, :cond_25

    invoke-virtual {v4, v6}, Lv0/B0;->a(I)Lv0/a;

    move-result-object v4

    invoke-virtual {v7, v6}, Lg1/v;->c(I)V

    const/4 v6, 0x0

    invoke-virtual {v3, v6}, Lw0/b;->e(Z)V

    iget-object v7, v3, Lw0/b;->b:Lw0/a;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v8, Lw0/p;->c:Lw0/p;

    iget-object v7, v7, Lw0/a;->a:Lw0/L;

    invoke-virtual {v7, v8}, Lw0/L;->e(Lw0/J;)V

    invoke-static {v7, v6, v4}, LP3/W4;->a(Lw0/L;ILjava/lang/Object;)V

    const/4 v4, 0x1

    iput-boolean v4, v3, Lw0/b;->c:Z

    :cond_25
    iget-object v4, v3, Lw0/b;->b:Lw0/a;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lw0/E;->c:Lw0/E;

    iget-object v4, v4, Lw0/a;->a:Lw0/L;

    invoke-virtual {v4, v6}, Lw0/L;->e(Lw0/J;)V

    iget-object v6, v4, Lw0/L;->c:[I

    iget v7, v4, Lw0/L;->d:I

    iget-object v8, v4, Lw0/L;->a:[Lw0/J;

    iget v4, v4, Lw0/L;->b:I

    const/4 v9, 0x1

    sub-int/2addr v4, v9

    aget-object v4, v8, v4

    iget v4, v4, Lw0/J;->a:I

    sub-int/2addr v7, v4

    aput v5, v6, v7

    goto :goto_1b

    :cond_26
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_27
    :goto_1b
    iget v4, v0, Lv0/r;->k:I

    :goto_1c
    iget-object v5, v0, Lv0/r;->G:Lv0/B0;

    iget v6, v5, Lv0/B0;->k:I

    if-lez v6, :cond_28

    goto :goto_1d

    :cond_28
    iget v6, v5, Lv0/B0;->g:I

    iget v5, v5, Lv0/B0;->h:I

    if-ne v6, v5, :cond_3a

    :goto_1d
    if-eqz v1, :cond_33

    if-eqz p1, :cond_2a

    iget-object v4, v0, Lv0/r;->O:Lw0/c;

    iget-object v5, v4, Lw0/c;->b:Lw0/L;

    invoke-virtual {v5}, Lw0/L;->d()Z

    move-result v6

    if-nez v6, :cond_29

    const-string v6, "Cannot end node insertion, there are no pending operations that can be realized."

    invoke-static {v6}, Lv0/s;->c(Ljava/lang/String;)V

    :cond_29
    iget-object v6, v5, Lw0/L;->a:[Lw0/J;

    iget v7, v5, Lw0/L;->b:I

    const/4 v8, -0x1

    add-int/2addr v7, v8

    iput v7, v5, Lw0/L;->b:I

    aget-object v8, v6, v7

    const/4 v9, 0x0

    aput-object v9, v6, v7

    iget-object v4, v4, Lw0/c;->a:Lw0/L;

    invoke-virtual {v4, v8}, Lw0/L;->e(Lw0/J;)V

    iget-object v6, v5, Lw0/L;->e:[Ljava/lang/Object;

    iget-object v7, v4, Lw0/L;->e:[Ljava/lang/Object;

    iget v9, v4, Lw0/L;->f:I

    iget v10, v8, Lw0/J;->b:I

    sub-int/2addr v9, v10

    iget v11, v5, Lw0/L;->f:I

    sub-int v12, v11, v10

    sub-int/2addr v11, v12

    invoke-static {v6, v12, v7, v9, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v6, v5, Lw0/L;->e:[Ljava/lang/Object;

    iget v7, v5, Lw0/L;->f:I

    sub-int v9, v7, v10

    invoke-static {v6, v9, v7}, Ly4/k;->l([Ljava/lang/Object;II)V

    iget-object v6, v5, Lw0/L;->c:[I

    iget-object v7, v4, Lw0/L;->c:[I

    iget v4, v4, Lw0/L;->d:I

    iget v8, v8, Lw0/J;->a:I

    sub-int/2addr v4, v8

    iget v9, v5, Lw0/L;->d:I

    sub-int v11, v9, v8

    invoke-static {v4, v11, v9, v6, v7}, Ly4/k;->e(III[I[I)V

    iget v4, v5, Lw0/L;->f:I

    sub-int/2addr v4, v10

    iput v4, v5, Lw0/L;->f:I

    iget v4, v5, Lw0/L;->d:I

    sub-int/2addr v4, v8

    iput v4, v5, Lw0/L;->d:I

    const/4 v4, 0x1

    goto :goto_1e

    :cond_2a
    move/from16 v4, v32

    :goto_1e
    iget-object v5, v0, Lv0/r;->G:Lv0/B0;

    iget v6, v5, Lv0/B0;->k:I

    if-lez v6, :cond_2b

    goto :goto_1f

    :cond_2b
    const-string v6, "Unbalanced begin/end empty"

    invoke-static {v6}, Lv0/m0;->a(Ljava/lang/String;)V

    :goto_1f
    iget v6, v5, Lv0/B0;->k:I

    const/4 v7, -0x1

    add-int/2addr v6, v7

    iput v6, v5, Lv0/B0;->k:I

    iget-object v5, v0, Lv0/r;->I:Lv0/F0;

    iget v6, v5, Lv0/F0;->v:I

    invoke-virtual {v5}, Lv0/F0;->j()V

    iget-object v5, v0, Lv0/r;->G:Lv0/B0;

    iget v5, v5, Lv0/B0;->k:I

    if-lez v5, :cond_2c

    goto/16 :goto_23

    :cond_2c
    rsub-int/lit8 v5, v6, -0x2

    iget-object v6, v0, Lv0/r;->I:Lv0/F0;

    invoke-virtual {v6}, Lv0/F0;->k()V

    iget-object v6, v0, Lv0/r;->I:Lv0/F0;

    const/4 v7, 0x1

    invoke-virtual {v6, v7}, Lv0/F0;->e(Z)V

    iget-object v6, v0, Lv0/r;->N:Lv0/a;

    iget-object v7, v0, Lv0/r;->O:Lw0/c;

    iget-object v7, v7, Lw0/c;->a:Lw0/L;

    invoke-virtual {v7}, Lw0/L;->c()Z

    move-result v7

    if-eqz v7, :cond_2f

    iget-object v7, v0, Lv0/r;->H:Lv0/C0;

    invoke-virtual {v3}, Lw0/b;->c()V

    const/4 v8, 0x0

    invoke-virtual {v3, v8}, Lw0/b;->e(Z)V

    iget-object v8, v3, Lw0/b;->a:Lv0/r;

    iget-object v8, v8, Lv0/r;->G:Lv0/B0;

    iget v9, v8, Lv0/B0;->c:I

    if-lez v9, :cond_2e

    iget v9, v8, Lv0/B0;->i:I

    iget-object v10, v3, Lw0/b;->d:Lg1/v;

    invoke-virtual {v10, v2}, Lg1/v;->a(I)I

    move-result v2

    if-eq v2, v9, :cond_2e

    iget-boolean v2, v3, Lw0/b;->c:Z

    if-nez v2, :cond_2d

    iget-boolean v2, v3, Lw0/b;->e:Z

    if-eqz v2, :cond_2d

    const/4 v2, 0x0

    invoke-virtual {v3, v2}, Lw0/b;->e(Z)V

    iget-object v2, v3, Lw0/b;->b:Lw0/a;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v11, Lw0/q;->c:Lw0/q;

    iget-object v2, v2, Lw0/a;->a:Lw0/L;

    invoke-virtual {v2, v11}, Lw0/L;->e(Lw0/J;)V

    const/4 v2, 0x1

    iput-boolean v2, v3, Lw0/b;->c:Z

    :cond_2d
    if-lez v9, :cond_2e

    invoke-virtual {v8, v9}, Lv0/B0;->a(I)Lv0/a;

    move-result-object v2

    invoke-virtual {v10, v9}, Lg1/v;->c(I)V

    const/4 v8, 0x0

    invoke-virtual {v3, v8}, Lw0/b;->e(Z)V

    iget-object v9, v3, Lw0/b;->b:Lw0/a;

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v10, Lw0/p;->c:Lw0/p;

    iget-object v9, v9, Lw0/a;->a:Lw0/L;

    invoke-virtual {v9, v10}, Lw0/L;->e(Lw0/J;)V

    invoke-static {v9, v8, v2}, LP3/W4;->a(Lw0/L;ILjava/lang/Object;)V

    const/4 v2, 0x1

    iput-boolean v2, v3, Lw0/b;->c:Z

    :cond_2e
    invoke-virtual {v3}, Lw0/b;->d()V

    iget-object v2, v3, Lw0/b;->b:Lw0/a;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lw0/s;->c:Lw0/s;

    iget-object v2, v2, Lw0/a;->a:Lw0/L;

    invoke-virtual {v2, v3}, Lw0/L;->e(Lw0/J;)V

    const/4 v3, 0x1

    const/4 v8, 0x0

    invoke-static {v2, v8, v6, v3, v7}, LP3/W4;->b(Lw0/L;ILjava/lang/Object;ILjava/lang/Object;)V

    move v2, v8

    goto/16 :goto_20

    :cond_2f
    const/4 v8, 0x0

    iget-object v7, v0, Lv0/r;->H:Lv0/C0;

    iget-object v9, v0, Lv0/r;->O:Lw0/c;

    invoke-virtual {v3}, Lw0/b;->c()V

    invoke-virtual {v3, v8}, Lw0/b;->e(Z)V

    iget-object v8, v3, Lw0/b;->a:Lv0/r;

    iget-object v8, v8, Lv0/r;->G:Lv0/B0;

    iget v10, v8, Lv0/B0;->c:I

    if-lez v10, :cond_31

    iget v10, v8, Lv0/B0;->i:I

    iget-object v11, v3, Lw0/b;->d:Lg1/v;

    invoke-virtual {v11, v2}, Lg1/v;->a(I)I

    move-result v2

    if-eq v2, v10, :cond_31

    iget-boolean v2, v3, Lw0/b;->c:Z

    if-nez v2, :cond_30

    iget-boolean v2, v3, Lw0/b;->e:Z

    if-eqz v2, :cond_30

    const/4 v2, 0x0

    invoke-virtual {v3, v2}, Lw0/b;->e(Z)V

    iget-object v2, v3, Lw0/b;->b:Lw0/a;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v12, Lw0/q;->c:Lw0/q;

    iget-object v2, v2, Lw0/a;->a:Lw0/L;

    invoke-virtual {v2, v12}, Lw0/L;->e(Lw0/J;)V

    const/4 v2, 0x1

    iput-boolean v2, v3, Lw0/b;->c:Z

    :cond_30
    if-lez v10, :cond_31

    invoke-virtual {v8, v10}, Lv0/B0;->a(I)Lv0/a;

    move-result-object v2

    invoke-virtual {v11, v10}, Lg1/v;->c(I)V

    const/4 v8, 0x0

    invoke-virtual {v3, v8}, Lw0/b;->e(Z)V

    iget-object v10, v3, Lw0/b;->b:Lw0/a;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v11, Lw0/p;->c:Lw0/p;

    iget-object v10, v10, Lw0/a;->a:Lw0/L;

    invoke-virtual {v10, v11}, Lw0/L;->e(Lw0/J;)V

    invoke-static {v10, v8, v2}, LP3/W4;->a(Lw0/L;ILjava/lang/Object;)V

    const/4 v2, 0x1

    iput-boolean v2, v3, Lw0/b;->c:Z

    :cond_31
    invoke-virtual {v3}, Lw0/b;->d()V

    iget-object v2, v3, Lw0/b;->b:Lw0/a;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lw0/t;->c:Lw0/t;

    iget-object v2, v2, Lw0/a;->a:Lw0/L;

    invoke-virtual {v2, v3}, Lw0/L;->e(Lw0/J;)V

    iget v3, v2, Lw0/L;->f:I

    iget-object v8, v2, Lw0/L;->a:[Lw0/J;

    iget v10, v2, Lw0/L;->b:I

    const/4 v11, 0x1

    sub-int/2addr v10, v11

    aget-object v8, v8, v10

    iget v8, v8, Lw0/J;->b:I

    sub-int/2addr v3, v8

    iget-object v2, v2, Lw0/L;->e:[Ljava/lang/Object;

    aput-object v6, v2, v3

    add-int/lit8 v6, v3, 0x1

    aput-object v7, v2, v6

    add-int/lit8 v3, v3, 0x2

    aput-object v9, v2, v3

    new-instance v2, Lw0/c;

    invoke-direct {v2}, Lw0/c;-><init>()V

    iput-object v2, v0, Lv0/r;->O:Lw0/c;

    const/4 v2, 0x0

    :goto_20
    iput-boolean v2, v0, Lv0/r;->S:Z

    iget-object v3, v0, Lv0/r;->c:Lv0/C0;

    iget v3, v3, Lv0/C0;->J:I

    if-nez v3, :cond_32

    goto :goto_23

    :cond_32
    invoke-virtual {v0, v5, v2}, Lv0/r;->h0(II)V

    invoke-virtual {v0, v5, v4}, Lv0/r;->i0(II)V

    goto :goto_23

    :cond_33
    if-eqz p1, :cond_34

    invoke-virtual {v3}, Lw0/b;->b()V

    :cond_34
    iget-object v2, v3, Lw0/b;->a:Lv0/r;

    iget-object v2, v2, Lv0/r;->G:Lv0/B0;

    iget v2, v2, Lv0/B0;->i:I

    iget-object v4, v3, Lw0/b;->d:Lg1/v;

    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Lg1/v;->a(I)I

    move-result v6

    if-gt v6, v2, :cond_35

    goto :goto_21

    :cond_35
    const-string v6, "Missed recording an endGroup"

    invoke-static {v6}, Lv0/s;->c(Ljava/lang/String;)V

    :goto_21
    invoke-virtual {v4, v5}, Lg1/v;->a(I)I

    move-result v5

    if-ne v5, v2, :cond_36

    const/4 v7, 0x0

    invoke-virtual {v3, v7}, Lw0/b;->e(Z)V

    invoke-virtual {v4}, Lg1/v;->b()I

    iget-object v2, v3, Lw0/b;->b:Lw0/a;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lw0/m;->c:Lw0/m;

    iget-object v2, v2, Lw0/a;->a:Lw0/L;

    invoke-virtual {v2, v4}, Lw0/L;->e(Lw0/J;)V

    :cond_36
    iget-object v2, v0, Lv0/r;->G:Lv0/B0;

    iget v2, v2, Lv0/B0;->i:I

    invoke-virtual {v0, v2}, Lv0/r;->m0(I)I

    move-result v4

    move/from16 v8, v32

    if-eq v8, v4, :cond_37

    invoke-virtual {v0, v2, v8}, Lv0/r;->i0(II)V

    :cond_37
    if-eqz p1, :cond_38

    const/4 v2, 0x1

    goto :goto_22

    :cond_38
    move v2, v8

    :goto_22
    iget-object v4, v0, Lv0/r;->G:Lv0/B0;

    invoke-virtual {v4}, Lv0/B0;->e()V

    invoke-virtual {v3}, Lw0/b;->d()V

    move v4, v2

    :goto_23
    iget-object v2, v0, Lv0/r;->i:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v9, 0x1

    sub-int/2addr v3, v9

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lv0/k0;

    if-eqz v2, :cond_39

    if-nez v1, :cond_39

    iget v1, v2, Lv0/k0;->c:I

    add-int/2addr v1, v9

    iput v1, v2, Lv0/k0;->c:I

    :cond_39
    iput-object v2, v0, Lv0/r;->j:Lv0/k0;

    invoke-virtual/range {v23 .. v23}, Lg1/v;->b()I

    move-result v1

    add-int/2addr v1, v4

    iput v1, v0, Lv0/r;->k:I

    invoke-virtual/range {v23 .. v23}, Lg1/v;->b()I

    move-result v1

    iput v1, v0, Lv0/r;->m:I

    invoke-virtual/range {v23 .. v23}, Lg1/v;->b()I

    move-result v1

    add-int/2addr v1, v4

    iput v1, v0, Lv0/r;->l:I

    return-void

    :cond_3a
    move/from16 v8, v32

    const/4 v5, -0x1

    const/4 v7, 0x0

    const/4 v9, 0x1

    invoke-virtual/range {p0 .. p0}, Lv0/r;->L()V

    iget-object v10, v0, Lv0/r;->G:Lv0/B0;

    invoke-virtual {v10}, Lv0/B0;->s()I

    move-result v10

    invoke-virtual {v3, v4, v10}, Lw0/b;->f(II)V

    iget-object v10, v0, Lv0/r;->G:Lv0/B0;

    iget v10, v10, Lv0/B0;->g:I

    move-object/from16 v11, v22

    invoke-static {v11, v6, v10}, Lv0/s;->a(Ljava/util/ArrayList;II)V

    move/from16 v32, v8

    move-object/from16 v22, v11

    goto/16 :goto_1c
.end method

.method public final q()V
    .locals 3

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lv0/r;->p(Z)V

    invoke-virtual {p0}, Lv0/r;->z()Lv0/p0;

    move-result-object v0

    if-eqz v0, :cond_0

    iget v1, v0, Lv0/p0;->b:I

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    or-int/lit8 v1, v1, 0x2

    iput v1, v0, Lv0/p0;->b:I

    :cond_0
    return-void
.end method

.method public final r()V
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lv0/r;->p(Z)V

    return-void
.end method

.method public final s()V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lv0/r;->p(Z)V

    return-void
.end method

.method public final t()Lv0/p0;
    .locals 21

    move-object/from16 v0, p0

    iget-object v1, v0, Lv0/r;->E:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_0

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v3

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lv0/p0;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_7

    iget v5, v1, Lv0/p0;->b:I

    and-int/lit8 v5, v5, -0x9

    iput v5, v1, Lv0/p0;->b:I

    iget-object v5, v0, Lv0/r;->g:LV/H0;

    invoke-virtual {v5}, LV/H0;->b()V

    iget v5, v0, Lv0/r;->B:I

    iget-object v6, v1, Lv0/p0;->f:LO/D;

    if-eqz v6, :cond_5

    iget v7, v1, Lv0/p0;->b:I

    and-int/lit8 v7, v7, 0x10

    if-eqz v7, :cond_1

    goto :goto_3

    :cond_1
    iget-object v7, v6, LO/D;->b:[Ljava/lang/Object;

    iget-object v8, v6, LO/D;->c:[I

    iget-object v9, v6, LO/D;->a:[J

    array-length v10, v9

    add-int/lit8 v10, v10, -0x2

    if-ltz v10, :cond_5

    const/4 v11, 0x0

    :goto_1
    aget-wide v12, v9, v11

    not-long v14, v12

    const/16 v16, 0x7

    shl-long v14, v14, v16

    and-long/2addr v14, v12

    const-wide v16, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long v14, v14, v16

    cmp-long v14, v14, v16

    if-eqz v14, :cond_4

    sub-int v14, v11, v10

    not-int v14, v14

    ushr-int/lit8 v14, v14, 0x1f

    const/16 v15, 0x8

    rsub-int/lit8 v14, v14, 0x8

    const/4 v4, 0x0

    :goto_2
    if-ge v4, v14, :cond_3

    const-wide/16 v17, 0xff

    and-long v17, v12, v17

    const-wide/16 v19, 0x80

    cmp-long v17, v17, v19

    if-gez v17, :cond_2

    shl-int/lit8 v17, v11, 0x3

    add-int v17, v17, v4

    aget-object v18, v7, v17

    aget v2, v8, v17

    if-eq v2, v5, :cond_2

    new-instance v2, LT/D0;

    const/4 v4, 0x2

    invoke-direct {v2, v1, v5, v6, v4}, LT/D0;-><init>(Ljava/lang/Object;ILjava/lang/Object;I)V

    goto :goto_4

    :cond_2
    shr-long/2addr v12, v15

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_3
    if-ne v14, v15, :cond_5

    :cond_4
    if-eq v11, v10, :cond_5

    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    :cond_5
    :goto_3
    const/4 v2, 0x0

    :goto_4
    iget-object v4, v0, Lv0/r;->M:Lw0/b;

    if-eqz v2, :cond_6

    iget-object v5, v4, Lw0/b;->b:Lw0/a;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lw0/l;->c:Lw0/l;

    iget-object v5, v5, Lw0/a;->a:Lw0/L;

    invoke-virtual {v5, v6}, Lw0/L;->e(Lw0/J;)V

    iget-object v6, v0, Lv0/r;->h:Lv0/x;

    const/4 v7, 0x0

    invoke-static {v5, v7, v2, v3, v6}, LP3/W4;->b(Lw0/L;ILjava/lang/Object;ILjava/lang/Object;)V

    :cond_6
    iget v2, v1, Lv0/p0;->b:I

    and-int/lit16 v5, v2, 0x200

    if-eqz v5, :cond_7

    and-int/lit16 v2, v2, -0x201

    iput v2, v1, Lv0/p0;->b:I

    iget-object v2, v4, Lw0/b;->b:Lw0/a;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lw0/o;->c:Lw0/o;

    iget-object v2, v2, Lw0/a;->a:Lw0/L;

    invoke-virtual {v2, v4}, Lw0/L;->e(Lw0/J;)V

    const/4 v4, 0x0

    invoke-static {v2, v4, v1}, LP3/W4;->a(Lw0/L;ILjava/lang/Object;)V

    iget v2, v1, Lv0/p0;->b:I

    and-int/lit16 v4, v2, -0x81

    iput v4, v1, Lv0/p0;->b:I

    and-int/lit16 v4, v2, 0x400

    if-eqz v4, :cond_7

    and-int/lit16 v2, v2, -0x481

    iput v2, v1, Lv0/p0;->b:I

    const/4 v2, 0x0

    iput-boolean v2, v0, Lv0/r;->y:Z

    :cond_7
    if-eqz v1, :cond_c

    iget v2, v1, Lv0/p0;->b:I

    and-int/lit8 v4, v2, 0x10

    if-eqz v4, :cond_8

    goto :goto_7

    :cond_8
    and-int/2addr v2, v3

    if-eqz v2, :cond_9

    goto :goto_5

    :cond_9
    iget-boolean v2, v0, Lv0/r;->q:Z

    if-eqz v2, :cond_c

    :goto_5
    iget-object v2, v1, Lv0/p0;->c:Lv0/a;

    if-nez v2, :cond_b

    iget-boolean v2, v0, Lv0/r;->S:Z

    if-eqz v2, :cond_a

    iget-object v2, v0, Lv0/r;->I:Lv0/F0;

    iget v3, v2, Lv0/F0;->v:I

    invoke-virtual {v2, v3}, Lv0/F0;->b(I)Lv0/a;

    move-result-object v2

    goto :goto_6

    :cond_a
    iget-object v2, v0, Lv0/r;->G:Lv0/B0;

    iget v3, v2, Lv0/B0;->i:I

    invoke-virtual {v2, v3}, Lv0/B0;->a(I)Lv0/a;

    move-result-object v2

    :goto_6
    iput-object v2, v1, Lv0/p0;->c:Lv0/a;

    :cond_b
    iget v2, v1, Lv0/p0;->b:I

    and-int/lit8 v2, v2, -0x5

    iput v2, v1, Lv0/p0;->b:I

    move-object v4, v1

    const/4 v1, 0x0

    goto :goto_8

    :cond_c
    :goto_7
    const/4 v1, 0x0

    const/4 v4, 0x0

    :goto_8
    invoke-virtual {v0, v1}, Lv0/r;->p(Z)V

    return-object v4
.end method

.method public final u()V
    .locals 2

    iget-boolean v0, p0, Lv0/r;->F:Z

    if-nez v0, :cond_0

    iget v0, p0, Lv0/r;->z:I

    const/16 v1, 0x64

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "Cannot disable reuse from root if it was caused by other groups"

    invoke-static {v0}, Lv0/m0;->a(Ljava/lang/String;)V

    :goto_0
    const/4 v0, -0x1

    iput v0, p0, Lv0/r;->z:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lv0/r;->y:Z

    return-void
.end method

.method public final v()V
    .locals 4

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lv0/r;->p(Z)V

    iget-object v1, p0, Lv0/r;->b:Lv0/u;

    invoke-virtual {v1}, Lv0/u;->c()V

    invoke-virtual {p0, v0}, Lv0/r;->p(Z)V

    iget-object v1, p0, Lv0/r;->M:Lw0/b;

    iget-boolean v2, v1, Lw0/b;->c:Z

    if-eqz v2, :cond_0

    invoke-virtual {v1, v0}, Lw0/b;->e(Z)V

    invoke-virtual {v1, v0}, Lw0/b;->e(Z)V

    iget-object v2, v1, Lw0/b;->b:Lw0/a;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lw0/m;->c:Lw0/m;

    iget-object v2, v2, Lw0/a;->a:Lw0/L;

    invoke-virtual {v2, v3}, Lw0/L;->e(Lw0/J;)V

    iput-boolean v0, v1, Lw0/b;->c:Z

    :cond_0
    invoke-virtual {v1}, Lw0/b;->c()V

    iget-object v1, v1, Lw0/b;->d:Lg1/v;

    iget v1, v1, Lg1/v;->b:I

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    const-string v1, "Missed recording an endGroup()"

    invoke-static {v1}, Lv0/s;->c(Ljava/lang/String;)V

    :goto_0
    iget-object v1, p0, Lv0/r;->i:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "Start/end imbalance"

    invoke-static {v1}, Lv0/s;->c(Ljava/lang/String;)V

    :cond_2
    invoke-virtual {p0}, Lv0/r;->i()V

    iget-object v1, p0, Lv0/r;->G:Lv0/B0;

    invoke-virtual {v1}, Lv0/B0;->c()V

    iget-object v1, p0, Lv0/r;->x:Lg1/v;

    invoke-virtual {v1}, Lg1/v;->b()I

    move-result v1

    if-eqz v1, :cond_3

    const/4 v0, 0x1

    :cond_3
    iput-boolean v0, p0, Lv0/r;->w:Z

    return-void
.end method

.method public final w(ZLv0/k0;)V
    .locals 2

    iget-object v0, p0, Lv0/r;->j:Lv0/k0;

    iget-object v1, p0, Lv0/r;->i:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iput-object p2, p0, Lv0/r;->j:Lv0/k0;

    iget p2, p0, Lv0/r;->l:I

    iget-object v0, p0, Lv0/r;->n:Lg1/v;

    invoke-virtual {v0, p2}, Lg1/v;->c(I)V

    iget p2, p0, Lv0/r;->m:I

    invoke-virtual {v0, p2}, Lg1/v;->c(I)V

    iget p2, p0, Lv0/r;->k:I

    invoke-virtual {v0, p2}, Lg1/v;->c(I)V

    const/4 p2, 0x0

    if-eqz p1, :cond_0

    iput p2, p0, Lv0/r;->k:I

    :cond_0
    iput p2, p0, Lv0/r;->l:I

    iput p2, p0, Lv0/r;->m:I

    return-void
.end method

.method public final x()V
    .locals 2

    new-instance v0, Lv0/C0;

    invoke-direct {v0}, Lv0/C0;-><init>()V

    iget-boolean v1, p0, Lv0/r;->C:Z

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lv0/C0;->c()V

    :cond_0
    iget-object v1, p0, Lv0/r;->b:Lv0/u;

    invoke-virtual {v1}, Lv0/u;->d()Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v1, LO/y;

    invoke-direct {v1}, LO/y;-><init>()V

    iput-object v1, v0, Lv0/C0;->S:LO/y;

    :cond_1
    iput-object v0, p0, Lv0/r;->H:Lv0/C0;

    invoke-virtual {v0}, Lv0/C0;->g()Lv0/F0;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lv0/F0;->e(Z)V

    iput-object v0, p0, Lv0/r;->I:Lv0/F0;

    return-void
.end method

.method public final y()Lv0/l0;
    .locals 1

    invoke-virtual {p0}, Lv0/r;->l()Lv0/l0;

    move-result-object v0

    return-object v0
.end method

.method public final z()Lv0/p0;
    .locals 2

    iget v0, p0, Lv0/r;->A:I

    if-nez v0, :cond_0

    iget-object v0, p0, Lv0/r;->E:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lv0/p0;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method
