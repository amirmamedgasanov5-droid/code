.class public interface abstract LQ0/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LD1/c;


# direct methods
.method public static synthetic E(LQ0/d;LO0/q;JJJLQ0/c;I)V
    .locals 14

    and-int/lit8 v0, p9, 0x2

    if-eqz v0, :cond_0

    const-wide/16 v0, 0x0

    move-wide v4, v0

    goto :goto_0

    :cond_0
    move-wide/from16 v4, p2

    :goto_0
    and-int/lit8 v0, p9, 0x4

    if-eqz v0, :cond_1

    invoke-interface {p0}, LQ0/d;->a()J

    move-result-wide v0

    invoke-static {v0, v1, v4, v5}, LQ0/d;->X0(JJ)J

    move-result-wide v0

    move-wide v6, v0

    goto :goto_1

    :cond_1
    move-wide/from16 v6, p4

    :goto_1
    and-int/lit8 v0, p9, 0x20

    if-eqz v0, :cond_2

    sget-object v0, LQ0/f;->b:LQ0/f;

    move-object v11, v0

    goto :goto_2

    :cond_2
    move-object/from16 v11, p8

    :goto_2
    const/4 v13, 0x3

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v12, 0x0

    move-object v2, p0

    move-object v3, p1

    move-wide/from16 v8, p6

    invoke-interface/range {v2 .. v13}, LQ0/d;->E0(LO0/q;JJJFLQ0/c;LO0/n;I)V

    return-void
.end method

.method public static synthetic F(LQ0/d;JJJFII)V
    .locals 13

    and-int/lit8 v0, p9, 0x10

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    move v9, v0

    goto :goto_0

    :cond_0
    move/from16 v9, p8

    :goto_0
    const/4 v12, 0x3

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v11, 0x0

    move-object v1, p0

    move-wide v2, p1

    move-wide/from16 v4, p3

    move-wide/from16 v6, p5

    move/from16 v8, p7

    invoke-interface/range {v1 .. v12}, LQ0/d;->V(JJJFIFLO0/n;I)V

    return-void
.end method

.method public static synthetic J(LQ0/d;LO0/j;LO0/q;FLQ0/g;I)V
    .locals 7

    and-int/lit8 v0, p5, 0x4

    if-eqz v0, :cond_0

    const/high16 p3, 0x3f800000    # 1.0f

    :cond_0
    move v3, p3

    and-int/lit8 p3, p5, 0x8

    if-eqz p3, :cond_1

    sget-object p4, LQ0/f;->b:LQ0/f;

    :cond_1
    move-object v4, p4

    and-int/lit8 p3, p5, 0x20

    if-eqz p3, :cond_2

    const/4 p3, 0x3

    :goto_0
    move v6, p3

    goto :goto_1

    :cond_2
    const/4 p3, 0x0

    goto :goto_0

    :goto_1
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-interface/range {v0 .. v6}, LQ0/d;->I(LO0/j;LO0/q;FLQ0/c;LO0/n;I)V

    return-void
.end method

.method public static synthetic J0(LQ0/d;JJJLQ0/g;I)V
    .locals 13

    and-int/lit8 v0, p8, 0x2

    if-eqz v0, :cond_0

    const-wide/16 v0, 0x0

    move-wide v5, v0

    goto :goto_0

    :cond_0
    move-wide/from16 v5, p3

    :goto_0
    and-int/lit8 v0, p8, 0x4

    if-eqz v0, :cond_1

    invoke-interface {p0}, LQ0/d;->a()J

    move-result-wide v0

    invoke-static {v0, v1, v5, v6}, LQ0/d;->X0(JJ)J

    move-result-wide v0

    move-wide v7, v0

    goto :goto_1

    :cond_1
    move-wide/from16 v7, p5

    :goto_1
    and-int/lit8 v0, p8, 0x10

    if-eqz v0, :cond_2

    sget-object v0, LQ0/f;->b:LQ0/f;

    move-object v10, v0

    goto :goto_2

    :cond_2
    move-object/from16 v10, p7

    :goto_2
    and-int/lit8 v0, p8, 0x40

    if-eqz v0, :cond_3

    const/4 v0, 0x3

    :goto_3
    move v12, v0

    goto :goto_4

    :cond_3
    const/4 v0, 0x0

    goto :goto_3

    :goto_4
    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v11, 0x0

    move-object v2, p0

    move-wide v3, p1

    invoke-interface/range {v2 .. v12}, LQ0/d;->b0(JJJFLQ0/c;LO0/n;I)V

    return-void
.end method

.method public static synthetic P(LQ0/d;LO0/j;JLQ0/g;I)V
    .locals 8

    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    sget-object p4, LQ0/f;->b:LQ0/f;

    :cond_0
    move-object v5, p4

    const/4 v7, 0x3

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    invoke-interface/range {v0 .. v7}, LQ0/d;->K0(LO0/j;JFLQ0/c;LO0/n;I)V

    return-void
.end method

.method public static synthetic W(LQ0/d;JFJLQ0/g;I)V
    .locals 12

    and-int/lit8 v0, p7, 0x4

    if-eqz v0, :cond_0

    invoke-interface {p0}, LQ0/d;->S()J

    move-result-wide v0

    move-wide v6, v0

    goto :goto_0

    :cond_0
    move-wide/from16 v6, p4

    :goto_0
    and-int/lit8 v0, p7, 0x10

    if-eqz v0, :cond_1

    sget-object v0, LQ0/f;->b:LQ0/f;

    move-object v9, v0

    goto :goto_1

    :cond_1
    move-object/from16 v9, p6

    :goto_1
    const/4 v11, 0x3

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v10, 0x0

    move-object v2, p0

    move-wide v3, p1

    move v5, p3

    invoke-interface/range {v2 .. v11}, LQ0/d;->y0(JFJFLQ0/c;LO0/n;I)V

    return-void
.end method

.method public static X0(JJ)J
    .locals 6

    const/16 v0, 0x20

    shr-long v1, p0, v0

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    shr-long v2, p2, v0

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    sub-float/2addr v1, v2

    const-wide v2, 0xffffffffL

    and-long/2addr p0, v2

    long-to-int p0, p0

    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p0

    and-long p1, p2, v2

    long-to-int p1, p1

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    sub-float/2addr p0, p1

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    int-to-long p1, p1

    invoke-static {p0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p0

    int-to-long v4, p0

    shl-long p0, p1, v0

    and-long p2, v4, v2

    or-long/2addr p0, p2

    return-wide p0
.end method

.method public static t0(Lg1/K;LO0/g;LO0/n;)V
    .locals 9

    sget-object v2, LQ0/f;->b:LQ0/f;

    const/4 v5, 0x3

    iget-object v0, p0, Lg1/K;->I:LQ0/b;

    const-wide/16 v7, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    iget-object p0, v0, LQ0/b;->I:LQ0/a;

    iget-object p0, p0, LQ0/a;->c:LO0/s;

    const/4 v6, 0x1

    const/4 v1, 0x0

    move-object v4, p2

    invoke-virtual/range {v0 .. v6}, LQ0/b;->m(LO0/q;LQ0/c;FLO0/n;II)LO0/h;

    move-result-object p2

    invoke-interface {p0, p1, v7, v8, p2}, LO0/s;->h(LO0/g;JLO0/h;)V

    return-void
.end method

.method public static u0(LQ0/d;LO0/g;JJJJFLO0/n;II)V
    .locals 18

    move-object/from16 v1, p1

    move/from16 v0, p13

    and-int/lit8 v2, v0, 0x2

    const-wide/16 v3, 0x0

    if-eqz v2, :cond_0

    move-wide v5, v3

    goto :goto_0

    :cond_0
    move-wide/from16 v5, p2

    :goto_0
    and-int/lit8 v2, v0, 0x4

    if-eqz v2, :cond_1

    iget-object v2, v1, LO0/g;->a:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    iget-object v7, v1, LO0/g;->a:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    int-to-long v8, v2

    const/16 v2, 0x20

    shl-long/2addr v8, v2

    int-to-long v10, v7

    const-wide v12, 0xffffffffL

    and-long/2addr v10, v12

    or-long v7, v8, v10

    goto :goto_1

    :cond_1
    move-wide/from16 v7, p4

    :goto_1
    and-int/lit8 v2, v0, 0x8

    if-eqz v2, :cond_2

    move-wide v9, v3

    goto :goto_2

    :cond_2
    move-wide/from16 v9, p6

    :goto_2
    and-int/lit8 v2, v0, 0x10

    if-eqz v2, :cond_3

    move-wide v11, v7

    goto :goto_3

    :cond_3
    move-wide/from16 v11, p8

    :goto_3
    and-int/lit8 v2, v0, 0x20

    if-eqz v2, :cond_4

    const/high16 v2, 0x3f800000    # 1.0f

    move v13, v2

    goto :goto_4

    :cond_4
    move/from16 v13, p10

    :goto_4
    sget-object v14, LQ0/f;->b:LQ0/f;

    and-int/lit16 v2, v0, 0x80

    if-eqz v2, :cond_5

    const/4 v2, 0x0

    move-object v15, v2

    goto :goto_5

    :cond_5
    move-object/from16 v15, p11

    :goto_5
    and-int/lit16 v0, v0, 0x200

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    move/from16 v16, v0

    goto :goto_6

    :cond_6
    move/from16 v16, p12

    :goto_6
    const/16 v17, 0x3

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide v2, v5

    move-wide v4, v7

    move-wide v6, v9

    move-wide v8, v11

    move v10, v13

    move-object v11, v14

    move-object v12, v15

    move/from16 v13, v17

    move/from16 v14, v16

    invoke-interface/range {v0 .. v14}, LQ0/d;->K(LO0/g;JJJJFLQ0/c;LO0/n;II)V

    return-void
.end method

.method public static synthetic w0(LQ0/d;LO0/q;JJFLQ0/c;I)V
    .locals 12

    and-int/lit8 v0, p8, 0x2

    if-eqz v0, :cond_0

    const-wide/16 v0, 0x0

    move-wide v4, v0

    goto :goto_0

    :cond_0
    move-wide v4, p2

    :goto_0
    and-int/lit8 v0, p8, 0x4

    if-eqz v0, :cond_1

    invoke-interface {p0}, LQ0/d;->a()J

    move-result-wide v0

    invoke-static {v0, v1, v4, v5}, LQ0/d;->X0(JJ)J

    move-result-wide v0

    move-wide v6, v0

    goto :goto_1

    :cond_1
    move-wide/from16 v6, p4

    :goto_1
    and-int/lit8 v0, p8, 0x8

    if-eqz v0, :cond_2

    const/high16 v0, 0x3f800000    # 1.0f

    move v8, v0

    goto :goto_2

    :cond_2
    move/from16 v8, p6

    :goto_2
    and-int/lit8 v0, p8, 0x10

    if-eqz v0, :cond_3

    sget-object v0, LQ0/f;->b:LQ0/f;

    move-object v9, v0

    goto :goto_3

    :cond_3
    move-object/from16 v9, p7

    :goto_3
    const/4 v11, 0x3

    const/4 v10, 0x0

    move-object v2, p0

    move-object v3, p1

    invoke-interface/range {v2 .. v11}, LQ0/d;->O0(LO0/q;JJFLQ0/c;LO0/n;I)V

    return-void
.end method

.method public static synthetic x(LQ0/d;JJJJLQ0/g;I)V
    .locals 15

    and-int/lit8 v0, p10, 0x2

    if-eqz v0, :cond_0

    const-wide/16 v0, 0x0

    move-wide v5, v0

    goto :goto_0

    :cond_0
    move-wide/from16 v5, p3

    :goto_0
    and-int/lit8 v0, p10, 0x4

    if-eqz v0, :cond_1

    invoke-interface {p0}, LQ0/d;->a()J

    move-result-wide v0

    invoke-static {v0, v1, v5, v6}, LQ0/d;->X0(JJ)J

    move-result-wide v0

    move-wide v7, v0

    goto :goto_1

    :cond_1
    move-wide/from16 v7, p5

    :goto_1
    and-int/lit8 v0, p10, 0x10

    if-eqz v0, :cond_2

    sget-object v0, LQ0/f;->b:LQ0/f;

    move-object v11, v0

    goto :goto_2

    :cond_2
    move-object/from16 v11, p9

    :goto_2
    const/4 v14, 0x3

    const/high16 v12, 0x3f800000    # 1.0f

    const/4 v13, 0x0

    move-object v2, p0

    move-wide/from16 v3, p1

    move-wide/from16 v9, p7

    invoke-interface/range {v2 .. v14}, LQ0/d;->k0(JJJJLQ0/c;FLO0/n;I)V

    return-void
.end method


# virtual methods
.method public abstract B0()LB/d;
.end method

.method public abstract E0(LO0/q;JJJFLQ0/c;LO0/n;I)V
.end method

.method public abstract I(LO0/j;LO0/q;FLQ0/c;LO0/n;I)V
.end method

.method public abstract K(LO0/g;JJJJFLQ0/c;LO0/n;II)V
.end method

.method public abstract K0(LO0/j;JFLQ0/c;LO0/n;I)V
.end method

.method public abstract O0(LO0/q;JJFLQ0/c;LO0/n;I)V
.end method

.method public S()J
    .locals 2

    invoke-interface {p0}, LQ0/d;->B0()LB/d;

    move-result-object v0

    invoke-virtual {v0}, LB/d;->s()J

    move-result-wide v0

    invoke-static {v0, v1}, LO3/a3;->b(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public abstract V(JJJFIFLO0/n;I)V
.end method

.method public abstract Y(JFFJJFLQ0/c;LO0/n;I)V
.end method

.method public a()J
    .locals 2

    invoke-interface {p0}, LQ0/d;->B0()LB/d;

    move-result-object v0

    invoke-virtual {v0}, LB/d;->s()J

    move-result-wide v0

    return-wide v0
.end method

.method public abstract b0(JJJFLQ0/c;LO0/n;I)V
.end method

.method public abstract getLayoutDirection()LD1/m;
.end method

.method public abstract k0(JJJJLQ0/c;FLO0/n;I)V
.end method

.method public abstract y0(JFJFLQ0/c;LO0/n;I)V
.end method
