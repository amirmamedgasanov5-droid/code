.class public final LU0/D;
.super LU0/B;
.source "SourceFile"


# instance fields
.field public final b:LU0/c;

.field public c:Ljava/lang/String;

.field public d:Z

.field public final e:LU0/a;

.field public f:Lkotlin/jvm/internal/l;

.field public final g:Lv0/g0;

.field public h:LO0/n;

.field public final i:Lv0/g0;

.field public j:J

.field public k:F

.field public l:F

.field public final m:LU0/C;


# direct methods
.method public constructor <init>(LU0/c;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LU0/D;->b:LU0/c;

    new-instance v0, LU0/C;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, LU0/C;-><init>(LU0/D;I)V

    iput-object v0, p1, LU0/c;->i:Lkotlin/jvm/internal/l;

    const-string p1, ""

    iput-object p1, p0, LU0/D;->c:Ljava/lang/String;

    const/4 p1, 0x1

    iput-boolean p1, p0, LU0/D;->d:Z

    new-instance p1, LU0/a;

    invoke-direct {p1}, LU0/a;-><init>()V

    iput-object p1, p0, LU0/D;->e:LU0/a;

    sget-object p1, LU0/f;->K:LU0/f;

    iput-object p1, p0, LU0/D;->f:Lkotlin/jvm/internal/l;

    const/4 p1, 0x0

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p1

    iput-object p1, p0, LU0/D;->g:Lv0/g0;

    new-instance p1, LN0/e;

    const-wide/16 v0, 0x0

    invoke-direct {p1, v0, v1}, LN0/e;-><init>(J)V

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p1

    iput-object p1, p0, LU0/D;->i:Lv0/g0;

    const-wide v0, 0x7fc000007fc00000L    # 2.247117487993712E307

    iput-wide v0, p0, LU0/D;->j:J

    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, LU0/D;->k:F

    iput p1, p0, LU0/D;->l:F

    new-instance p1, LU0/C;

    const/4 v0, 0x1

    invoke-direct {p1, p0, v0}, LU0/C;-><init>(LU0/D;I)V

    iput-object p1, p0, LU0/D;->m:LU0/C;

    return-void
.end method


# virtual methods
.method public final a(LQ0/d;)V
    .locals 2

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, v1}, LU0/D;->e(LQ0/d;FLO0/n;)V

    return-void
.end method

.method public final e(LQ0/d;FLO0/n;)V
    .locals 30

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    iget-object v2, v0, LU0/D;->b:LU0/c;

    iget-boolean v3, v2, LU0/c;->d:Z

    const/4 v4, 0x5

    iget-object v5, v0, LU0/D;->g:Lv0/g0;

    const/4 v6, 0x1

    if-eqz v3, :cond_4

    iget-wide v8, v2, LU0/c;->e:J

    const-wide/16 v10, 0x10

    cmp-long v3, v8, v10

    if-eqz v3, :cond_4

    invoke-virtual {v5}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LO0/n;

    sget v8, LU0/F;->a:I

    const/4 v8, 0x3

    if-eqz v3, :cond_0

    iget v3, v3, LO0/n;->c:I

    invoke-static {v3, v4}, LO0/q;->p(II)Z

    move-result v9

    if-nez v9, :cond_1

    invoke-static {v3, v8}, LO0/q;->p(II)Z

    move-result v3

    if-eqz v3, :cond_4

    goto :goto_0

    :cond_0
    if-nez v3, :cond_4

    :cond_1
    :goto_0
    if-eqz v1, :cond_2

    iget v3, v1, LO0/n;->c:I

    invoke-static {v3, v4}, LO0/q;->p(II)Z

    move-result v9

    if-nez v9, :cond_3

    invoke-static {v3, v8}, LO0/q;->p(II)Z

    move-result v3

    if-eqz v3, :cond_4

    goto :goto_1

    :cond_2
    if-nez v1, :cond_4

    :cond_3
    :goto_1
    move v3, v6

    goto :goto_2

    :cond_4
    const/4 v3, 0x0

    :goto_2
    iget-boolean v8, v0, LU0/D;->d:Z

    iget-object v9, v0, LU0/D;->e:LU0/a;

    if-nez v8, :cond_7

    iget-wide v10, v0, LU0/D;->j:J

    invoke-interface/range {p1 .. p1}, LQ0/d;->a()J

    move-result-wide v12

    invoke-static {v10, v11, v12, v13}, LN0/e;->a(JJ)Z

    move-result v8

    if-eqz v8, :cond_7

    iget-object v8, v9, LU0/a;->a:LO0/g;

    if-eqz v8, :cond_5

    invoke-virtual {v8}, LO0/g;->a()I

    move-result v8

    goto :goto_3

    :cond_5
    const/4 v8, 0x0

    :goto_3
    invoke-static {v3, v8}, LO0/D;->a(II)Z

    move-result v8

    if-nez v8, :cond_6

    goto :goto_4

    :cond_6
    move-object/from16 v25, v9

    move-object/from16 v9, p1

    goto/16 :goto_8

    :cond_7
    :goto_4
    invoke-static {v3, v6}, LO0/D;->a(II)Z

    move-result v6

    if-eqz v6, :cond_9

    iget-wide v10, v2, LU0/c;->e:J

    sget v2, LU0/F;->a:I

    invoke-static {v10, v11}, LO0/u;->d(J)F

    move-result v2

    const/high16 v6, 0x3f800000    # 1.0f

    cmpg-float v2, v2, v6

    if-nez v2, :cond_8

    goto :goto_5

    :cond_8
    invoke-static {v10, v11, v6}, LO0/u;->b(JF)J

    move-result-wide v10

    :goto_5
    new-instance v2, LO0/n;

    invoke-direct {v2, v4, v10, v11}, LO0/n;-><init>(IJ)V

    goto :goto_6

    :cond_9
    const/4 v2, 0x0

    :goto_6
    iput-object v2, v0, LU0/D;->h:LO0/n;

    invoke-interface/range {p1 .. p1}, LQ0/d;->a()J

    move-result-wide v10

    const/16 v2, 0x20

    shr-long/2addr v10, v2

    long-to-int v4, v10

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    iget-object v6, v0, LU0/D;->i:Lv0/g0;

    invoke-virtual {v6}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, LN0/e;

    iget-wide v10, v8, LN0/e;->a:J

    shr-long/2addr v10, v2

    long-to-int v8, v10

    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    div-float/2addr v4, v8

    iput v4, v0, LU0/D;->k:F

    invoke-interface/range {p1 .. p1}, LQ0/d;->a()J

    move-result-wide v10

    const-wide v12, 0xffffffffL

    and-long/2addr v10, v12

    long-to-int v4, v10

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    invoke-virtual {v6}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, LN0/e;

    iget-wide v10, v6, LN0/e;->a:J

    and-long/2addr v10, v12

    long-to-int v6, v10

    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    div-float/2addr v4, v6

    iput v4, v0, LU0/D;->l:F

    invoke-interface/range {p1 .. p1}, LQ0/d;->a()J

    move-result-wide v10

    shr-long/2addr v10, v2

    long-to-int v4, v10

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    float-to-double v10, v4

    invoke-static {v10, v11}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v10

    double-to-float v4, v10

    float-to-int v4, v4

    invoke-interface/range {p1 .. p1}, LQ0/d;->a()J

    move-result-wide v10

    and-long/2addr v10, v12

    long-to-int v6, v10

    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    float-to-double v10, v6

    invoke-static {v10, v11}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v10

    double-to-float v6, v10

    float-to-int v6, v6

    int-to-long v10, v4

    shl-long/2addr v10, v2

    int-to-long v14, v6

    and-long/2addr v14, v12

    or-long/2addr v10, v14

    invoke-interface/range {p1 .. p1}, LQ0/d;->getLayoutDirection()LD1/m;

    move-result-object v4

    iget-object v6, v9, LU0/a;->a:LO0/g;

    iget-object v8, v9, LU0/a;->b:LO0/b;

    if-eqz v6, :cond_b

    if-eqz v8, :cond_b

    shr-long v14, v10, v2

    long-to-int v14, v14

    iget-object v15, v6, LO0/g;->a:Landroid/graphics/Bitmap;

    invoke-virtual {v15}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    if-gt v14, v7, :cond_b

    move v7, v3

    and-long v2, v10, v12

    long-to-int v2, v2

    invoke-virtual {v15}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    if-gt v2, v3, :cond_a

    iget v2, v9, LU0/a;->d:I

    invoke-static {v2, v7}, LO0/D;->a(II)Z

    move-result v2

    if-nez v2, :cond_c

    :cond_a
    const/16 v2, 0x20

    goto :goto_7

    :cond_b
    move v7, v3

    :goto_7
    shr-long v2, v10, v2

    long-to-int v2, v2

    and-long/2addr v12, v10

    long-to-int v3, v12

    invoke-static {v2, v3, v7}, LO0/q;->f(III)LO0/g;

    move-result-object v6

    invoke-static {v6}, LO0/q;->a(LO0/g;)LO0/b;

    move-result-object v8

    iput-object v6, v9, LU0/a;->a:LO0/g;

    iput-object v8, v9, LU0/a;->b:LO0/b;

    iput v7, v9, LU0/a;->d:I

    :cond_c
    iput-wide v10, v9, LU0/a;->c:J

    invoke-static {v10, v11}, LO3/C;->a(J)J

    move-result-wide v2

    iget-object v7, v9, LU0/a;->e:LQ0/b;

    iget-object v10, v7, LQ0/b;->I:LQ0/a;

    iget-object v11, v10, LQ0/a;->a:LD1/c;

    iget-object v12, v10, LQ0/a;->b:LD1/m;

    iget-object v13, v10, LQ0/a;->c:LO0/s;

    iget-wide v14, v10, LQ0/a;->d:J

    move-object/from16 v25, v9

    move-object/from16 v9, p1

    iput-object v9, v10, LQ0/a;->a:LD1/c;

    iput-object v4, v10, LQ0/a;->b:LD1/m;

    iput-object v8, v10, LQ0/a;->c:LO0/s;

    iput-wide v2, v10, LQ0/a;->d:J

    invoke-virtual {v8}, LO0/b;->g()V

    sget-wide v17, LO0/u;->b:J

    const-wide/16 v21, 0x0

    const/16 v23, 0x0

    const-wide/16 v19, 0x0

    const/16 v24, 0x3e

    move-object/from16 v16, v7

    invoke-static/range {v16 .. v24}, LQ0/d;->J0(LQ0/d;JJJLQ0/g;I)V

    iget-object v2, v0, LU0/D;->m:LU0/C;

    invoke-virtual {v2, v7}, LU0/C;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v8}, LO0/b;->b()V

    iget-object v2, v7, LQ0/b;->I:LQ0/a;

    iput-object v11, v2, LQ0/a;->a:LD1/c;

    iput-object v12, v2, LQ0/a;->b:LD1/m;

    iput-object v13, v2, LQ0/a;->c:LO0/s;

    iput-wide v14, v2, LQ0/a;->d:J

    iget-object v2, v6, LO0/g;->a:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->prepareToDraw()V

    const/4 v2, 0x0

    iput-boolean v2, v0, LU0/D;->d:Z

    invoke-interface/range {p1 .. p1}, LQ0/d;->a()J

    move-result-wide v2

    iput-wide v2, v0, LU0/D;->j:J

    :goto_8
    if-eqz v1, :cond_d

    :goto_9
    move-object/from16 v27, v1

    move-object/from16 v1, v25

    goto :goto_a

    :cond_d
    invoke-virtual {v5}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LO0/n;

    if-eqz v1, :cond_e

    invoke-virtual {v5}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LO0/n;

    goto :goto_9

    :cond_e
    iget-object v1, v0, LU0/D;->h:LO0/n;

    goto :goto_9

    :goto_a
    iget-object v2, v1, LU0/a;->a:LO0/g;

    if-eqz v2, :cond_f

    goto :goto_b

    :cond_f
    const-string v3, "drawCachedImage must be invoked first before attempting to draw the result into another destination"

    invoke-static {v3}, Ld1/a;->b(Ljava/lang/String;)V

    :goto_b
    iget-wide v3, v1, LU0/a;->c:J

    const-wide/16 v24, 0x0

    const/16 v29, 0x35a

    const-wide/16 v18, 0x0

    const-wide/16 v22, 0x0

    const/16 v28, 0x0

    move-object/from16 v16, p1

    move-object/from16 v17, v2

    move-wide/from16 v20, v3

    move/from16 v26, p2

    invoke-static/range {v16 .. v29}, LQ0/d;->u0(LQ0/d;LO0/g;JJJJFLO0/n;II)V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Params: \tname: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, LU0/D;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n\tviewportWidth: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, LU0/D;->i:Lv0/g0;

    invoke-virtual {v1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LN0/e;

    iget-wide v2, v2, LN0/e;->a:J

    const/16 v4, 0x20

    shr-long/2addr v2, v4

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, "\n\tviewportHeight: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LN0/e;

    iget-wide v1, v1, LN0/e;->a:J

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "toString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method
