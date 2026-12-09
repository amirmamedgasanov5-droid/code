.class public abstract Lr1/D;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lo0/p;

.field public static final b:Lo0/p;

.field public static final c:Lo0/p;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lr1/x;

    const/16 v1, 0x9

    invoke-direct {v0, v1}, Lr1/x;-><init>(I)V

    new-instance v1, Lr1/y;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Lr1/y;-><init>(I)V

    new-instance v2, Lo0/p;

    const/4 v3, 0x3

    invoke-direct {v2, v0, v3, v1}, Lo0/p;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    sput-object v2, Lr1/D;->a:Lo0/p;

    new-instance v0, Lr1/x;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Lr1/x;-><init>(I)V

    new-instance v1, Lr1/y;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Lr1/y;-><init>(I)V

    new-instance v2, Lo0/p;

    const/4 v3, 0x3

    invoke-direct {v2, v0, v3, v1}, Lo0/p;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    sput-object v2, Lr1/D;->b:Lo0/p;

    new-instance v0, Lr1/x;

    const/16 v1, 0xb

    invoke-direct {v0, v1}, Lr1/x;-><init>(I)V

    new-instance v1, Lr1/y;

    const/4 v2, 0x3

    invoke-direct {v1, v2}, Lr1/y;-><init>(I)V

    new-instance v2, Lo0/p;

    const/4 v3, 0x3

    invoke-direct {v2, v0, v3, v1}, Lo0/p;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    sput-object v2, Lr1/D;->c:Lo0/p;

    return-void
.end method

.method public static a(Ljava/lang/String;Lr1/N;JLD1/c;Lv1/m;Ly4/s;II)Lr1/a;
    .locals 12

    and-int/lit8 v0, p8, 0x20

    sget-object v5, Ly4/s;->I:Ly4/s;

    if-eqz v0, :cond_0

    move-object v4, v5

    goto :goto_0

    :cond_0
    move-object/from16 v4, p6

    :goto_0
    new-instance v0, Lr1/a;

    new-instance v8, Lz1/c;

    move-object v1, v8

    move-object v2, p0

    move-object v3, p1

    move-object/from16 v6, p5

    move-object/from16 v7, p4

    invoke-direct/range {v1 .. v7}, Lz1/c;-><init>(Ljava/lang/String;Lr1/N;Ljava/util/List;Ljava/util/List;Lv1/m;LD1/c;)V

    const/4 v9, 0x1

    move-object v6, v0

    move-object v7, v8

    move/from16 v8, p7

    move-wide v10, p2

    invoke-direct/range {v6 .. v11}, Lr1/a;-><init>(Lz1/c;IIJ)V

    return-object v0
.end method

.method public static final b(II)J
    .locals 4

    if-ltz p0, :cond_0

    if-ltz p1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "start and end cannot be negative. [start: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", end: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x5d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lx1/a;->a(Ljava/lang/String;)V

    :goto_0
    int-to-long v0, p0

    const/16 p0, 0x20

    shl-long/2addr v0, p0

    int-to-long p0, p1

    const-wide v2, 0xffffffffL

    and-long/2addr p0, v2

    or-long/2addr p0, v0

    sget v0, Lr1/M;->c:I

    return-wide p0
.end method

.method public static final c(LC/f;Lr1/J;)V
    .locals 8

    invoke-virtual {p1}, Lr1/J;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p1, Lr1/J;->a:Lr1/I;

    iget v0, v0, Lr1/I;->f:I

    const/4 v1, 0x3

    invoke-static {v0, v1}, LO3/u;->a(II)Z

    move-result v0

    if-nez v0, :cond_0

    iget-wide v0, p1, Lr1/J;->c:J

    const/16 p1, 0x20

    shr-long v2, v0, p1

    long-to-int p1, v2

    int-to-float v5, p1

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    long-to-int p1, v0

    int-to-float v6, p1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v7, 0x1

    move-object v2, p0

    invoke-virtual/range {v2 .. v7}, LC/f;->l(FFFFI)V

    :cond_0
    return-void
.end method

.method public static final d(IJ)J
    .locals 5

    sget v0, Lr1/M;->c:I

    const/16 v0, 0x20

    shr-long v0, p1, v0

    long-to-int v0, v0

    const/4 v1, 0x0

    if-gez v0, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    move v2, v0

    :goto_0
    if-le v2, p0, :cond_1

    move v2, p0

    :cond_1
    const-wide v3, 0xffffffffL

    and-long/2addr v3, p1

    long-to-int v3, v3

    if-gez v3, :cond_2

    goto :goto_1

    :cond_2
    move v1, v3

    :goto_1
    if-le v1, p0, :cond_3

    goto :goto_2

    :cond_3
    move p0, v1

    :goto_2
    if-ne v2, v0, :cond_5

    if-eq p0, v3, :cond_4

    goto :goto_3

    :cond_4
    return-wide p1

    :cond_5
    :goto_3
    invoke-static {v2, p0}, Lr1/D;->b(II)J

    move-result-wide p0

    return-wide p0
.end method

.method public static e(LQ0/d;Lr1/J;JJI)V
    .locals 17

    move-object/from16 v0, p1

    and-int/lit8 v1, p6, 0x2

    if-eqz v1, :cond_0

    sget-wide v1, LO0/u;->g:J

    goto :goto_0

    :cond_0
    move-wide/from16 v1, p2

    :goto_0
    iget-object v3, v0, Lr1/J;->a:Lr1/I;

    iget-object v4, v3, Lr1/I;->b:Lr1/N;

    iget-object v4, v4, Lr1/N;->a:Lr1/E;

    iget-object v9, v4, Lr1/E;->n:LO0/O;

    iget-object v10, v4, Lr1/E;->m:LC1/l;

    iget-object v11, v4, Lr1/E;->o:LQ0/c;

    invoke-interface/range {p0 .. p0}, LQ0/d;->B0()LB/d;

    move-result-object v4

    invoke-virtual {v4}, LB/d;->s()J

    move-result-wide v13

    invoke-virtual {v4}, LB/d;->j()LO0/s;

    move-result-object v5

    invoke-interface {v5}, LO0/s;->g()V

    :try_start_0
    iget-object v5, v4, LB/d;->J:Ljava/lang/Object;

    check-cast v5, LC/f;

    const/16 v6, 0x20

    shr-long v6, p4, v6

    long-to-int v6, v6

    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    const-wide v7, 0xffffffffL

    and-long v7, p4, v7

    long-to-int v7, v7

    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    invoke-virtual {v5, v6, v7}, LC/f;->x(FF)V

    invoke-static {v5, v0}, Lr1/D;->c(LC/f;Lr1/J;)V

    iget-object v5, v3, Lr1/I;->b:Lr1/N;

    iget-object v5, v5, Lr1/N;->a:Lr1/E;

    iget-object v5, v5, Lr1/E;->a:LC1/o;

    invoke-interface {v5}, LC1/o;->d()LO0/q;

    move-result-object v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v5, v0, Lr1/J;->b:Lr1/o;

    const/high16 v0, 0x7fc00000    # Float.NaN

    const/4 v12, 0x3

    iget-object v3, v3, Lr1/I;->b:Lr1/N;

    const-wide/16 v15, 0x10

    if-eqz v7, :cond_2

    cmp-long v6, v1, v15

    if-nez v6, :cond_2

    :try_start_1
    invoke-interface/range {p0 .. p0}, LQ0/d;->B0()LB/d;

    move-result-object v1

    invoke-virtual {v1}, LB/d;->j()LO0/s;

    move-result-object v6

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_1

    :goto_1
    move v8, v0

    goto :goto_2

    :cond_1
    iget-object v0, v3, Lr1/N;->a:Lr1/E;

    iget-object v0, v0, Lr1/E;->a:LC1/o;

    invoke-interface {v0}, LC1/o;->c()F

    move-result v0

    goto :goto_1

    :goto_2
    invoke-virtual/range {v5 .. v12}, Lr1/o;->k(LO0/s;LO0/q;FLO0/O;LC1/l;LQ0/c;I)V

    goto :goto_4

    :catchall_0
    move-exception v0

    goto :goto_5

    :cond_2
    invoke-interface/range {p0 .. p0}, LQ0/d;->B0()LB/d;

    move-result-object v6

    invoke-virtual {v6}, LB/d;->j()LO0/s;

    move-result-object v6

    cmp-long v7, v1, v15

    if-eqz v7, :cond_3

    goto :goto_3

    :cond_3
    invoke-virtual {v3}, Lr1/N;->b()J

    move-result-wide v1

    :goto_3
    invoke-static {v1, v2, v0}, LO3/t;->a(JF)J

    move-result-wide v7

    invoke-virtual/range {v5 .. v12}, Lr1/o;->i(LO0/s;JLO0/O;LC1/l;LQ0/c;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_4
    invoke-static {v4, v13, v14}, LA/f;->v(LB/d;J)V

    return-void

    :goto_5
    invoke-static {v4, v13, v14}, LA/f;->v(LB/d;J)V

    throw v0
.end method

.method public static final f(ILjava/util/List;)I
    .locals 11

    invoke-static {p1}, Ly4/l;->x(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr1/q;

    iget v0, v0, Lr1/q;->c:I

    invoke-static {p1}, Ly4/l;->x(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lr1/q;

    iget v1, v1, Lr1/q;->c:I

    if-gt p0, v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Index "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " should be less or equal than last line\'s end "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lx1/a;->a(Ljava/lang/String;)V

    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    const/4 v2, 0x0

    move v3, v2

    :goto_1
    if-gt v3, v0, :cond_4

    add-int v4, v3, v0

    ushr-int/2addr v4, v1

    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lr1/q;

    iget v6, v5, Lr1/q;->b:I

    if-le v6, p0, :cond_1

    move v5, v1

    goto :goto_2

    :cond_1
    iget v5, v5, Lr1/q;->c:I

    if-gt v5, p0, :cond_2

    const/4 v5, -0x1

    goto :goto_2

    :cond_2
    move v5, v2

    :goto_2
    if-gez v5, :cond_3

    add-int/lit8 v3, v4, 0x1

    goto :goto_1

    :cond_3
    if-lez v5, :cond_5

    add-int/lit8 v0, v4, -0x1

    goto :goto_1

    :cond_4
    add-int/2addr v3, v1

    neg-int v4, v3

    :cond_5
    if-ltz v4, :cond_6

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v0

    if-ge v4, v0, :cond_6

    goto :goto_3

    :cond_6
    const-string v0, "Found paragraph index "

    const-string v1, " should be in range [0, "

    invoke-static {v0, v4, v1}, Lk/A;->f(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ").\nDebug info: index="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ", paragraphs=["

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v9, Lf0/i0;

    const/16 p0, 0x8

    invoke-direct {v9, p0}, Lf0/i0;-><init>(I)V

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v6, 0x0

    const/16 v10, 0x1f

    move-object v5, p1

    invoke-static/range {v5 .. v10}, LF1/a;->a(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;LK4/c;I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x5d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lx1/a;->a(Ljava/lang/String;)V

    :goto_3
    return v4
.end method

.method public static final g(ILjava/util/List;)I
    .locals 7

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-gt v3, v0, :cond_3

    add-int v4, v3, v0

    ushr-int/2addr v4, v1

    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lr1/q;

    iget v6, v5, Lr1/q;->d:I

    if-le v6, p0, :cond_0

    move v5, v1

    goto :goto_1

    :cond_0
    iget v5, v5, Lr1/q;->e:I

    if-gt v5, p0, :cond_1

    const/4 v5, -0x1

    goto :goto_1

    :cond_1
    move v5, v2

    :goto_1
    if-gez v5, :cond_2

    add-int/lit8 v3, v4, 0x1

    goto :goto_0

    :cond_2
    if-lez v5, :cond_4

    add-int/lit8 v0, v4, -0x1

    goto :goto_0

    :cond_3
    add-int/2addr v3, v1

    neg-int v4, v3

    :cond_4
    return v4
.end method

.method public static final h(Ljava/util/ArrayList;F)I
    .locals 7

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    const/4 v1, 0x0

    if-gtz v0, :cond_0

    return v1

    :cond_0
    invoke-static {p0}, Ly4/l;->x(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr1/q;

    iget v0, v0, Lr1/q;->g:F

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_1

    invoke-static {p0}, LP3/v5;->c(Ljava/util/List;)I

    move-result p0

    return p0

    :cond_1
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x1

    sub-int/2addr v0, v2

    move v3, v1

    :goto_0
    if-gt v3, v0, :cond_5

    add-int v4, v3, v0

    ushr-int/2addr v4, v2

    invoke-virtual {p0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lr1/q;

    iget v6, v5, Lr1/q;->f:F

    cmpl-float v6, v6, p1

    if-lez v6, :cond_2

    move v5, v2

    goto :goto_1

    :cond_2
    iget v5, v5, Lr1/q;->g:F

    cmpg-float v5, v5, p1

    if-gtz v5, :cond_3

    const/4 v5, -0x1

    goto :goto_1

    :cond_3
    move v5, v1

    :goto_1
    if-gez v5, :cond_4

    add-int/lit8 v3, v4, 0x1

    goto :goto_0

    :cond_4
    if-lez v5, :cond_6

    add-int/lit8 v0, v4, -0x1

    goto :goto_0

    :cond_5
    add-int/2addr v3, v2

    neg-int v4, v3

    :cond_6
    return v4
.end method

.method public static final i(Ljava/util/ArrayList;JLK4/c;)V
    .locals 5

    invoke-static {p1, p2}, Lr1/M;->f(J)I

    move-result v0

    invoke-static {v0, p0}, Lr1/D;->f(ILjava/util/List;)I

    move-result v0

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    :goto_0
    if-ge v0, v1, :cond_1

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lr1/q;

    iget v3, v2, Lr1/q;->b:I

    invoke-static {p1, p2}, Lr1/M;->e(J)I

    move-result v4

    if-ge v3, v4, :cond_1

    iget v3, v2, Lr1/q;->b:I

    iget v4, v2, Lr1/q;->c:I

    if-eq v3, v4, :cond_0

    invoke-interface {p3, v2}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static final j(ILv0/r;II)Lr1/L;
    .locals 6

    const/4 v0, 0x1

    and-int/2addr p3, v0

    if-eqz p3, :cond_0

    const/16 p0, 0x8

    :cond_0
    sget-object p3, Lh1/n0;->k:Lv0/U0;

    invoke-virtual {p1, p3}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lv1/m;

    sget-object v1, Lh1/n0;->h:Lv0/U0;

    invoke-virtual {p1, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LD1/c;

    sget-object v2, Lh1/n0;->n:Lv0/U0;

    invoke-virtual {p1, v2}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LD1/m;

    invoke-virtual {p1, p3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {p1, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    or-int/2addr v3, v4

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    invoke-virtual {p1, v4}, Lv0/r;->d(I)Z

    move-result v4

    or-int/2addr v3, v4

    and-int/lit8 v4, p2, 0xe

    xor-int/lit8 v4, v4, 0x6

    const/4 v5, 0x4

    if-le v4, v5, :cond_1

    invoke-virtual {p1, p0}, Lv0/r;->d(I)Z

    move-result v4

    if-nez v4, :cond_3

    :cond_1
    and-int/lit8 p2, p2, 0x6

    if-ne p2, v5, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :cond_3
    :goto_0
    or-int p2, v3, v0

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-nez p2, :cond_4

    sget-object p2, Lv0/n;->a:Lv0/U;

    if-ne v0, p2, :cond_5

    :cond_4
    new-instance v0, Lr1/L;

    invoke-direct {v0, p3, v1, v2, p0}, Lr1/L;-><init>(Lv1/m;LD1/c;LD1/m;I)V

    invoke-virtual {p1, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5
    check-cast v0, Lr1/L;

    return-object v0
.end method

.method public static final k(Lr1/N;LD1/m;)Lr1/N;
    .locals 28

    move-object/from16 v0, p0

    new-instance v1, Lr1/N;

    iget-object v2, v0, Lr1/N;->a:Lr1/E;

    sget-object v3, Lr1/F;->d:LC1/o;

    iget-object v3, v2, Lr1/E;->a:LC1/o;

    sget-object v4, LC1/n;->a:LC1/n;

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    :goto_0
    move-object v5, v3

    goto :goto_1

    :cond_0
    sget-object v3, Lr1/F;->d:LC1/o;

    goto :goto_0

    :goto_1
    sget-object v3, LD1/o;->b:[LD1/p;

    iget-wide v3, v2, Lr1/E;->b:J

    const-wide v23, 0xff00000000L

    and-long v6, v3, v23

    const-wide/16 v25, 0x0

    cmp-long v6, v6, v25

    if-nez v6, :cond_1

    sget-wide v3, Lr1/F;->a:J

    :cond_1
    move-wide v6, v3

    iget-object v3, v2, Lr1/E;->c:Lv1/y;

    if-nez v3, :cond_2

    sget-object v3, Lv1/y;->M:Lv1/y;

    :cond_2
    move-object v8, v3

    iget-object v3, v2, Lr1/E;->d:Lv1/u;

    if-eqz v3, :cond_3

    iget v3, v3, Lv1/u;->a:I

    goto :goto_2

    :cond_3
    const/4 v3, 0x0

    :goto_2
    new-instance v9, Lv1/u;

    invoke-direct {v9, v3}, Lv1/u;-><init>(I)V

    iget-object v3, v2, Lr1/E;->e:Lv1/v;

    if-eqz v3, :cond_4

    iget v3, v3, Lv1/v;->a:I

    goto :goto_3

    :cond_4
    const v3, 0xffff

    :goto_3
    new-instance v10, Lv1/v;

    invoke-direct {v10, v3}, Lv1/v;-><init>(I)V

    iget-object v3, v2, Lr1/E;->f:Lv1/n;

    if-nez v3, :cond_5

    sget-object v3, Lv1/n;->I:Lv1/k;

    :cond_5
    move-object v11, v3

    iget-object v3, v2, Lr1/E;->g:Ljava/lang/String;

    if-nez v3, :cond_6

    const-string v3, ""

    :cond_6
    move-object v12, v3

    iget-wide v3, v2, Lr1/E;->h:J

    and-long v13, v3, v23

    cmp-long v13, v13, v25

    if-nez v13, :cond_7

    sget-wide v3, Lr1/F;->b:J

    :cond_7
    move-wide v13, v3

    iget-object v3, v2, Lr1/E;->i:LC1/a;

    if-eqz v3, :cond_8

    iget v3, v3, LC1/a;->a:F

    goto :goto_4

    :cond_8
    const/4 v3, 0x0

    :goto_4
    new-instance v15, LC1/a;

    invoke-direct {v15, v3}, LC1/a;-><init>(F)V

    iget-object v3, v2, Lr1/E;->j:LC1/p;

    if-nez v3, :cond_9

    sget-object v3, LC1/p;->c:LC1/p;

    :cond_9
    move-object/from16 v16, v3

    iget-object v3, v2, Lr1/E;->k:Ly1/b;

    if-nez v3, :cond_a

    sget-object v3, Ly1/b;->K:Ly1/b;

    sget-object v3, Ly1/c;->a:LB/d;

    invoke-virtual {v3}, LB/d;->l()Ly1/b;

    move-result-object v3

    :cond_a
    move-object/from16 v17, v3

    const-wide/16 v3, 0x10

    move-object/from16 v27, v1

    iget-wide v0, v2, Lr1/E;->l:J

    cmp-long v3, v0, v3

    if-eqz v3, :cond_b

    :goto_5
    move-wide/from16 v18, v0

    goto :goto_6

    :cond_b
    sget-wide v0, Lr1/F;->c:J

    goto :goto_5

    :goto_6
    iget-object v0, v2, Lr1/E;->m:LC1/l;

    if-nez v0, :cond_c

    sget-object v0, LC1/l;->b:LC1/l;

    :cond_c
    move-object/from16 v20, v0

    iget-object v0, v2, Lr1/E;->n:LO0/O;

    if-nez v0, :cond_d

    sget-object v0, LO0/O;->d:LO0/O;

    :cond_d
    move-object/from16 v21, v0

    iget-object v0, v2, Lr1/E;->o:LQ0/c;

    if-nez v0, :cond_e

    sget-object v0, LQ0/f;->b:LQ0/f;

    :cond_e
    move-object/from16 v22, v0

    new-instance v0, Lr1/E;

    move-object v4, v0

    invoke-direct/range {v4 .. v22}, Lr1/E;-><init>(LC1/o;JLv1/y;Lv1/u;Lv1/v;Lv1/n;Ljava/lang/String;JLC1/a;LC1/p;Ly1/b;JLC1/l;LO0/O;LQ0/c;)V

    sget v1, Lr1/u;->b:I

    new-instance v1, Lr1/t;

    move-object/from16 v13, p0

    iget-object v2, v13, Lr1/N;->b:Lr1/t;

    iget v3, v2, Lr1/t;->a:I

    const/high16 v4, -0x80000000

    invoke-static {v3, v4}, LC1/k;->b(II)Z

    move-result v3

    const/4 v5, 0x5

    if-eqz v3, :cond_f

    move v3, v5

    goto :goto_7

    :cond_f
    iget v3, v2, Lr1/t;->a:I

    :goto_7
    const/4 v6, 0x3

    iget v7, v2, Lr1/t;->b:I

    invoke-static {v7, v6}, LC1/m;->a(II)Z

    move-result v6

    const/4 v8, 0x1

    if-eqz v6, :cond_12

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Enum;->ordinal()I

    move-result v6

    if-eqz v6, :cond_11

    if-ne v6, v8, :cond_10

    goto :goto_8

    :cond_10
    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :cond_11
    const/4 v5, 0x4

    goto :goto_8

    :cond_12
    invoke-static {v7, v4}, LC1/m;->a(II)Z

    move-result v5

    if-eqz v5, :cond_15

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Enum;->ordinal()I

    move-result v5

    if-eqz v5, :cond_14

    if-ne v5, v8, :cond_13

    const/4 v5, 0x2

    goto :goto_8

    :cond_13
    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :cond_14
    move v5, v8

    goto :goto_8

    :cond_15
    move v5, v7

    :goto_8
    iget-wide v6, v2, Lr1/t;->c:J

    and-long v9, v6, v23

    cmp-long v9, v9, v25

    if-nez v9, :cond_16

    sget-wide v6, Lr1/u;->a:J

    :cond_16
    iget-object v9, v2, Lr1/t;->d:LC1/q;

    if-nez v9, :cond_17

    sget-object v9, LC1/q;->c:LC1/q;

    :cond_17
    iget v10, v2, Lr1/t;->g:I

    if-nez v10, :cond_18

    sget v10, LC1/e;->b:I

    :cond_18
    iget v11, v2, Lr1/t;->h:I

    invoke-static {v11, v4}, LC1/d;->a(II)Z

    move-result v4

    if-eqz v4, :cond_19

    move v11, v8

    :cond_19
    iget-object v4, v2, Lr1/t;->i:LC1/s;

    if-nez v4, :cond_1a

    sget-object v4, LC1/s;->c:LC1/s;

    :cond_1a
    move-object v12, v4

    iget-object v8, v2, Lr1/t;->e:Lr1/v;

    iget-object v14, v2, Lr1/t;->f:LC1/i;

    move-object v2, v1

    move v4, v5

    move-wide v5, v6

    move-object v7, v9

    move-object v9, v14

    invoke-direct/range {v2 .. v12}, Lr1/t;-><init>(IIJLC1/q;Lr1/v;LC1/i;IILC1/s;)V

    iget-object v2, v13, Lr1/N;->c:Lr1/w;

    move-object/from16 v3, v27

    invoke-direct {v3, v0, v1, v2}, Lr1/N;-><init>(Lr1/E;Lr1/t;Lr1/w;)V

    return-object v3
.end method
