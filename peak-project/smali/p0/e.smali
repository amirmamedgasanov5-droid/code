.class public final Lp0/e;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Ljava/lang/String;

.field public b:Lr1/N;

.field public c:Lv1/m;

.field public d:I

.field public e:Z

.field public f:I

.field public g:I

.field public h:J

.field public i:Le1/q;

.field public j:Lr1/a;

.field public k:Z

.field public l:J

.field public m:Lp0/b;

.field public n:Lr1/s;

.field public o:LD1/m;

.field public p:J

.field public q:I

.field public r:I

.field public s:J


# direct methods
.method public constructor <init>(Ljava/lang/String;Lr1/N;Lv1/m;IZII)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lp0/e;->a:Ljava/lang/String;

    iput-object p2, p0, Lp0/e;->b:Lr1/N;

    iput-object p3, p0, Lp0/e;->c:Lv1/m;

    iput p4, p0, Lp0/e;->d:I

    iput-boolean p5, p0, Lp0/e;->e:Z

    iput p6, p0, Lp0/e;->f:I

    iput p7, p0, Lp0/e;->g:I

    sget-wide p1, Lp0/a;->a:J

    iput-wide p1, p0, Lp0/e;->h:J

    const/4 p1, 0x0

    int-to-long p2, p1

    const/16 p4, 0x20

    shl-long p4, p2, p4

    const-wide p6, 0xffffffffL

    and-long/2addr p2, p6

    or-long/2addr p2, p4

    iput-wide p2, p0, Lp0/e;->l:J

    invoke-static {p1, p1, p1, p1}, LD1/b;->h(IIII)J

    move-result-wide p1

    iput-wide p1, p0, Lp0/e;->p:J

    const/4 p1, -0x1

    iput p1, p0, Lp0/e;->q:I

    iput p1, p0, Lp0/e;->r:I

    return-void
.end method

.method public static f(Lp0/e;JLD1/m;)J
    .locals 4

    iget-object v0, p0, Lp0/e;->b:Lr1/N;

    iget-object v1, p0, Lp0/e;->m:Lp0/b;

    iget-object v2, p0, Lp0/e;->i:Le1/q;

    invoke-static {v2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v3, p0, Lp0/e;->c:Lv1/m;

    invoke-static {v1, p3, v0, v2, v3}, LP3/f0;->a(Lp0/b;LD1/m;Lr1/N;LD1/c;Lv1/m;)Lp0/b;

    move-result-object p3

    iput-object p3, p0, Lp0/e;->m:Lp0/b;

    iget p0, p0, Lp0/e;->g:I

    invoke-virtual {p3, p0, p1, p2}, Lp0/b;->a(IJ)J

    move-result-wide p0

    return-wide p0
.end method


# virtual methods
.method public final a(ILD1/m;)I
    .locals 12

    iget v0, p0, Lp0/e;->q:I

    iget v1, p0, Lp0/e;->r:I

    if-ne p1, v0, :cond_0

    const/4 v2, -0x1

    if-eq v0, v2, :cond_0

    return v1

    :cond_0
    const v0, 0x7fffffff

    const/4 v1, 0x0

    invoke-static {v1, p1, v1, v0}, LD1/b;->a(IIII)J

    move-result-wide v0

    iget v2, p0, Lp0/e;->g:I

    const/4 v3, 0x1

    if-le v2, v3, :cond_1

    invoke-static {p0, v0, v1, p2}, Lp0/e;->f(Lp0/e;JLD1/m;)J

    move-result-wide v0

    :cond_1
    invoke-virtual {p0, p2}, Lp0/e;->e(LD1/m;)Lr1/s;

    move-result-object p2

    iget-boolean v2, p0, Lp0/e;->e:Z

    iget v4, p0, Lp0/e;->d:I

    invoke-interface {p2}, Lr1/s;->c()F

    move-result v5

    invoke-static {v5, v4, v0, v1, v2}, LP3/e0;->a(FIJZ)J

    move-result-wide v10

    iget-boolean v2, p0, Lp0/e;->e:Z

    iget v4, p0, Lp0/e;->d:I

    iget v5, p0, Lp0/e;->f:I

    if-nez v2, :cond_3

    const/4 v2, 0x2

    invoke-static {v4, v2}, LO3/u;->a(II)Z

    move-result v2

    if-nez v2, :cond_2

    const/4 v2, 0x4

    invoke-static {v4, v2}, LO3/u;->a(II)Z

    move-result v2

    if-nez v2, :cond_2

    const/4 v2, 0x5

    invoke-static {v4, v2}, LO3/u;->a(II)Z

    move-result v2

    if-eqz v2, :cond_3

    :cond_2
    :goto_0
    move v8, v3

    goto :goto_1

    :cond_3
    if-ge v5, v3, :cond_4

    goto :goto_0

    :cond_4
    move v3, v5

    goto :goto_0

    :goto_1
    iget v9, p0, Lp0/e;->d:I

    new-instance v2, Lr1/a;

    move-object v7, p2

    check-cast v7, Lz1/c;

    move-object v6, v2

    invoke-direct/range {v6 .. v11}, Lr1/a;-><init>(Lz1/c;IIJ)V

    invoke-virtual {v2}, Lr1/a;->b()F

    move-result p2

    invoke-static {p2}, Lf0/O;->j(F)I

    move-result p2

    invoke-static {v0, v1}, LD1/a;->i(J)I

    move-result v0

    if-ge p2, v0, :cond_5

    move p2, v0

    :cond_5
    iput p1, p0, Lp0/e;->q:I

    iput p2, p0, Lp0/e;->r:I

    return p2
.end method

.method public final b(JLD1/m;)Z
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    iget-wide v2, v0, Lp0/e;->s:J

    const/4 v4, 0x2

    shl-long/2addr v2, v4

    const-wide/16 v5, 0x3

    or-long/2addr v2, v5

    iput-wide v2, v0, Lp0/e;->s:J

    iget v2, v0, Lp0/e;->g:I

    const/4 v3, 0x1

    if-le v2, v3, :cond_0

    invoke-static/range {p0 .. p3}, Lp0/e;->f(Lp0/e;JLD1/m;)J

    move-result-wide v5

    goto :goto_0

    :cond_0
    move-wide/from16 v5, p1

    :goto_0
    iget-object v2, v0, Lp0/e;->j:Lr1/a;

    const/4 v7, 0x3

    const/4 v8, 0x0

    const-wide v9, 0xffffffffL

    const/16 v11, 0x20

    if-nez v2, :cond_1

    goto/16 :goto_3

    :cond_1
    iget-object v12, v0, Lp0/e;->n:Lr1/s;

    if-nez v12, :cond_2

    goto/16 :goto_3

    :cond_2
    invoke-interface {v12}, Lr1/s;->b()Z

    move-result v12

    if-eqz v12, :cond_3

    goto/16 :goto_3

    :cond_3
    iget-object v12, v0, Lp0/e;->o:LD1/m;

    if-eq v1, v12, :cond_4

    goto/16 :goto_3

    :cond_4
    iget-wide v12, v0, Lp0/e;->p:J

    invoke-static {v5, v6, v12, v13}, LD1/a;->b(JJ)Z

    move-result v12

    if-eqz v12, :cond_5

    goto :goto_1

    :cond_5
    invoke-static {v5, v6}, LD1/a;->h(J)I

    move-result v12

    iget-wide v13, v0, Lp0/e;->p:J

    invoke-static {v13, v14}, LD1/a;->h(J)I

    move-result v13

    if-eq v12, v13, :cond_6

    goto/16 :goto_3

    :cond_6
    invoke-static {v5, v6}, LD1/a;->j(J)I

    move-result v12

    iget-wide v13, v0, Lp0/e;->p:J

    invoke-static {v13, v14}, LD1/a;->j(J)I

    move-result v13

    if-eq v12, v13, :cond_7

    goto :goto_3

    :cond_7
    invoke-static {v5, v6}, LD1/a;->g(J)I

    move-result v12

    int-to-float v12, v12

    invoke-virtual {v2}, Lr1/a;->b()F

    move-result v13

    cmpg-float v12, v12, v13

    if-ltz v12, :cond_c

    iget-object v2, v2, Lr1/a;->d:Ls1/j;

    iget-boolean v2, v2, Ls1/j;->e:Z

    if-eqz v2, :cond_8

    goto :goto_3

    :cond_8
    :goto_1
    iget-wide v1, v0, Lp0/e;->p:J

    invoke-static {v5, v6, v1, v2}, LD1/a;->b(JJ)Z

    move-result v1

    if-nez v1, :cond_b

    iget-object v1, v0, Lp0/e;->j:Lr1/a;

    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v2, v1, Lr1/a;->a:Lz1/c;

    iget-object v2, v2, Lz1/c;->Q:Ls1/e;

    invoke-virtual {v2}, Ls1/e;->c()F

    move-result v2

    invoke-virtual {v1}, Lr1/a;->d()F

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v2}, Lf0/O;->j(F)I

    move-result v2

    invoke-virtual {v1}, Lr1/a;->b()F

    move-result v4

    invoke-static {v4}, Lf0/O;->j(F)I

    move-result v4

    int-to-long v12, v2

    shl-long/2addr v12, v11

    int-to-long v14, v4

    and-long/2addr v14, v9

    or-long/2addr v12, v14

    invoke-static {v5, v6, v12, v13}, LD1/b;->d(JJ)J

    move-result-wide v12

    iput-wide v12, v0, Lp0/e;->l:J

    iget v2, v0, Lp0/e;->d:I

    invoke-static {v2, v7}, LO3/u;->a(II)Z

    move-result v2

    if-nez v2, :cond_9

    shr-long v14, v12, v11

    long-to-int v2, v14

    int-to-float v2, v2

    invoke-virtual {v1}, Lr1/a;->d()F

    move-result v4

    cmpg-float v2, v2, v4

    if-ltz v2, :cond_a

    and-long/2addr v9, v12

    long-to-int v2, v9

    int-to-float v2, v2

    invoke-virtual {v1}, Lr1/a;->b()F

    move-result v1

    cmpg-float v1, v2, v1

    if-gez v1, :cond_9

    goto :goto_2

    :cond_9
    move v3, v8

    :cond_a
    :goto_2
    iput-boolean v3, v0, Lp0/e;->k:Z

    iput-wide v5, v0, Lp0/e;->p:J

    :cond_b
    return v8

    :cond_c
    :goto_3
    invoke-virtual {v0, v1}, Lp0/e;->e(LD1/m;)Lr1/s;

    move-result-object v1

    iget-boolean v2, v0, Lp0/e;->e:Z

    iget v12, v0, Lp0/e;->d:I

    invoke-interface {v1}, Lr1/s;->c()F

    move-result v13

    invoke-static {v13, v12, v5, v6, v2}, LP3/e0;->a(FIJZ)J

    move-result-wide v18

    iget-boolean v2, v0, Lp0/e;->e:Z

    iget v12, v0, Lp0/e;->d:I

    iget v13, v0, Lp0/e;->f:I

    if-nez v2, :cond_e

    invoke-static {v12, v4}, LO3/u;->a(II)Z

    move-result v2

    if-nez v2, :cond_d

    const/4 v2, 0x4

    invoke-static {v12, v2}, LO3/u;->a(II)Z

    move-result v2

    if-nez v2, :cond_d

    const/4 v2, 0x5

    invoke-static {v12, v2}, LO3/u;->a(II)Z

    move-result v2

    if-eqz v2, :cond_e

    :cond_d
    move/from16 v16, v3

    goto :goto_4

    :cond_e
    if-ge v13, v3, :cond_f

    move v13, v3

    :cond_f
    move/from16 v16, v13

    :goto_4
    iget v2, v0, Lp0/e;->d:I

    new-instance v4, Lr1/a;

    move-object v15, v1

    check-cast v15, Lz1/c;

    move-object v14, v4

    move/from16 v17, v2

    invoke-direct/range {v14 .. v19}, Lr1/a;-><init>(Lz1/c;IIJ)V

    iput-wide v5, v0, Lp0/e;->p:J

    invoke-virtual {v4}, Lr1/a;->d()F

    move-result v1

    invoke-static {v1}, Lf0/O;->j(F)I

    move-result v1

    invoke-virtual {v4}, Lr1/a;->b()F

    move-result v2

    invoke-static {v2}, Lf0/O;->j(F)I

    move-result v2

    int-to-long v12, v1

    shl-long/2addr v12, v11

    int-to-long v1, v2

    and-long/2addr v1, v9

    or-long/2addr v1, v12

    invoke-static {v5, v6, v1, v2}, LD1/b;->d(JJ)J

    move-result-wide v1

    iput-wide v1, v0, Lp0/e;->l:J

    iget v5, v0, Lp0/e;->d:I

    invoke-static {v5, v7}, LO3/u;->a(II)Z

    move-result v5

    if-nez v5, :cond_11

    shr-long v5, v1, v11

    long-to-int v5, v5

    int-to-float v5, v5

    invoke-virtual {v4}, Lr1/a;->d()F

    move-result v6

    cmpg-float v5, v5, v6

    if-ltz v5, :cond_10

    and-long/2addr v1, v9

    long-to-int v1, v1

    int-to-float v1, v1

    invoke-virtual {v4}, Lr1/a;->b()F

    move-result v2

    cmpg-float v1, v1, v2

    if-gez v1, :cond_11

    :cond_10
    move v8, v3

    :cond_11
    iput-boolean v8, v0, Lp0/e;->k:Z

    iput-object v4, v0, Lp0/e;->j:Lr1/a;

    return v3
.end method

.method public final c()V
    .locals 7

    const/4 v0, 0x0

    iput-object v0, p0, Lp0/e;->j:Lr1/a;

    iput-object v0, p0, Lp0/e;->n:Lr1/s;

    iput-object v0, p0, Lp0/e;->o:LD1/m;

    const/4 v0, -0x1

    iput v0, p0, Lp0/e;->q:I

    iput v0, p0, Lp0/e;->r:I

    const/4 v0, 0x0

    invoke-static {v0, v0, v0, v0}, LD1/b;->h(IIII)J

    move-result-wide v1

    iput-wide v1, p0, Lp0/e;->p:J

    int-to-long v1, v0

    const/16 v3, 0x20

    shl-long v3, v1, v3

    const-wide v5, 0xffffffffL

    and-long/2addr v1, v5

    or-long/2addr v1, v3

    iput-wide v1, p0, Lp0/e;->l:J

    iput-boolean v0, p0, Lp0/e;->k:Z

    return-void
.end method

.method public final d(Le1/q;)V
    .locals 5

    iget-object v0, p0, Lp0/e;->i:Le1/q;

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

    iput-object p1, p0, Lp0/e;->i:Le1/q;

    iput-wide v1, p0, Lp0/e;->h:J

    return-void

    :cond_1
    if-eqz p1, :cond_2

    iget-wide v3, p0, Lp0/e;->h:J

    cmp-long v0, v3, v1

    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    iput-object p1, p0, Lp0/e;->i:Le1/q;

    iput-wide v1, p0, Lp0/e;->h:J

    iget-wide v0, p0, Lp0/e;->s:J

    const/4 p1, 0x2

    shl-long/2addr v0, p1

    const-wide/16 v2, 0x1

    or-long/2addr v0, v2

    iput-wide v0, p0, Lp0/e;->s:J

    invoke-virtual {p0}, Lp0/e;->c()V

    :goto_1
    return-void
.end method

.method public final e(LD1/m;)Lr1/s;
    .locals 9

    iget-object v0, p0, Lp0/e;->n:Lr1/s;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lp0/e;->o:LD1/m;

    if-ne p1, v1, :cond_0

    invoke-interface {v0}, Lr1/s;->b()Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    iput-object p1, p0, Lp0/e;->o:LD1/m;

    iget-object v3, p0, Lp0/e;->a:Ljava/lang/String;

    iget-object v0, p0, Lp0/e;->b:Lr1/N;

    invoke-static {v0, p1}, Lr1/D;->k(Lr1/N;LD1/m;)Lr1/N;

    move-result-object v4

    sget-object v6, Ly4/s;->I:Ly4/s;

    iget-object v8, p0, Lp0/e;->i:Le1/q;

    invoke-static {v8}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v7, p0, Lp0/e;->c:Lv1/m;

    new-instance v0, Lz1/c;

    move-object v2, v0

    move-object v5, v6

    invoke-direct/range {v2 .. v8}, Lz1/c;-><init>(Ljava/lang/String;Lr1/N;Ljava/util/List;Ljava/util/List;Lv1/m;LD1/c;)V

    :cond_1
    iput-object v0, p0, Lp0/e;->n:Lr1/s;

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ParagraphLayoutCache(paragraph="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lp0/e;->j:Lr1/a;

    if-eqz v1, :cond_0

    const-string v1, "<paragraph>"

    goto :goto_0

    :cond_0
    const-string v1, "null"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", lastDensity="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lp0/e;->h:J

    invoke-static {v1, v2}, Lp0/a;->b(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", history="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lp0/e;->s:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", constraints=$)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
