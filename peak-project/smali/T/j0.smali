.class public final LT/j0;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements Lg1/q;
.implements Lg1/p;
.implements Lg1/B0;
.implements Lg1/n0;


# instance fields
.field public W:LM2/a;

.field public X:LK4/c;

.field public Y:LK4/c;

.field public Z:F

.field public a0:Z

.field public b0:J

.field public c0:F

.field public d0:F

.field public e0:Z

.field public f0:LT/w0;

.field public g0:Landroid/view/View;

.field public h0:LD1/c;

.field public i0:LT/v0;

.field public final j0:Lv0/g0;

.field public k0:Lv0/E;

.field public l0:J

.field public m0:LD1/l;

.field public n0:LW4/c;


# direct methods
.method public constructor <init>(LM2/a;LK4/c;LK4/c;FZJFFZLT/w0;)V
    .locals 0

    invoke-direct {p0}, LH0/p;-><init>()V

    iput-object p1, p0, LT/j0;->W:LM2/a;

    iput-object p2, p0, LT/j0;->X:LK4/c;

    iput-object p3, p0, LT/j0;->Y:LK4/c;

    iput p4, p0, LT/j0;->Z:F

    iput-boolean p5, p0, LT/j0;->a0:Z

    iput-wide p6, p0, LT/j0;->b0:J

    iput p8, p0, LT/j0;->c0:F

    iput p9, p0, LT/j0;->d0:F

    iput-boolean p10, p0, LT/j0;->e0:Z

    iput-object p11, p0, LT/j0;->f0:LT/w0;

    sget-object p1, Lv0/U;->K:Lv0/U;

    new-instance p2, Lv0/g0;

    const/4 p3, 0x0

    invoke-direct {p2, p3, p1}, Lv0/g0;-><init>(Ljava/lang/Object;Lv0/K0;)V

    iput-object p2, p0, LT/j0;->j0:Lv0/g0;

    const-wide p1, 0x7fc000007fc00000L    # 2.247117487993712E307

    iput-wide p1, p0, LT/j0;->l0:J

    return-void
.end method


# virtual methods
.method public final C0(Lg1/j0;)V
    .locals 1

    iget-object v0, p0, LT/j0;->j0:Lv0/g0;

    invoke-virtual {v0, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final O(Lo1/j;)V
    .locals 3

    sget-object v0, LT/k0;->a:Lo1/w;

    new-instance v1, LT/h0;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, LT/h0;-><init>(LT/j0;I)V

    invoke-virtual {p1, v0, v1}, Lo1/j;->g(Lo1/w;Ljava/lang/Object;)V

    return-void
.end method

.method public final V0()V
    .locals 2

    new-instance v0, LT/h0;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, LT/h0;-><init>(LT/j0;I)V

    invoke-static {p0, v0}, Lg1/f;->t(LH0/p;LK4/a;)V

    return-void
.end method

.method public final c1()V
    .locals 5

    invoke-virtual {p0}, LT/j0;->V0()V

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x7

    invoke-static {v0, v2, v1}, LW4/j;->a(IILW4/a;)LW4/c;

    move-result-object v0

    iput-object v0, p0, LT/j0;->n0:LW4/c;

    invoke-virtual {p0}, LH0/p;->Y0()LU4/w;

    move-result-object v0

    sget-object v2, LU4/x;->L:LU4/x;

    new-instance v3, LT/i0;

    invoke-direct {v3, p0, v1}, LT/i0;-><init>(LT/j0;LB4/d;)V

    const/4 v4, 0x1

    invoke-static {v0, v1, v2, v3, v4}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    return-void
.end method

.method public final d1()V
    .locals 1

    iget-object v0, p0, LT/j0;->i0:LT/v0;

    if-eqz v0, :cond_0

    check-cast v0, LT/x0;

    invoke-virtual {v0}, LT/x0;->b()V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, LT/j0;->i0:LT/v0;

    return-void
.end method

.method public final k1()J
    .locals 2

    iget-object v0, p0, LT/j0;->k0:Lv0/E;

    if-nez v0, :cond_0

    new-instance v0, LT/h0;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1}, LT/h0;-><init>(LT/j0;I)V

    invoke-static {v0}, Lv0/b;->m(LK4/a;)Lv0/E;

    move-result-object v0

    iput-object v0, p0, LT/j0;->k0:Lv0/E;

    :cond_0
    iget-object v0, p0, LT/j0;->k0:Lv0/E;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lv0/E;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LN0/b;

    iget-wide v0, v0, LN0/b;->a:J

    goto :goto_0

    :cond_1
    const-wide v0, 0x7fc000007fc00000L    # 2.247117487993712E307

    :goto_0
    return-wide v0
.end method

.method public final l1()V
    .locals 11

    iget-object v0, p0, LT/j0;->i0:LT/v0;

    if-eqz v0, :cond_0

    check-cast v0, LT/x0;

    invoke-virtual {v0}, LT/x0;->b()V

    :cond_0
    iget-object v0, p0, LT/j0;->g0:Landroid/view/View;

    if-nez v0, :cond_1

    invoke-static {p0}, Lg1/f;->A(Lg1/m;)Landroid/view/View;

    move-result-object v0

    :cond_1
    move-object v2, v0

    iput-object v2, p0, LT/j0;->g0:Landroid/view/View;

    iget-object v0, p0, LT/j0;->h0:LD1/c;

    if-nez v0, :cond_2

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v0

    iget-object v0, v0, Lg1/I;->f0:LD1/c;

    :cond_2
    move-object v9, v0

    iput-object v9, p0, LT/j0;->h0:LD1/c;

    iget-object v1, p0, LT/j0;->f0:LT/w0;

    iget-boolean v3, p0, LT/j0;->a0:Z

    iget-wide v4, p0, LT/j0;->b0:J

    iget v6, p0, LT/j0;->c0:F

    iget v7, p0, LT/j0;->d0:F

    iget-boolean v8, p0, LT/j0;->e0:Z

    iget v10, p0, LT/j0;->Z:F

    invoke-interface/range {v1 .. v10}, LT/w0;->a(Landroid/view/View;ZJFFZLD1/c;F)LT/v0;

    move-result-object v0

    iput-object v0, p0, LT/j0;->i0:LT/v0;

    invoke-virtual {p0}, LT/j0;->n1()V

    return-void
.end method

.method public final m0(Lg1/K;)V
    .locals 1

    invoke-virtual {p1}, Lg1/K;->c()V

    iget-object p1, p0, LT/j0;->n0:LW4/c;

    if-eqz p1, :cond_0

    sget-object v0, Lx4/n;->a:Lx4/n;

    invoke-interface {p1, v0}, LW4/q;->e(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public final m1()V
    .locals 9

    iget-object v0, p0, LT/j0;->h0:LD1/c;

    if-nez v0, :cond_0

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v0

    iget-object v0, v0, Lg1/I;->f0:LD1/c;

    iput-object v0, p0, LT/j0;->h0:LD1/c;

    :cond_0
    iget-object v1, p0, LT/j0;->W:LM2/a;

    invoke-virtual {v1, v0}, LM2/a;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LN0/b;

    iget-wide v1, v1, LN0/b;->a:J

    const-wide v3, 0x7fffffff7fffffffL

    and-long v5, v1, v3

    const-wide v7, 0x7fc000007fc00000L    # 2.247117487993712E307

    cmp-long v5, v5, v7

    if-eqz v5, :cond_5

    invoke-virtual {p0}, LT/j0;->k1()J

    move-result-wide v5

    and-long/2addr v5, v3

    cmp-long v5, v5, v7

    if-eqz v5, :cond_5

    invoke-virtual {p0}, LT/j0;->k1()J

    move-result-wide v5

    invoke-static {v5, v6, v1, v2}, LN0/b;->h(JJ)J

    move-result-wide v1

    iput-wide v1, p0, LT/j0;->l0:J

    iget-object v1, p0, LT/j0;->X:LK4/c;

    if-eqz v1, :cond_2

    invoke-interface {v1, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LN0/b;

    iget-wide v0, v0, LN0/b;->a:J

    new-instance v2, LN0/b;

    invoke-direct {v2, v0, v1}, LN0/b;-><init>(J)V

    and-long/2addr v0, v3

    cmp-long v0, v0, v7

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_2

    invoke-virtual {p0}, LT/j0;->k1()J

    move-result-wide v0

    iget-wide v2, v2, LN0/b;->a:J

    invoke-static {v0, v1, v2, v3}, LN0/b;->h(JJ)J

    move-result-wide v7

    :cond_2
    move-wide v3, v7

    iget-object v0, p0, LT/j0;->i0:LT/v0;

    if-nez v0, :cond_3

    invoke-virtual {p0}, LT/j0;->l1()V

    :cond_3
    iget-object v0, p0, LT/j0;->i0:LT/v0;

    if-eqz v0, :cond_4

    iget-wide v1, p0, LT/j0;->l0:J

    iget v5, p0, LT/j0;->Z:F

    invoke-interface/range {v0 .. v5}, LT/v0;->a(JJF)V

    :cond_4
    invoke-virtual {p0}, LT/j0;->n1()V

    return-void

    :cond_5
    iput-wide v7, p0, LT/j0;->l0:J

    iget-object v0, p0, LT/j0;->i0:LT/v0;

    if-eqz v0, :cond_6

    check-cast v0, LT/x0;

    invoke-virtual {v0}, LT/x0;->b()V

    :cond_6
    return-void
.end method

.method public final n1()V
    .locals 6

    iget-object v0, p0, LT/j0;->i0:LT/v0;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v1, p0, LT/j0;->h0:LD1/c;

    if-nez v1, :cond_1

    return-void

    :cond_1
    check-cast v0, LT/x0;

    invoke-virtual {v0}, LT/x0;->c()J

    move-result-wide v2

    iget-object v4, p0, LT/j0;->m0:LD1/l;

    if-nez v4, :cond_2

    goto :goto_0

    :cond_2
    iget-wide v4, v4, LD1/l;->a:J

    cmp-long v2, v2, v4

    if-eqz v2, :cond_4

    :goto_0
    iget-object v2, p0, LT/j0;->Y:LK4/c;

    if-eqz v2, :cond_3

    invoke-virtual {v0}, LT/x0;->c()J

    move-result-wide v3

    invoke-static {v3, v4}, LO3/C;->a(J)J

    move-result-wide v3

    invoke-interface {v1, v3, v4}, LD1/c;->l0(J)J

    move-result-wide v3

    new-instance v1, LD1/h;

    invoke-direct {v1, v3, v4}, LD1/h;-><init>(J)V

    invoke-interface {v2, v1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    invoke-virtual {v0}, LT/x0;->c()J

    move-result-wide v0

    new-instance v2, LD1/l;

    invoke-direct {v2, v0, v1}, LD1/l;-><init>(J)V

    iput-object v2, p0, LT/j0;->m0:LD1/l;

    :cond_4
    return-void
.end method
