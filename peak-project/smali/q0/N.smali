.class public final Lq0/N;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lr1/g;

.field public final b:J

.field public final c:Lr1/J;

.field public final d:LV1/g;

.field public final e:Lq0/f0;

.field public f:J

.field public final g:Lr1/g;

.field public final h:Lw1/u;

.field public final i:Lf0/v0;


# direct methods
.method public constructor <init>(Lw1/u;LV1/g;Lf0/v0;Lq0/f0;)V
    .locals 4

    iget-object v0, p1, Lw1/u;->a:Lr1/g;

    if-eqz p3, :cond_0

    iget-object v1, p3, Lf0/v0;->a:Lr1/J;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iget-wide v2, p1, Lw1/u;->b:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lq0/N;->a:Lr1/g;

    iput-wide v2, p0, Lq0/N;->b:J

    iput-object v1, p0, Lq0/N;->c:Lr1/J;

    iput-object p2, p0, Lq0/N;->d:LV1/g;

    iput-object p4, p0, Lq0/N;->e:Lq0/f0;

    iput-wide v2, p0, Lq0/N;->f:J

    iput-object v0, p0, Lq0/N;->g:Lr1/g;

    iput-object p1, p0, Lq0/N;->h:Lw1/u;

    iput-object p3, p0, Lq0/N;->i:Lf0/v0;

    return-void
.end method


# virtual methods
.method public final a(LK4/c;)Ljava/util/List;
    .locals 5

    const/4 v0, 0x0

    iget-wide v1, p0, Lq0/N;->f:J

    invoke-static {v1, v2}, Lr1/M;->c(J)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1, p0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lw1/g;

    if-eqz p1, :cond_0

    invoke-static {p1}, LP3/v5;->d(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    new-instance p1, Lw1/a;

    const-string v1, ""

    invoke-direct {p1, v0, v1}, Lw1/a;-><init>(ILjava/lang/String;)V

    new-instance v1, Lw1/t;

    iget-wide v2, p0, Lq0/N;->f:J

    invoke-static {v2, v3}, Lr1/M;->f(J)I

    move-result v2

    iget-wide v3, p0, Lq0/N;->f:J

    invoke-static {v3, v4}, Lr1/M;->f(J)I

    move-result v3

    invoke-direct {v1, v2, v3}, Lw1/t;-><init>(II)V

    const/4 v2, 0x2

    new-array v2, v2, [Lw1/g;

    aput-object p1, v2, v0

    const/4 p1, 0x1

    aput-object v1, v2, p1

    invoke-static {v2}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public final b()Ljava/lang/Integer;
    .locals 4

    iget-object v0, p0, Lq0/N;->c:Lr1/J;

    if-eqz v0, :cond_0

    iget-wide v1, p0, Lq0/N;->f:J

    invoke-static {v1, v2}, Lr1/M;->e(J)I

    move-result v1

    iget-object v2, p0, Lq0/N;->d:LV1/g;

    invoke-virtual {v2, v1}, LV1/g;->a(I)I

    iget-object v0, v0, Lr1/J;->b:Lr1/o;

    invoke-virtual {v0, v1}, Lr1/o;->d(I)I

    move-result v1

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v3}, Lr1/o;->c(IZ)I

    move-result v0

    invoke-virtual {v2, v0}, LV1/g;->b(I)I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public final c()Ljava/lang/Integer;
    .locals 4

    iget-object v0, p0, Lq0/N;->c:Lr1/J;

    if-eqz v0, :cond_0

    iget-wide v1, p0, Lq0/N;->f:J

    invoke-static {v1, v2}, Lr1/M;->f(J)I

    move-result v1

    iget-object v2, p0, Lq0/N;->d:LV1/g;

    invoke-virtual {v2, v1}, LV1/g;->a(I)I

    iget-object v3, v0, Lr1/J;->b:Lr1/o;

    invoke-virtual {v3, v1}, Lr1/o;->d(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lr1/J;->g(I)I

    move-result v0

    invoke-virtual {v2, v0}, LV1/g;->b(I)I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public final d()Ljava/lang/Integer;
    .locals 6

    iget-object v0, p0, Lq0/N;->c:Lr1/J;

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lq0/N;->r()I

    move-result v1

    :goto_0
    iget-object v2, p0, Lq0/N;->a:Lr1/g;

    iget-object v3, v2, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lt v1, v3, :cond_0

    iget-object v0, v2, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    goto :goto_2

    :cond_0
    iget-object v2, p0, Lq0/N;->g:Lr1/g;

    iget-object v2, v2, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-le v1, v2, :cond_1

    goto :goto_1

    :cond_1
    move v2, v1

    :goto_1
    invoke-virtual {v0, v2}, Lr1/J;->j(I)J

    move-result-wide v2

    sget v4, Lr1/M;->c:I

    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    long-to-int v2, v2

    if-gt v2, v1, :cond_2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lq0/N;->d:LV1/g;

    invoke-virtual {v0, v2}, LV1/g;->b(I)I

    move v0, v2

    :goto_2
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_3

    :cond_3
    const/4 v0, 0x0

    :goto_3
    return-object v0
.end method

.method public final e()Ljava/lang/Integer;
    .locals 5

    iget-object v0, p0, Lq0/N;->c:Lr1/J;

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lq0/N;->r()I

    move-result v1

    :goto_0
    if-gtz v1, :cond_0

    const/4 v0, 0x0

    goto :goto_2

    :cond_0
    iget-object v2, p0, Lq0/N;->g:Lr1/g;

    iget-object v2, v2, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-le v1, v2, :cond_1

    goto :goto_1

    :cond_1
    move v2, v1

    :goto_1
    invoke-virtual {v0, v2}, Lr1/J;->j(I)J

    move-result-wide v2

    sget v4, Lr1/M;->c:I

    const/16 v4, 0x20

    shr-long/2addr v2, v4

    long-to-int v2, v2

    if-lt v2, v1, :cond_2

    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lq0/N;->d:LV1/g;

    invoke-virtual {v0, v2}, LV1/g;->b(I)I

    move v0, v2

    :goto_2
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_3

    :cond_3
    const/4 v0, 0x0

    :goto_3
    return-object v0
.end method

.method public final f()Z
    .locals 2

    iget-object v0, p0, Lq0/N;->c:Lr1/J;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lq0/N;->r()I

    move-result v1

    invoke-virtual {v0, v1}, Lr1/J;->h(I)LC1/j;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    sget-object v1, LC1/j;->J:LC1/j;

    if-eq v0, v1, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    return v0
.end method

.method public final g(Lr1/J;I)I
    .locals 6

    invoke-virtual {p0}, Lq0/N;->r()I

    move-result v0

    iget-object v1, p0, Lq0/N;->e:Lq0/f0;

    iget-object v2, v1, Lq0/f0;->a:Ljava/lang/Float;

    if-nez v2, :cond_0

    invoke-virtual {p1, v0}, Lr1/J;->c(I)LN0/c;

    move-result-object v2

    iget v2, v2, LN0/c;->a:F

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    iput-object v2, v1, Lq0/f0;->a:Ljava/lang/Float;

    :cond_0
    iget-object v2, p1, Lr1/J;->b:Lr1/o;

    invoke-virtual {v2, v0}, Lr1/o;->d(I)I

    move-result v0

    add-int/2addr v0, p2

    if-gez v0, :cond_1

    const/4 p1, 0x0

    return p1

    :cond_1
    iget-object p2, p1, Lr1/J;->b:Lr1/o;

    iget v2, p2, Lr1/o;->f:I

    if-lt v0, v2, :cond_2

    iget-object p1, p0, Lq0/N;->g:Lr1/g;

    iget-object p1, p1, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    return p1

    :cond_2
    invoke-virtual {p2, v0}, Lr1/o;->b(I)F

    move-result v2

    const/4 v3, 0x1

    int-to-float v4, v3

    sub-float/2addr v2, v4

    iget-object v1, v1, Lq0/f0;->a:Ljava/lang/Float;

    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v4

    invoke-virtual {p0}, Lq0/N;->f()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-virtual {p1, v0}, Lr1/J;->f(I)F

    move-result v5

    cmpl-float v5, v4, v5

    if-gez v5, :cond_4

    :cond_3
    invoke-virtual {p0}, Lq0/N;->f()Z

    move-result v5

    if-nez v5, :cond_5

    invoke-virtual {p1, v0}, Lr1/J;->e(I)F

    move-result p1

    cmpg-float p1, v4, p1

    if-gtz p1, :cond_5

    :cond_4
    invoke-virtual {p2, v0, v3}, Lr1/o;->c(IZ)I

    move-result p1

    return p1

    :cond_5
    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    int-to-long v0, p1

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    int-to-long v2, p1

    const/16 p1, 0x20

    shl-long/2addr v0, p1

    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    or-long/2addr v0, v2

    invoke-virtual {p2, v0, v1}, Lr1/o;->g(J)I

    move-result p1

    iget-object p2, p0, Lq0/N;->d:LV1/g;

    invoke-virtual {p2, p1}, LV1/g;->b(I)I

    return p1
.end method

.method public final h(Lf0/v0;I)I
    .locals 7

    iget-object v0, p1, Lf0/v0;->b:Le1/v;

    if-eqz v0, :cond_1

    iget-object v1, p1, Lf0/v0;->c:Le1/v;

    if-eqz v1, :cond_0

    const/4 v2, 0x1

    invoke-interface {v1, v0, v2}, Le1/v;->g0(Le1/v;Z)LN0/c;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_2

    :cond_1
    sget-object v0, LN0/c;->e:LN0/c;

    :cond_2
    iget-object v1, p0, Lq0/N;->h:Lw1/u;

    iget-wide v1, v1, Lw1/u;->b:J

    sget v3, Lr1/M;->c:I

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    long-to-int v1, v1

    iget-object v2, p0, Lq0/N;->d:LV1/g;

    invoke-virtual {v2, v1}, LV1/g;->a(I)I

    iget-object p1, p1, Lf0/v0;->a:Lr1/J;

    invoke-virtual {p1, v1}, Lr1/J;->c(I)LN0/c;

    move-result-object v1

    invoke-virtual {v0}, LN0/c;->c()J

    move-result-wide v5

    and-long/2addr v5, v3

    long-to-int v0, v5

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    int-to-float p2, p2

    mul-float/2addr v0, p2

    iget p2, v1, LN0/c;->b:F

    add-float/2addr v0, p2

    iget p2, v1, LN0/c;->a:F

    invoke-static {p2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p2

    int-to-long v5, p2

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p2

    int-to-long v0, p2

    const/16 p2, 0x20

    shl-long/2addr v5, p2

    and-long/2addr v0, v3

    or-long/2addr v0, v5

    iget-object p1, p1, Lr1/J;->b:Lr1/o;

    invoke-virtual {p1, v0, v1}, Lr1/o;->g(J)I

    move-result p1

    invoke-virtual {v2, p1}, LV1/g;->b(I)I

    return p1
.end method

.method public final i()V
    .locals 5

    iget-object v0, p0, Lq0/N;->g:Lr1/g;

    iget-object v1, p0, Lq0/N;->e:Lq0/f0;

    const/4 v2, 0x0

    iput-object v2, v1, Lq0/f0;->a:Ljava/lang/Float;

    iget-object v3, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_1

    invoke-virtual {p0}, Lq0/N;->f()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {p0}, Lq0/N;->k()V

    goto :goto_0

    :cond_0
    iput-object v2, v1, Lq0/f0;->a:Ljava/lang/Float;

    iget-object v1, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    iget-wide v1, p0, Lq0/N;->f:J

    sget v3, Lr1/M;->c:I

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    long-to-int v1, v1

    invoke-static {v1, v0}, Lf0/O;->m(ILjava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    invoke-virtual {p0, v0, v0}, Lq0/N;->q(II)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final j()V
    .locals 4

    const/4 v0, 0x0

    iget-object v1, p0, Lq0/N;->e:Lq0/f0;

    iput-object v0, v1, Lq0/f0;->a:Ljava/lang/Float;

    iget-object v0, p0, Lq0/N;->g:Lr1/g;

    iget-object v1, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1

    iget-wide v1, p0, Lq0/N;->f:J

    invoke-static {v1, v2}, Lr1/M;->e(J)I

    move-result v1

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-static {v0, v1}, Lf0/O;->n(Ljava/lang/CharSequence;I)I

    move-result v1

    iget-wide v2, p0, Lq0/N;->f:J

    invoke-static {v2, v3}, Lr1/M;->e(J)I

    move-result v2

    if-ne v1, v2, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-eq v1, v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Lf0/O;->n(Ljava/lang/CharSequence;I)I

    move-result v1

    :cond_0
    invoke-virtual {p0, v1, v1}, Lq0/N;->q(II)V

    :cond_1
    return-void
.end method

.method public final k()V
    .locals 5

    const/4 v0, 0x0

    iget-object v1, p0, Lq0/N;->e:Lq0/f0;

    iput-object v0, v1, Lq0/f0;->a:Ljava/lang/Float;

    iget-object v0, p0, Lq0/N;->g:Lr1/g;

    iget-object v1, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    iget-wide v1, p0, Lq0/N;->f:J

    sget v3, Lr1/M;->c:I

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    long-to-int v1, v1

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-static {v1, v0}, Lf0/O;->p(ILjava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    invoke-virtual {p0, v0, v0}, Lq0/N;->q(II)V

    :cond_0
    return-void
.end method

.method public final l()V
    .locals 4

    const/4 v0, 0x0

    iget-object v1, p0, Lq0/N;->e:Lq0/f0;

    iput-object v0, v1, Lq0/f0;->a:Ljava/lang/Float;

    iget-object v0, p0, Lq0/N;->g:Lr1/g;

    iget-object v1, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1

    iget-wide v1, p0, Lq0/N;->f:J

    invoke-static {v1, v2}, Lr1/M;->f(J)I

    move-result v1

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-static {v0, v1}, Lf0/O;->o(Ljava/lang/CharSequence;I)I

    move-result v1

    iget-wide v2, p0, Lq0/N;->f:J

    invoke-static {v2, v3}, Lr1/M;->f(J)I

    move-result v2

    if-ne v1, v2, :cond_0

    if-eqz v1, :cond_0

    add-int/lit8 v1, v1, -0x1

    invoke-static {v0, v1}, Lf0/O;->o(Ljava/lang/CharSequence;I)I

    move-result v1

    :cond_0
    invoke-virtual {p0, v1, v1}, Lq0/N;->q(II)V

    :cond_1
    return-void
.end method

.method public final m()V
    .locals 5

    iget-object v0, p0, Lq0/N;->g:Lr1/g;

    iget-object v1, p0, Lq0/N;->e:Lq0/f0;

    const/4 v2, 0x0

    iput-object v2, v1, Lq0/f0;->a:Ljava/lang/Float;

    iget-object v3, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_1

    invoke-virtual {p0}, Lq0/N;->f()Z

    move-result v3

    if-eqz v3, :cond_0

    iput-object v2, v1, Lq0/f0;->a:Ljava/lang/Float;

    iget-object v1, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    iget-wide v1, p0, Lq0/N;->f:J

    sget v3, Lr1/M;->c:I

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    long-to-int v1, v1

    invoke-static {v1, v0}, Lf0/O;->m(ILjava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    invoke-virtual {p0, v0, v0}, Lq0/N;->q(II)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lq0/N;->k()V

    :cond_1
    :goto_0
    return-void
.end method

.method public final n()V
    .locals 2

    const/4 v0, 0x0

    iget-object v1, p0, Lq0/N;->e:Lq0/f0;

    iput-object v0, v1, Lq0/f0;->a:Ljava/lang/Float;

    iget-object v0, p0, Lq0/N;->g:Lr1/g;

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    invoke-virtual {p0}, Lq0/N;->b()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p0, v0, v0}, Lq0/N;->q(II)V

    :cond_0
    return-void
.end method

.method public final o()V
    .locals 2

    const/4 v0, 0x0

    iget-object v1, p0, Lq0/N;->e:Lq0/f0;

    iput-object v0, v1, Lq0/f0;->a:Ljava/lang/Float;

    iget-object v0, p0, Lq0/N;->g:Lr1/g;

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    invoke-virtual {p0}, Lq0/N;->c()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p0, v0, v0}, Lq0/N;->q(II)V

    :cond_0
    return-void
.end method

.method public final p()V
    .locals 5

    iget-object v0, p0, Lq0/N;->g:Lr1/g;

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    sget v0, Lr1/M;->c:I

    const/16 v0, 0x20

    iget-wide v1, p0, Lq0/N;->b:J

    shr-long v0, v1, v0

    long-to-int v0, v0

    iget-wide v1, p0, Lq0/N;->f:J

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    long-to-int v1, v1

    invoke-static {v0, v1}, Lr1/D;->b(II)J

    move-result-wide v0

    iput-wide v0, p0, Lq0/N;->f:J

    :cond_0
    return-void
.end method

.method public final q(II)V
    .locals 0

    invoke-static {p1, p2}, Lr1/D;->b(II)J

    move-result-wide p1

    iput-wide p1, p0, Lq0/N;->f:J

    return-void
.end method

.method public final r()I
    .locals 4

    iget-wide v0, p0, Lq0/N;->f:J

    sget v2, Lr1/M;->c:I

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    long-to-int v0, v0

    iget-object v1, p0, Lq0/N;->d:LV1/g;

    invoke-virtual {v1, v0}, LV1/g;->a(I)I

    return v0
.end method
