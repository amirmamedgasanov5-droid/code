.class public final Ls0/I;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:Ls0/Y;

.field public final synthetic J:J

.field public final synthetic K:J

.field public final synthetic L:J

.field public final synthetic M:J

.field public final synthetic N:F

.field public final synthetic O:F

.field public final synthetic P:LK4/e;

.field public final synthetic Q:LK4/f;


# direct methods
.method public constructor <init>(Ls0/Y;JJJJFFLK4/e;LK4/f;)V
    .locals 0

    iput-object p1, p0, Ls0/I;->I:Ls0/Y;

    iput-wide p2, p0, Ls0/I;->J:J

    iput-wide p4, p0, Ls0/I;->K:J

    iput-wide p6, p0, Ls0/I;->L:J

    iput-wide p8, p0, Ls0/I;->M:J

    iput p10, p0, Ls0/I;->N:F

    iput p11, p0, Ls0/I;->O:F

    iput-object p12, p0, Ls0/I;->P:LK4/e;

    iput-object p13, p0, Ls0/I;->Q:LK4/f;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 28

    move-object/from16 v0, p0

    move-object/from16 v11, p1

    check-cast v11, LQ0/d;

    sget-object v2, Ls0/K;->a:Ls0/K;

    iget-object v2, v0, Ls0/I;->I:Ls0/Y;

    iget-object v12, v2, Ls0/Y;->f:[F

    invoke-virtual {v2}, Ls0/Y;->c()F

    move-result v13

    iget-object v3, v2, Ls0/Y;->i:Lv0/c0;

    invoke-virtual {v3}, Lv0/c0;->h()F

    move-result v3

    invoke-interface {v11, v3}, LD1/c;->U0(F)F

    move-result v3

    const/4 v14, 0x0

    invoke-interface {v11, v14}, LD1/c;->L0(I)F

    move-result v4

    iget-object v2, v2, Ls0/Y;->j:Lv0/c0;

    invoke-virtual {v2}, Lv0/c0;->h()F

    move-result v2

    invoke-interface {v11, v2}, LD1/c;->U0(F)F

    move-result v2

    invoke-interface {v11}, LQ0/d;->S()J

    move-result-wide v5

    invoke-static {v5, v6}, LN0/b;->f(J)F

    move-result v5

    const/4 v15, 0x0

    invoke-static {v15, v5}, LO3/X2;->a(FF)J

    move-result-wide v16

    invoke-interface {v11}, LQ0/d;->a()J

    move-result-wide v5

    invoke-static {v5, v6}, LN0/e;->d(J)F

    move-result v5

    invoke-interface {v11}, LQ0/d;->S()J

    move-result-wide v6

    invoke-static {v6, v7}, LN0/b;->f(J)F

    move-result v6

    invoke-static {v5, v6}, LO3/X2;->a(FF)J

    move-result-wide v18

    invoke-interface {v11, v3}, LD1/c;->o0(F)F

    move-result v10

    invoke-static/range {v16 .. v17}, LN0/b;->e(J)F

    move-result v3

    invoke-static/range {v18 .. v19}, LN0/b;->e(J)F

    move-result v5

    invoke-static/range {v16 .. v17}, LN0/b;->e(J)F

    move-result v6

    sub-float/2addr v5, v6

    mul-float/2addr v5, v13

    add-float/2addr v5, v3

    invoke-interface {v11}, LQ0/d;->S()J

    move-result-wide v6

    invoke-static {v6, v7}, LN0/b;->f(J)F

    move-result v3

    invoke-static {v5, v3}, LO3/X2;->a(FF)J

    move-result-wide v20

    invoke-static/range {v16 .. v17}, LN0/b;->e(J)F

    move-result v3

    invoke-static/range {v18 .. v19}, LN0/b;->e(J)F

    move-result v5

    invoke-static/range {v16 .. v17}, LN0/b;->e(J)F

    move-result v6

    sub-float/2addr v5, v6

    mul-float/2addr v5, v15

    add-float/2addr v5, v3

    invoke-interface {v11}, LQ0/d;->S()J

    move-result-wide v6

    invoke-static {v6, v7}, LN0/b;->f(J)F

    move-result v3

    invoke-static {v5, v3}, LO3/X2;->a(FF)J

    move-result-wide v22

    const/4 v3, 0x2

    int-to-float v3, v3

    div-float v24, v10, v3

    iget v5, v0, Ls0/I;->O:F

    invoke-interface {v11, v5}, LD1/c;->o0(F)F

    move-result v25

    int-to-float v5, v14

    iget v6, v0, Ls0/I;->N:F

    invoke-static {v6, v5}, Ljava/lang/Float;->compare(FF)I

    move-result v5

    if-lez v5, :cond_0

    invoke-interface {v11, v4}, LD1/c;->o0(F)F

    invoke-interface {v11, v6}, LD1/c;->o0(F)F

    invoke-interface {v11, v2}, LD1/c;->o0(F)F

    move-result v2

    div-float/2addr v2, v3

    invoke-interface {v11, v6}, LD1/c;->o0(F)F

    move-result v3

    add-float/2addr v3, v2

    move/from16 v26, v3

    goto :goto_0

    :cond_0
    move/from16 v26, v15

    :goto_0
    invoke-static/range {v20 .. v21}, LN0/b;->e(J)F

    move-result v2

    invoke-static/range {v18 .. v19}, LN0/b;->e(J)F

    move-result v3

    sub-float v3, v3, v26

    sub-float v3, v3, v24

    cmpg-float v2, v2, v3

    iget-object v9, v0, Ls0/I;->P:LK4/e;

    if-gez v2, :cond_1

    invoke-static/range {v20 .. v21}, LN0/b;->e(J)F

    move-result v2

    add-float v2, v2, v26

    invoke-static/range {v18 .. v19}, LN0/b;->e(J)F

    move-result v27

    invoke-static {v2, v15}, LO3/X2;->a(FF)J

    move-result-wide v3

    sub-float v2, v27, v2

    invoke-static {v2, v10}, LO3/a3;->a(FF)J

    move-result-wide v5

    iget-wide v7, v0, Ls0/I;->J:J

    move-object v2, v11

    move-object v14, v9

    move/from16 v9, v25

    move v1, v10

    move/from16 v10, v24

    invoke-static/range {v2 .. v10}, Ls0/K;->c(LQ0/d;JJJFF)V

    if-eqz v14, :cond_2

    sub-float v2, v27, v24

    invoke-interface {v11}, LQ0/d;->S()J

    move-result-wide v3

    invoke-static {v3, v4}, LN0/b;->f(J)F

    move-result v3

    invoke-static {v2, v3}, LO3/X2;->a(FF)J

    move-result-wide v2

    new-instance v4, LN0/b;

    invoke-direct {v4, v2, v3}, LN0/b;-><init>(J)V

    invoke-interface {v14, v11, v4}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_1
    move-object v14, v9

    move v1, v10

    :cond_2
    :goto_1
    invoke-static/range {v20 .. v21}, LN0/b;->e(J)F

    move-result v2

    sub-float v2, v2, v26

    sub-float/2addr v2, v15

    cmpl-float v3, v2, v24

    if-lez v3, :cond_3

    invoke-static {v15, v15}, LO3/X2;->a(FF)J

    move-result-wide v3

    invoke-static {v2, v1}, LO3/a3;->a(FF)J

    move-result-wide v5

    iget-wide v7, v0, Ls0/I;->K:J

    move-object v2, v11

    move/from16 v9, v24

    move/from16 v10, v25

    invoke-static/range {v2 .. v10}, Ls0/K;->c(LQ0/d;JJJFF)V

    :cond_3
    invoke-static/range {v16 .. v17}, LN0/b;->e(J)F

    move-result v1

    add-float v1, v1, v24

    invoke-static/range {v16 .. v17}, LN0/b;->f(J)F

    move-result v2

    invoke-static {v1, v2}, LO3/X2;->a(FF)J

    move-result-wide v1

    invoke-static/range {v18 .. v19}, LN0/b;->e(J)F

    move-result v3

    sub-float v3, v3, v24

    invoke-static/range {v18 .. v19}, LN0/b;->f(J)F

    move-result v4

    invoke-static {v3, v4}, LO3/X2;->a(FF)J

    move-result-wide v3

    invoke-static/range {v22 .. v23}, LN0/b;->e(J)F

    invoke-static/range {v22 .. v23}, LN0/b;->e(J)F

    invoke-static/range {v20 .. v21}, LN0/b;->e(J)F

    move-result v5

    sub-float v5, v5, v26

    invoke-static/range {v20 .. v21}, LN0/b;->e(J)F

    move-result v6

    add-float v6, v6, v26

    array-length v7, v12

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_2
    if-ge v8, v7, :cond_9

    aget v10, v12, v8

    const/16 v16, 0x1

    add-int/lit8 v17, v9, 0x1

    if-eqz v14, :cond_4

    array-length v15, v12

    add-int/lit8 v15, v15, -0x1

    if-ne v9, v15, :cond_4

    move-wide/from16 v23, v1

    move/from16 v18, v8

    move-object v10, v12

    move/from16 v20, v13

    const/4 v1, 0x1

    move v12, v7

    goto/16 :goto_7

    :cond_4
    cmpl-float v9, v10, v13

    if-gtz v9, :cond_6

    const/4 v9, 0x0

    cmpg-float v15, v10, v9

    if-gez v15, :cond_5

    goto :goto_3

    :cond_5
    const/16 v16, 0x0

    goto :goto_4

    :cond_6
    const/4 v9, 0x0

    :goto_3
    const/16 v16, 0x1

    :goto_4
    const/16 v15, 0x20

    move/from16 v18, v10

    shr-long v9, v1, v15

    long-to-int v9, v9

    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    move-object v10, v12

    move/from16 v20, v13

    shr-long v12, v3, v15

    long-to-int v12, v12

    invoke-static {v12}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v12

    move/from16 v13, v18

    invoke-static {v9, v12, v13}, LO3/H;->b(FFF)F

    move-result v9

    const-wide v21, 0xffffffffL

    move v12, v7

    move/from16 v18, v8

    and-long v7, v1, v21

    long-to-int v7, v7

    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    move-wide/from16 v23, v1

    and-long v1, v3, v21

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    invoke-static {v7, v1, v13}, LO3/H;->b(FFF)F

    move-result v1

    invoke-static {v9}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v7, v2

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v1, v1

    shl-long/2addr v7, v15

    and-long v1, v1, v21

    or-long/2addr v1, v7

    invoke-static {v1, v2}, LN0/b;->e(J)F

    move-result v1

    invoke-interface {v11}, LQ0/d;->S()J

    move-result-wide v7

    invoke-static {v7, v8}, LN0/b;->f(J)F

    move-result v2

    invoke-static {v1, v2}, LO3/X2;->a(FF)J

    move-result-wide v1

    invoke-static {v1, v2}, LN0/b;->e(J)F

    move-result v7

    cmpl-float v8, v7, v5

    if-ltz v8, :cond_7

    cmpg-float v7, v7, v6

    if-gtz v7, :cond_7

    :goto_5
    const/4 v1, 0x1

    goto :goto_7

    :cond_7
    new-instance v7, LN0/b;

    invoke-direct {v7, v1, v2}, LN0/b;-><init>(J)V

    if-eqz v16, :cond_8

    iget-wide v1, v0, Ls0/I;->L:J

    goto :goto_6

    :cond_8
    iget-wide v1, v0, Ls0/I;->M:J

    :goto_6
    new-instance v8, LO0/u;

    invoke-direct {v8, v1, v2}, LO0/u;-><init>(J)V

    iget-object v1, v0, Ls0/I;->Q:LK4/f;

    invoke-interface {v1, v11, v7, v8}, LK4/f;->d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5

    :goto_7
    add-int/lit8 v8, v18, 0x1

    move v7, v12

    move/from16 v9, v17

    move/from16 v13, v20

    move-wide/from16 v1, v23

    const/4 v15, 0x0

    move-object v12, v10

    goto/16 :goto_2

    :cond_9
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method
