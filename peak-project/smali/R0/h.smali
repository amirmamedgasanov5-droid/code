.class public final LR0/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LR0/e;


# instance fields
.field public A:I

.field public final b:LO0/t;

.field public final c:LQ0/b;

.field public final d:Landroid/graphics/RenderNode;

.field public e:J

.field public f:Landroid/graphics/Paint;

.field public g:Landroid/graphics/Matrix;

.field public h:Z

.field public i:F

.field public j:I

.field public k:LO0/n;

.field public l:F

.field public m:F

.field public n:F

.field public o:F

.field public p:F

.field public q:J

.field public r:J

.field public s:F

.field public t:F

.field public u:F

.field public v:F

.field public w:Z

.field public x:Z

.field public y:Z

.field public z:LG0/a;


# direct methods
.method public constructor <init>()V
    .locals 4

    new-instance v0, LO0/t;

    invoke-direct {v0}, LO0/t;-><init>()V

    new-instance v1, LQ0/b;

    invoke-direct {v1}, LQ0/b;-><init>()V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, LR0/h;->b:LO0/t;

    iput-object v1, p0, LR0/h;->c:LQ0/b;

    invoke-static {}, LR0/g;->c()Landroid/graphics/RenderNode;

    move-result-object v0

    iput-object v0, p0, LR0/h;->d:Landroid/graphics/RenderNode;

    const-wide/16 v1, 0x0

    iput-wide v1, p0, LR0/h;->e:J

    invoke-static {v0}, LR0/g;->j(Landroid/graphics/RenderNode;)V

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, LR0/h;->Q(Landroid/graphics/RenderNode;I)V

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, LR0/h;->i:F

    const/4 v2, 0x3

    iput v2, p0, LR0/h;->j:I

    iput v0, p0, LR0/h;->l:F

    iput v0, p0, LR0/h;->m:F

    sget-wide v2, LO0/u;->b:J

    iput-wide v2, p0, LR0/h;->q:J

    iput-wide v2, p0, LR0/h;->r:J

    const/high16 v0, 0x41000000    # 8.0f

    iput v0, p0, LR0/h;->v:F

    iput v1, p0, LR0/h;->A:I

    return-void
.end method


# virtual methods
.method public final A(IIJ)V
    .locals 4

    iget-object v0, p0, LR0/h;->d:Landroid/graphics/RenderNode;

    const/16 v1, 0x20

    shr-long v1, p3, v1

    long-to-int v1, v1

    add-int/2addr v1, p1

    const-wide v2, 0xffffffffL

    and-long/2addr v2, p3

    long-to-int v2, v2

    add-int/2addr v2, p2

    invoke-static {v0, p1, p2, v1, v2}, LR0/g;->n(Landroid/graphics/RenderNode;IIII)V

    invoke-static {p3, p4}, LO3/C;->a(J)J

    move-result-wide p1

    iput-wide p1, p0, LR0/h;->e:J

    return-void
.end method

.method public final B()F
    .locals 1

    iget v0, p0, LR0/h;->t:F

    return v0
.end method

.method public final C(LD1/c;LD1/m;LR0/c;LG1/e;)V
    .locals 5

    iget-object v0, p0, LR0/h;->c:LQ0/b;

    iget-object v1, p0, LR0/h;->d:Landroid/graphics/RenderNode;

    invoke-static {v1}, LR0/g;->b(Landroid/graphics/RenderNode;)Landroid/graphics/RecordingCanvas;

    move-result-object v1

    :try_start_0
    iget-object v2, p0, LR0/h;->b:LO0/t;

    iget-object v3, v2, LO0/t;->a:LO0/b;

    iget-object v4, v3, LO0/b;->a:Landroid/graphics/Canvas;

    iput-object v1, v3, LO0/b;->a:Landroid/graphics/Canvas;

    iget-object v1, v0, LQ0/b;->J:LB/d;

    invoke-virtual {v1, p1}, LB/d;->D(LD1/c;)V

    invoke-virtual {v1, p2}, LB/d;->F(LD1/m;)V

    iput-object p3, v1, LB/d;->K:Ljava/lang/Object;

    iget-wide p1, p0, LR0/h;->e:J

    invoke-virtual {v1, p1, p2}, LB/d;->G(J)V

    invoke-virtual {v1, v3}, LB/d;->C(LO0/s;)V

    invoke-virtual {p4, v0}, LG1/e;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, v2, LO0/t;->a:LO0/b;

    iput-object v4, p1, LO0/b;->a:Landroid/graphics/Canvas;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p1, p0, LR0/h;->d:Landroid/graphics/RenderNode;

    invoke-static {p1}, LR0/g;->t(Landroid/graphics/RenderNode;)V

    return-void

    :catchall_0
    move-exception p1

    iget-object p2, p0, LR0/h;->d:Landroid/graphics/RenderNode;

    invoke-static {p2}, LR0/g;->t(Landroid/graphics/RenderNode;)V

    throw p1
.end method

.method public final D()J
    .locals 2

    iget-wide v0, p0, LR0/h;->r:J

    return-wide v0
.end method

.method public final E()F
    .locals 1

    iget v0, p0, LR0/h;->p:F

    return v0
.end method

.method public final F()Z
    .locals 1

    iget-object v0, p0, LR0/h;->d:Landroid/graphics/RenderNode;

    invoke-static {v0}, LO0/a;->m(Landroid/graphics/RenderNode;)Z

    move-result v0

    return v0
.end method

.method public final G(Landroid/graphics/Outline;J)V
    .locals 0

    iget-object p2, p0, LR0/h;->d:Landroid/graphics/RenderNode;

    invoke-static {p2, p1}, LO0/a;->j(Landroid/graphics/RenderNode;Landroid/graphics/Outline;)V

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, LR0/h;->h:Z

    invoke-virtual {p0}, LR0/h;->a()V

    return-void
.end method

.method public final H()F
    .locals 1

    iget v0, p0, LR0/h;->v:F

    return v0
.end method

.method public final I()F
    .locals 1

    iget v0, p0, LR0/h;->u:F

    return v0
.end method

.method public final J(J)V
    .locals 4

    const-wide v0, 0x7fffffff7fffffffL

    and-long/2addr v0, p1

    const-wide v2, 0x7fc000007fc00000L    # 2.247117487993712E307

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    iget-object p1, p0, LR0/h;->d:Landroid/graphics/RenderNode;

    invoke-static {p1}, LO0/a;->w(Landroid/graphics/RenderNode;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, LR0/h;->d:Landroid/graphics/RenderNode;

    const/16 v1, 0x20

    shr-long v1, p1, v1

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    invoke-static {v0, v1}, LO0/a;->B(Landroid/graphics/RenderNode;F)V

    iget-object v0, p0, LR0/h;->d:Landroid/graphics/RenderNode;

    const-wide v1, 0xffffffffL

    and-long/2addr p1, v1

    long-to-int p1, p1

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    invoke-static {v0, p1}, LO0/a;->D(Landroid/graphics/RenderNode;F)V

    :goto_0
    return-void
.end method

.method public final K()J
    .locals 2

    iget-wide v0, p0, LR0/h;->q:J

    return-wide v0
.end method

.method public final L(LO0/s;)V
    .locals 1

    invoke-static {p1}, LO0/c;->a(LO0/s;)Landroid/graphics/Canvas;

    move-result-object p1

    iget-object v0, p0, LR0/h;->d:Landroid/graphics/RenderNode;

    invoke-static {p1, v0}, LR0/g;->i(Landroid/graphics/Canvas;Landroid/graphics/RenderNode;)V

    return-void
.end method

.method public final M()V
    .locals 1

    iget-object v0, p0, LR0/h;->d:Landroid/graphics/RenderNode;

    invoke-static {v0}, LO0/a;->g(Landroid/graphics/RenderNode;)V

    return-void
.end method

.method public final N()F
    .locals 1

    iget v0, p0, LR0/h;->n:F

    return v0
.end method

.method public final O()I
    .locals 1

    iget v0, p0, LR0/h;->A:I

    return v0
.end method

.method public final P()F
    .locals 1

    iget v0, p0, LR0/h;->s:F

    return v0
.end method

.method public final Q(Landroid/graphics/RenderNode;I)V
    .locals 1

    const/4 v0, 0x1

    invoke-static {p2, v0}, LO3/C3;->a(II)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p2, p0, LR0/h;->f:Landroid/graphics/Paint;

    invoke-static {p1, p2}, LO0/a;->k(Landroid/graphics/RenderNode;Landroid/graphics/Paint;)V

    invoke-static {p1}, LO0/a;->p(Landroid/graphics/RenderNode;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    invoke-static {p2, v0}, LO3/C3;->a(II)Z

    move-result p2

    if-eqz p2, :cond_1

    iget-object p2, p0, LR0/h;->f:Landroid/graphics/Paint;

    invoke-static {p1, p2}, LO0/a;->r(Landroid/graphics/RenderNode;Landroid/graphics/Paint;)V

    invoke-static {p1}, LO0/a;->t(Landroid/graphics/RenderNode;)V

    goto :goto_0

    :cond_1
    iget-object p2, p0, LR0/h;->f:Landroid/graphics/Paint;

    invoke-static {p1, p2}, LO0/a;->r(Landroid/graphics/RenderNode;Landroid/graphics/Paint;)V

    invoke-static {p1}, LO0/a;->p(Landroid/graphics/RenderNode;)V

    :goto_0
    return-void
.end method

.method public final R()V
    .locals 3

    iget v0, p0, LR0/h;->A:I

    const/4 v1, 0x1

    invoke-static {v0, v1}, LO3/C3;->a(II)Z

    move-result v0

    if-nez v0, :cond_2

    iget v0, p0, LR0/h;->j:I

    const/4 v2, 0x3

    invoke-static {v0, v2}, LO0/q;->p(II)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, LR0/h;->k:LO0/n;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, LR0/h;->z:LG0/a;

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p0, LR0/h;->d:Landroid/graphics/RenderNode;

    iget v1, p0, LR0/h;->A:I

    invoke-virtual {p0, v0, v1}, LR0/h;->Q(Landroid/graphics/RenderNode;I)V

    goto :goto_1

    :cond_2
    :goto_0
    iget-object v0, p0, LR0/h;->d:Landroid/graphics/RenderNode;

    invoke-virtual {p0, v0, v1}, LR0/h;->Q(Landroid/graphics/RenderNode;I)V

    :goto_1
    return-void
.end method

.method public final a()V
    .locals 4

    iget-boolean v0, p0, LR0/h;->w:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    iget-boolean v3, p0, LR0/h;->h:Z

    if-nez v3, :cond_0

    move v3, v2

    goto :goto_0

    :cond_0
    move v3, v1

    :goto_0
    if-eqz v0, :cond_1

    iget-boolean v0, p0, LR0/h;->h:Z

    if-eqz v0, :cond_1

    move v1, v2

    :cond_1
    iget-boolean v0, p0, LR0/h;->x:Z

    if-eq v3, v0, :cond_2

    iput-boolean v3, p0, LR0/h;->x:Z

    iget-object v0, p0, LR0/h;->d:Landroid/graphics/RenderNode;

    invoke-static {v0, v3}, LR0/g;->o(Landroid/graphics/RenderNode;Z)V

    :cond_2
    iget-boolean v0, p0, LR0/h;->y:Z

    if-eq v1, v0, :cond_3

    iput-boolean v1, p0, LR0/h;->y:Z

    iget-object v0, p0, LR0/h;->d:Landroid/graphics/RenderNode;

    invoke-static {v0, v1}, LO0/a;->l(Landroid/graphics/RenderNode;Z)V

    :cond_3
    return-void
.end method

.method public final b(F)V
    .locals 1

    iput p1, p0, LR0/h;->t:F

    iget-object v0, p0, LR0/h;->d:Landroid/graphics/RenderNode;

    invoke-static {v0, p1}, LR0/g;->y(Landroid/graphics/RenderNode;F)V

    return-void
.end method

.method public final c()F
    .locals 1

    iget v0, p0, LR0/h;->i:F

    return v0
.end method

.method public final d(F)V
    .locals 1

    iput p1, p0, LR0/h;->n:F

    iget-object v0, p0, LR0/h;->d:Landroid/graphics/RenderNode;

    invoke-static {v0, p1}, LR0/g;->u(Landroid/graphics/RenderNode;F)V

    return-void
.end method

.method public final e(J)V
    .locals 1

    iput-wide p1, p0, LR0/h;->r:J

    iget-object v0, p0, LR0/h;->d:Landroid/graphics/RenderNode;

    invoke-static {p1, p2}, LO0/q;->J(J)I

    move-result p1

    invoke-static {v0, p1}, LR0/g;->v(Landroid/graphics/RenderNode;I)V

    return-void
.end method

.method public final f(F)V
    .locals 1

    iput p1, p0, LR0/h;->i:F

    iget-object v0, p0, LR0/h;->d:Landroid/graphics/RenderNode;

    invoke-static {v0, p1}, LO0/a;->q(Landroid/graphics/RenderNode;F)V

    return-void
.end method

.method public final g()F
    .locals 1

    iget v0, p0, LR0/h;->l:F

    return v0
.end method

.method public final h(F)V
    .locals 1

    iput p1, p0, LR0/h;->m:F

    iget-object v0, p0, LR0/h;->d:Landroid/graphics/RenderNode;

    invoke-static {v0, p1}, LO0/a;->h(Landroid/graphics/RenderNode;F)V

    return-void
.end method

.method public final i(F)V
    .locals 1

    iput p1, p0, LR0/h;->p:F

    iget-object v0, p0, LR0/h;->d:Landroid/graphics/RenderNode;

    invoke-static {v0, p1}, LO0/a;->x(Landroid/graphics/RenderNode;F)V

    return-void
.end method

.method public final j()I
    .locals 1

    iget v0, p0, LR0/h;->j:I

    return v0
.end method

.method public final k(LO0/n;)V
    .locals 1

    iput-object p1, p0, LR0/h;->k:LO0/n;

    iget-object v0, p0, LR0/h;->f:Landroid/graphics/Paint;

    if-nez v0, :cond_0

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, LR0/h;->f:Landroid/graphics/Paint;

    :cond_0
    if-eqz p1, :cond_1

    iget-object p1, p1, LO0/n;->a:Landroid/graphics/ColorFilter;

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    invoke-virtual {p0}, LR0/h;->R()V

    return-void
.end method

.method public final l(F)V
    .locals 1

    iput p1, p0, LR0/h;->u:F

    iget-object v0, p0, LR0/h;->d:Landroid/graphics/RenderNode;

    invoke-static {v0, p1}, LR0/g;->A(Landroid/graphics/RenderNode;F)V

    return-void
.end method

.method public final m()LO0/n;
    .locals 1

    iget-object v0, p0, LR0/h;->k:LO0/n;

    return-object v0
.end method

.method public final n(F)V
    .locals 1

    iput p1, p0, LR0/h;->o:F

    iget-object v0, p0, LR0/h;->d:Landroid/graphics/RenderNode;

    invoke-static {v0, p1}, LR0/g;->C(Landroid/graphics/RenderNode;F)V

    return-void
.end method

.method public final o(J)V
    .locals 1

    iput-wide p1, p0, LR0/h;->q:J

    iget-object v0, p0, LR0/h;->d:Landroid/graphics/RenderNode;

    invoke-static {p1, p2}, LO0/q;->J(J)I

    move-result p1

    invoke-static {v0, p1}, LR0/g;->l(Landroid/graphics/RenderNode;I)V

    return-void
.end method

.method public final p(F)V
    .locals 1

    iput p1, p0, LR0/h;->v:F

    iget-object v0, p0, LR0/h;->d:Landroid/graphics/RenderNode;

    invoke-static {v0, p1}, LR0/g;->k(Landroid/graphics/RenderNode;F)V

    return-void
.end method

.method public final q(I)V
    .locals 0

    iput p1, p0, LR0/h;->A:I

    invoke-virtual {p0}, LR0/h;->R()V

    return-void
.end method

.method public final r()F
    .locals 1

    iget v0, p0, LR0/h;->m:F

    return v0
.end method

.method public final s(F)V
    .locals 1

    iput p1, p0, LR0/h;->l:F

    iget-object v0, p0, LR0/h;->d:Landroid/graphics/RenderNode;

    invoke-static {v0, p1}, LO0/a;->u(Landroid/graphics/RenderNode;F)V

    return-void
.end method

.method public final t(F)V
    .locals 1

    iput p1, p0, LR0/h;->s:F

    iget-object v0, p0, LR0/h;->d:Landroid/graphics/RenderNode;

    invoke-static {v0, p1}, LO0/a;->z(Landroid/graphics/RenderNode;F)V

    return-void
.end method

.method public final u(I)V
    .locals 1

    iput p1, p0, LR0/h;->j:I

    iget-object v0, p0, LR0/h;->f:Landroid/graphics/Paint;

    if-nez v0, :cond_0

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, LR0/h;->f:Landroid/graphics/Paint;

    :cond_0
    invoke-static {p1}, LO0/q;->E(I)Landroid/graphics/BlendMode;

    move-result-object p1

    invoke-static {v0, p1}, LO0/a;->f(Landroid/graphics/Paint;Landroid/graphics/BlendMode;)V

    invoke-virtual {p0}, LR0/h;->R()V

    return-void
.end method

.method public final v(LG0/a;)V
    .locals 2

    iput-object p1, p0, LR0/h;->z:LG0/a;

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_1

    iget-object v0, p0, LR0/h;->d:Landroid/graphics/RenderNode;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, LG0/a;->a()Landroid/graphics/RenderEffect;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-static {v0, p1}, LJ0/b;->w(Landroid/graphics/RenderNode;Landroid/graphics/RenderEffect;)V

    :cond_1
    return-void
.end method

.method public final w(Z)V
    .locals 0

    iput-boolean p1, p0, LR0/h;->w:Z

    invoke-virtual {p0}, LR0/h;->a()V

    return-void
.end method

.method public final x()Landroid/graphics/Matrix;
    .locals 2

    iget-object v0, p0, LR0/h;->g:Landroid/graphics/Matrix;

    if-nez v0, :cond_0

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, LR0/h;->g:Landroid/graphics/Matrix;

    :cond_0
    iget-object v1, p0, LR0/h;->d:Landroid/graphics/RenderNode;

    invoke-static {v1, v0}, LO0/a;->i(Landroid/graphics/RenderNode;Landroid/graphics/Matrix;)V

    return-object v0
.end method

.method public final y()F
    .locals 1

    iget v0, p0, LR0/h;->o:F

    return v0
.end method

.method public final z()LG0/a;
    .locals 1

    iget-object v0, p0, LR0/h;->z:LG0/a;

    return-object v0
.end method
