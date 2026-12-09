.class public final Lp0/h;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements Lg1/z;
.implements Lg1/p;
.implements Lg1/B0;


# instance fields
.field public W:Lr1/g;

.field public X:Lr1/N;

.field public Y:Lv1/m;

.field public Z:LK4/c;

.field public a0:I

.field public b0:Z

.field public c0:I

.field public d0:I

.field public e0:Ljava/util/List;

.field public f0:LK4/c;

.field public g0:LO0/v;

.field public h0:LK4/c;

.field public i0:Ljava/util/Map;

.field public j0:Lp0/d;

.field public k0:Lp0/f;

.field public l0:Lp0/g;


# virtual methods
.method public final N(Lg1/Q;Le1/K;I)I
    .locals 0

    invoke-virtual {p0, p1}, Lp0/h;->l1(LD1/c;)Lp0/d;

    move-result-object p2

    invoke-interface {p1}, Le1/q;->getLayoutDirection()LD1/m;

    move-result-object p1

    invoke-virtual {p2, p1}, Lp0/d;->e(LD1/m;)LK/d;

    move-result-object p1

    invoke-virtual {p1}, LK/d;->c()F

    move-result p1

    invoke-static {p1}, Lf0/O;->j(F)I

    move-result p1

    return p1
.end method

.method public final O(Lo1/j;)V
    .locals 6

    iget-object v0, p0, Lp0/h;->k0:Lp0/f;

    if-nez v0, :cond_0

    new-instance v0, Lp0/f;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lp0/f;-><init>(Lp0/h;I)V

    iput-object v0, p0, Lp0/h;->k0:Lp0/f;

    :cond_0
    iget-object v1, p0, Lp0/h;->W:Lr1/g;

    sget-object v2, Lo1/v;->a:[LQ4/h;

    sget-object v2, Lo1/t;->z:Lo1/w;

    invoke-static {v1}, LP3/v5;->d(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {p1, v2, v1}, Lo1/j;->g(Lo1/w;Ljava/lang/Object;)V

    iget-object v1, p0, Lp0/h;->l0:Lp0/g;

    if-eqz v1, :cond_1

    iget-object v2, v1, Lp0/g;->b:Lr1/g;

    sget-object v3, Lo1/t;->A:Lo1/w;

    sget-object v4, Lo1/v;->a:[LQ4/h;

    const/16 v5, 0xf

    aget-object v5, v4, v5

    invoke-virtual {v3, p1, v2}, Lo1/w;->a(Lo1/j;Ljava/lang/Object;)V

    iget-boolean v1, v1, Lp0/g;->c:Z

    sget-object v2, Lo1/t;->B:Lo1/w;

    const/16 v3, 0x10

    aget-object v3, v4, v3

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v2, p1, v1}, Lo1/w;->a(Lo1/j;Ljava/lang/Object;)V

    :cond_1
    new-instance v1, Lp0/f;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, Lp0/f;-><init>(Lp0/h;I)V

    sget-object v2, Lo1/i;->k:Lo1/w;

    new-instance v3, Lo1/a;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v1}, Lo1/a;-><init>(Ljava/lang/String;Lx4/c;)V

    invoke-virtual {p1, v2, v3}, Lo1/j;->g(Lo1/w;Ljava/lang/Object;)V

    new-instance v1, Lp0/f;

    const/4 v2, 0x2

    invoke-direct {v1, p0, v2}, Lp0/f;-><init>(Lp0/h;I)V

    sget-object v2, Lo1/i;->l:Lo1/w;

    new-instance v3, Lo1/a;

    invoke-direct {v3, v4, v1}, Lo1/a;-><init>(Ljava/lang/String;Lx4/c;)V

    invoke-virtual {p1, v2, v3}, Lo1/j;->g(Lo1/w;Ljava/lang/Object;)V

    new-instance v1, LA2/e;

    const/16 v2, 0x1c

    invoke-direct {v1, v2, p0}, LA2/e;-><init>(ILjava/lang/Object;)V

    sget-object v2, Lo1/i;->m:Lo1/w;

    new-instance v3, Lo1/a;

    invoke-direct {v3, v4, v1}, Lo1/a;-><init>(Ljava/lang/String;Lx4/c;)V

    invoke-virtual {p1, v2, v3}, Lo1/j;->g(Lo1/w;Ljava/lang/Object;)V

    invoke-static {p1, v0}, Lo1/v;->a(Lo1/j;LK4/c;)V

    return-void
.end method

.method public final Z(Lg1/Q;Le1/K;I)I
    .locals 0

    invoke-virtual {p0, p1}, Lp0/h;->l1(LD1/c;)Lp0/d;

    move-result-object p2

    invoke-interface {p1}, Le1/q;->getLayoutDirection()LD1/m;

    move-result-object p1

    invoke-virtual {p2, p1}, Lp0/d;->e(LD1/m;)LK/d;

    move-result-object p1

    invoke-virtual {p1}, LK/d;->a()F

    move-result p1

    invoke-static {p1}, Lf0/O;->j(F)I

    move-result p1

    return p1
.end method

.method public final Z0()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final g0(Lg1/Q;Le1/K;I)I
    .locals 0

    invoke-virtual {p0, p1}, Lp0/h;->l1(LD1/c;)Lp0/d;

    move-result-object p2

    invoke-interface {p1}, Le1/q;->getLayoutDirection()LD1/m;

    move-result-object p1

    invoke-virtual {p2, p3, p1}, Lp0/d;->a(ILD1/m;)I

    move-result p1

    return p1
.end method

.method public final k1()Lp0/d;
    .locals 10

    iget-object v0, p0, Lp0/h;->j0:Lp0/d;

    if-nez v0, :cond_0

    new-instance v0, Lp0/d;

    iget-object v2, p0, Lp0/h;->W:Lr1/g;

    iget-object v3, p0, Lp0/h;->X:Lr1/N;

    iget-object v4, p0, Lp0/h;->Y:Lv1/m;

    iget v5, p0, Lp0/h;->a0:I

    iget-boolean v6, p0, Lp0/h;->b0:Z

    iget v7, p0, Lp0/h;->c0:I

    iget v8, p0, Lp0/h;->d0:I

    iget-object v9, p0, Lp0/h;->e0:Ljava/util/List;

    move-object v1, v0

    invoke-direct/range {v1 .. v9}, Lp0/d;-><init>(Lr1/g;Lr1/N;Lv1/m;IZIILjava/util/List;)V

    iput-object v0, p0, Lp0/h;->j0:Lp0/d;

    :cond_0
    iget-object v0, p0, Lp0/h;->j0:Lp0/d;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    return-object v0
.end method

.method public final l1(LD1/c;)Lp0/d;
    .locals 2

    iget-object v0, p0, Lp0/h;->l0:Lp0/g;

    if-eqz v0, :cond_0

    iget-boolean v1, v0, Lp0/g;->c:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lp0/g;->d:Lp0/d;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lp0/d;->d(LD1/c;)V

    return-object v0

    :cond_0
    invoke-virtual {p0}, Lp0/h;->k1()Lp0/d;

    move-result-object v0

    invoke-virtual {v0, p1}, Lp0/d;->d(LD1/c;)V

    return-object v0
.end method

.method public final m(Le1/N;Le1/K;J)Le1/M;
    .locals 4

    const-string v0, "TextAnnotatedStringNode:measure"

    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    :try_start_0
    invoke-virtual {p0, p1}, Lp0/h;->l1(LD1/c;)Lp0/d;

    move-result-object v0

    invoke-interface {p1}, Le1/q;->getLayoutDirection()LD1/m;

    move-result-object v1

    invoke-virtual {v0, p3, p4, v1}, Lp0/d;->c(JLD1/m;)Z

    move-result p3

    iget-object p4, v0, Lp0/d;->n:Lr1/J;

    if-eqz p4, :cond_4

    iget-object v0, p4, Lr1/J;->b:Lr1/o;

    iget-object v0, v0, Lr1/o;->a:LK/d;

    invoke-virtual {v0}, LK/d;->b()Z

    if-eqz p3, :cond_2

    const/4 p3, 0x2

    invoke-static {p0, p3}, Lg1/f;->v(Lg1/m;I)Lg1/j0;

    move-result-object v0

    invoke-virtual {v0}, Lg1/j0;->A1()V

    iget-object v0, p0, Lp0/h;->Z:LK4/c;

    if-eqz v0, :cond_0

    invoke-interface {v0, p4}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_0
    :goto_0
    iget-object v0, p0, Lp0/h;->i0:Ljava/util/Map;

    if-nez v0, :cond_1

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0, p3}, Ljava/util/LinkedHashMap;-><init>(I)V

    :cond_1
    sget-object p3, Le1/c;->a:Le1/l;

    iget v1, p4, Lr1/J;->d:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, p3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p3, Le1/c;->b:Le1/l;

    iget v1, p4, Lr1/J;->e:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, p3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iput-object v0, p0, Lp0/h;->i0:Ljava/util/Map;

    :cond_2
    iget-object p3, p0, Lp0/h;->f0:LK4/c;

    if-eqz p3, :cond_3

    iget-object v0, p4, Lr1/J;->f:Ljava/util/ArrayList;

    invoke-interface {p3, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    const/16 p3, 0x20

    iget-wide v0, p4, Lr1/J;->c:J

    shr-long p3, v0, p3

    long-to-int p3, p3

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    long-to-int p4, v0

    :try_start_1
    invoke-static {p3, p3, p4, p4}, LO3/x;->b(IIII)J

    move-result-wide v0

    invoke-interface {p2, v0, v1}, Le1/K;->q(J)Le1/X;

    move-result-object p2

    iget-object v0, p0, Lp0/h;->i0:Ljava/util/Map;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    new-instance v1, LR2/B;

    const/16 v2, 0x8

    invoke-direct {v1, p2, v2}, LR2/B;-><init>(Le1/X;I)V

    invoke-interface {p1, p3, p4, v0, v1}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-object p1

    :cond_4
    :try_start_2
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Internal Error: MultiParagraphLayoutCache could not provide TextLayoutResult during the draw phase. Please report this bug on the official Issue Tracker with the following diagnostic information: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_1
    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw p1
.end method

.method public final m0(Lg1/K;)V
    .locals 13

    iget-boolean v0, p0, LH0/p;->V:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p1, Lg1/K;->I:LQ0/b;

    iget-object v0, v0, LQ0/b;->J:LB/d;

    invoke-virtual {v0}, LB/d;->j()LO0/s;

    move-result-object v0

    invoke-virtual {p0, p1}, Lp0/h;->l1(LD1/c;)Lp0/d;

    move-result-object v1

    iget-object v2, v1, Lp0/d;->n:Lr1/J;

    if-eqz v2, :cond_11

    invoke-virtual {v2}, Lr1/J;->d()Z

    move-result v1

    const/4 v10, 0x1

    const/4 v11, 0x0

    if-eqz v1, :cond_1

    iget v1, p0, Lp0/h;->a0:I

    const/4 v3, 0x3

    invoke-static {v1, v3}, LO3/u;->a(II)Z

    move-result v1

    if-nez v1, :cond_1

    move v12, v10

    goto :goto_0

    :cond_1
    move v12, v11

    :goto_0
    if-eqz v12, :cond_2

    iget-wide v3, v2, Lr1/J;->c:J

    const/16 v1, 0x20

    shr-long v5, v3, v1

    long-to-int v5, v5

    int-to-float v5, v5

    const-wide v6, 0xffffffffL

    and-long/2addr v3, v6

    long-to-int v3, v3

    int-to-float v3, v3

    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v4

    int-to-long v4, v4

    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    int-to-long v8, v3

    shl-long v3, v4, v1

    and-long v5, v8, v6

    or-long/2addr v3, v5

    const-wide/16 v5, 0x0

    invoke-static {v5, v6, v3, v4}, LO3/Y2;->a(JJ)LN0/c;

    move-result-object v1

    invoke-interface {v0}, LO0/s;->g()V

    invoke-static {v0, v1}, LO0/s;->s(LO0/s;LN0/c;)V

    :cond_2
    :try_start_0
    iget-object v1, p0, Lp0/h;->X:Lr1/N;

    iget-object v1, v1, Lr1/N;->a:Lr1/E;

    iget-object v3, v1, Lr1/E;->m:LC1/l;

    if-nez v3, :cond_3

    sget-object v3, LC1/l;->b:LC1/l;

    :cond_3
    move-object v6, v3

    iget-object v3, v1, Lr1/E;->n:LO0/O;

    if-nez v3, :cond_4

    sget-object v3, LO0/O;->d:LO0/O;

    :cond_4
    move-object v5, v3

    iget-object v3, v1, Lr1/E;->o:LQ0/c;

    if-nez v3, :cond_5

    sget-object v3, LQ0/f;->b:LQ0/f;

    :cond_5
    move-object v7, v3

    goto :goto_1

    :catchall_0
    move-exception p1

    goto/16 :goto_a

    :goto_1
    iget-object v1, v1, Lr1/E;->a:LC1/o;

    invoke-interface {v1}, LC1/o;->d()LO0/q;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v1, v2, Lr1/J;->b:Lr1/o;

    if-eqz v3, :cond_6

    :try_start_1
    iget-object v2, p0, Lp0/h;->X:Lr1/N;

    iget-object v2, v2, Lr1/N;->a:Lr1/E;

    iget-object v2, v2, Lr1/E;->a:LC1/o;

    invoke-interface {v2}, LC1/o;->c()F

    move-result v4

    const/4 v8, 0x3

    move-object v2, v0

    invoke-virtual/range {v1 .. v8}, Lr1/o;->k(LO0/s;LO0/q;FLO0/O;LC1/l;LQ0/c;I)V

    goto :goto_5

    :cond_6
    iget-object v2, p0, Lp0/h;->g0:LO0/v;

    if-eqz v2, :cond_7

    invoke-interface {v2}, LO0/v;->p()J

    move-result-wide v2

    goto :goto_2

    :cond_7
    sget-wide v2, LO0/u;->g:J

    :goto_2
    const-wide/16 v8, 0x10

    cmp-long v4, v2, v8

    if-eqz v4, :cond_8

    :goto_3
    move-wide v3, v2

    goto :goto_4

    :cond_8
    iget-object v2, p0, Lp0/h;->X:Lr1/N;

    invoke-virtual {v2}, Lr1/N;->b()J

    move-result-wide v2

    cmp-long v2, v2, v8

    if-eqz v2, :cond_9

    iget-object v2, p0, Lp0/h;->X:Lr1/N;

    invoke-virtual {v2}, Lr1/N;->b()J

    move-result-wide v2

    goto :goto_3

    :cond_9
    sget-wide v2, LO0/u;->b:J

    goto :goto_3

    :goto_4
    const/16 v9, 0x20

    const/4 v8, 0x0

    move-object v2, v0

    invoke-static/range {v1 .. v9}, Lr1/o;->j(Lr1/o;LO0/s;JLO0/O;LC1/l;LQ0/c;II)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_5
    if-eqz v12, :cond_a

    invoke-interface {v0}, LO0/s;->b()V

    :cond_a
    iget-object v0, p0, Lp0/h;->l0:Lp0/g;

    if-eqz v0, :cond_b

    iget-boolean v0, v0, Lp0/g;->c:Z

    if-ne v0, v10, :cond_b

    goto :goto_7

    :cond_b
    iget-object v0, p0, Lp0/h;->W:Lr1/g;

    iget-object v1, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    iget-object v0, v0, Lr1/g;->I:Ljava/util/List;

    if-eqz v0, :cond_d

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v2

    move v3, v11

    :goto_6
    if-ge v3, v2, :cond_d

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lr1/e;

    iget-object v5, v4, Lr1/e;->a:Ljava/lang/Object;

    instance-of v5, v5, Lr1/n;

    if-eqz v5, :cond_c

    iget v5, v4, Lr1/e;->b:I

    iget v4, v4, Lr1/e;->c:I

    invoke-static {v11, v1, v5, v4}, Lr1/h;->b(IIII)Z

    move-result v4

    if-eqz v4, :cond_c

    goto :goto_8

    :cond_c
    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    :cond_d
    :goto_7
    iget-object v0, p0, Lp0/h;->e0:Ljava/util/List;

    if-eqz v0, :cond_f

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_9

    :cond_e
    :goto_8
    invoke-virtual {p1}, Lg1/K;->c()V

    :cond_f
    :goto_9
    return-void

    :goto_a
    if-eqz v12, :cond_10

    invoke-interface {v0}, LO0/s;->b()V

    :cond_10
    throw p1

    :cond_11
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Internal Error: MultiParagraphLayoutCache could not provide TextLayoutResult during the draw phase. Please report this bug on the official Issue Tracker with the following diagnostic information: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final p0(Lg1/Q;Le1/K;I)I
    .locals 0

    invoke-virtual {p0, p1}, Lp0/h;->l1(LD1/c;)Lp0/d;

    move-result-object p2

    invoke-interface {p1}, Le1/q;->getLayoutDirection()LD1/m;

    move-result-object p1

    invoke-virtual {p2, p3, p1}, Lp0/d;->a(ILD1/m;)I

    move-result p1

    return p1
.end method
