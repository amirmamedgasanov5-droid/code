.class public final Lp0/d;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Lr1/g;

.field public b:Lv1/m;

.field public c:I

.field public d:Z

.field public e:I

.field public f:I

.field public g:Ljava/util/List;

.field public h:Lp0/b;

.field public i:J

.field public j:LD1/c;

.field public k:Lr1/N;

.field public l:LK/d;

.field public m:LD1/m;

.field public n:Lr1/J;

.field public o:I

.field public p:I

.field public q:J


# direct methods
.method public constructor <init>(Lr1/g;Lr1/N;Lv1/m;IZIILjava/util/List;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lp0/d;->a:Lr1/g;

    iput-object p3, p0, Lp0/d;->b:Lv1/m;

    iput p4, p0, Lp0/d;->c:I

    iput-boolean p5, p0, Lp0/d;->d:Z

    iput p6, p0, Lp0/d;->e:I

    iput p7, p0, Lp0/d;->f:I

    iput-object p8, p0, Lp0/d;->g:Ljava/util/List;

    sget-wide p3, Lp0/a;->a:J

    iput-wide p3, p0, Lp0/d;->i:J

    iput-object p2, p0, Lp0/d;->k:Lr1/N;

    const/4 p1, -0x1

    iput p1, p0, Lp0/d;->o:I

    iput p1, p0, Lp0/d;->p:I

    return-void
.end method


# virtual methods
.method public final a(ILD1/m;)I
    .locals 6

    iget v0, p0, Lp0/d;->o:I

    iget v1, p0, Lp0/d;->p:I

    if-ne p1, v0, :cond_0

    const/4 v2, -0x1

    if-eq v0, v2, :cond_0

    return v1

    :cond_0
    const v0, 0x7fffffff

    const/4 v1, 0x0

    invoke-static {v1, p1, v1, v0}, LD1/b;->a(IIII)J

    move-result-wide v0

    iget v2, p0, Lp0/d;->f:I

    const/4 v3, 0x1

    if-le v2, v3, :cond_1

    iget-object v2, p0, Lp0/d;->h:Lp0/b;

    iget-object v3, p0, Lp0/d;->k:Lr1/N;

    iget-object v4, p0, Lp0/d;->j:LD1/c;

    invoke-static {v4}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v5, p0, Lp0/d;->b:Lv1/m;

    invoke-static {v2, p2, v3, v4, v5}, LP3/f0;->a(Lp0/b;LD1/m;Lr1/N;LD1/c;Lv1/m;)Lp0/b;

    move-result-object v2

    iput-object v2, p0, Lp0/d;->h:Lp0/b;

    iget v3, p0, Lp0/d;->f:I

    invoke-virtual {v2, v3, v0, v1}, Lp0/b;->a(IJ)J

    move-result-wide v0

    :cond_1
    invoke-virtual {p0, v0, v1, p2}, Lp0/d;->b(JLD1/m;)Lr1/o;

    move-result-object p2

    iget p2, p2, Lr1/o;->e:F

    invoke-static {p2}, Lf0/O;->j(F)I

    move-result p2

    invoke-static {v0, v1}, LD1/a;->i(J)I

    move-result v0

    if-ge p2, v0, :cond_2

    move p2, v0

    :cond_2
    iput p1, p0, Lp0/d;->o:I

    iput p2, p0, Lp0/d;->p:I

    return p2
.end method

.method public final b(JLD1/m;)Lr1/o;
    .locals 6

    invoke-virtual {p0, p3}, Lp0/d;->e(LD1/m;)LK/d;

    move-result-object v1

    new-instance p3, Lr1/o;

    iget-boolean v0, p0, Lp0/d;->d:Z

    iget v2, p0, Lp0/d;->c:I

    invoke-virtual {v1}, LK/d;->c()F

    move-result v3

    invoke-static {v3, v2, p1, p2, v0}, LP3/e0;->a(FIJZ)J

    move-result-wide v2

    iget-boolean p1, p0, Lp0/d;->d:Z

    iget p2, p0, Lp0/d;->c:I

    iget v0, p0, Lp0/d;->e:I

    const/4 v4, 0x1

    if-nez p1, :cond_0

    const/4 p1, 0x2

    invoke-static {p2, p1}, LO3/u;->a(II)Z

    move-result p1

    if-nez p1, :cond_2

    const/4 p1, 0x4

    invoke-static {p2, p1}, LO3/u;->a(II)Z

    move-result p1

    if-nez p1, :cond_2

    const/4 p1, 0x5

    invoke-static {p2, p1}, LO3/u;->a(II)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    if-ge v0, v4, :cond_1

    move v0, v4

    :cond_1
    move v4, v0

    :cond_2
    :goto_0
    iget v5, p0, Lp0/d;->c:I

    move-object v0, p3

    invoke-direct/range {v0 .. v5}, Lr1/o;-><init>(LK/d;JII)V

    return-object p3
.end method

.method public final c(JLD1/m;)Z
    .locals 6

    iget-wide v0, p0, Lp0/d;->q:J

    const/4 v2, 0x2

    shl-long/2addr v0, v2

    const-wide/16 v2, 0x3

    or-long/2addr v0, v2

    iput-wide v0, p0, Lp0/d;->q:J

    iget v0, p0, Lp0/d;->f:I

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    iget-object v0, p0, Lp0/d;->h:Lp0/b;

    iget-object v2, p0, Lp0/d;->k:Lr1/N;

    iget-object v3, p0, Lp0/d;->j:LD1/c;

    invoke-static {v3}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v4, p0, Lp0/d;->b:Lv1/m;

    invoke-static {v0, p3, v2, v3, v4}, LP3/f0;->a(Lp0/b;LD1/m;Lr1/N;LD1/c;Lv1/m;)Lp0/b;

    move-result-object v0

    iput-object v0, p0, Lp0/d;->h:Lp0/b;

    iget v2, p0, Lp0/d;->f:I

    invoke-virtual {v0, v2, p1, p2}, Lp0/b;->a(IJ)J

    move-result-wide p1

    :cond_0
    iget-object v0, p0, Lp0/d;->n:Lr1/J;

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    iget-object v2, v0, Lr1/J;->b:Lr1/o;

    iget-object v3, v2, Lr1/o;->a:LK/d;

    invoke-virtual {v3}, LK/d;->b()Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_1

    :cond_2
    iget-object v0, v0, Lr1/J;->a:Lr1/I;

    iget-object v3, v0, Lr1/I;->h:LD1/m;

    if-eq p3, v3, :cond_3

    goto :goto_1

    :cond_3
    iget-wide v3, v0, Lr1/I;->j:J

    invoke-static {p1, p2, v3, v4}, LD1/a;->b(JJ)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_0

    :cond_4
    invoke-static {p1, p2}, LD1/a;->h(J)I

    move-result v0

    invoke-static {v3, v4}, LD1/a;->h(J)I

    move-result v5

    if-eq v0, v5, :cond_5

    goto :goto_1

    :cond_5
    invoke-static {p1, p2}, LD1/a;->j(J)I

    move-result v0

    invoke-static {v3, v4}, LD1/a;->j(J)I

    move-result v3

    if-eq v0, v3, :cond_6

    goto :goto_1

    :cond_6
    invoke-static {p1, p2}, LD1/a;->g(J)I

    move-result v0

    int-to-float v0, v0

    iget v3, v2, Lr1/o;->e:F

    cmpg-float v0, v0, v3

    if-ltz v0, :cond_9

    iget-boolean v0, v2, Lr1/o;->c:Z

    if-eqz v0, :cond_7

    goto :goto_1

    :cond_7
    :goto_0
    iget-object v0, p0, Lp0/d;->n:Lr1/J;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v0, v0, Lr1/J;->a:Lr1/I;

    iget-wide v2, v0, Lr1/I;->j:J

    invoke-static {p1, p2, v2, v3}, LD1/a;->b(JJ)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p1, 0x0

    return p1

    :cond_8
    iget-object v0, p0, Lp0/d;->n:Lr1/J;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v0, v0, Lr1/J;->b:Lr1/o;

    invoke-virtual {p0, p3, p1, p2, v0}, Lp0/d;->f(LD1/m;JLr1/o;)Lr1/J;

    move-result-object p1

    iput-object p1, p0, Lp0/d;->n:Lr1/J;

    return v1

    :cond_9
    :goto_1
    invoke-virtual {p0, p1, p2, p3}, Lp0/d;->b(JLD1/m;)Lr1/o;

    move-result-object v0

    invoke-virtual {p0, p3, p1, p2, v0}, Lp0/d;->f(LD1/m;JLr1/o;)Lr1/J;

    move-result-object p1

    iput-object p1, p0, Lp0/d;->n:Lr1/J;

    return v1
.end method

.method public final d(LD1/c;)V
    .locals 5

    iget-object v0, p0, Lp0/d;->j:LD1/c;

    if-eqz p1, :cond_0

    sget v1, Lp0/a;->b:I

    invoke-interface {p1}, LD1/c;->j()F

    move-result v1

    invoke-interface {p1}, LD1/c;->L()F

    move-result v2

    invoke-static {v1, v2}, Lp0/a;->a(FF)J

    move-result-wide v1

    goto :goto_0

    :cond_0
    sget-wide v1, Lp0/a;->a:J

    :goto_0
    if-nez v0, :cond_1

    iput-object p1, p0, Lp0/d;->j:LD1/c;

    iput-wide v1, p0, Lp0/d;->i:J

    return-void

    :cond_1
    if-eqz p1, :cond_2

    iget-wide v3, p0, Lp0/d;->i:J

    cmp-long v0, v3, v1

    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    iput-object p1, p0, Lp0/d;->j:LD1/c;

    iput-wide v1, p0, Lp0/d;->i:J

    iget-wide v0, p0, Lp0/d;->q:J

    const/4 p1, 0x2

    shl-long/2addr v0, p1

    const-wide/16 v2, 0x1

    or-long/2addr v0, v2

    iput-wide v0, p0, Lp0/d;->q:J

    const/4 p1, 0x0

    iput-object p1, p0, Lp0/d;->l:LK/d;

    iput-object p1, p0, Lp0/d;->n:Lr1/J;

    const/4 p1, -0x1

    iput p1, p0, Lp0/d;->p:I

    iput p1, p0, Lp0/d;->o:I

    :goto_1
    return-void
.end method

.method public final e(LD1/m;)LK/d;
    .locals 8

    iget-object v0, p0, Lp0/d;->l:LK/d;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lp0/d;->m:LD1/m;

    if-ne p1, v1, :cond_0

    invoke-virtual {v0}, LK/d;->b()Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_0
    iput-object p1, p0, Lp0/d;->m:LD1/m;

    iget-object v3, p0, Lp0/d;->a:Lr1/g;

    iget-object v0, p0, Lp0/d;->k:Lr1/N;

    invoke-static {v0, p1}, Lr1/D;->k(Lr1/N;LD1/m;)Lr1/N;

    move-result-object v4

    iget-object v6, p0, Lp0/d;->j:LD1/c;

    invoke-static {v6}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v7, p0, Lp0/d;->b:Lv1/m;

    iget-object p1, p0, Lp0/d;->g:Ljava/util/List;

    if-nez p1, :cond_1

    sget-object p1, Ly4/s;->I:Ly4/s;

    :cond_1
    move-object v5, p1

    new-instance v0, LK/d;

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, LK/d;-><init>(Lr1/g;Lr1/N;Ljava/util/List;LD1/c;Lv1/m;)V

    :cond_2
    iput-object v0, p0, Lp0/d;->l:LK/d;

    return-object v0
.end method

.method public final f(LD1/m;JLr1/o;)Lr1/J;
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p4

    iget-object v2, v1, Lr1/o;->a:LK/d;

    invoke-virtual {v2}, LK/d;->c()F

    move-result v2

    iget v3, v1, Lr1/o;->d:F

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    new-instance v3, Lr1/J;

    new-instance v14, Lr1/I;

    iget-object v5, v0, Lp0/d;->a:Lr1/g;

    iget-object v6, v0, Lp0/d;->k:Lr1/N;

    iget-object v4, v0, Lp0/d;->g:Ljava/util/List;

    if-nez v4, :cond_0

    sget-object v4, Ly4/s;->I:Ly4/s;

    :cond_0
    move-object v7, v4

    iget v8, v0, Lp0/d;->e:I

    iget-boolean v9, v0, Lp0/d;->d:Z

    iget v10, v0, Lp0/d;->c:I

    iget-object v11, v0, Lp0/d;->j:LD1/c;

    invoke-static {v11}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v13, v0, Lp0/d;->b:Lv1/m;

    move-object v4, v14

    move-object/from16 v12, p1

    move-object v0, v14

    move-wide/from16 v14, p2

    invoke-direct/range {v4 .. v15}, Lr1/I;-><init>(Lr1/g;Lr1/N;Ljava/util/List;IZILD1/c;LD1/m;Lv1/m;J)V

    invoke-static {v2}, Lf0/O;->j(F)I

    move-result v2

    iget v4, v1, Lr1/o;->e:F

    invoke-static {v4}, Lf0/O;->j(F)I

    move-result v4

    int-to-long v5, v2

    const/16 v2, 0x20

    shl-long/2addr v5, v2

    int-to-long v7, v4

    const-wide v9, 0xffffffffL

    and-long/2addr v7, v9

    or-long v4, v5, v7

    move-wide/from16 v6, p2

    invoke-static {v6, v7, v4, v5}, LD1/b;->d(JJ)J

    move-result-wide v4

    invoke-direct {v3, v0, v1, v4, v5}, Lr1/J;-><init>(Lr1/I;Lr1/o;J)V

    return-object v3
.end method

.method public final toString()Ljava/lang/String;
    .locals 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MultiParagraphLayoutCache(textLayoutResult="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lp0/d;->n:Lr1/J;

    const-string v2, "null"

    if-eqz v1, :cond_0

    const-string v1, "<TextLayoutResult>"

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", lastDensity="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, p0, Lp0/d;->i:J

    invoke-static {v3, v4}, Lp0/a;->b(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", history="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, p0, Lp0/d;->q:J

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", constraints="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lp0/d;->n:Lr1/J;

    if-eqz v1, :cond_1

    iget-object v1, v1, Lr1/J;->a:Lr1/I;

    if-eqz v1, :cond_1

    new-instance v2, LD1/a;

    iget-wide v3, v1, Lr1/I;->j:J

    invoke-direct {v2, v3, v4}, LD1/a;-><init>(J)V

    :cond_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
