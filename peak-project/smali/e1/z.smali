.class public final Le1/z;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Le1/i0;
.implements Le1/N;


# instance fields
.field public final synthetic I:Le1/C;

.field public final synthetic J:Le1/H;


# direct methods
.method public constructor <init>(Le1/H;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le1/z;->J:Le1/H;

    iget-object p1, p1, Le1/H;->P:Le1/C;

    iput-object p1, p0, Le1/z;->I:Le1/C;

    return-void
.end method


# virtual methods
.method public final A(F)I
    .locals 1

    iget-object v0, p0, Le1/z;->I:Le1/C;

    invoke-interface {v0, p1}, LD1/c;->A(F)I

    move-result p1

    return p1
.end method

.method public final D0(F)J
    .locals 2

    iget-object v0, p0, Le1/z;->I:Le1/C;

    invoke-interface {v0, p1}, LD1/c;->D0(F)J

    move-result-wide v0

    return-wide v0
.end method

.method public final L()F
    .locals 1

    iget-object v0, p0, Le1/z;->I:Le1/C;

    iget v0, v0, Le1/C;->K:F

    return v0
.end method

.method public final L0(I)F
    .locals 1

    iget-object v0, p0, Le1/z;->I:Le1/C;

    invoke-interface {v0, p1}, LD1/c;->L0(I)F

    move-result p1

    return p1
.end method

.method public final R(LK4/e;Ljava/lang/Object;)Ljava/util/List;
    .locals 9

    iget-object v0, p0, Le1/z;->J:Le1/H;

    iget-object v1, v0, Le1/H;->O:LO/L;

    invoke-virtual {v1, p2}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lg1/I;

    iget-object v2, v0, Le1/H;->I:Lg1/I;

    if-eqz v1, :cond_0

    invoke-virtual {v2}, Lg1/I;->o()Ljava/util/List;

    move-result-object v3

    check-cast v3, LO/F;

    iget-object v3, v3, LO/F;->J:Ljava/lang/Object;

    check-cast v3, Lx0/b;

    invoke-virtual {v3, v1}, Lx0/b;->j(Ljava/lang/Object;)I

    move-result v3

    iget v4, v0, Le1/H;->L:I

    if-ge v3, v4, :cond_0

    invoke-virtual {v1}, Lg1/I;->m()Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_0
    iget-object v1, v0, Le1/H;->U:Lx0/b;

    iget v3, v1, Lx0/b;->K:I

    iget v4, v0, Le1/H;->M:I

    if-lt v3, v4, :cond_1

    goto :goto_0

    :cond_1
    const-string v3, "Error: currentApproachIndex cannot be greater than the size of theapproachComposedSlotIds list."

    invoke-static {v3}, Ld1/a;->a(Ljava/lang/String;)V

    :goto_0
    iget v3, v1, Lx0/b;->K:I

    iget v4, v0, Le1/H;->M:I

    if-ne v3, v4, :cond_2

    invoke-virtual {v1, p2}, Lx0/b;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    iget-object v1, v1, Lx0/b;->I:[Ljava/lang/Object;

    aget-object v3, v1, v4

    aput-object p2, v1, v4

    :goto_1
    iget v1, v0, Le1/H;->M:I

    const/4 v3, 0x1

    add-int/2addr v1, v3

    iput v1, v0, Le1/H;->M:I

    iget-object v1, v0, Le1/H;->R:LO/L;

    invoke-virtual {v1, p2}, LO/L;->b(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_9

    invoke-virtual {v2}, Lg1/I;->H()Z

    move-result v4

    iget-object v6, v0, Le1/H;->T:LO/L;

    if-nez v4, :cond_3

    goto :goto_3

    :cond_3
    invoke-virtual {v0}, Le1/H;->d()V

    iget-object v4, v0, Le1/H;->O:LO/L;

    invoke-virtual {v4, p2}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6

    invoke-virtual {v6, p2}, LO/L;->k(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v1, p2}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_5

    invoke-virtual {v0, p2}, Le1/H;->i(Ljava/lang/Object;)Lg1/I;

    move-result-object v4

    if-eqz v4, :cond_4

    invoke-virtual {v2}, Lg1/I;->o()Ljava/util/List;

    move-result-object v7

    check-cast v7, LO/F;

    iget-object v7, v7, LO/F;->J:Ljava/lang/Object;

    check-cast v7, Lx0/b;

    invoke-virtual {v7, v4}, Lx0/b;->j(Ljava/lang/Object;)I

    move-result v7

    invoke-virtual {v2}, Lg1/I;->o()Ljava/util/List;

    move-result-object v8

    check-cast v8, LO/F;

    iget-object v8, v8, LO/F;->J:Ljava/lang/Object;

    check-cast v8, Lx0/b;

    iget v8, v8, Lx0/b;->K:I

    iput-boolean v3, v2, Lg1/I;->X:Z

    invoke-virtual {v2, v7, v8, v3}, Lg1/I;->L(III)V

    iput-boolean v5, v2, Lg1/I;->X:Z

    iget v7, v0, Le1/H;->W:I

    add-int/2addr v7, v3

    iput v7, v0, Le1/H;->W:I

    goto :goto_2

    :cond_4
    invoke-virtual {v2}, Lg1/I;->o()Ljava/util/List;

    move-result-object v4

    check-cast v4, LO/F;

    iget-object v4, v4, LO/F;->J:Ljava/lang/Object;

    check-cast v4, Lx0/b;

    iget v4, v4, Lx0/b;->K:I

    new-instance v7, Lg1/I;

    const/4 v8, 0x2

    invoke-direct {v7, v8, v5, v3}, Lg1/I;-><init>(IIZ)V

    iput-boolean v3, v2, Lg1/I;->X:Z

    invoke-virtual {v2, v4, v7}, Lg1/I;->A(ILg1/I;)V

    iput-boolean v5, v2, Lg1/I;->X:Z

    iget v4, v0, Le1/H;->W:I

    add-int/2addr v4, v3

    iput v4, v0, Le1/H;->W:I

    move-object v4, v7

    :goto_2
    invoke-virtual {v1, p2, v4}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_5
    check-cast v4, Lg1/I;

    invoke-virtual {v0, v4, p2, v5, p1}, Le1/H;->g(Lg1/I;Ljava/lang/Object;ZLK4/e;)V

    :cond_6
    :goto_3
    invoke-virtual {v2}, Lg1/I;->H()Z

    move-result p1

    if-nez p1, :cond_7

    new-instance p1, Le1/F;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    goto :goto_4

    :cond_7
    new-instance p1, Le1/G;

    invoke-direct {p1, v0, p2}, Le1/G;-><init>(Le1/H;Ljava/lang/Object;)V

    :goto_4
    invoke-virtual {v6, p2, p1}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object p1, v2, Lg1/I;->n0:Lg1/M;

    iget-object p1, p1, Lg1/M;->d:Lg1/E;

    sget-object v0, Lg1/E;->K:Lg1/E;

    if-ne p1, v0, :cond_8

    invoke-virtual {v2, v3}, Lg1/I;->U(Z)V

    goto :goto_6

    :cond_8
    const/4 p1, 0x6

    invoke-static {v2, v3, p1}, Lg1/I;->V(Lg1/I;ZI)V

    goto :goto_6

    :cond_9
    invoke-virtual {v1, p2}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lg1/I;

    if-eqz v2, :cond_a

    iget-object v4, v0, Le1/H;->N:LO/L;

    invoke-virtual {v4, v2}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Le1/A;

    goto :goto_5

    :cond_a
    const/4 v4, 0x0

    :goto_5
    if-eqz v4, :cond_b

    iget-boolean v4, v4, Le1/A;->d:Z

    if-ne v4, v3, :cond_b

    invoke-virtual {v0, v2, p2, v5, p1}, Le1/H;->g(Lg1/I;Ljava/lang/Object;ZLK4/e;)V

    :cond_b
    :goto_6
    invoke-virtual {v1, p2}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lg1/I;

    if-eqz p1, :cond_c

    iget-object p1, p1, Lg1/I;->n0:Lg1/M;

    iget-object p1, p1, Lg1/M;->p:Lg1/a0;

    invoke-virtual {p1}, Lg1/a0;->P0()Ljava/util/List;

    move-result-object p1

    move-object p2, p1

    check-cast p2, LO/F;

    iget-object v0, p2, LO/F;->J:Ljava/lang/Object;

    check-cast v0, Lx0/b;

    iget v0, v0, Lx0/b;->K:I

    :goto_7
    if-ge v5, v0, :cond_d

    invoke-virtual {p2, v5}, LO/F;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lg1/a0;

    iget-object v1, v1, Lg1/a0;->N:Lg1/M;

    iput-boolean v3, v1, Lg1/M;->b:Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_7

    :cond_c
    sget-object p1, Ly4/s;->I:Ly4/s;

    :cond_d
    return-object p1
.end method

.method public final S0(J)F
    .locals 1

    iget-object v0, p0, Le1/z;->I:Le1/C;

    invoke-interface {v0, p1, p2}, LD1/c;->S0(J)F

    move-result p1

    return p1
.end method

.method public final U0(F)F
    .locals 1

    iget-object v0, p0, Le1/z;->I:Le1/C;

    invoke-virtual {v0}, Le1/C;->j()F

    move-result v0

    div-float/2addr p1, v0

    return p1
.end method

.method public final c0()Z
    .locals 1

    iget-object v0, p0, Le1/z;->I:Le1/C;

    invoke-virtual {v0}, Le1/C;->c0()Z

    move-result v0

    return v0
.end method

.method public final f0(J)J
    .locals 1

    iget-object v0, p0, Le1/z;->I:Le1/C;

    invoke-interface {v0, p1, p2}, LD1/c;->f0(J)J

    move-result-wide p1

    return-wide p1
.end method

.method public final getLayoutDirection()LD1/m;
    .locals 1

    iget-object v0, p0, Le1/z;->I:Le1/C;

    iget-object v0, v0, Le1/C;->I:LD1/m;

    return-object v0
.end method

.method public final i0(F)J
    .locals 2

    iget-object v0, p0, Le1/z;->I:Le1/C;

    invoke-interface {v0, p1}, LD1/c;->i0(F)J

    move-result-wide v0

    return-wide v0
.end method

.method public final j()F
    .locals 1

    iget-object v0, p0, Le1/z;->I:Le1/C;

    iget v0, v0, Le1/C;->J:F

    return v0
.end method

.method public final l0(J)J
    .locals 1

    iget-object v0, p0, Le1/z;->I:Le1/C;

    invoke-interface {v0, p1, p2}, LD1/c;->l0(J)J

    move-result-wide p1

    return-wide p1
.end method

.method public final o0(F)F
    .locals 1

    iget-object v0, p0, Le1/z;->I:Le1/C;

    invoke-virtual {v0}, Le1/C;->j()F

    move-result v0

    mul-float/2addr v0, p1

    return v0
.end method

.method public final q0(J)F
    .locals 1

    iget-object v0, p0, Le1/z;->I:Le1/C;

    invoke-interface {v0, p1, p2}, LD1/c;->q0(J)F

    move-result p1

    return p1
.end method

.method public final s0(IILjava/util/Map;LK4/c;LK4/c;)Le1/M;
    .locals 6

    iget-object v0, p0, Le1/z;->I:Le1/C;

    move v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Le1/C;->s0(IILjava/util/Map;LK4/c;LK4/c;)Le1/M;

    move-result-object p1

    return-object p1
.end method

.method public final z(IILjava/util/Map;LK4/c;)Le1/M;
    .locals 6

    const/4 v4, 0x0

    iget-object v0, p0, Le1/z;->I:Le1/C;

    move v1, p1

    move v2, p2

    move-object v3, p3

    move-object v5, p4

    invoke-virtual/range {v0 .. v5}, Le1/C;->s0(IILjava/util/Map;LK4/c;LK4/c;)Le1/M;

    move-result-object p1

    return-object p1
.end method
