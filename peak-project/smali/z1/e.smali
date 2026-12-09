.class public final Lz1/e;
.super Landroid/text/TextPaint;
.source "SourceFile"


# instance fields
.field public a:LO0/h;

.field public b:LC1/l;

.field public c:I

.field public d:LO0/O;

.field public e:LO0/u;

.field public f:LO0/q;

.field public g:Lv0/E;

.field public h:LN0/e;

.field public i:LQ0/c;


# virtual methods
.method public final a()LO0/h;
    .locals 1

    iget-object v0, p0, Lz1/e;->a:LO0/h;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    new-instance v0, LO0/h;

    invoke-direct {v0, p0}, LO0/h;-><init>(Landroid/graphics/Paint;)V

    iput-object v0, p0, Lz1/e;->a:LO0/h;

    return-object v0
.end method

.method public final b(I)V
    .locals 1

    iget v0, p0, Lz1/e;->c:I

    invoke-static {p1, v0}, LO0/q;->p(II)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lz1/e;->a()LO0/h;

    move-result-object v0

    invoke-virtual {v0, p1}, LO0/h;->d(I)V

    iput p1, p0, Lz1/e;->c:I

    return-void
.end method

.method public final c(LO0/q;JF)V
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_0

    iput-object v0, p0, Lz1/e;->g:Lv0/E;

    iput-object v0, p0, Lz1/e;->f:LO0/q;

    iput-object v0, p0, Lz1/e;->h:LN0/e;

    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_2

    :cond_0
    instance-of v1, p1, LO0/S;

    if-eqz v1, :cond_1

    check-cast p1, LO0/S;

    iget-wide p1, p1, LO0/S;->e:J

    invoke-static {p1, p2, p4}, LO3/t;->a(JF)J

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Lz1/e;->d(J)V

    goto :goto_2

    :cond_1
    instance-of v1, p1, LO0/N;

    if-eqz v1, :cond_7

    iget-object v1, p0, Lz1/e;->f:LO0/q;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    iget-object v1, p0, Lz1/e;->h:LN0/e;

    if-nez v1, :cond_2

    move v1, v2

    goto :goto_0

    :cond_2
    iget-wide v3, v1, LN0/e;->a:J

    invoke-static {v3, v4, p2, p3}, LN0/e;->a(JJ)Z

    move-result v1

    :goto_0
    if-nez v1, :cond_5

    :cond_3
    const-wide v3, 0x7fc000007fc00000L    # 2.247117487993712E307

    cmp-long v1, p2, v3

    if-eqz v1, :cond_4

    const/4 v2, 0x1

    :cond_4
    if-eqz v2, :cond_5

    iput-object p1, p0, Lz1/e;->f:LO0/q;

    new-instance v1, LN0/e;

    invoke-direct {v1, p2, p3}, LN0/e;-><init>(J)V

    iput-object v1, p0, Lz1/e;->h:LN0/e;

    new-instance v1, Lz1/d;

    invoke-direct {v1, p1, p2, p3}, Lz1/d;-><init>(LO0/q;J)V

    invoke-static {v1}, Lv0/b;->m(LK4/a;)Lv0/E;

    move-result-object p1

    iput-object p1, p0, Lz1/e;->g:Lv0/E;

    :cond_5
    invoke-virtual {p0}, Lz1/e;->a()LO0/h;

    move-result-object p1

    iget-object p2, p0, Lz1/e;->g:Lv0/E;

    if-eqz p2, :cond_6

    invoke-virtual {p2}, Lv0/E;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/graphics/Shader;

    goto :goto_1

    :cond_6
    move-object p2, v0

    :goto_1
    invoke-virtual {p1, p2}, LO0/h;->h(Landroid/graphics/Shader;)V

    iput-object v0, p0, Lz1/e;->e:LO0/u;

    invoke-static {p0, p4}, Lz1/j;->b(Landroid/text/TextPaint;F)V

    :goto_2
    return-void

    :cond_7
    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1
.end method

.method public final d(J)V
    .locals 4

    iget-object v0, p0, Lz1/e;->e:LO0/u;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    iget-wide v2, v0, LO0/u;->a:J

    invoke-static {v2, v3, p1, p2}, LO0/u;->c(JJ)Z

    move-result v0

    :goto_0
    if-nez v0, :cond_2

    const-wide/16 v2, 0x10

    cmp-long v0, p1, v2

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    if-eqz v1, :cond_2

    new-instance v0, LO0/u;

    invoke-direct {v0, p1, p2}, LO0/u;-><init>(J)V

    iput-object v0, p0, Lz1/e;->e:LO0/u;

    invoke-static {p1, p2}, LO0/q;->J(J)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setColor(I)V

    const/4 p1, 0x0

    iput-object p1, p0, Lz1/e;->g:Lv0/E;

    iput-object p1, p0, Lz1/e;->f:LO0/q;

    iput-object p1, p0, Lz1/e;->h:LN0/e;

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    :cond_2
    return-void
.end method

.method public final e(LQ0/c;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lz1/e;->i:LQ0/c;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    iput-object p1, p0, Lz1/e;->i:LQ0/c;

    sget-object v0, LQ0/f;->b:LQ0/f;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object p1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    goto :goto_0

    :cond_1
    instance-of v0, p1, LQ0/g;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lz1/e;->a()LO0/h;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, LO0/h;->l(I)V

    invoke-virtual {p0}, Lz1/e;->a()LO0/h;

    move-result-object v0

    check-cast p1, LQ0/g;

    iget v1, p1, LQ0/g;->b:F

    invoke-virtual {v0, v1}, LO0/h;->k(F)V

    invoke-virtual {p0}, Lz1/e;->a()LO0/h;

    move-result-object v0

    iget-object v0, v0, LO0/h;->a:Landroid/graphics/Paint;

    iget v1, p1, LQ0/g;->c:F

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeMiter(F)V

    invoke-virtual {p0}, Lz1/e;->a()LO0/h;

    move-result-object v0

    iget v1, p1, LQ0/g;->e:I

    invoke-virtual {v0, v1}, LO0/h;->j(I)V

    invoke-virtual {p0}, Lz1/e;->a()LO0/h;

    move-result-object v0

    iget p1, p1, LQ0/g;->d:I

    invoke-virtual {v0, p1}, LO0/h;->i(I)V

    invoke-virtual {p0}, Lz1/e;->a()LO0/h;

    move-result-object p1

    iget-object p1, p1, LO0/h;->a:Landroid/graphics/Paint;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    goto :goto_0

    :cond_2
    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :cond_3
    :goto_0
    return-void
.end method

.method public final f(LO0/O;)V
    .locals 5

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lz1/e;->d:LO0/O;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    iput-object p1, p0, Lz1/e;->d:LO0/O;

    sget-object v0, LO0/O;->d:LO0/O;

    invoke-virtual {p1, v0}, LO0/O;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Landroid/graphics/Paint;->clearShadowLayer()V

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lz1/e;->d:LO0/O;

    iget v0, p1, LO0/O;->c:F

    const/4 v1, 0x0

    cmpg-float v1, v0, v1

    if-nez v1, :cond_2

    const/4 v0, 0x1

    :cond_2
    iget-wide v1, p1, LO0/O;->b:J

    const/16 p1, 0x20

    shr-long/2addr v1, p1

    long-to-int p1, v1

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    iget-object v1, p0, Lz1/e;->d:LO0/O;

    iget-wide v1, v1, LO0/O;->b:J

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    iget-object v2, p0, Lz1/e;->d:LO0/O;

    iget-wide v2, v2, LO0/O;->a:J

    invoke-static {v2, v3}, LO0/q;->J(J)I

    move-result v2

    invoke-virtual {p0, v0, p1, v1, v2}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    :cond_3
    :goto_0
    return-void
.end method

.method public final g(LC1/l;)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lz1/e;->b:LC1/l;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    iput-object p1, p0, Lz1/e;->b:LC1/l;

    iget p1, p1, LC1/l;->a:I

    or-int/lit8 v0, p1, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, p1, :cond_1

    move p1, v2

    goto :goto_0

    :cond_1
    move p1, v1

    :goto_0
    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setUnderlineText(Z)V

    iget-object p1, p0, Lz1/e;->b:LC1/l;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p1, LC1/l;->a:I

    or-int/lit8 v0, p1, 0x2

    if-ne v0, p1, :cond_2

    move v1, v2

    :cond_2
    invoke-virtual {p0, v1}, Landroid/graphics/Paint;->setStrikeThruText(Z)V

    :cond_3
    return-void
.end method
