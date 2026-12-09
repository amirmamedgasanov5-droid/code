.class public final LV/Z;
.super LV/T;
.source "SourceFile"


# instance fields
.field public h0:LV/a0;

.field public i0:LV/v0;

.field public j0:Z

.field public k0:LK4/f;

.field public l0:LK4/f;

.field public m0:Z


# virtual methods
.method public final r1(LV/Q;LV/S;)Ljava/lang/Object;
    .locals 3

    iget-object v0, p0, LV/Z;->h0:LV/a0;

    new-instance v1, LV/W;

    const/4 v2, 0x0

    invoke-direct {v1, p1, p0, v2}, LV/W;-><init>(LV/Q;LV/Z;LB4/d;)V

    invoke-interface {v0, v1, p2}, LV/a0;->a(LV/W;LV/S;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final s1(J)V
    .locals 4

    iget-boolean v0, p0, LH0/p;->V:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, LV/Z;->k0:LK4/f;

    sget-object v1, LV/V;->a:LV/U;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, LH0/p;->Y0()LU4/w;

    move-result-object v0

    sget-object v1, LU4/x;->L:LU4/x;

    new-instance v2, LV/X;

    const/4 v3, 0x0

    invoke-direct {v2, p0, p1, p2, v3}, LV/X;-><init>(LV/Z;JLB4/d;)V

    const/4 p1, 0x1

    invoke-static {v0, v3, v1, v2, p1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    :cond_1
    :goto_0
    return-void
.end method

.method public final t1(J)V
    .locals 4

    iget-boolean v0, p0, LH0/p;->V:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, LV/Z;->l0:LK4/f;

    sget-object v1, LV/V;->b:LV/U;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, LH0/p;->Y0()LU4/w;

    move-result-object v0

    sget-object v1, LU4/x;->L:LU4/x;

    new-instance v2, LV/Y;

    const/4 v3, 0x0

    invoke-direct {v2, p0, p1, p2, v3}, LV/Y;-><init>(LV/Z;JLB4/d;)V

    const/4 p1, 0x1

    invoke-static {v0, v3, v1, v2, p1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    :cond_1
    :goto_0
    return-void
.end method

.method public final u1()Z
    .locals 1

    iget-boolean v0, p0, LV/Z;->j0:Z

    return v0
.end method
