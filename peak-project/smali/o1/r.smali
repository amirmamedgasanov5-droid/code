.class public abstract Lo1/r;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LN0/c;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, LN0/c;

    const/4 v1, 0x0

    const/high16 v2, 0x41200000    # 10.0f

    invoke-direct {v0, v1, v1, v2, v2}, LN0/c;-><init>(FFFF)V

    sput-object v0, Lo1/r;->a:LN0/c;

    return-void
.end method

.method public static final a(Lg1/I;Z)Lo1/o;
    .locals 8

    iget-object v0, p0, Lg1/I;->m0:Lg1/f0;

    iget-object v0, v0, Lg1/f0;->f:LH0/p;

    iget v1, v0, LH0/p;->L:I

    and-int/lit8 v1, v1, 0x8

    const/4 v2, 0x0

    if-eqz v1, :cond_8

    :goto_0
    if-eqz v0, :cond_8

    iget v1, v0, LH0/p;->K:I

    and-int/lit8 v1, v1, 0x8

    if-eqz v1, :cond_7

    move-object v1, v0

    move-object v3, v2

    :goto_1
    if-eqz v1, :cond_7

    instance-of v4, v1, Lg1/B0;

    if-eqz v4, :cond_0

    move-object v2, v1

    goto :goto_4

    :cond_0
    iget v4, v1, LH0/p;->K:I

    and-int/lit8 v4, v4, 0x8

    if-eqz v4, :cond_6

    instance-of v4, v1, Lg1/n;

    if-eqz v4, :cond_6

    move-object v4, v1

    check-cast v4, Lg1/n;

    iget-object v4, v4, Lg1/n;->X:LH0/p;

    const/4 v5, 0x0

    :goto_2
    const/4 v6, 0x1

    if-eqz v4, :cond_5

    iget v7, v4, LH0/p;->K:I

    and-int/lit8 v7, v7, 0x8

    if-eqz v7, :cond_4

    add-int/lit8 v5, v5, 0x1

    if-ne v5, v6, :cond_1

    move-object v1, v4

    goto :goto_3

    :cond_1
    if-nez v3, :cond_2

    new-instance v3, Lx0/b;

    const/16 v6, 0x10

    new-array v6, v6, [LH0/p;

    invoke-direct {v3, v6}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_2
    if-eqz v1, :cond_3

    invoke-virtual {v3, v1}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v1, v2

    :cond_3
    invoke-virtual {v3, v4}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_4
    :goto_3
    iget-object v4, v4, LH0/p;->N:LH0/p;

    goto :goto_2

    :cond_5
    if-ne v5, v6, :cond_6

    goto :goto_1

    :cond_6
    invoke-static {v3}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v1

    goto :goto_1

    :cond_7
    iget v1, v0, LH0/p;->L:I

    and-int/lit8 v1, v1, 0x8

    if-eqz v1, :cond_8

    iget-object v0, v0, LH0/p;->N:LH0/p;

    goto :goto_0

    :cond_8
    :goto_4
    invoke-static {v2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    check-cast v2, Lg1/B0;

    check-cast v2, LH0/p;

    iget-object v0, v2, LH0/p;->I:LH0/p;

    invoke-virtual {p0}, Lg1/I;->w()Lo1/j;

    move-result-object v1

    if-nez v1, :cond_9

    new-instance v1, Lo1/j;

    invoke-direct {v1}, Lo1/j;-><init>()V

    :cond_9
    new-instance v2, Lo1/o;

    invoke-direct {v2, v0, p1, p0, v1}, Lo1/o;-><init>(LH0/p;ZLg1/I;Lo1/j;)V

    return-object v2
.end method

.method public static final b(Lo1/q;)LO/y;
    .locals 7

    const-string v0, "getAllUncoveredSemanticsNodesToIntObjectMap"

    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    :try_start_0
    invoke-virtual {p0}, Lo1/q;->a()Lo1/o;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p0, Lo1/o;->c:Lg1/I;

    :try_start_1
    invoke-virtual {v0}, Lg1/I;->I()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lg1/I;->H()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, LO/y;

    const/16 v1, 0x30

    invoke-direct {v0, v1}, LO/y;-><init>(I)V

    new-instance v1, Lq3/i;

    const/16 v2, 0x16

    invoke-direct {v1, v2}, Lq3/i;-><init>(I)V

    invoke-virtual {p0}, Lo1/o;->g()LN0/c;

    move-result-object v2

    invoke-static {v2}, LO3/B;->a(LN0/c;)LD1/k;

    move-result-object v2

    iget-object v3, v1, Lq3/i;->J:Ljava/lang/Object;

    check-cast v3, Landroid/graphics/Region;

    iget v4, v2, LD1/k;->c:I

    iget v5, v2, LD1/k;->d:I

    iget v6, v2, LD1/k;->a:I

    iget v2, v2, LD1/k;->b:I

    invoke-virtual {v3, v6, v2, v4, v5}, Landroid/graphics/Region;->set(IIII)Z

    new-instance v2, Lq3/i;

    const/16 v3, 0x16

    invoke-direct {v2, v3}, Lq3/i;-><init>(I)V

    invoke-static {v1, p0, v0, p0, v2}, Lo1/r;->c(Lq3/i;Lo1/o;LO/y;Lo1/o;Lq3/i;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-object v0

    :catchall_0
    move-exception p0

    goto :goto_1

    :cond_1
    :goto_0
    :try_start_2
    const-string p0, "null cannot be cast to non-null type androidx.collection.IntObjectMap<V of androidx.collection.IntObjectMapKt.emptyIntObjectMap>"

    sget-object v0, LO/n;->a:LO/y;

    invoke-static {v0, p0}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-object v0

    :goto_1
    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw p0
.end method

.method public static final c(Lq3/i;Lo1/o;LO/y;Lo1/o;Lq3/i;)V
    .locals 11

    iget-object v0, p3, Lo1/o;->c:Lg1/I;

    invoke-virtual {v0}, Lg1/I;->I()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    iget-object v3, p3, Lo1/o;->c:Lg1/I;

    if-eqz v0, :cond_1

    invoke-virtual {v3}, Lg1/I;->H()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v2

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v1

    :goto_1
    iget-object v4, p0, Lq3/i;->J:Ljava/lang/Object;

    move-object v5, v4

    check-cast v5, Landroid/graphics/Region;

    invoke-virtual {v5}, Landroid/graphics/Region;->isEmpty()Z

    move-result v4

    iget v6, p1, Lo1/o;->g:I

    iget v7, p3, Lo1/o;->g:I

    if-eqz v4, :cond_2

    if-ne v7, v6, :cond_3

    :cond_2
    if-eqz v0, :cond_4

    iget-boolean v0, p3, Lo1/o;->e:Z

    if-nez v0, :cond_4

    :cond_3
    return-void

    :cond_4
    invoke-virtual {p3}, Lo1/o;->f()Lg1/B0;

    move-result-object v0

    if-nez v0, :cond_5

    iget-object v0, v3, Lg1/I;->m0:Lg1/f0;

    iget-object v0, v0, Lg1/f0;->c:Lg1/u;

    invoke-virtual {v0}, Lg1/j0;->O1()LN0/c;

    move-result-object v0

    goto :goto_2

    :cond_5
    check-cast v0, LH0/p;

    iget-object v0, v0, LH0/p;->I:LH0/p;

    sget-object v3, Lo1/i;->b:Lo1/w;

    iget-object v4, p3, Lo1/o;->d:Lo1/j;

    iget-object v4, v4, Lo1/j;->I:LO/L;

    invoke-virtual {v4, v3}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_6

    const/4 v3, 0x0

    :cond_6
    if-eqz v3, :cond_7

    move v2, v1

    :cond_7
    iget-object v3, v0, LH0/p;->I:LH0/p;

    iget-boolean v3, v3, LH0/p;->V:Z

    if-nez v3, :cond_8

    sget-object v0, LN0/c;->e:LN0/c;

    goto :goto_2

    :cond_8
    const/16 v3, 0x8

    if-nez v2, :cond_9

    invoke-static {v0, v3}, Lg1/f;->v(Lg1/m;I)Lg1/j0;

    move-result-object v0

    invoke-static {v0}, Le1/d0;->i(Le1/v;)Le1/v;

    move-result-object v2

    invoke-interface {v2, v0, v1}, Le1/v;->g0(Le1/v;Z)LN0/c;

    move-result-object v0

    goto :goto_2

    :cond_9
    invoke-static {v0, v3}, Lg1/f;->v(Lg1/m;I)Lg1/j0;

    move-result-object v0

    invoke-virtual {v0}, Lg1/j0;->O1()LN0/c;

    move-result-object v0

    :goto_2
    invoke-static {v0}, LO3/B;->a(LN0/c;)LD1/k;

    move-result-object v0

    iget-object v2, p4, Lq3/i;->J:Ljava/lang/Object;

    check-cast v2, Landroid/graphics/Region;

    iget v3, v0, LD1/k;->a:I

    iget v4, v0, LD1/k;->b:I

    iget v8, v0, LD1/k;->c:I

    iget v9, v0, LD1/k;->d:I

    invoke-virtual {v2, v3, v4, v8, v9}, Landroid/graphics/Region;->set(IIII)Z

    const/4 v3, -0x1

    if-ne v7, v6, :cond_a

    move v7, v3

    :cond_a
    sget-object v4, Landroid/graphics/Region$Op;->INTERSECT:Landroid/graphics/Region$Op;

    invoke-virtual {v2, v5, v4}, Landroid/graphics/Region;->op(Landroid/graphics/Region;Landroid/graphics/Region$Op;)Z

    move-result v4

    if-eqz v4, :cond_d

    new-instance v4, Lo1/p;

    invoke-virtual {v2}, Landroid/graphics/Region;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    new-instance v6, LD1/k;

    iget v8, v2, Landroid/graphics/Rect;->left:I

    iget v9, v2, Landroid/graphics/Rect;->top:I

    iget v10, v2, Landroid/graphics/Rect;->right:I

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    invoke-direct {v6, v8, v9, v10, v2}, LD1/k;-><init>(IIII)V

    invoke-direct {v4, p3, v6}, Lo1/p;-><init>(Lo1/o;LD1/k;)V

    invoke-virtual {p2, v7, v4}, LO/y;->h(ILjava/lang/Object;)V

    const/4 v2, 0x4

    invoke-static {p3, v1, v2}, Lo1/o;->j(Lo1/o;ZI)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    sub-int/2addr v4, v1

    :goto_3
    if-ge v3, v4, :cond_c

    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lo1/o;

    invoke-virtual {v1}, Lo1/o;->k()Lo1/j;

    move-result-object v1

    sget-object v6, Lo1/t;->y:Lo1/w;

    iget-object v1, v1, Lo1/j;->I:LO/L;

    invoke-virtual {v1, v6}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    goto :goto_4

    :cond_b
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lo1/o;

    invoke-static {p0, p1, p2, v1, p4}, Lo1/r;->c(Lq3/i;Lo1/o;LO/y;Lo1/o;Lq3/i;)V

    :goto_4
    add-int/lit8 v4, v4, -0x1

    goto :goto_3

    :cond_c
    invoke-static {p3}, Lo1/r;->f(Lo1/o;)Z

    move-result p0

    if-eqz p0, :cond_10

    sget-object v10, Landroid/graphics/Region$Op;->DIFFERENCE:Landroid/graphics/Region$Op;

    iget v6, v0, LD1/k;->a:I

    iget v7, v0, LD1/k;->b:I

    iget v8, v0, LD1/k;->c:I

    iget v9, v0, LD1/k;->d:I

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Region;->op(IIIILandroid/graphics/Region$Op;)Z

    goto :goto_6

    :cond_d
    iget-boolean p0, p3, Lo1/o;->e:Z

    if-eqz p0, :cond_f

    invoke-virtual {p3}, Lo1/o;->l()Lo1/o;

    move-result-object p0

    if-eqz p0, :cond_e

    iget-object p1, p0, Lo1/o;->c:Lg1/I;

    if-eqz p1, :cond_e

    invoke-virtual {p1}, Lg1/I;->I()Z

    move-result p1

    if-ne p1, v1, :cond_e

    invoke-virtual {p0}, Lo1/o;->g()LN0/c;

    move-result-object p0

    goto :goto_5

    :cond_e
    sget-object p0, Lo1/r;->a:LN0/c;

    :goto_5
    new-instance p1, Lo1/p;

    invoke-static {p0}, LO3/B;->a(LN0/c;)LD1/k;

    move-result-object p0

    invoke-direct {p1, p3, p0}, Lo1/p;-><init>(Lo1/o;LD1/k;)V

    invoke-virtual {p2, v7, p1}, LO/y;->h(ILjava/lang/Object;)V

    goto :goto_6

    :cond_f
    if-ne v7, v3, :cond_10

    new-instance p0, Lo1/p;

    invoke-virtual {v2}, Landroid/graphics/Region;->getBounds()Landroid/graphics/Rect;

    move-result-object p1

    new-instance p4, LD1/k;

    iget v0, p1, Landroid/graphics/Rect;->left:I

    iget v1, p1, Landroid/graphics/Rect;->top:I

    iget v2, p1, Landroid/graphics/Rect;->right:I

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    invoke-direct {p4, v0, v1, v2, p1}, LD1/k;-><init>(IIII)V

    invoke-direct {p0, p3, p4}, Lo1/p;-><init>(Lo1/o;LD1/k;)V

    invoke-virtual {p2, v7, p0}, LO/y;->h(ILjava/lang/Object;)V

    :cond_10
    :goto_6
    return-void
.end method

.method public static final d(Lo1/j;Lo1/w;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lo1/j;->I:LO/L;

    invoke-virtual {p0, p1}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    :cond_0
    return-object p0
.end method

.method public static final e(Lo1/o;)Z
    .locals 3

    invoke-virtual {p0}, Lo1/o;->d()Lg1/j0;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lg1/j0;->B1()Z

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-nez v0, :cond_1

    sget-object v0, Lo1/t;->a:Lo1/w;

    sget-object v0, Lo1/t;->o:Lo1/w;

    iget-object p0, p0, Lo1/o;->d:Lo1/j;

    iget-object v2, p0, Lo1/j;->I:LO/L;

    invoke-virtual {v2, v0}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lo1/t;->n:Lo1/w;

    iget-object p0, p0, Lo1/j;->I:LO/L;

    invoke-virtual {p0, v0}, LO/L;->c(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v1, 0x1

    :cond_2
    return v1
.end method

.method public static final f(Lo1/o;)Z
    .locals 14

    invoke-static {p0}, Lo1/r;->e(Lo1/o;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_4

    iget-object p0, p0, Lo1/o;->d:Lo1/j;

    iget-boolean v0, p0, Lo1/j;->L:Z

    if-nez v0, :cond_3

    iget-object p0, p0, Lo1/j;->I:LO/L;

    iget-object v0, p0, LO/L;->b:[Ljava/lang/Object;

    iget-object v2, p0, LO/L;->c:[Ljava/lang/Object;

    iget-object p0, p0, LO/L;->a:[J

    array-length v3, p0

    add-int/lit8 v3, v3, -0x2

    if-ltz v3, :cond_4

    move v4, v1

    :goto_0
    aget-wide v5, p0, v4

    not-long v7, v5

    const/4 v9, 0x7

    shl-long/2addr v7, v9

    and-long/2addr v7, v5

    const-wide v9, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v7, v9

    cmp-long v7, v7, v9

    if-eqz v7, :cond_2

    sub-int v7, v4, v3

    not-int v7, v7

    ushr-int/lit8 v7, v7, 0x1f

    const/16 v8, 0x8

    rsub-int/lit8 v7, v7, 0x8

    move v9, v1

    :goto_1
    if-ge v9, v7, :cond_1

    const-wide/16 v10, 0xff

    and-long/2addr v10, v5

    const-wide/16 v12, 0x80

    cmp-long v10, v10, v12

    if-gez v10, :cond_0

    shl-int/lit8 v10, v4, 0x3

    add-int/2addr v10, v9

    aget-object v11, v0, v10

    aget-object v10, v2, v10

    check-cast v11, Lo1/w;

    iget-boolean v10, v11, Lo1/w;->c:Z

    if-eqz v10, :cond_0

    goto :goto_2

    :cond_0
    shr-long/2addr v5, v8

    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_1
    if-ne v7, v8, :cond_4

    :cond_2
    if-eq v4, v3, :cond_4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_3
    :goto_2
    const/4 v1, 0x1

    :cond_4
    return v1
.end method
