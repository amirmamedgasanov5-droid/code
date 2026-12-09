.class public final Lp0/k;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements Lg1/z;
.implements Lg1/p;
.implements Lg1/B0;


# instance fields
.field public W:Ljava/lang/String;

.field public X:Lr1/N;

.field public Y:Lv1/m;

.field public Z:I

.field public a0:Z

.field public b0:I

.field public c0:I

.field public d0:LO0/v;

.field public e0:Ljava/util/HashMap;

.field public f0:Lp0/e;

.field public g0:Lp0/i;

.field public h0:Lp0/j;


# virtual methods
.method public final N(Lg1/Q;Le1/K;I)I
    .locals 0

    iget-object p2, p0, Lp0/k;->h0:Lp0/j;

    if-eqz p2, :cond_1

    iget-boolean p3, p2, Lp0/j;->c:Z

    if-eqz p3, :cond_0

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    if-eqz p2, :cond_1

    iget-object p2, p2, Lp0/j;->d:Lp0/e;

    if-nez p2, :cond_2

    :cond_1
    invoke-virtual {p0}, Lp0/k;->k1()Lp0/e;

    move-result-object p2

    :cond_2
    invoke-virtual {p2, p1}, Lp0/e;->d(Le1/q;)V

    invoke-interface {p1}, Le1/q;->getLayoutDirection()LD1/m;

    move-result-object p1

    invoke-virtual {p2, p1}, Lp0/e;->e(LD1/m;)Lr1/s;

    move-result-object p1

    invoke-interface {p1}, Lr1/s;->c()F

    move-result p1

    invoke-static {p1}, Lf0/O;->j(F)I

    move-result p1

    return p1
.end method

.method public final O(Lo1/j;)V
    .locals 6

    iget-object v0, p0, Lp0/k;->g0:Lp0/i;

    if-nez v0, :cond_0

    new-instance v0, Lp0/i;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lp0/i;-><init>(Lp0/k;I)V

    iput-object v0, p0, Lp0/k;->g0:Lp0/i;

    :cond_0
    new-instance v1, Lr1/g;

    iget-object v2, p0, Lp0/k;->W:Ljava/lang/String;

    invoke-direct {v1, v2}, Lr1/g;-><init>(Ljava/lang/String;)V

    sget-object v2, Lo1/v;->a:[LQ4/h;

    sget-object v2, Lo1/t;->z:Lo1/w;

    invoke-static {v1}, LP3/v5;->d(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {p1, v2, v1}, Lo1/j;->g(Lo1/w;Ljava/lang/Object;)V

    iget-object v1, p0, Lp0/k;->h0:Lp0/j;

    if-eqz v1, :cond_1

    iget-boolean v2, v1, Lp0/j;->c:Z

    sget-object v3, Lo1/t;->B:Lo1/w;

    sget-object v4, Lo1/v;->a:[LQ4/h;

    const/16 v5, 0x10

    aget-object v5, v4, v5

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v3, p1, v2}, Lo1/w;->a(Lo1/j;Ljava/lang/Object;)V

    new-instance v2, Lr1/g;

    iget-object v1, v1, Lp0/j;->b:Ljava/lang/String;

    invoke-direct {v2, v1}, Lr1/g;-><init>(Ljava/lang/String;)V

    sget-object v1, Lo1/t;->A:Lo1/w;

    const/16 v3, 0xf

    aget-object v3, v4, v3

    invoke-virtual {v1, p1, v2}, Lo1/w;->a(Lo1/j;Ljava/lang/Object;)V

    :cond_1
    new-instance v1, Lp0/i;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, Lp0/i;-><init>(Lp0/k;I)V

    sget-object v2, Lo1/i;->k:Lo1/w;

    new-instance v3, Lo1/a;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v1}, Lo1/a;-><init>(Ljava/lang/String;Lx4/c;)V

    invoke-virtual {p1, v2, v3}, Lo1/j;->g(Lo1/w;Ljava/lang/Object;)V

    new-instance v1, Lp0/i;

    const/4 v2, 0x2

    invoke-direct {v1, p0, v2}, Lp0/i;-><init>(Lp0/k;I)V

    sget-object v2, Lo1/i;->l:Lo1/w;

    new-instance v3, Lo1/a;

    invoke-direct {v3, v4, v1}, Lo1/a;-><init>(Ljava/lang/String;Lx4/c;)V

    invoke-virtual {p1, v2, v3}, Lo1/j;->g(Lo1/w;Ljava/lang/Object;)V

    new-instance v1, LA2/e;

    const/16 v2, 0x1d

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

    iget-object p2, p0, Lp0/k;->h0:Lp0/j;

    if-eqz p2, :cond_1

    iget-boolean p3, p2, Lp0/j;->c:Z

    if-eqz p3, :cond_0

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    if-eqz p2, :cond_1

    iget-object p2, p2, Lp0/j;->d:Lp0/e;

    if-nez p2, :cond_2

    :cond_1
    invoke-virtual {p0}, Lp0/k;->k1()Lp0/e;

    move-result-object p2

    :cond_2
    invoke-virtual {p2, p1}, Lp0/e;->d(Le1/q;)V

    invoke-interface {p1}, Le1/q;->getLayoutDirection()LD1/m;

    move-result-object p1

    invoke-virtual {p2, p1}, Lp0/e;->e(LD1/m;)Lr1/s;

    move-result-object p1

    invoke-interface {p1}, Lr1/s;->a()F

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
    .locals 1

    iget-object p2, p0, Lp0/k;->h0:Lp0/j;

    if-eqz p2, :cond_1

    iget-boolean v0, p2, Lp0/j;->c:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    if-eqz p2, :cond_1

    iget-object p2, p2, Lp0/j;->d:Lp0/e;

    if-nez p2, :cond_2

    :cond_1
    invoke-virtual {p0}, Lp0/k;->k1()Lp0/e;

    move-result-object p2

    :cond_2
    invoke-virtual {p2, p1}, Lp0/e;->d(Le1/q;)V

    invoke-interface {p1}, Le1/q;->getLayoutDirection()LD1/m;

    move-result-object p1

    invoke-virtual {p2, p3, p1}, Lp0/e;->a(ILD1/m;)I

    move-result p1

    return p1
.end method

.method public final k1()Lp0/e;
    .locals 9

    iget-object v0, p0, Lp0/k;->f0:Lp0/e;

    if-nez v0, :cond_0

    new-instance v0, Lp0/e;

    iget-object v2, p0, Lp0/k;->W:Ljava/lang/String;

    iget-object v3, p0, Lp0/k;->X:Lr1/N;

    iget-object v4, p0, Lp0/k;->Y:Lv1/m;

    iget v5, p0, Lp0/k;->Z:I

    iget-boolean v6, p0, Lp0/k;->a0:Z

    iget v7, p0, Lp0/k;->b0:I

    iget v8, p0, Lp0/k;->c0:I

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Lp0/e;-><init>(Ljava/lang/String;Lr1/N;Lv1/m;IZII)V

    iput-object v0, p0, Lp0/k;->f0:Lp0/e;

    :cond_0
    iget-object v0, p0, Lp0/k;->f0:Lp0/e;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    return-object v0
.end method

.method public final m(Le1/N;Le1/K;J)Le1/M;
    .locals 4

    const-string v0, "TextStringSimpleNode::measure"

    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    :try_start_0
    iget-object v0, p0, Lp0/k;->h0:Lp0/j;

    if-eqz v0, :cond_1

    iget-boolean v1, v0, Lp0/j;->c:Z

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    iget-object v0, v0, Lp0/j;->d:Lp0/e;

    if-nez v0, :cond_2

    :cond_1
    invoke-virtual {p0}, Lp0/k;->k1()Lp0/e;

    move-result-object v0

    :cond_2
    invoke-virtual {v0, p1}, Lp0/e;->d(Le1/q;)V

    invoke-interface {p1}, Le1/q;->getLayoutDirection()LD1/m;

    move-result-object v1

    invoke-virtual {v0, p3, p4, v1}, Lp0/e;->b(JLD1/m;)Z

    move-result p3

    iget-object p4, v0, Lp0/e;->n:Lr1/s;

    if-eqz p4, :cond_3

    invoke-interface {p4}, Lr1/s;->b()Z

    :cond_3
    iget-object p4, v0, Lp0/e;->j:Lr1/a;

    invoke-static {p4}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p4, p4, Lr1/a;->d:Ls1/j;

    :try_start_1
    iget-wide v0, v0, Lp0/e;->l:J

    if-eqz p3, :cond_5

    const/4 p3, 0x2

    invoke-static {p0, p3}, Lg1/f;->v(Lg1/m;I)Lg1/j0;

    move-result-object v2

    invoke-virtual {v2}, Lg1/j0;->A1()V

    iget-object v2, p0, Lp0/k;->e0:Ljava/util/HashMap;

    if-nez v2, :cond_4

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2, p3}, Ljava/util/HashMap;-><init>(I)V

    iput-object v2, p0, Lp0/k;->e0:Ljava/util/HashMap;

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_2

    :cond_4
    :goto_1
    sget-object p3, Le1/c;->a:Le1/l;

    const/4 v3, 0x0

    invoke-virtual {p4, v3}, Ls1/j;->d(I)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, p3, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p3, Le1/c;->b:Le1/l;

    iget v3, p4, Ls1/j;->h:I

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {p4, v3}, Ls1/j;->d(I)F

    move-result p4

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p4

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-interface {v2, p3, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    const/16 p3, 0x20

    shr-long p3, v0, p3

    long-to-int p3, p3

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    long-to-int p4, v0

    invoke-static {p3, p3, p4, p4}, LO3/x;->b(IIII)J

    move-result-wide v0

    invoke-interface {p2, v0, v1}, Le1/K;->q(J)Le1/X;

    move-result-object p2

    iget-object v0, p0, Lp0/k;->e0:Ljava/util/HashMap;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    new-instance v1, LR2/B;

    const/16 v2, 0x9

    invoke-direct {v1, p2, v2}, LR2/B;-><init>(Le1/X;I)V

    invoke-interface {p1, p3, p4, v0, v1}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-object p1

    :goto_2
    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw p1
.end method

.method public final m0(Lg1/K;)V
    .locals 12

    iget-boolean v0, p0, LH0/p;->V:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lp0/k;->h0:Lp0/j;

    if-eqz v0, :cond_2

    iget-boolean v1, v0, Lp0/j;->c:Z

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    iget-object v0, v0, Lp0/j;->d:Lp0/e;

    if-nez v0, :cond_3

    :cond_2
    invoke-virtual {p0}, Lp0/k;->k1()Lp0/e;

    move-result-object v0

    :cond_3
    iget-object v1, v0, Lp0/e;->j:Lr1/a;

    if-eqz v1, :cond_e

    iget-object p1, p1, Lg1/K;->I:LQ0/b;

    iget-object p1, p1, LQ0/b;->J:LB/d;

    invoke-virtual {p1}, LB/d;->j()LO0/s;

    move-result-object p1

    iget-boolean v9, v0, Lp0/e;->k:Z

    if-eqz v9, :cond_4

    iget-wide v2, v0, Lp0/e;->l:J

    const/16 v0, 0x20

    shr-long v4, v2, v0

    long-to-int v0, v4

    int-to-float v5, v0

    const-wide v6, 0xffffffffL

    and-long/2addr v2, v6

    long-to-int v0, v2

    int-to-float v6, v0

    invoke-interface {p1}, LO0/s;->g()V

    const/4 v7, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v2, p1

    invoke-interface/range {v2 .. v7}, LO0/s;->p(FFFFI)V

    :cond_4
    :try_start_0
    iget-object v0, p0, Lp0/k;->X:Lr1/N;

    iget-object v0, v0, Lr1/N;->a:Lr1/E;

    iget-object v2, v0, Lr1/E;->m:LC1/l;

    if-nez v2, :cond_5

    sget-object v2, LC1/l;->b:LC1/l;

    :cond_5
    move-object v6, v2

    iget-object v2, v0, Lr1/E;->n:LO0/O;

    if-nez v2, :cond_6

    sget-object v2, LO0/O;->d:LO0/O;

    :cond_6
    move-object v5, v2

    iget-object v2, v0, Lr1/E;->o:LQ0/c;

    if-nez v2, :cond_7

    sget-object v2, LQ0/f;->b:LQ0/f;

    :cond_7
    move-object v7, v2

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_6

    :goto_1
    iget-object v0, v0, Lr1/E;->a:LC1/o;

    invoke-interface {v0}, LC1/o;->d()LO0/q;

    move-result-object v3

    if-eqz v3, :cond_8

    iget-object v0, p0, Lp0/k;->X:Lr1/N;

    iget-object v0, v0, Lr1/N;->a:Lr1/E;

    iget-object v0, v0, Lr1/E;->a:LC1/o;

    invoke-interface {v0}, LC1/o;->c()F

    move-result v4

    const/4 v8, 0x3

    move-object v2, p1

    invoke-virtual/range {v1 .. v8}, Lr1/a;->g(LO0/s;LO0/q;FLO0/O;LC1/l;LQ0/c;I)V

    goto :goto_5

    :cond_8
    iget-object v0, p0, Lp0/k;->d0:LO0/v;

    if-eqz v0, :cond_9

    invoke-interface {v0}, LO0/v;->p()J

    move-result-wide v2

    goto :goto_2

    :cond_9
    sget-wide v2, LO0/u;->g:J

    :goto_2
    const-wide/16 v10, 0x10

    cmp-long v0, v2, v10

    if-eqz v0, :cond_a

    :goto_3
    move-wide v3, v2

    goto :goto_4

    :cond_a
    iget-object v0, p0, Lp0/k;->X:Lr1/N;

    invoke-virtual {v0}, Lr1/N;->b()J

    move-result-wide v2

    cmp-long v0, v2, v10

    if-eqz v0, :cond_b

    iget-object v0, p0, Lp0/k;->X:Lr1/N;

    invoke-virtual {v0}, Lr1/N;->b()J

    move-result-wide v2

    goto :goto_3

    :cond_b
    sget-wide v2, LO0/u;->b:J

    goto :goto_3

    :goto_4
    const/4 v8, 0x3

    move-object v2, p1

    invoke-virtual/range {v1 .. v8}, Lr1/a;->f(LO0/s;JLO0/O;LC1/l;LQ0/c;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_5
    if-eqz v9, :cond_c

    invoke-interface {p1}, LO0/s;->b()V

    :cond_c
    return-void

    :goto_6
    if-eqz v9, :cond_d

    invoke-interface {p1}, LO0/s;->b()V

    :cond_d
    throw v0

    :cond_e
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Internal Error: ParagraphLayoutCache could not provide a Paragraph during the draw phase. Please report this bug on the official Issue Tracker with the following diagnostic information: (layoutCache="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lp0/k;->f0:Lp0/e;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", textSubstitution="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lp0/k;->h0:Lp0/j;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v0, 0x29

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LX/a;->b(Ljava/lang/String;)Ljava/lang/Void;

    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1
.end method

.method public final p0(Lg1/Q;Le1/K;I)I
    .locals 1

    iget-object p2, p0, Lp0/k;->h0:Lp0/j;

    if-eqz p2, :cond_1

    iget-boolean v0, p2, Lp0/j;->c:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    if-eqz p2, :cond_1

    iget-object p2, p2, Lp0/j;->d:Lp0/e;

    if-nez p2, :cond_2

    :cond_1
    invoke-virtual {p0}, Lp0/k;->k1()Lp0/e;

    move-result-object p2

    :cond_2
    invoke-virtual {p2, p1}, Lp0/e;->d(Le1/q;)V

    invoke-interface {p1}, Le1/q;->getLayoutDirection()LD1/m;

    move-result-object p1

    invoke-virtual {p2, p3, p1}, Lp0/e;->a(ILD1/m;)I

    move-result p1

    return p1
.end method
