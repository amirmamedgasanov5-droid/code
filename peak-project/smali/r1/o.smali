.class public final Lr1/o;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LK/d;

.field public final b:I

.field public final c:Z

.field public final d:F

.field public final e:F

.field public final f:I

.field public final g:Ljava/util/ArrayList;

.field public final h:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(LK/d;JII)V
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    iput-object v1, v0, Lr1/o;->a:LK/d;

    move/from16 v2, p4

    iput v2, v0, Lr1/o;->b:I

    invoke-static/range {p2 .. p3}, LD1/a;->j(J)I

    move-result v2

    if-nez v2, :cond_0

    invoke-static/range {p2 .. p3}, LD1/a;->i(J)I

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    const-string v2, "Setting Constraints.minWidth and Constraints.minHeight is not supported, these should be the default zero values instead."

    invoke-static {v2}, Lx1/a;->a(Ljava/lang/String;)V

    :goto_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, v1, LK/d;->M:Ljava/lang/Object;

    check-cast v1, Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v5, 0x0

    move v12, v5

    const/4 v5, 0x0

    const/4 v10, 0x0

    :goto_1
    if-ge v5, v3, :cond_6

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lr1/r;

    iget-object v14, v6, Lr1/r;->a:Lz1/c;

    invoke-static/range {p2 .. p3}, LD1/a;->h(J)I

    move-result v7

    invoke-static/range {p2 .. p3}, LD1/a;->c(J)Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-static/range {p2 .. p3}, LD1/a;->g(J)I

    move-result v8

    move/from16 p4, v5

    float-to-double v4, v12

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-float v4, v4

    float-to-int v4, v4

    sub-int/2addr v8, v4

    if-gez v8, :cond_2

    const/4 v8, 0x0

    goto :goto_2

    :cond_1
    move/from16 p4, v5

    invoke-static/range {p2 .. p3}, LD1/a;->g(J)I

    move-result v8

    :cond_2
    :goto_2
    const/4 v4, 0x5

    invoke-static {v7, v8, v4}, LD1/b;->b(III)J

    move-result-wide v17

    iget v4, v0, Lr1/o;->b:I

    sub-int v15, v4, v10

    new-instance v7, Lr1/a;

    move-object v13, v7

    move/from16 v16, p5

    invoke-direct/range {v13 .. v18}, Lr1/a;-><init>(Lz1/c;IIJ)V

    invoke-virtual {v7}, Lr1/a;->b()F

    move-result v4

    add-float v5, v4, v12

    iget-object v4, v7, Lr1/a;->d:Ls1/j;

    iget v8, v4, Ls1/j;->h:I

    add-int v14, v10, v8

    new-instance v15, Lr1/q;

    iget v8, v6, Lr1/r;->b:I

    iget v9, v6, Lr1/r;->c:I

    move-object v6, v15

    move v11, v14

    move v13, v5

    invoke-direct/range {v6 .. v13}, Lr1/q;-><init>(Lr1/a;IIIIFF)V

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-boolean v4, v4, Ls1/j;->e:Z

    if-nez v4, :cond_5

    iget v4, v0, Lr1/o;->b:I

    if-ne v14, v4, :cond_3

    iget-object v4, v0, Lr1/o;->a:LK/d;

    iget-object v4, v4, LK/d;->M:Ljava/lang/Object;

    check-cast v4, Ljava/util/ArrayList;

    invoke-static {v4}, LP3/v5;->c(Ljava/util/List;)I

    move-result v4

    move/from16 v6, p4

    if-eq v6, v4, :cond_4

    goto :goto_3

    :cond_3
    move/from16 v6, p4

    :cond_4
    add-int/lit8 v4, v6, 0x1

    move v12, v5

    move v10, v14

    move v5, v4

    goto :goto_1

    :cond_5
    :goto_3
    const/4 v1, 0x1

    move v12, v5

    move v10, v14

    goto :goto_4

    :cond_6
    const/4 v1, 0x0

    :goto_4
    iput v12, v0, Lr1/o;->e:F

    iput v10, v0, Lr1/o;->f:I

    iput-boolean v1, v0, Lr1/o;->c:Z

    iput-object v2, v0, Lr1/o;->h:Ljava/util/ArrayList;

    invoke-static/range {p2 .. p3}, LD1/a;->h(J)I

    move-result v1

    int-to-float v1, v1

    iput v1, v0, Lr1/o;->d:F

    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    :goto_5
    const/4 v5, 0x0

    if-ge v4, v3, :cond_9

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lr1/q;

    iget-object v7, v6, Lr1/q;->a:Lr1/a;

    iget-object v7, v7, Lr1/a;->f:Ljava/lang/Object;

    new-instance v8, Ljava/util/ArrayList;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v9

    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v7}, Ljava/util/Collection;->size()I

    move-result v9

    const/4 v10, 0x0

    :goto_6
    if-ge v10, v9, :cond_8

    invoke-interface {v7, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, LN0/c;

    if-eqz v11, :cond_7

    invoke-virtual {v6, v11}, Lr1/q;->a(LN0/c;)LN0/c;

    move-result-object v11

    goto :goto_7

    :cond_7
    move-object v11, v5

    :goto_7
    invoke-virtual {v8, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v10, v10, 0x1

    goto :goto_6

    :cond_8
    invoke-static {v1, v8}, Ly4/q;->m(Ljava/util/ArrayList;Ljava/util/List;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    :cond_9
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    iget-object v3, v0, Lr1/o;->a:LK/d;

    iget-object v3, v3, LK/d;->K:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_b

    iget-object v2, v0, Lr1/o;->a:LK/d;

    iget-object v2, v2, LK/d;->K:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    sub-int/2addr v2, v3

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v2}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v4, 0x0

    :goto_8
    if-ge v4, v2, :cond_a

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    :cond_a
    invoke-static {v1, v3}, Ly4/l;->E(Ljava/util/Collection;Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v1

    :cond_b
    iput-object v1, v0, Lr1/o;->g:Ljava/util/ArrayList;

    return-void
.end method

.method public static j(Lr1/o;LO0/s;JLO0/O;LC1/l;LQ0/c;II)V
    .locals 10

    and-int/lit8 v0, p8, 0x2

    if-eqz v0, :cond_0

    sget-wide v0, LO0/u;->g:J

    move-wide v4, v0

    goto :goto_0

    :cond_0
    move-wide v4, p2

    :goto_0
    and-int/lit8 v0, p8, 0x4

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    move-object v6, v1

    goto :goto_1

    :cond_1
    move-object v6, p4

    :goto_1
    and-int/lit8 v0, p8, 0x8

    if-eqz v0, :cond_2

    move-object v7, v1

    goto :goto_2

    :cond_2
    move-object v7, p5

    :goto_2
    and-int/lit8 v0, p8, 0x10

    if-eqz v0, :cond_3

    move-object v8, v1

    goto :goto_3

    :cond_3
    move-object/from16 v8, p6

    :goto_3
    and-int/lit8 v0, p8, 0x20

    if-eqz v0, :cond_4

    const/4 v0, 0x3

    move v9, v0

    goto :goto_4

    :cond_4
    move/from16 v9, p7

    :goto_4
    move-object v2, p0

    move-object v3, p1

    invoke-virtual/range {v2 .. v9}, Lr1/o;->i(LO0/s;JLO0/O;LC1/l;LQ0/c;I)V

    return-void
.end method


# virtual methods
.method public final a(J[F)V
    .locals 8

    invoke-static {p1, p2}, Lr1/M;->f(J)I

    move-result v0

    invoke-virtual {p0, v0}, Lr1/o;->l(I)V

    invoke-static {p1, p2}, Lr1/M;->e(J)I

    move-result v0

    invoke-virtual {p0, v0}, Lr1/o;->m(I)V

    new-instance v5, Lkotlin/jvm/internal/s;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, v5, Lkotlin/jvm/internal/s;->I:I

    new-instance v6, Lkotlin/jvm/internal/r;

    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    iget-object v0, p0, Lr1/o;->h:Ljava/util/ArrayList;

    new-instance v7, LT/y;

    move-object v1, v7

    move-wide v2, p1

    move-object v4, p3

    invoke-direct/range {v1 .. v6}, LT/y;-><init>(J[FLkotlin/jvm/internal/s;Lkotlin/jvm/internal/r;)V

    invoke-static {v0, p1, p2, v7}, Lr1/D;->i(Ljava/util/ArrayList;JLK4/c;)V

    return-void
.end method

.method public final b(I)F
    .locals 3

    invoke-virtual {p0, p1}, Lr1/o;->n(I)V

    iget-object v0, p0, Lr1/o;->h:Ljava/util/ArrayList;

    invoke-static {p1, v0}, Lr1/D;->g(ILjava/util/List;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr1/q;

    iget-object v1, v0, Lr1/q;->a:Lr1/a;

    iget v2, v0, Lr1/q;->d:I

    sub-int/2addr p1, v2

    iget-object v1, v1, Lr1/a;->d:Ls1/j;

    invoke-virtual {v1, p1}, Ls1/j;->e(I)F

    move-result p1

    iget v0, v0, Lr1/q;->f:F

    add-float/2addr p1, v0

    return p1
.end method

.method public final c(IZ)I
    .locals 4

    invoke-virtual {p0, p1}, Lr1/o;->n(I)V

    iget-object v0, p0, Lr1/o;->h:Ljava/util/ArrayList;

    invoke-static {p1, v0}, Lr1/D;->g(ILjava/util/List;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr1/q;

    iget-object v1, v0, Lr1/q;->a:Lr1/a;

    iget v2, v0, Lr1/q;->d:I

    sub-int/2addr p1, v2

    iget-object v1, v1, Lr1/a;->d:Ls1/j;

    if-eqz p2, :cond_1

    iget-object p2, v1, Ls1/j;->g:Landroid/text/Layout;

    sget-object v2, Ls1/k;->a:Ls1/i;

    invoke-virtual {p2, p1}, Landroid/text/Layout;->getEllipsisCount(I)I

    move-result v2

    if-lez v2, :cond_0

    iget-object v2, v1, Ls1/j;->b:Landroid/text/TextUtils$TruncateAt;

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    if-ne v2, v3, :cond_0

    invoke-virtual {p2, p1}, Landroid/text/Layout;->getLineStart(I)I

    move-result v1

    invoke-virtual {p2, p1}, Landroid/text/Layout;->getEllipsisStart(I)I

    move-result p1

    add-int/2addr p1, v1

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ls1/j;->c()LK/d;

    move-result-object p2

    iget-object v1, p2, LK/d;->I:Ljava/lang/Object;

    check-cast v1, Landroid/text/Layout;

    invoke-virtual {v1, p1}, Landroid/text/Layout;->getLineEnd(I)I

    move-result v2

    invoke-virtual {v1, p1}, Landroid/text/Layout;->getLineStart(I)I

    move-result p1

    invoke-virtual {p2, v2, p1}, LK/d;->n(II)I

    move-result p1

    goto :goto_0

    :cond_1
    invoke-virtual {v1, p1}, Ls1/j;->f(I)I

    move-result p1

    :goto_0
    iget p2, v0, Lr1/q;->b:I

    add-int/2addr p1, p2

    return p1
.end method

.method public final d(I)I
    .locals 2

    iget-object v0, p0, Lr1/o;->a:LK/d;

    iget-object v0, v0, LK/d;->J:Ljava/lang/Object;

    check-cast v0, Lr1/g;

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    iget-object v1, p0, Lr1/o;->h:Ljava/util/ArrayList;

    if-lt p1, v0, :cond_0

    invoke-static {v1}, LP3/v5;->c(Ljava/util/List;)I

    move-result v0

    goto :goto_0

    :cond_0
    if-gez p1, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    invoke-static {p1, v1}, Lr1/D;->f(ILjava/util/List;)I

    move-result v0

    :goto_0
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr1/q;

    iget-object v1, v0, Lr1/q;->a:Lr1/a;

    invoke-virtual {v0, p1}, Lr1/q;->d(I)I

    move-result p1

    iget-object v1, v1, Lr1/a;->d:Ls1/j;

    iget-object v1, v1, Ls1/j;->g:Landroid/text/Layout;

    invoke-virtual {v1, p1}, Landroid/text/Layout;->getLineForOffset(I)I

    move-result p1

    iget v0, v0, Lr1/q;->d:I

    add-int/2addr p1, v0

    return p1
.end method

.method public final e(F)I
    .locals 3

    iget-object v0, p0, Lr1/o;->h:Ljava/util/ArrayList;

    invoke-static {v0, p1}, Lr1/D;->h(Ljava/util/ArrayList;F)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr1/q;

    iget v1, v0, Lr1/q;->c:I

    iget v2, v0, Lr1/q;->b:I

    sub-int/2addr v1, v2

    iget v2, v0, Lr1/q;->d:I

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    iget v1, v0, Lr1/q;->f:F

    sub-float/2addr p1, v1

    iget-object v0, v0, Lr1/q;->a:Lr1/a;

    float-to-int p1, p1

    iget-object v0, v0, Lr1/a;->d:Ls1/j;

    iget v1, v0, Ls1/j;->i:I

    sub-int/2addr p1, v1

    iget-object v0, v0, Ls1/j;->g:Landroid/text/Layout;

    invoke-virtual {v0, p1}, Landroid/text/Layout;->getLineForVertical(I)I

    move-result p1

    add-int/2addr v2, p1

    :goto_0
    return v2
.end method

.method public final f(I)F
    .locals 3

    invoke-virtual {p0, p1}, Lr1/o;->n(I)V

    iget-object v0, p0, Lr1/o;->h:Ljava/util/ArrayList;

    invoke-static {p1, v0}, Lr1/D;->g(ILjava/util/List;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr1/q;

    iget-object v1, v0, Lr1/q;->a:Lr1/a;

    iget v2, v0, Lr1/q;->d:I

    sub-int/2addr p1, v2

    iget-object v1, v1, Lr1/a;->d:Ls1/j;

    invoke-virtual {v1, p1}, Ls1/j;->g(I)F

    move-result p1

    iget v0, v0, Lr1/q;->f:F

    add-float/2addr p1, v0

    return p1
.end method

.method public final g(J)I
    .locals 8

    iget-object v0, p0, Lr1/o;->h:Ljava/util/ArrayList;

    const-wide v1, 0xffffffffL

    and-long v3, p1, v1

    long-to-int v3, v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    invoke-static {v0, v4}, Lr1/D;->h(Ljava/util/ArrayList;F)I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr1/q;

    iget v4, v0, Lr1/q;->c:I

    iget v5, v0, Lr1/q;->b:I

    sub-int/2addr v4, v5

    if-nez v4, :cond_0

    goto :goto_0

    :cond_0
    const/16 v4, 0x20

    shr-long/2addr p1, v4

    long-to-int p1, p1

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p2

    iget v3, v0, Lr1/q;->f:F

    sub-float/2addr p2, v3

    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    int-to-long v6, p1

    invoke-static {p2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    int-to-long p1, p1

    shl-long/2addr v6, v4

    and-long/2addr p1, v1

    or-long/2addr p1, v6

    iget-object v0, v0, Lr1/q;->a:Lr1/a;

    and-long/2addr v1, p1

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    float-to-int v1, v1

    iget-object v0, v0, Lr1/a;->d:Ls1/j;

    iget v2, v0, Ls1/j;->i:I

    sub-int/2addr v1, v2

    iget-object v2, v0, Ls1/j;->g:Landroid/text/Layout;

    invoke-virtual {v2, v1}, Landroid/text/Layout;->getLineForVertical(I)I

    move-result v1

    shr-long/2addr p1, v4

    long-to-int p1, p1

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    const/4 p2, -0x1

    int-to-float p2, p2

    invoke-virtual {v0, v1}, Ls1/j;->b(I)F

    move-result v0

    mul-float/2addr v0, p2

    add-float/2addr v0, p1

    invoke-virtual {v2, v1, v0}, Landroid/text/Layout;->getOffsetForHorizontal(IF)I

    move-result p1

    add-int/2addr v5, p1

    :goto_0
    return v5
.end method

.method public final h(LN0/c;ILD/c;)J
    .locals 11

    iget-object v0, p0, Lr1/o;->h:Ljava/util/ArrayList;

    iget v1, p1, LN0/c;->b:F

    invoke-static {v0, v1}, Lr1/D;->h(Ljava/util/ArrayList;F)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lr1/q;

    iget v2, v2, Lr1/q;->g:F

    iget v3, p1, LN0/c;->d:F

    cmpl-float v2, v2, v3

    const/4 v4, 0x1

    if-gez v2, :cond_5

    invoke-static {v0}, LP3/v5;->c(Ljava/util/List;)I

    move-result v2

    if-ne v1, v2, :cond_0

    goto :goto_2

    :cond_0
    invoke-static {v0, v3}, Lr1/D;->h(Ljava/util/ArrayList;F)I

    move-result v2

    sget-wide v5, Lr1/M;->b:J

    :goto_0
    sget-wide v7, Lr1/M;->b:J

    invoke-static {v5, v6, v7, v8}, Lr1/M;->b(JJ)Z

    move-result v3

    if-eqz v3, :cond_1

    if-gt v1, v2, :cond_1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lr1/q;

    iget-object v5, v3, Lr1/q;->a:Lr1/a;

    invoke-virtual {v3, p1}, Lr1/q;->c(LN0/c;)LN0/c;

    move-result-object v6

    invoke-virtual {v5, v6, p2, p3}, Lr1/a;->c(LN0/c;ILD/c;)J

    move-result-wide v5

    invoke-virtual {v3, v5, v6, v4}, Lr1/q;->b(JZ)J

    move-result-wide v5

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    invoke-static {v5, v6, v7, v8}, Lr1/M;->b(JJ)Z

    move-result v3

    if-eqz v3, :cond_2

    return-wide v7

    :cond_2
    :goto_1
    sget-wide v9, Lr1/M;->b:J

    invoke-static {v7, v8, v9, v10}, Lr1/M;->b(JJ)Z

    move-result v3

    if-eqz v3, :cond_3

    if-gt v1, v2, :cond_3

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lr1/q;

    iget-object v7, v3, Lr1/q;->a:Lr1/a;

    invoke-virtual {v3, p1}, Lr1/q;->c(LN0/c;)LN0/c;

    move-result-object v8

    invoke-virtual {v7, v8, p2, p3}, Lr1/a;->c(LN0/c;ILD/c;)J

    move-result-wide v7

    invoke-virtual {v3, v7, v8, v4}, Lr1/q;->b(JZ)J

    move-result-wide v7

    add-int/lit8 v2, v2, -0x1

    goto :goto_1

    :cond_3
    invoke-static {v7, v8, v9, v10}, Lr1/M;->b(JJ)Z

    move-result p1

    if-eqz p1, :cond_4

    return-wide v5

    :cond_4
    const/16 p1, 0x20

    shr-long p1, v5, p1

    long-to-int p1, p1

    const-wide p2, 0xffffffffL

    and-long/2addr p2, v7

    long-to-int p2, p2

    invoke-static {p1, p2}, Lr1/D;->b(II)J

    move-result-wide p1

    return-wide p1

    :cond_5
    :goto_2
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr1/q;

    iget-object v1, v0, Lr1/q;->a:Lr1/a;

    invoke-virtual {v0, p1}, Lr1/q;->c(LN0/c;)LN0/c;

    move-result-object p1

    invoke-virtual {v1, p1, p2, p3}, Lr1/a;->c(LN0/c;ILD/c;)J

    move-result-wide p1

    invoke-virtual {v0, p1, p2, v4}, Lr1/q;->b(JZ)J

    move-result-wide p1

    return-wide p1
.end method

.method public final i(LO0/s;JLO0/O;LC1/l;LQ0/c;I)V
    .locals 13

    invoke-interface {p1}, LO0/s;->g()V

    move-object v0, p0

    iget-object v1, v0, Lr1/o;->h:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lr1/q;

    iget-object v5, v4, Lr1/q;->a:Lr1/a;

    move-object v6, p1

    move-wide v7, p2

    move-object/from16 v9, p4

    move-object/from16 v10, p5

    move-object/from16 v11, p6

    move/from16 v12, p7

    invoke-virtual/range {v5 .. v12}, Lr1/a;->f(LO0/s;JLO0/O;LC1/l;LQ0/c;I)V

    iget-object v4, v4, Lr1/q;->a:Lr1/a;

    invoke-virtual {v4}, Lr1/a;->b()F

    move-result v4

    const/4 v5, 0x0

    move-object v6, p1

    invoke-interface {p1, v5, v4}, LO0/s;->q(FF)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    move-object v6, p1

    invoke-interface {p1}, LO0/s;->b()V

    return-void
.end method

.method public final k(LO0/s;LO0/q;FLO0/O;LC1/l;LQ0/c;I)V
    .locals 16

    move-object/from16 v0, p2

    invoke-interface/range {p1 .. p1}, LO0/s;->g()V

    move-object/from16 v1, p0

    iget-object v2, v1, Lr1/o;->h:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x1

    if-gt v3, v4, :cond_1

    invoke-static/range {p0 .. p7}, Lz1/j;->a(Lr1/o;LO0/s;LO0/q;FLO0/O;LC1/l;LQ0/c;I)V

    :cond_0
    :goto_0
    move-object/from16 v9, p1

    goto/16 :goto_3

    :cond_1
    instance-of v3, v0, LO0/S;

    if-eqz v3, :cond_2

    invoke-static/range {p0 .. p7}, Lz1/j;->a(Lr1/o;LO0/s;LO0/q;FLO0/O;LC1/l;LQ0/c;I)V

    goto :goto_0

    :cond_2
    instance-of v3, v0, LO0/N;

    if-eqz v3, :cond_4

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    move v6, v4

    move v7, v5

    move v8, v7

    :goto_1
    if-ge v6, v3, :cond_3

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lr1/q;

    iget-object v10, v9, Lr1/q;->a:Lr1/a;

    invoke-virtual {v10}, Lr1/a;->b()F

    move-result v10

    add-float/2addr v8, v10

    iget-object v9, v9, Lr1/q;->a:Lr1/a;

    invoke-virtual {v9}, Lr1/a;->d()F

    move-result v9

    invoke-static {v7, v9}, Ljava/lang/Math;->max(FF)F

    move-result v7

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_3
    check-cast v0, LO0/N;

    invoke-static {v7}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    int-to-long v6, v3

    invoke-static {v8}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    int-to-long v8, v3

    const/16 v3, 0x20

    shl-long/2addr v6, v3

    const-wide v10, 0xffffffffL

    and-long/2addr v8, v10

    or-long/2addr v6, v8

    invoke-virtual {v0, v6, v7}, LO0/N;->R(J)Landroid/graphics/Shader;

    move-result-object v0

    new-instance v3, Landroid/graphics/Matrix;

    invoke-direct {v3}, Landroid/graphics/Matrix;-><init>()V

    invoke-virtual {v0, v3}, Landroid/graphics/Shader;->getLocalMatrix(Landroid/graphics/Matrix;)Z

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v6

    :goto_2
    if-ge v4, v6, :cond_0

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lr1/q;

    iget-object v8, v7, Lr1/q;->a:Lr1/a;

    new-instance v10, LO0/r;

    invoke-direct {v10, v0}, LO0/r;-><init>(Landroid/graphics/Shader;)V

    move-object/from16 v9, p1

    move/from16 v11, p3

    move-object/from16 v12, p4

    move-object/from16 v13, p5

    move-object/from16 v14, p6

    move/from16 v15, p7

    invoke-virtual/range {v8 .. v15}, Lr1/a;->g(LO0/s;LO0/q;FLO0/O;LC1/l;LQ0/c;I)V

    iget-object v7, v7, Lr1/q;->a:Lr1/a;

    invoke-virtual {v7}, Lr1/a;->b()F

    move-result v8

    move-object/from16 v9, p1

    invoke-interface {v9, v5, v8}, LO0/s;->q(FF)V

    invoke-virtual {v7}, Lr1/a;->b()F

    move-result v7

    neg-float v7, v7

    invoke-virtual {v3, v5, v7}, Landroid/graphics/Matrix;->setTranslate(FF)V

    invoke-virtual {v0, v3}, Landroid/graphics/Shader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :goto_3
    invoke-interface/range {p1 .. p1}, LO0/s;->b()V

    return-void

    :cond_4
    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0
.end method

.method public final l(I)V
    .locals 3

    const/4 v0, 0x0

    iget-object v1, p0, Lr1/o;->a:LK/d;

    if-ltz p1, :cond_0

    iget-object v2, v1, LK/d;->J:Ljava/lang/Object;

    check-cast v2, Lr1/g;

    iget-object v2, v2, Lr1/g;->J:Ljava/lang/String;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-ge p1, v2, :cond_0

    const/4 v0, 0x1

    :cond_0
    if-nez v0, :cond_1

    const-string v0, "offset("

    const-string v2, ") is out of bounds [0, "

    invoke-static {v0, p1, v2}, Lk/A;->f(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, v1, LK/d;->J:Ljava/lang/Object;

    check-cast v0, Lr1/g;

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v0, 0x29

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lx1/a;->a(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public final m(I)V
    .locals 3

    const/4 v0, 0x0

    iget-object v1, p0, Lr1/o;->a:LK/d;

    if-ltz p1, :cond_0

    iget-object v2, v1, LK/d;->J:Ljava/lang/Object;

    check-cast v2, Lr1/g;

    iget-object v2, v2, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-gt p1, v2, :cond_0

    const/4 v0, 0x1

    :cond_0
    if-nez v0, :cond_1

    const-string v0, "offset("

    const-string v2, ") is out of bounds [0, "

    invoke-static {v0, p1, v2}, Lk/A;->f(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, v1, LK/d;->J:Ljava/lang/Object;

    check-cast v0, Lr1/g;

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v0, 0x5d

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lx1/a;->a(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public final n(I)V
    .locals 3

    const/4 v0, 0x0

    iget v1, p0, Lr1/o;->f:I

    if-ltz p1, :cond_0

    if-ge p1, v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    if-nez v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "lineIndex("

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ") is out of bounds [0, "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 p1, 0x29

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lx1/a;->a(Ljava/lang/String;)V

    :cond_1
    return-void
.end method
