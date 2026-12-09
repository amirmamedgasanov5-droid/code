.class public final Lr4/f;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements Lg1/z;
.implements Lg1/p;
.implements Lg1/q;
.implements Lg1/n0;


# instance fields
.field public W:Lr4/a;

.field public X:Lr4/j;

.field public Y:LK4/c;

.field public Z:LK4/c;

.field public a0:Ls4/b;

.field public b0:LK4/c;

.field public c0:LK4/e;

.field public d0:LK4/c;

.field public e0:LK4/c;

.field public final f0:Lr4/e;

.field public g0:LR0/c;

.field public final h0:Lr4/c;

.field public final i0:Lv0/g0;

.field public final j0:Lv0/c0;

.field public final k0:Lr4/c;

.field public final l0:Lr4/c;


# direct methods
.method public constructor <init>(Lr4/a;Lr4/j;LK4/c;LK4/c;Ls4/b;LK4/c;LK4/e;LK4/c;LK4/c;)V
    .locals 1

    const-string v0, "backdrop"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "effects"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, LH0/p;-><init>()V

    iput-object p1, p0, Lr4/f;->W:Lr4/a;

    iput-object p2, p0, Lr4/f;->X:Lr4/j;

    iput-object p3, p0, Lr4/f;->Y:LK4/c;

    iput-object p4, p0, Lr4/f;->Z:LK4/c;

    iput-object p5, p0, Lr4/f;->a0:Ls4/b;

    iput-object p6, p0, Lr4/f;->b0:LK4/c;

    iput-object p7, p0, Lr4/f;->c0:LK4/e;

    iput-object p8, p0, Lr4/f;->d0:LK4/c;

    iput-object p9, p0, Lr4/f;->e0:LK4/c;

    new-instance p1, Lr4/e;

    invoke-direct {p1, p0}, Lr4/e;-><init>(Lr4/f;)V

    iput-object p1, p0, Lr4/f;->f0:Lr4/e;

    new-instance p1, Lr4/c;

    const/4 p2, 0x1

    invoke-direct {p1, p0, p2}, Lr4/c;-><init>(Lr4/f;I)V

    iput-object p1, p0, Lr4/f;->h0:Lr4/c;

    sget-object p1, Lv0/U;->K:Lv0/U;

    new-instance p2, Lv0/g0;

    const/4 p3, 0x0

    invoke-direct {p2, p3, p1}, Lv0/g0;-><init>(Ljava/lang/Object;Lv0/K0;)V

    iput-object p2, p0, Lr4/f;->i0:Lv0/g0;

    new-instance p1, Lv0/c0;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Lv0/c0;-><init>(F)V

    iput-object p1, p0, Lr4/f;->j0:Lv0/c0;

    new-instance p1, Lr4/c;

    const/4 p2, 0x2

    invoke-direct {p1, p0, p2}, Lr4/c;-><init>(Lr4/f;I)V

    iput-object p1, p0, Lr4/f;->k0:Lr4/c;

    new-instance p1, Lr4/c;

    const/4 p2, 0x3

    invoke-direct {p1, p0, p2}, Lr4/c;-><init>(Lr4/f;I)V

    iput-object p1, p0, Lr4/f;->l0:Lr4/c;

    return-void
.end method


# virtual methods
.method public final C0(Lg1/j0;)V
    .locals 2

    invoke-virtual {p1}, Lg1/j0;->t1()LH0/p;

    move-result-object v0

    iget-boolean v0, v0, LH0/p;->V:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lr4/f;->W:Lr4/a;

    invoke-interface {v0}, Lr4/a;->b()Z

    move-result v0

    iget-object v1, p0, Lr4/f;->i0:Lv0/g0;

    if-eqz v0, :cond_0

    invoke-virtual {v1, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Le1/v;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    :cond_1
    :goto_0
    iget-object v0, p0, Lr4/f;->a0:Ls4/b;

    if-eqz v0, :cond_2

    iget-object v0, v0, Ls4/b;->c:Lv0/g0;

    invoke-virtual {v0, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    :cond_2
    return-void
.end method

.method public final V0()V
    .locals 2

    new-instance v0, Lr4/d;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0}, Lr4/d;-><init>(ILjava/lang/Object;)V

    invoke-static {p0, v0}, Lg1/f;->t(LH0/p;LK4/a;)V

    return-void
.end method

.method public final Z0()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final c1()V
    .locals 2

    invoke-static {p0}, Lg1/f;->w(LH0/p;)LO0/z;

    move-result-object v0

    invoke-interface {v0}, LO0/z;->b()LR0/c;

    move-result-object v0

    iput-object v0, p0, Lr4/f;->g0:LR0/c;

    new-instance v0, Lr4/d;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0}, Lr4/d;-><init>(ILjava/lang/Object;)V

    invoke-static {p0, v0}, Lg1/f;->t(LH0/p;LK4/a;)V

    return-void
.end method

.method public final d1()V
    .locals 5

    invoke-static {p0}, Lg1/f;->w(LH0/p;)LO0/z;

    move-result-object v0

    iget-object v1, p0, Lr4/f;->g0:LR0/c;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-interface {v0, v1}, LO0/z;->a(LR0/c;)V

    iput-object v2, p0, Lr4/f;->g0:LR0/c;

    :cond_0
    iget-object v0, p0, Lr4/f;->f0:Lr4/e;

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, v0, Lr4/e;->I:F

    iput v1, v0, Lr4/e;->J:F

    const-wide v3, 0x7fc000007fc00000L    # 2.247117487993712E307

    iput-wide v3, v0, Lr4/e;->K:J

    sget-object v1, LD1/m;->I:LD1/m;

    iput-object v1, v0, Lr4/e;->L:LD1/m;

    const/4 v1, 0x0

    iput v1, v0, Lr4/e;->M:F

    iput-object v2, v0, Lr4/e;->N:Landroid/graphics/RenderEffect;

    iget-object v0, v0, Lr4/e;->O:Lr/l;

    iget-object v0, v0, Lr/l;->I:Ljava/lang/Object;

    check-cast v0, Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    iget-object v0, p0, Lr4/f;->i0:Lv0/g0;

    invoke-virtual {v0, v2}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iget-object v0, p0, Lr4/f;->a0:Ls4/b;

    if-eqz v0, :cond_1

    iget-object v0, v0, Ls4/b;->c:Lv0/g0;

    invoke-virtual {v0, v2}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method public final k1()V
    .locals 4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_2

    iget-object v0, p0, Lr4/f;->Y:LK4/c;

    iget-object v1, p0, Lr4/f;->f0:Lr4/e;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v2, "effects"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x0

    iput v2, v1, Lr4/e;->M:F

    const/4 v2, 0x0

    iput-object v2, v1, Lr4/e;->N:Landroid/graphics/RenderEffect;

    invoke-interface {v0, v1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lr4/f;->g0:LR0/c;

    if-eqz v0, :cond_1

    iget-object v3, v1, Lr4/e;->N:Landroid/graphics/RenderEffect;

    if-eqz v3, :cond_0

    new-instance v2, LO0/m;

    invoke-direct {v2, v3}, LO0/m;-><init>(Landroid/graphics/RenderEffect;)V

    :cond_0
    iget-object v0, v0, LR0/c;->a:LR0/e;

    invoke-interface {v0}, LR0/e;->z()LG0/a;

    move-result-object v3

    invoke-static {v3, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    invoke-interface {v0, v2}, LR0/e;->v(LG0/a;)V

    :cond_1
    iget v0, v1, Lr4/e;->M:F

    iget-object v1, p0, Lr4/f;->j0:Lv0/c0;

    invoke-virtual {v1, v0}, Lv0/c0;->i(F)V

    :cond_2
    return-void
.end method

.method public final m(Le1/N;Le1/K;J)Le1/M;
    .locals 2

    const-string v0, "measurable"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p2, p3, p4}, Le1/K;->q(J)Le1/X;

    move-result-object p2

    iget p3, p2, Le1/X;->I:I

    iget p4, p2, Le1/X;->J:I

    new-instance v0, LZ2/d;

    const/4 v1, 0x6

    invoke-direct {v0, p2, v1, p0}, LZ2/d;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    sget-object p2, Ly4/t;->I:Ly4/t;

    invoke-interface {p1, p3, p4, p2, v0}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object p1

    return-object p1
.end method

.method public final m0(Lg1/K;)V
    .locals 10

    iget-object v0, p0, Lr4/f;->f0:Lr4/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, p1, Lg1/K;->I:LQ0/b;

    invoke-virtual {v1}, LQ0/b;->j()F

    move-result v2

    invoke-virtual {v1}, LQ0/b;->L()F

    move-result v3

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v4

    invoke-virtual {p1}, Lg1/K;->getLayoutDirection()LD1/m;

    move-result-object v6

    iget v7, v0, Lr4/e;->I:F

    cmpg-float v7, v2, v7

    if-nez v7, :cond_1

    iget v7, v0, Lr4/e;->J:F

    cmpg-float v7, v3, v7

    if-nez v7, :cond_1

    iget-wide v7, v0, Lr4/e;->K:J

    invoke-static {v4, v5, v7, v8}, LN0/e;->a(JJ)Z

    move-result v7

    if-eqz v7, :cond_1

    iget-object v7, v0, Lr4/e;->L:LD1/m;

    if-eq v6, v7, :cond_0

    goto :goto_0

    :cond_0
    const/4 v7, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v7, 0x1

    :goto_1
    if-eqz v7, :cond_2

    iput v2, v0, Lr4/e;->I:F

    iput v3, v0, Lr4/e;->J:F

    iput-wide v4, v0, Lr4/e;->K:J

    const-string v2, "<set-?>"

    invoke-static {v6, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v6, v0, Lr4/e;->L:LD1/m;

    :cond_2
    if-eqz v7, :cond_3

    invoke-virtual {p0}, Lr4/f;->k1()V

    :cond_3
    iget-object v0, p0, Lr4/f;->b0:LK4/c;

    if-eqz v0, :cond_4

    invoke-interface {v0, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    iget-object v0, p0, Lr4/f;->l0:Lr4/c;

    invoke-virtual {v0, p1}, Lr4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lr4/f;->d0:LK4/c;

    if-eqz v0, :cond_5

    invoke-interface {v0, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    invoke-virtual {p1}, Lg1/K;->c()V

    iget-object v0, p0, Lr4/f;->e0:LK4/c;

    if-eqz v0, :cond_6

    invoke-interface {v0, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6
    iget-object v0, p0, Lr4/f;->a0:Ls4/b;

    if-eqz v0, :cond_7

    iget-object v4, v0, Ls4/b;->a:LR0/c;

    if-eqz v4, :cond_7

    new-instance v7, Lr4/c;

    const/4 v0, 0x0

    invoke-direct {v7, p0, v0}, Lr4/c;-><init>(Lr4/f;I)V

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v0

    const/16 v2, 0x20

    shr-long v5, v0, v2

    long-to-int v3, v5

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    float-to-int v3, v3

    const-wide v5, 0xffffffffL

    and-long/2addr v0, v5

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    float-to-int v0, v0

    int-to-long v8, v3

    shl-long v1, v8, v2

    int-to-long v8, v0

    and-long/2addr v5, v8

    or-long/2addr v5, v1

    move-object v2, p0

    move-object v3, p1

    invoke-static/range {v2 .. v7}, LP3/u0;->a(Lg1/m;LQ0/d;LR0/c;JLK4/c;)V

    :cond_7
    return-void
.end method
