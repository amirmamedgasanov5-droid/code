.class public final LQ0/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LQ0/d;


# instance fields
.field public final I:LQ0/a;

.field public final J:LB/d;

.field public K:LO0/h;

.field public L:LO0/h;


# direct methods
.method public constructor <init>()V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, LQ0/a;

    sget-object v1, LQ0/c;->a:LD1/d;

    sget-object v2, LD1/m;->I:LD1/m;

    sget-object v3, LQ0/e;->a:LQ0/e;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v1, v0, LQ0/a;->a:LD1/c;

    iput-object v2, v0, LQ0/a;->b:LD1/m;

    iput-object v3, v0, LQ0/a;->c:LO0/s;

    const-wide/16 v1, 0x0

    iput-wide v1, v0, LQ0/a;->d:J

    iput-object v0, p0, LQ0/b;->I:LQ0/a;

    new-instance v0, LB/d;

    invoke-direct {v0, p0}, LB/d;-><init>(LQ0/b;)V

    iput-object v0, p0, LQ0/b;->J:LB/d;

    return-void
.end method

.method public static c(LQ0/b;JLQ0/c;FLO0/n;I)LO0/h;
    .locals 0

    invoke-virtual {p0, p3}, LQ0/b;->q(LQ0/c;)LO0/h;

    move-result-object p0

    const/high16 p3, 0x3f800000    # 1.0f

    cmpg-float p3, p4, p3

    if-nez p3, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p1, p2}, LO0/u;->d(J)F

    move-result p3

    mul-float/2addr p3, p4

    invoke-static {p1, p2, p3}, LO0/u;->b(JF)J

    move-result-wide p1

    :goto_0
    iget-object p3, p0, LO0/h;->a:Landroid/graphics/Paint;

    invoke-virtual {p3}, Landroid/graphics/Paint;->getColor()I

    move-result p3

    invoke-static {p3}, LO0/q;->c(I)J

    move-result-wide p3

    invoke-static {p3, p4, p1, p2}, LO0/u;->c(JJ)Z

    move-result p3

    if-nez p3, :cond_1

    invoke-virtual {p0, p1, p2}, LO0/h;->e(J)V

    :cond_1
    iget-object p1, p0, LO0/h;->c:Landroid/graphics/Shader;

    if-eqz p1, :cond_2

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, LO0/h;->h(Landroid/graphics/Shader;)V

    :cond_2
    iget-object p1, p0, LO0/h;->d:LO0/n;

    invoke-static {p1, p5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    invoke-virtual {p0, p5}, LO0/h;->f(LO0/n;)V

    :cond_3
    iget p1, p0, LO0/h;->b:I

    invoke-static {p1, p6}, LO0/q;->p(II)Z

    move-result p1

    if-nez p1, :cond_4

    invoke-virtual {p0, p6}, LO0/h;->d(I)V

    :cond_4
    iget-object p1, p0, LO0/h;->a:Landroid/graphics/Paint;

    invoke-virtual {p1}, Landroid/graphics/Paint;->isFilterBitmap()Z

    move-result p1

    const/4 p2, 0x1

    invoke-static {p1, p2}, LO0/q;->r(II)Z

    move-result p1

    if-nez p1, :cond_5

    invoke-virtual {p0, p2}, LO0/h;->g(I)V

    :cond_5
    return-object p0
.end method


# virtual methods
.method public final B0()LB/d;
    .locals 1

    iget-object v0, p0, LQ0/b;->J:LB/d;

    return-object v0
.end method

.method public final E0(LO0/q;JJJFLQ0/c;LO0/n;I)V
    .locals 15

    move-object v7, p0

    iget-object v0, v7, LQ0/b;->I:LQ0/a;

    iget-object v8, v0, LQ0/a;->c:LO0/s;

    const/16 v0, 0x20

    shr-long v1, p2, v0

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    const-wide v2, 0xffffffffL

    and-long v4, p2, v2

    long-to-int v4, v4

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v10

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    shr-long v5, p4, v0

    long-to-int v5, v5

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    add-float v11, v5, v1

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    and-long v4, p4, v2

    long-to-int v4, v4

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    add-float v12, v4, v1

    shr-long v0, p6, v0

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v13

    and-long v0, p6, v2

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v14

    const/4 v6, 0x1

    move-object v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p9

    move/from16 v3, p8

    move-object/from16 v4, p10

    move/from16 v5, p11

    invoke-virtual/range {v0 .. v6}, LQ0/b;->m(LO0/q;LQ0/c;FLO0/n;II)LO0/h;

    move-result-object v0

    move-object/from16 p1, v8

    move/from16 p2, v9

    move/from16 p3, v10

    move/from16 p4, v11

    move/from16 p5, v12

    move/from16 p6, v13

    move/from16 p7, v14

    move-object/from16 p8, v0

    invoke-interface/range {p1 .. p8}, LO0/s;->a(FFFFFFLO0/h;)V

    return-void
.end method

.method public final I(LO0/j;LO0/q;FLQ0/c;LO0/n;I)V
    .locals 8

    iget-object v0, p0, LQ0/b;->I:LQ0/a;

    iget-object v0, v0, LQ0/a;->c:LO0/s;

    const/4 v7, 0x1

    move-object v1, p0

    move-object v2, p2

    move-object v3, p4

    move v4, p3

    move-object v5, p5

    move v6, p6

    invoke-virtual/range {v1 .. v7}, LQ0/b;->m(LO0/q;LQ0/c;FLO0/n;II)LO0/h;

    move-result-object p2

    invoke-interface {v0, p1, p2}, LO0/s;->c(LO0/j;LO0/h;)V

    return-void
.end method

.method public final K(LO0/g;JJJJFLQ0/c;LO0/n;II)V
    .locals 19

    move-object/from16 v7, p0

    iget-object v0, v7, LQ0/b;->I:LQ0/a;

    iget-object v8, v0, LQ0/a;->c:LO0/s;

    const/4 v1, 0x0

    move-object/from16 v0, p0

    move-object/from16 v2, p11

    move/from16 v3, p10

    move-object/from16 v4, p12

    move/from16 v5, p13

    move/from16 v6, p14

    invoke-virtual/range {v0 .. v6}, LQ0/b;->m(LO0/q;LQ0/c;FLO0/n;II)LO0/h;

    move-result-object v18

    move-object/from16 v9, p1

    move-wide/from16 v10, p2

    move-wide/from16 v12, p4

    move-wide/from16 v14, p6

    move-wide/from16 v16, p8

    invoke-interface/range {v8 .. v18}, LO0/s;->t(LO0/g;JJJJLO0/h;)V

    return-void
.end method

.method public final K0(LO0/j;JFLQ0/c;LO0/n;I)V
    .locals 8

    iget-object v0, p0, LQ0/b;->I:LQ0/a;

    iget-object v0, v0, LQ0/a;->c:LO0/s;

    move-object v1, p0

    move-wide v2, p2

    move-object v4, p5

    move v5, p4

    move-object v6, p6

    move v7, p7

    invoke-static/range {v1 .. v7}, LQ0/b;->c(LQ0/b;JLQ0/c;FLO0/n;I)LO0/h;

    move-result-object p2

    invoke-interface {v0, p1, p2}, LO0/s;->c(LO0/j;LO0/h;)V

    return-void
.end method

.method public final L()F
    .locals 1

    iget-object v0, p0, LQ0/b;->I:LQ0/a;

    iget-object v0, v0, LQ0/a;->a:LD1/c;

    invoke-interface {v0}, LD1/c;->L()F

    move-result v0

    return v0
.end method

.method public final O0(LO0/q;JJFLQ0/c;LO0/n;I)V
    .locals 13

    move-object v7, p0

    iget-object v0, v7, LQ0/b;->I:LQ0/a;

    iget-object v8, v0, LQ0/a;->c:LO0/s;

    const/16 v0, 0x20

    shr-long v1, p2, v0

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    const-wide v2, 0xffffffffL

    and-long v4, p2, v2

    long-to-int v4, v4

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v10

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    shr-long v5, p4, v0

    long-to-int v0, v5

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    add-float v11, v0, v1

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    and-long v1, p4, v2

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    add-float v12, v1, v0

    const/4 v6, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object/from16 v2, p7

    move/from16 v3, p6

    move-object/from16 v4, p8

    move/from16 v5, p9

    invoke-virtual/range {v0 .. v6}, LQ0/b;->m(LO0/q;LQ0/c;FLO0/n;II)LO0/h;

    move-result-object v0

    move-object p1, v8

    move p2, v9

    move/from16 p3, v10

    move/from16 p4, v11

    move/from16 p5, v12

    move-object/from16 p6, v0

    invoke-interface/range {p1 .. p6}, LO0/s;->j(FFFFLO0/h;)V

    return-void
.end method

.method public final V(JJJFIFLO0/n;I)V
    .locals 14

    move-object v0, p0

    move/from16 v1, p7

    move/from16 v2, p8

    move-object/from16 v3, p10

    move/from16 v4, p11

    iget-object v5, v0, LQ0/b;->I:LQ0/a;

    iget-object v6, v5, LQ0/a;->c:LO0/s;

    iget-object v5, v0, LQ0/b;->L:LO0/h;

    const/4 v7, 0x1

    if-nez v5, :cond_0

    invoke-static {}, LO0/q;->g()LO0/h;

    move-result-object v5

    invoke-virtual {v5, v7}, LO0/h;->l(I)V

    iput-object v5, v0, LQ0/b;->L:LO0/h;

    :cond_0
    move-object v11, v5

    const/high16 v5, 0x3f800000    # 1.0f

    cmpg-float v5, p9, v5

    if-nez v5, :cond_1

    move-wide v8, p1

    goto :goto_0

    :cond_1
    invoke-static/range {p1 .. p2}, LO0/u;->d(J)F

    move-result v5

    mul-float v5, v5, p9

    move-wide v8, p1

    invoke-static {v8, v9, v5}, LO0/u;->b(JF)J

    move-result-wide v8

    :goto_0
    iget-object v5, v11, LO0/h;->a:Landroid/graphics/Paint;

    invoke-virtual {v5}, Landroid/graphics/Paint;->getColor()I

    move-result v5

    invoke-static {v5}, LO0/q;->c(I)J

    move-result-wide v12

    invoke-static {v12, v13, v8, v9}, LO0/u;->c(JJ)Z

    move-result v5

    if-nez v5, :cond_2

    invoke-virtual {v11, v8, v9}, LO0/h;->e(J)V

    :cond_2
    iget-object v5, v11, LO0/h;->c:Landroid/graphics/Shader;

    const/4 v8, 0x0

    if-eqz v5, :cond_3

    invoke-virtual {v11, v8}, LO0/h;->h(Landroid/graphics/Shader;)V

    :cond_3
    iget-object v5, v11, LO0/h;->d:LO0/n;

    invoke-static {v5, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4

    invoke-virtual {v11, v3}, LO0/h;->f(LO0/n;)V

    :cond_4
    iget v3, v11, LO0/h;->b:I

    invoke-static {v3, v4}, LO0/q;->p(II)Z

    move-result v3

    if-nez v3, :cond_5

    invoke-virtual {v11, v4}, LO0/h;->d(I)V

    :cond_5
    iget-object v3, v11, LO0/h;->a:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v4

    cmpg-float v4, v4, v1

    if-nez v4, :cond_6

    goto :goto_1

    :cond_6
    invoke-virtual {v11, v1}, LO0/h;->k(F)V

    :goto_1
    invoke-virtual {v3}, Landroid/graphics/Paint;->getStrokeMiter()F

    move-result v1

    const/high16 v4, 0x40800000    # 4.0f

    cmpg-float v1, v1, v4

    if-nez v1, :cond_7

    goto :goto_2

    :cond_7
    iget-object v1, v11, LO0/h;->a:Landroid/graphics/Paint;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStrokeMiter(F)V

    :goto_2
    invoke-virtual {v11}, LO0/h;->a()I

    move-result v1

    invoke-static {v1, v2}, LO0/q;->s(II)Z

    move-result v1

    if-nez v1, :cond_8

    invoke-virtual {v11, v2}, LO0/h;->i(I)V

    :cond_8
    invoke-virtual {v11}, LO0/h;->b()I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, LO0/q;->t(II)Z

    move-result v1

    if-nez v1, :cond_9

    invoke-virtual {v11, v2}, LO0/h;->j(I)V

    :cond_9
    invoke-static {v8, v8}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    iget-object v1, v11, LO0/h;->a:Landroid/graphics/Paint;

    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    :cond_a
    invoke-virtual {v3}, Landroid/graphics/Paint;->isFilterBitmap()Z

    move-result v1

    invoke-static {v1, v7}, LO0/q;->r(II)Z

    move-result v1

    if-nez v1, :cond_b

    invoke-virtual {v11, v7}, LO0/h;->g(I)V

    :cond_b
    move-wide/from16 v7, p3

    move-wide/from16 v9, p5

    invoke-interface/range {v6 .. v11}, LO0/s;->d(JJLO0/h;)V

    return-void
.end method

.method public final Y(JFFJJFLQ0/c;LO0/n;I)V
    .locals 13

    move-object v7, p0

    iget-object v0, v7, LQ0/b;->I:LQ0/a;

    iget-object v8, v0, LQ0/a;->c:LO0/s;

    const/16 v0, 0x20

    shr-long v1, p5, v0

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    const-wide v2, 0xffffffffL

    and-long v4, p5, v2

    long-to-int v4, v4

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v10

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    shr-long v5, p7, v0

    long-to-int v0, v5

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    add-float v11, v0, v1

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    and-long v1, p7, v2

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    add-float v12, v1, v0

    move-object v0, p0

    move-wide v1, p1

    move-object/from16 v3, p10

    move/from16 v4, p9

    move-object/from16 v5, p11

    move/from16 v6, p12

    invoke-static/range {v0 .. v6}, LQ0/b;->c(LQ0/b;JLQ0/c;FLO0/n;I)LO0/h;

    move-result-object v0

    move-object/from16 p5, v8

    move/from16 p6, v9

    move/from16 p7, v10

    move/from16 p8, v11

    move/from16 p9, v12

    move/from16 p10, p3

    move/from16 p11, p4

    move-object/from16 p12, v0

    invoke-interface/range {p5 .. p12}, LO0/s;->k(FFFFFFLO0/h;)V

    return-void
.end method

.method public final b0(JJJFLQ0/c;LO0/n;I)V
    .locals 13

    move-object v7, p0

    iget-object v0, v7, LQ0/b;->I:LQ0/a;

    iget-object v8, v0, LQ0/a;->c:LO0/s;

    const/16 v0, 0x20

    shr-long v1, p3, v0

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    const-wide v2, 0xffffffffL

    and-long v4, p3, v2

    long-to-int v4, v4

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v10

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    shr-long v5, p5, v0

    long-to-int v0, v5

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    add-float v11, v0, v1

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    and-long v1, p5, v2

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    add-float v12, v1, v0

    move-object v0, p0

    move-wide v1, p1

    move-object/from16 v3, p8

    move/from16 v4, p7

    move-object/from16 v5, p9

    move/from16 v6, p10

    invoke-static/range {v0 .. v6}, LQ0/b;->c(LQ0/b;JLQ0/c;FLO0/n;I)LO0/h;

    move-result-object v0

    move-object p1, v8

    move p2, v9

    move/from16 p3, v10

    move/from16 p4, v11

    move/from16 p5, v12

    move-object/from16 p6, v0

    invoke-interface/range {p1 .. p6}, LO0/s;->j(FFFFLO0/h;)V

    return-void
.end method

.method public final getLayoutDirection()LD1/m;
    .locals 1

    iget-object v0, p0, LQ0/b;->I:LQ0/a;

    iget-object v0, v0, LQ0/a;->b:LD1/m;

    return-object v0
.end method

.method public final j()F
    .locals 1

    iget-object v0, p0, LQ0/b;->I:LQ0/a;

    iget-object v0, v0, LQ0/a;->a:LD1/c;

    invoke-interface {v0}, LD1/c;->j()F

    move-result v0

    return v0
.end method

.method public final k0(JJJJLQ0/c;FLO0/n;I)V
    .locals 15

    move-object v7, p0

    iget-object v0, v7, LQ0/b;->I:LQ0/a;

    iget-object v8, v0, LQ0/a;->c:LO0/s;

    const/16 v0, 0x20

    shr-long v1, p3, v0

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    const-wide v2, 0xffffffffL

    and-long v4, p3, v2

    long-to-int v4, v4

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v10

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    shr-long v5, p5, v0

    long-to-int v5, v5

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    add-float v11, v5, v1

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    and-long v4, p5, v2

    long-to-int v4, v4

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    add-float v12, v4, v1

    shr-long v0, p7, v0

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v13

    and-long v0, p7, v2

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v14

    move-object v0, p0

    move-wide/from16 v1, p1

    move-object/from16 v3, p9

    move/from16 v4, p10

    move-object/from16 v5, p11

    move/from16 v6, p12

    invoke-static/range {v0 .. v6}, LQ0/b;->c(LQ0/b;JLQ0/c;FLO0/n;I)LO0/h;

    move-result-object v0

    move-object/from16 p1, v8

    move/from16 p2, v9

    move/from16 p3, v10

    move/from16 p4, v11

    move/from16 p5, v12

    move/from16 p6, v13

    move/from16 p7, v14

    move-object/from16 p8, v0

    invoke-interface/range {p1 .. p8}, LO0/s;->a(FFFFFFLO0/h;)V

    return-void
.end method

.method public final m(LO0/q;LQ0/c;FLO0/n;II)LO0/h;
    .locals 4

    invoke-virtual {p0, p2}, LQ0/b;->q(LQ0/c;)LO0/h;

    move-result-object p2

    if-eqz p1, :cond_0

    invoke-interface {p0}, LQ0/d;->a()J

    move-result-wide v0

    invoke-virtual {p1, p3, v0, v1, p2}, LO0/q;->j(FJLO0/h;)V

    goto :goto_0

    :cond_0
    iget-object p1, p2, LO0/h;->c:Landroid/graphics/Shader;

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    invoke-virtual {p2, p1}, LO0/h;->h(Landroid/graphics/Shader;)V

    :cond_1
    iget-object p1, p2, LO0/h;->a:Landroid/graphics/Paint;

    invoke-virtual {p1}, Landroid/graphics/Paint;->getColor()I

    move-result p1

    invoke-static {p1}, LO0/q;->c(I)J

    move-result-wide v0

    sget-wide v2, LO0/u;->b:J

    invoke-static {v0, v1, v2, v3}, LO0/u;->c(JJ)Z

    move-result p1

    if-nez p1, :cond_2

    invoke-virtual {p2, v2, v3}, LO0/h;->e(J)V

    :cond_2
    iget-object p1, p2, LO0/h;->a:Landroid/graphics/Paint;

    invoke-virtual {p1}, Landroid/graphics/Paint;->getAlpha()I

    move-result p1

    int-to-float p1, p1

    const/high16 v0, 0x437f0000    # 255.0f

    div-float/2addr p1, v0

    cmpg-float p1, p1, p3

    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    invoke-virtual {p2, p3}, LO0/h;->c(F)V

    :goto_0
    iget-object p1, p2, LO0/h;->d:LO0/n;

    invoke-static {p1, p4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    invoke-virtual {p2, p4}, LO0/h;->f(LO0/n;)V

    :cond_4
    iget p1, p2, LO0/h;->b:I

    invoke-static {p1, p5}, LO0/q;->p(II)Z

    move-result p1

    if-nez p1, :cond_5

    invoke-virtual {p2, p5}, LO0/h;->d(I)V

    :cond_5
    iget-object p1, p2, LO0/h;->a:Landroid/graphics/Paint;

    invoke-virtual {p1}, Landroid/graphics/Paint;->isFilterBitmap()Z

    move-result p1

    invoke-static {p1, p6}, LO0/q;->r(II)Z

    move-result p1

    if-nez p1, :cond_6

    invoke-virtual {p2, p6}, LO0/h;->g(I)V

    :cond_6
    return-object p2
.end method

.method public final q(LQ0/c;)LO0/h;
    .locals 4

    sget-object v0, LQ0/f;->b:LQ0/f;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p1, p0, LQ0/b;->K:LO0/h;

    if-nez p1, :cond_7

    invoke-static {}, LO0/q;->g()LO0/h;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, LO0/h;->l(I)V

    iput-object p1, p0, LQ0/b;->K:LO0/h;

    goto :goto_2

    :cond_0
    instance-of v0, p1, LQ0/g;

    if-eqz v0, :cond_8

    iget-object v0, p0, LQ0/b;->L:LO0/h;

    if-nez v0, :cond_1

    invoke-static {}, LO0/q;->g()LO0/h;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, LO0/h;->l(I)V

    iput-object v0, p0, LQ0/b;->L:LO0/h;

    :cond_1
    iget-object v1, v0, LO0/h;->a:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v2

    check-cast p1, LQ0/g;

    iget v3, p1, LQ0/g;->b:F

    cmpg-float v2, v2, v3

    if-nez v2, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {v0, v3}, LO0/h;->k(F)V

    :goto_0
    invoke-virtual {v0}, LO0/h;->a()I

    move-result v2

    iget v3, p1, LQ0/g;->d:I

    invoke-static {v2, v3}, LO0/q;->s(II)Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {v0, v3}, LO0/h;->i(I)V

    :cond_3
    invoke-virtual {v1}, Landroid/graphics/Paint;->getStrokeMiter()F

    move-result v1

    iget v2, p1, LQ0/g;->c:F

    cmpg-float v1, v1, v2

    if-nez v1, :cond_4

    goto :goto_1

    :cond_4
    iget-object v1, v0, LO0/h;->a:Landroid/graphics/Paint;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeMiter(F)V

    :goto_1
    invoke-virtual {v0}, LO0/h;->b()I

    move-result v1

    iget p1, p1, LQ0/g;->e:I

    invoke-static {v1, p1}, LO0/q;->t(II)Z

    move-result v1

    if-nez v1, :cond_5

    invoke-virtual {v0, p1}, LO0/h;->j(I)V

    :cond_5
    const/4 p1, 0x0

    invoke-static {p1, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    iget-object v1, v0, LO0/h;->a:Landroid/graphics/Paint;

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    :cond_6
    move-object p1, v0

    :cond_7
    :goto_2
    return-object p1

    :cond_8
    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1
.end method

.method public final y0(JFJFLQ0/c;LO0/n;I)V
    .locals 9

    move-object v7, p0

    iget-object v0, v7, LQ0/b;->I:LQ0/a;

    iget-object v8, v0, LQ0/a;->c:LO0/s;

    move-object v0, p0

    move-wide v1, p1

    move-object/from16 v3, p7

    move v4, p6

    move-object/from16 v5, p8

    move/from16 v6, p9

    invoke-static/range {v0 .. v6}, LQ0/b;->c(LQ0/b;JLQ0/c;FLO0/n;I)LO0/h;

    move-result-object v0

    move v1, p3

    move-wide v2, p4

    invoke-interface {v8, p3, p4, p5, v0}, LO0/s;->f(FJLO0/h;)V

    return-void
.end method
