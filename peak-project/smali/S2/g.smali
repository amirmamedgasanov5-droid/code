.class public final synthetic LS2/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:LO0/g;

.field public final synthetic J:LO0/g;

.field public final synthetic K:Lr1/L;

.field public final synthetic L:LO0/g;

.field public final synthetic M:LO0/g;

.field public final synthetic N:Lv0/e0;

.field public final synthetic O:Lv0/Y;

.field public final synthetic P:Lv0/d0;

.field public final synthetic Q:LO0/g;

.field public final synthetic R:LO0/g;

.field public final synthetic S:LO0/g;

.field public final synthetic T:LO0/g;

.field public final synthetic U:LO0/g;

.field public final synthetic V:LO0/g;

.field public final synthetic W:LO0/g;


# direct methods
.method public synthetic constructor <init>(LO0/g;LO0/g;Lr1/L;LO0/g;LO0/g;Lv0/e0;Lv0/Y;Lv0/d0;LO0/g;LO0/g;LO0/g;LO0/g;LO0/g;LO0/g;LO0/g;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LS2/g;->I:LO0/g;

    iput-object p2, p0, LS2/g;->J:LO0/g;

    iput-object p3, p0, LS2/g;->K:Lr1/L;

    iput-object p4, p0, LS2/g;->L:LO0/g;

    iput-object p5, p0, LS2/g;->M:LO0/g;

    iput-object p6, p0, LS2/g;->N:Lv0/e0;

    iput-object p7, p0, LS2/g;->O:Lv0/Y;

    iput-object p8, p0, LS2/g;->P:Lv0/d0;

    iput-object p9, p0, LS2/g;->Q:LO0/g;

    iput-object p10, p0, LS2/g;->R:LO0/g;

    iput-object p11, p0, LS2/g;->S:LO0/g;

    iput-object p12, p0, LS2/g;->T:LO0/g;

    iput-object p13, p0, LS2/g;->U:LO0/g;

    iput-object p14, p0, LS2/g;->V:LO0/g;

    iput-object p15, p0, LS2/g;->W:LO0/g;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 31

    move-object/from16 v0, p0

    move-object/from16 v11, p1

    check-cast v11, LQ0/d;

    const-string v2, "$this$Canvas"

    invoke-static {v11, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v11}, LQ0/d;->a()J

    move-result-wide v2

    const/16 v12, 0x20

    shr-long/2addr v2, v12

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    const/high16 v3, 0x42f00000    # 120.0f

    div-float v13, v2, v3

    iget-object v2, v0, LS2/g;->N:Lv0/e0;

    invoke-virtual {v2}, Lv0/e0;->h()J

    iget-object v2, v0, LS2/g;->I:LO0/g;

    const/4 v14, 0x0

    invoke-static {v11, v13, v2, v14, v14}, LS2/k;->b(LQ0/d;FLO0/g;FF)V

    iget-object v2, v0, LS2/g;->O:Lv0/Y;

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    move-object v15, v2

    check-cast v15, LS2/b;

    if-eqz v15, :cond_13

    iget-object v2, v0, LS2/g;->P:Lv0/d0;

    invoke-virtual {v2}, Lv0/d0;->h()I

    move-result v2

    if-eqz v2, :cond_13

    iget-object v10, v15, LS2/b;->p:Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_0
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/high16 v17, 0x40c00000    # 6.0f

    const/high16 v18, 0x41400000    # 12.0f

    const/high16 v19, 0x40800000    # 4.0f

    const/high16 v20, 0x41000000    # 8.0f

    const-wide v21, 0xffffffffL

    if-eqz v2, :cond_1

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v9, v2

    check-cast v9, LS2/n;

    iget v2, v9, LS2/n;->c:F

    cmpg-float v3, v20, v2

    if-gtz v3, :cond_0

    const/high16 v3, 0x43480000    # 200.0f

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_0

    const-wide v23, 0xffa8171bL

    invoke-static/range {v23 .. v24}, LO0/q;->d(J)J

    move-result-wide v3

    iget v2, v9, LS2/n;->b:F

    sub-float v2, v2, v19

    mul-float/2addr v2, v13

    const/high16 v5, 0x43620000    # 226.0f

    mul-float/2addr v5, v13

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v6, v2

    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v1, v2

    shl-long v5, v6, v12

    and-long v1, v1, v21

    or-long/2addr v5, v1

    mul-float v20, v20, v13

    invoke-static/range {v20 .. v20}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v1, v1

    invoke-static {v13}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v7

    int-to-long v7, v7

    shl-long/2addr v1, v12

    and-long v7, v7, v21

    or-long/2addr v7, v1

    const/16 v1, 0x78

    const/16 v19, 0x0

    move-object v2, v11

    move-object v14, v9

    move-object/from16 v9, v19

    move-object/from16 v25, v10

    move v10, v1

    invoke-static/range {v2 .. v10}, LQ0/d;->J0(LQ0/d;JJJLQ0/g;I)V

    invoke-static/range {v23 .. v24}, LO0/q;->d(J)J

    move-result-wide v3

    iget v1, v14, LS2/n;->b:F

    sub-float v1, v1, v17

    mul-float/2addr v1, v13

    const/high16 v2, 0x43630000    # 227.0f

    mul-float/2addr v2, v13

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v5, v1

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v1, v1

    shl-long/2addr v5, v12

    and-long v1, v1, v21

    or-long/2addr v5, v1

    mul-float v18, v18, v13

    const v1, 0x3f19999a    # 0.6f

    mul-float/2addr v1, v13

    invoke-static/range {v18 .. v18}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v7, v2

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v1, v1

    shl-long/2addr v7, v12

    and-long v1, v1, v21

    or-long/2addr v7, v1

    const/16 v10, 0x78

    const/4 v9, 0x0

    move-object v2, v11

    invoke-static/range {v2 .. v10}, LQ0/d;->J0(LQ0/d;JJJLQ0/g;I)V

    goto :goto_1

    :cond_0
    move-object/from16 v25, v10

    :goto_1
    move-object/from16 v10, v25

    const/4 v14, 0x0

    goto/16 :goto_0

    :cond_1
    move-object/from16 v25, v10

    iget-object v1, v15, LS2/b;->q:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v14, 0x2

    const/high16 v3, 0x40000000    # 2.0f

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LS2/r;

    iget-object v4, v2, LS2/r;->a:LS2/q;

    invoke-virtual {v4}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    if-eqz v4, :cond_4

    const/4 v5, 0x1

    if-eq v4, v5, :cond_3

    if-ne v4, v14, :cond_2

    iget-object v4, v0, LS2/g;->S:LO0/g;

    goto :goto_3

    :cond_2
    new-instance v1, LD2/c;

    invoke-direct {v1}, Ljava/lang/RuntimeException;-><init>()V

    throw v1

    :cond_3
    iget-object v4, v0, LS2/g;->R:LO0/g;

    goto :goto_3

    :cond_4
    iget-object v4, v0, LS2/g;->Q:LO0/g;

    :goto_3
    iget v5, v2, LS2/r;->b:F

    iget-object v6, v4, LO0/g;->a:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v6, v3

    sub-float/2addr v5, v6

    iget v2, v2, LS2/r;->c:F

    iget-object v6, v4, LO0/g;->a:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v6, v3

    sub-float/2addr v2, v6

    invoke-static {v11, v13, v4, v5, v2}, LS2/k;->b(LQ0/d;FLO0/g;FF)V

    goto :goto_2

    :cond_5
    invoke-virtual/range {v25 .. v25}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LS2/n;

    iget-object v4, v2, LS2/n;->a:LS2/o;

    invoke-virtual {v4}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    if-eqz v4, :cond_9

    const/4 v5, 0x1

    if-eq v4, v5, :cond_8

    if-eq v4, v14, :cond_7

    const/4 v5, 0x3

    if-ne v4, v5, :cond_6

    iget-object v4, v0, LS2/g;->W:LO0/g;

    goto :goto_5

    :cond_6
    new-instance v1, LD2/c;

    invoke-direct {v1}, Ljava/lang/RuntimeException;-><init>()V

    throw v1

    :cond_7
    iget-object v4, v0, LS2/g;->V:LO0/g;

    goto :goto_5

    :cond_8
    iget-object v4, v0, LS2/g;->U:LO0/g;

    goto :goto_5

    :cond_9
    iget-object v4, v0, LS2/g;->T:LO0/g;

    :goto_5
    iget v5, v2, LS2/n;->b:F

    iget-object v6, v4, LO0/g;->a:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v6, v3

    sub-float/2addr v5, v6

    iget v2, v2, LS2/n;->c:F

    iget-object v6, v4, LO0/g;->a:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v6, v3

    sub-float/2addr v2, v6

    invoke-static {v11, v13, v4, v5, v2}, LS2/k;->b(LQ0/d;FLO0/g;FF)V

    goto :goto_4

    :cond_a
    iget v1, v15, LS2/b;->g:F

    const/4 v2, 0x0

    cmpl-float v4, v1, v2

    const/16 v16, 0x0

    if-lez v4, :cond_b

    mul-float v1, v1, v18

    float-to-int v1, v1

    rem-int/2addr v1, v14

    if-nez v1, :cond_b

    const/4 v1, 0x1

    goto :goto_6

    :cond_b
    move/from16 v1, v16

    :goto_6
    const-wide v4, 0xff0d0d0fL

    invoke-static {v4, v5}, LO0/q;->d(J)J

    move-result-wide v4

    iget v2, v15, LS2/b;->b:F

    sub-float v2, v2, v20

    mul-float/2addr v2, v13

    const/high16 v6, 0x435e0000    # 222.0f

    mul-float/2addr v6, v13

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v7, v2

    invoke-static {v6}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v9, v2

    shl-long v6, v7, v12

    and-long v8, v9, v21

    or-long/2addr v6, v8

    const/high16 v2, 0x41800000    # 16.0f

    mul-float/2addr v2, v13

    mul-float v23, v13, v3

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v2, v2

    invoke-static/range {v23 .. v23}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v8

    int-to-long v8, v8

    shl-long/2addr v2, v12

    and-long v8, v8, v21

    or-long/2addr v8, v2

    const/16 v10, 0x78

    const/16 v24, 0x0

    move-object v2, v11

    move-wide v3, v4

    move-wide v5, v6

    move-wide v7, v8

    move-object/from16 v9, v24

    invoke-static/range {v2 .. v10}, LQ0/d;->J0(LQ0/d;JJJLQ0/g;I)V

    if-nez v1, :cond_c

    iget v1, v15, LS2/b;->b:F

    sub-float v1, v1, v20

    const/high16 v2, 0x43470000    # 199.0f

    iget-object v3, v0, LS2/g;->J:LO0/g;

    invoke-static {v11, v13, v3, v1, v2}, LS2/k;->b(LQ0/d;FLO0/g;FF)V

    :cond_c
    iget-boolean v1, v15, LS2/b;->f:Z

    if-eqz v1, :cond_d

    const-wide v1, 0xff64d2ffL

    invoke-static {v1, v2}, LO0/q;->d(J)J

    move-result-wide v3

    const/high16 v1, 0x41700000    # 15.0f

    mul-float v5, v13, v1

    iget v1, v15, LS2/b;->b:F

    mul-float/2addr v1, v13

    const/high16 v2, 0x43530000    # 211.0f

    mul-float/2addr v2, v13

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v6, v1

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v1, v1

    shl-long/2addr v6, v12

    and-long v1, v1, v21

    or-long/2addr v6, v1

    new-instance v8, LQ0/g;

    const/high16 v1, 0x3fc00000    # 1.5f

    mul-float v26, v13, v1

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v27, 0x0

    const/16 v30, 0x1e

    move-object/from16 v25, v8

    invoke-direct/range {v25 .. v30}, LQ0/g;-><init>(FFIII)V

    const/16 v9, 0x68

    move-object v2, v11

    invoke-static/range {v2 .. v9}, LQ0/d;->W(LQ0/d;JFJLQ0/g;I)V

    :cond_d
    iget v1, v15, LS2/b;->h:F

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_e

    const v1, 0x220a84ff

    invoke-static {v1}, LO0/q;->c(I)J

    move-result-wide v3

    invoke-interface {v11}, LQ0/d;->a()J

    move-result-wide v7

    const-wide/16 v5, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x78

    move-object v2, v11

    invoke-static/range {v2 .. v10}, LQ0/d;->J0(LQ0/d;JJJLQ0/g;I)V

    :cond_e
    iget v1, v15, LS2/b;->n:F

    const/4 v2, 0x0

    cmpl-float v3, v1, v2

    if-lez v3, :cond_10

    mul-float v1, v1, v19

    float-to-int v1, v1

    rem-int/2addr v1, v14

    if-nez v1, :cond_f

    const/16 v1, 0x55

    goto :goto_7

    :cond_f
    const/16 v1, 0x22

    :goto_7
    shl-int/lit8 v1, v1, 0x18

    const v2, 0xff383c

    or-int/2addr v1, v2

    invoke-static {v1}, LO0/q;->c(I)J

    move-result-wide v3

    invoke-interface {v11}, LQ0/d;->a()J

    move-result-wide v5

    shr-long/2addr v5, v12

    long-to-int v2, v5

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    const/high16 v5, 0x40400000    # 3.0f

    mul-float v14, v13, v5

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v5, v2

    invoke-static {v14}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v7, v2

    shl-long/2addr v5, v12

    and-long v7, v7, v21

    or-long/2addr v7, v5

    const-wide/16 v5, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x78

    move-object v2, v11

    invoke-static/range {v2 .. v10}, LQ0/d;->J0(LQ0/d;JJJLQ0/g;I)V

    invoke-static {v1}, LO0/q;->c(I)J

    move-result-wide v3

    invoke-interface {v11}, LQ0/d;->a()J

    move-result-wide v1

    and-long v1, v1, v21

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    sub-float/2addr v1, v14

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    int-to-long v5, v5

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v1, v1

    shl-long/2addr v5, v12

    and-long v1, v1, v21

    or-long/2addr v5, v1

    invoke-interface {v11}, LQ0/d;->a()J

    move-result-wide v1

    shr-long/2addr v1, v12

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v1, v1

    invoke-static {v14}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v7

    int-to-long v7, v7

    shl-long/2addr v1, v12

    and-long v7, v7, v21

    or-long/2addr v7, v1

    const/16 v10, 0x78

    const/4 v9, 0x0

    move-object v2, v11

    invoke-static/range {v2 .. v10}, LQ0/d;->J0(LQ0/d;JJJLQ0/g;I)V

    :cond_10
    const-wide v1, 0xcc0d0d0fL

    invoke-static {v1, v2}, LO0/q;->d(J)J

    move-result-wide v3

    const/high16 v1, 0x40a00000    # 5.0f

    mul-float/2addr v1, v13

    invoke-static/range {v23 .. v23}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v5, v2

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v1, v1

    shl-long/2addr v5, v12

    and-long v1, v1, v21

    or-long/2addr v5, v1

    const/high16 v1, 0x42380000    # 46.0f

    mul-float/2addr v1, v13

    const/high16 v2, 0x41a00000    # 20.0f

    mul-float/2addr v2, v13

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v7, v1

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v1, v1

    shl-long/2addr v7, v12

    and-long v1, v1, v21

    or-long/2addr v7, v1

    const/16 v10, 0x78

    const/4 v9, 0x0

    move-object v2, v11

    invoke-static/range {v2 .. v10}, LQ0/d;->J0(LQ0/d;JJJLQ0/g;I)V

    const-string v1, "score"

    invoke-static {v1}, LK2/c;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    mul-float v1, v13, v19

    mul-float v10, v13, v17

    const-wide v2, 0xff8e8e93L

    invoke-static {v2, v3}, LO0/q;->d(J)J

    move-result-wide v7

    iget-object v12, v0, LS2/g;->K:Lr1/L;

    move-object v2, v11

    move-object v3, v12

    move v5, v1

    move v6, v10

    move v9, v10

    invoke-static/range {v2 .. v9}, LS2/k;->e(LQ0/d;Lr1/L;Ljava/lang/String;FFJF)V

    iget v2, v15, LS2/b;->j:F

    float-to-int v2, v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x4

    invoke-static {v3, v2}, LS4/j;->s(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    mul-float v18, v18, v13

    const/high16 v14, 0x41100000    # 9.0f

    mul-float v9, v13, v14

    sget-wide v7, LS2/k;->b:J

    move-object v2, v11

    move-object v3, v12

    move v5, v1

    move/from16 v6, v18

    invoke-static/range {v2 .. v9}, LS2/k;->e(LQ0/d;Lr1/L;Ljava/lang/String;FFJF)V

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v2, v15, LS2/b;->k:F

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x1

    invoke-static {v2, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v2

    const-string v3, "%.1f"

    invoke-static {v1, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "x"

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/high16 v1, 0x42580000    # 54.0f

    mul-float v5, v13, v1

    const-wide v1, 0xff34c759L

    invoke-static {v1, v2}, LO0/q;->d(J)J

    move-result-wide v7

    mul-float v9, v13, v20

    move-object v2, v11

    move-object v3, v12

    move v6, v10

    invoke-static/range {v2 .. v9}, LS2/k;->e(LQ0/d;Lr1/L;Ljava/lang/String;FFJF)V

    move/from16 v1, v16

    :goto_8
    const/high16 v10, 0x40e00000    # 7.0f

    iget v2, v15, LS2/b;->d:I

    if-ge v1, v2, :cond_12

    iget v3, v15, LS2/b;->e:I

    if-ge v1, v3, :cond_11

    iget-object v3, v0, LS2/g;->L:LO0/g;

    goto :goto_9

    :cond_11
    iget-object v3, v0, LS2/g;->M:LO0/g;

    :goto_9
    sub-int/2addr v2, v1

    int-to-float v2, v2

    mul-float/2addr v2, v14

    const/high16 v4, 0x42e80000    # 116.0f

    sub-float/2addr v4, v2

    invoke-static {v11, v13, v3, v4, v10}, LS2/k;->b(LQ0/d;FLO0/g;FF)V

    const/4 v2, 0x1

    add-int/2addr v1, v2

    goto :goto_8

    :cond_12
    iget-object v1, v15, LS2/b;->r:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LS2/s;

    iget v3, v2, LS2/s;->e:F

    const v4, 0x3f666666    # 0.9f

    div-float/2addr v3, v4

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v14, 0x0

    invoke-static {v3, v14, v4}, LO3/y3;->d(FFF)F

    move-result v3

    sget-object v4, LK2/c;->a:Lv0/g0;

    iget-object v4, v2, LS2/s;->a:Ljava/lang/String;

    invoke-static {v4}, LK2/c;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget v5, v2, LS2/s;->b:F

    mul-float/2addr v5, v13

    sub-float v5, v5, v18

    iget v6, v2, LS2/s;->c:F

    mul-float/2addr v6, v13

    iget-wide v7, v2, LS2/s;->d:J

    invoke-static {v7, v8}, LO0/q;->d(J)J

    move-result-wide v7

    invoke-static {v7, v8, v3}, LO0/u;->b(JF)J

    move-result-wide v7

    mul-float v9, v13, v10

    move-object v2, v11

    move-object v3, v12

    invoke-static/range {v2 .. v9}, LS2/k;->e(LQ0/d;Lr1/L;Ljava/lang/String;FFJF)V

    goto :goto_a

    :cond_13
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method
