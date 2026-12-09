.class public final LT/F0;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements Lg1/z;
.implements Lg1/B0;


# instance fields
.field public W:LT/H0;

.field public X:Z

.field public Y:Z


# virtual methods
.method public final N(Lg1/Q;Le1/K;I)I
    .locals 0

    iget-boolean p1, p0, LT/F0;->Y:Z

    if-eqz p1, :cond_0

    const p3, 0x7fffffff

    :cond_0
    invoke-interface {p2, p3}, Le1/K;->x0(I)I

    move-result p1

    return p1
.end method

.method public final O(Lo1/j;)V
    .locals 5

    sget-object v0, Lo1/v;->a:[LQ4/h;

    sget-object v0, Lo1/t;->l:Lo1/w;

    sget-object v1, Lo1/v;->a:[LQ4/h;

    const/4 v2, 0x6

    aget-object v2, v1, v2

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, p1, v2}, Lo1/w;->a(Lo1/j;Ljava/lang/Object;)V

    new-instance v0, Lo1/h;

    new-instance v2, LT/E0;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, LT/E0;-><init>(LT/F0;I)V

    new-instance v3, LT/E0;

    const/4 v4, 0x1

    invoke-direct {v3, p0, v4}, LT/E0;-><init>(LT/F0;I)V

    iget-boolean v4, p0, LT/F0;->X:Z

    invoke-direct {v0, v2, v3, v4}, Lo1/h;-><init>(LK4/a;LK4/a;Z)V

    iget-boolean v2, p0, LT/F0;->Y:Z

    if-eqz v2, :cond_0

    sget-object v2, Lo1/t;->t:Lo1/w;

    const/16 v3, 0xc

    aget-object v1, v1, v3

    invoke-virtual {v2, p1, v0}, Lo1/w;->a(Lo1/j;Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    sget-object v2, Lo1/t;->s:Lo1/w;

    const/16 v3, 0xb

    aget-object v1, v1, v3

    invoke-virtual {v2, p1, v0}, Lo1/w;->a(Lo1/j;Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method public final Z(Lg1/Q;Le1/K;I)I
    .locals 0

    iget-boolean p1, p0, LT/F0;->Y:Z

    if-eqz p1, :cond_0

    const p3, 0x7fffffff

    :cond_0
    invoke-interface {p2, p3}, Le1/K;->m0(I)I

    move-result p1

    return p1
.end method

.method public final g0(Lg1/Q;Le1/K;I)I
    .locals 0

    iget-boolean p1, p0, LT/F0;->Y:Z

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const p3, 0x7fffffff

    :goto_0
    invoke-interface {p2, p3}, Le1/K;->y(I)I

    move-result p1

    return p1
.end method

.method public final m(Le1/N;Le1/K;J)Le1/M;
    .locals 9

    iget-boolean v0, p0, LT/F0;->Y:Z

    if-eqz v0, :cond_0

    sget-object v0, LV/v0;->I:LV/v0;

    goto :goto_0

    :cond_0
    sget-object v0, LV/v0;->J:LV/v0;

    :goto_0
    invoke-static {p3, p4, v0}, LO3/J3;->a(JLV/v0;)V

    iget-boolean v0, p0, LT/F0;->Y:Z

    const v1, 0x7fffffff

    if-eqz v0, :cond_1

    move v5, v1

    goto :goto_1

    :cond_1
    invoke-static {p3, p4}, LD1/a;->g(J)I

    move-result v0

    move v5, v0

    :goto_1
    iget-boolean v0, p0, LT/F0;->Y:Z

    if-eqz v0, :cond_2

    invoke-static {p3, p4}, LD1/a;->h(J)I

    move-result v1

    :cond_2
    move v3, v1

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x5

    move-wide v7, p3

    invoke-static/range {v2 .. v8}, LD1/a;->a(IIIIIJ)J

    move-result-wide v0

    invoke-interface {p2, v0, v1}, Le1/K;->q(J)Le1/X;

    move-result-object p2

    iget v0, p2, Le1/X;->I:I

    invoke-static {p3, p4}, LD1/a;->h(J)I

    move-result v1

    if-le v0, v1, :cond_3

    move v0, v1

    :cond_3
    iget v1, p2, Le1/X;->J:I

    invoke-static {p3, p4}, LD1/a;->g(J)I

    move-result p3

    if-le v1, p3, :cond_4

    move v1, p3

    :cond_4
    iget p3, p2, Le1/X;->J:I

    sub-int/2addr p3, v1

    iget p4, p2, Le1/X;->I:I

    sub-int/2addr p4, v0

    iget-boolean v2, p0, LT/F0;->Y:Z

    if-eqz v2, :cond_5

    goto :goto_2

    :cond_5
    move p3, p4

    :goto_2
    iget-object p4, p0, LT/F0;->W:LT/H0;

    iget-object v2, p4, LT/H0;->d:Lv0/d0;

    iget-object p4, p4, LT/H0;->a:Lv0/d0;

    invoke-virtual {v2, p3}, Lv0/d0;->i(I)V

    invoke-static {}, Li4/b;->q()LF0/h;

    move-result-object v2

    if-eqz v2, :cond_6

    invoke-virtual {v2}, LF0/h;->e()LK4/c;

    move-result-object v3

    goto :goto_3

    :cond_6
    const/4 v3, 0x0

    :goto_3
    invoke-static {v2}, Li4/b;->r(LF0/h;)LF0/h;

    move-result-object v4

    :try_start_0
    invoke-virtual {p4}, Lv0/d0;->h()I

    move-result v5

    if-le v5, p3, :cond_7

    invoke-virtual {p4, p3}, Lv0/d0;->i(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_4

    :catchall_0
    move-exception p1

    goto :goto_6

    :cond_7
    :goto_4
    invoke-static {v2, v4, v3}, Li4/b;->t(LF0/h;LF0/h;LK4/c;)V

    iget-object p4, p0, LT/F0;->W:LT/H0;

    iget-boolean v2, p0, LT/F0;->Y:Z

    if-eqz v2, :cond_8

    move v2, v1

    goto :goto_5

    :cond_8
    move v2, v0

    :goto_5
    iget-object p4, p4, LT/H0;->b:Lv0/d0;

    invoke-virtual {p4, v2}, Lv0/d0;->i(I)V

    new-instance p4, LT/D0;

    const/4 v2, 0x0

    invoke-direct {p4, p0, p3, p2, v2}, LT/D0;-><init>(Ljava/lang/Object;ILjava/lang/Object;I)V

    sget-object p2, Ly4/t;->I:Ly4/t;

    invoke-interface {p1, v0, v1, p2, p4}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object p1

    return-object p1

    :goto_6
    invoke-static {v2, v4, v3}, Li4/b;->t(LF0/h;LF0/h;LK4/c;)V

    throw p1
.end method

.method public final p0(Lg1/Q;Le1/K;I)I
    .locals 0

    iget-boolean p1, p0, LT/F0;->Y:Z

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const p3, 0x7fffffff

    :goto_0
    invoke-interface {p2, p3}, Le1/K;->z0(I)I

    move-result p1

    return p1
.end method
