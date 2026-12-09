.class public final synthetic LE0/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, LE0/e;->I:I

    iput-object p2, p0, LE0/e;->J:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 44

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    iget v2, v1, LE0/e;->I:I

    packed-switch v2, :pswitch_data_0

    check-cast v0, Lg1/G0;

    const-string v2, "null cannot be cast to non-null type androidx.compose.foundation.lazy.layout.TraversablePrefetchStateNode"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lb0/e0;

    iget-object v0, v0, Lb0/e0;->W:Lb0/N;

    iget-object v2, v1, LE0/e;->J:Ljava/lang/Object;

    check-cast v2, Lkotlin/jvm/internal/u;

    iget-object v3, v2, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    if-eqz v3, :cond_0

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    filled-new-array {v0}, [Lb0/N;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->f([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v3

    :goto_0
    iput-object v3, v2, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    sget-object v0, Lg1/F0;->J:Lg1/F0;

    return-object v0

    :pswitch_0
    iget-object v2, v1, LE0/e;->J:Ljava/lang/Object;

    check-cast v2, LE0/k;

    if-eqz v2, :cond_1

    invoke-interface {v2, v0}, LE0/k;->e(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_1

    :cond_1
    const/4 v0, 0x1

    :goto_1
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_1
    check-cast v0, Lv0/H;

    new-instance v0, LH1/b;

    iget-object v2, v1, LE0/e;->J:Ljava/lang/Object;

    check-cast v2, Lb0/J;

    const/16 v3, 0x9

    invoke-direct {v0, v3, v2}, LH1/b;-><init>(ILjava/lang/Object;)V

    return-object v0

    :pswitch_2
    check-cast v0, Lv0/H;

    new-instance v0, LH1/b;

    iget-object v2, v1, LE0/e;->J:Ljava/lang/Object;

    check-cast v2, Lb0/E;

    const/4 v3, 0x7

    invoke-direct {v0, v3, v2}, LH1/b;-><init>(ILjava/lang/Object;)V

    return-object v0

    :pswitch_3
    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    neg-float v0, v0

    const/4 v2, 0x0

    cmpg-float v3, v0, v2

    iget-object v4, v1, LE0/e;->J:Ljava/lang/Object;

    check-cast v4, La0/s;

    if-gez v3, :cond_2

    invoke-virtual {v4}, La0/s;->a()Z

    move-result v3

    if-eqz v3, :cond_3

    :cond_2
    cmpl-float v3, v0, v2

    if-lez v3, :cond_4

    invoke-virtual {v4}, La0/s;->c()Z

    move-result v3

    if-nez v3, :cond_4

    :cond_3
    move v0, v2

    goto/16 :goto_5

    :cond_4
    iget v3, v4, La0/s;->h:F

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const/high16 v5, 0x3f000000    # 0.5f

    cmpg-float v3, v3, v5

    if-gtz v3, :cond_5

    goto :goto_2

    :cond_5
    const-string v3, "entered drag with non-zero pending scroll"

    invoke-static {v3}, LX/a;->c(Ljava/lang/String;)V

    :goto_2
    const/4 v3, 0x1

    iput-boolean v3, v4, La0/s;->d:Z

    iget v6, v4, La0/s;->h:F

    add-float/2addr v6, v0

    iput v6, v4, La0/s;->h:F

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    cmpl-float v6, v6, v5

    if-lez v6, :cond_a

    iget v6, v4, La0/s;->h:F

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v7

    iget-object v8, v4, La0/s;->f:Lv0/g0;

    invoke-virtual {v8}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, La0/n;

    iget-boolean v9, v4, La0/s;->b:Z

    xor-int/2addr v9, v3

    invoke-virtual {v8, v7, v9}, La0/n;->f(IZ)La0/n;

    move-result-object v8

    if-eqz v8, :cond_7

    iget-object v9, v4, La0/s;->c:La0/n;

    if-eqz v9, :cond_7

    invoke-virtual {v9, v7, v3}, La0/n;->f(IZ)La0/n;

    move-result-object v7

    if-eqz v7, :cond_6

    iput-object v7, v4, La0/s;->c:La0/n;

    goto :goto_3

    :cond_6
    const/4 v8, 0x0

    :cond_7
    :goto_3
    if-eqz v8, :cond_8

    iget-boolean v7, v4, La0/s;->b:Z

    invoke-virtual {v4, v8, v7, v3}, La0/s;->f(La0/n;ZZ)V

    sget-object v3, Lx4/n;->a:Lx4/n;

    iget-object v7, v4, La0/s;->v:Lv0/Y;

    invoke-interface {v7, v3}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    iget v3, v4, La0/s;->h:F

    sub-float/2addr v6, v3

    invoke-virtual {v4, v6, v8}, La0/s;->h(FLa0/n;)V

    goto :goto_4

    :cond_8
    iget-object v3, v4, La0/s;->k:Lg1/I;

    if-eqz v3, :cond_9

    invoke-virtual {v3}, Lg1/I;->k()V

    :cond_9
    iget v3, v4, La0/s;->h:F

    sub-float/2addr v6, v3

    invoke-virtual {v4}, La0/s;->g()La0/n;

    move-result-object v3

    invoke-virtual {v4, v6, v3}, La0/s;->h(FLa0/n;)V

    :cond_a
    :goto_4
    iget v3, v4, La0/s;->h:F

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpg-float v3, v3, v5

    if-gtz v3, :cond_b

    goto :goto_5

    :cond_b
    iget v3, v4, La0/s;->h:F

    sub-float/2addr v0, v3

    iput v2, v4, La0/s;->h:F

    :goto_5
    neg-float v0, v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    return-object v0

    :pswitch_4
    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    iget-object v0, v1, LE0/e;->J:Ljava/lang/Object;

    return-object v0

    :pswitch_5
    check-cast v0, Ljava/lang/String;

    const-string v2, "it"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "exercise/"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v2, v1, LE0/e;->J:Ljava/lang/Object;

    check-cast v2, Lx2/C;

    const/4 v3, 0x0

    const/4 v4, 0x6

    invoke-static {v2, v0, v3, v4}, Lx2/C;->m(Lx2/C;Ljava/lang/String;Lx2/F;I)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_6
    check-cast v0, Le1/W;

    iget-object v0, v1, LE0/e;->J:Ljava/lang/Object;

    check-cast v0, Lx0/b;

    iget-object v2, v0, Lx0/b;->I:[Ljava/lang/Object;

    iget v0, v0, Lx0/b;->K:I

    const/4 v3, 0x0

    :goto_6
    if-ge v3, v0, :cond_c

    aget-object v4, v2, v3

    check-cast v4, Le1/M;

    invoke-interface {v4}, Le1/M;->d()V

    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    :cond_c
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_7
    check-cast v0, Lf0/P;

    const-string v2, "$this$KeyboardActions"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v1, LE0/e;->J:Ljava/lang/Object;

    check-cast v0, LM0/j;

    check-cast v0, LM0/m;

    const/16 v2, 0x8

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-virtual {v0, v2, v3, v4}, LM0/m;->b(IZZ)Z

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_8
    check-cast v0, Lv0/H;

    const-string v2, "$this$DisposableEffect"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, LH1/b;

    iget-object v2, v1, LE0/e;->J:Ljava/lang/Object;

    check-cast v2, LW2/d;

    const/4 v3, 0x6

    invoke-direct {v0, v3, v2}, LH1/b;-><init>(ILjava/lang/Object;)V

    return-object v0

    :pswitch_9
    check-cast v0, Lv0/H;

    const-string v2, "$this$DisposableEffect"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v1, LE0/e;->J:Ljava/lang/Object;

    check-cast v0, Landroid/view/View;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/view/View;->setKeepScreenOn(Z)V

    new-instance v2, LH1/b;

    const/4 v3, 0x5

    invoke-direct {v2, v3, v0}, LH1/b;-><init>(ILjava/lang/Object;)V

    return-object v2

    :pswitch_a
    check-cast v0, LQ0/d;

    const-string v2, "$this$Canvas"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v1, LE0/e;->J:Ljava/lang/Object;

    check-cast v2, LX2/H;

    const/high16 v3, 0x3f800000    # 1.0f

    iget v4, v2, LX2/H;->a:F

    invoke-static {v4, v3}, LO3/y3;->a(FF)F

    move-result v3

    const v5, 0x3eb33333    # 0.35f

    mul-float/2addr v4, v5

    invoke-static {v0, v3, v4}, LX2/q;->m(LQ0/d;FF)F

    move-result v4

    const-wide v5, 0xff3a3a3cL

    invoke-static {v5, v6}, LO0/q;->d(J)J

    move-result-wide v5

    const/4 v7, 0x0

    invoke-static {v7}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v7

    int-to-long v7, v7

    invoke-static {v4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v9

    int-to-long v9, v9

    const/16 v14, 0x20

    shl-long/2addr v7, v14

    const-wide v11, 0xffffffffL

    and-long/2addr v9, v11

    or-long/2addr v7, v9

    invoke-interface {v0}, LQ0/d;->a()J

    move-result-wide v9

    shr-long/2addr v9, v14

    long-to-int v9, v9

    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    invoke-static {v9}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v9

    int-to-long v9, v9

    invoke-static {v4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v4

    move/from16 p1, v3

    int-to-long v3, v4

    shl-long/2addr v9, v14

    and-long/2addr v3, v11

    or-long/2addr v9, v3

    const/high16 v11, 0x40000000    # 2.0f

    const/4 v12, 0x0

    const/16 v13, 0x1f0

    move-object v4, v0

    invoke-static/range {v4 .. v13}, LQ0/d;->F(LQ0/d;JJJFII)V

    invoke-static {}, LO0/l;->a()LO0/j;

    move-result-object v5

    iget-object v2, v2, LX2/H;->b:[F

    array-length v3, v2

    const/4 v4, 0x0

    move v6, v4

    :goto_7
    if-ge v4, v3, :cond_e

    aget v7, v2, v4

    add-int/lit8 v8, v6, 0x1

    invoke-interface {v0}, LQ0/d;->a()J

    move-result-wide v9

    shr-long/2addr v9, v14

    long-to-int v9, v9

    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    int-to-float v10, v6

    mul-float/2addr v9, v10

    array-length v10, v2

    add-int/lit8 v10, v10, -0x1

    int-to-float v10, v10

    div-float/2addr v9, v10

    if-nez v6, :cond_d

    move/from16 v6, p1

    invoke-static {v0, v6, v7}, LX2/q;->m(LQ0/d;FF)F

    move-result v7

    invoke-virtual {v5, v9, v7}, LO0/j;->e(FF)V

    goto :goto_8

    :cond_d
    move/from16 v6, p1

    invoke-static {v0, v6, v7}, LX2/q;->m(LQ0/d;FF)F

    move-result v7

    invoke-virtual {v5, v9, v7}, LO0/j;->d(FF)V

    :goto_8
    add-int/lit8 v4, v4, 0x1

    move/from16 p1, v6

    move v6, v8

    goto :goto_7

    :cond_e
    const-wide v2, 0xffffa000L

    invoke-static {v2, v3}, LO0/q;->d(J)J

    move-result-wide v6

    new-instance v2, LQ0/g;

    const/4 v11, 0x1

    const/4 v12, 0x0

    const/high16 v9, 0x40a00000    # 5.0f

    const/4 v10, 0x0

    const/16 v13, 0x1a

    move-object v8, v2

    invoke-direct/range {v8 .. v13}, LQ0/g;-><init>(FFIII)V

    const/16 v9, 0x34

    move-object v4, v0

    invoke-static/range {v4 .. v9}, LQ0/d;->P(LQ0/d;LO0/j;JLQ0/g;I)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_b
    check-cast v0, LQ0/d;

    const-string v2, "$this$Canvas"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0}, LQ0/d;->a()J

    move-result-wide v2

    const/16 v11, 0x20

    shr-long/2addr v2, v11

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    int-to-float v3, v11

    div-float v12, v2, v3

    iget-object v2, v1, LE0/e;->J:Ljava/lang/Object;

    move-object v13, v2

    check-cast v13, [I

    array-length v14, v13

    const/4 v2, 0x0

    move v15, v2

    :goto_9
    if-ge v15, v14, :cond_10

    aget v2, v13, v15

    if-eqz v2, :cond_f

    sget-object v3, LW2/l;->a:[LO0/u;

    aget-object v2, v3, v2

    iget-wide v3, v2, LO0/u;->a:J

    rem-int/lit8 v2, v15, 0x20

    int-to-float v2, v2

    mul-float/2addr v2, v12

    div-int/lit8 v5, v15, 0x20

    int-to-float v5, v5

    mul-float/2addr v5, v12

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v6, v2

    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v8, v2

    shl-long v5, v6, v11

    const-wide v16, 0xffffffffL

    and-long v7, v8, v16

    or-long/2addr v5, v7

    const v2, 0x3f19999a    # 0.6f

    add-float/2addr v2, v12

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v7

    int-to-long v7, v7

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v9, v2

    shl-long/2addr v7, v11

    and-long v9, v9, v16

    or-long/2addr v7, v9

    const/16 v10, 0x78

    const/4 v9, 0x0

    move-object v2, v0

    invoke-static/range {v2 .. v10}, LQ0/d;->J0(LQ0/d;JJJLQ0/g;I)V

    :cond_f
    add-int/lit8 v15, v15, 0x1

    goto :goto_9

    :cond_10
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_c
    check-cast v0, LQ0/d;

    const-string v2, "$this$Canvas"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0}, LQ0/d;->a()J

    move-result-wide v2

    const/16 v11, 0x20

    shr-long/2addr v2, v11

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    const/16 v3, 0x28

    int-to-float v3, v3

    div-float v12, v2, v3

    iget-object v2, v1, LE0/e;->J:Ljava/lang/Object;

    move-object v13, v2

    check-cast v13, [LO0/u;

    array-length v14, v13

    const/4 v2, 0x0

    move v15, v2

    :goto_a
    if-ge v15, v14, :cond_12

    aget-object v2, v13, v15

    if-eqz v2, :cond_11

    rem-int/lit8 v3, v15, 0x28

    int-to-float v3, v3

    mul-float/2addr v3, v12

    div-int/lit8 v4, v15, 0x28

    int-to-float v4, v4

    mul-float/2addr v4, v12

    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    int-to-long v5, v3

    invoke-static {v4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    int-to-long v3, v3

    shl-long/2addr v5, v11

    const-wide v7, 0xffffffffL

    and-long/2addr v3, v7

    or-long/2addr v5, v3

    const v3, 0x3f19999a    # 0.6f

    add-float/2addr v3, v12

    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v4

    int-to-long v9, v4

    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    int-to-long v3, v3

    shl-long/2addr v9, v11

    and-long/2addr v3, v7

    or-long v7, v9, v3

    iget-wide v3, v2, LO0/u;->a:J

    const/4 v9, 0x0

    const/16 v10, 0x78

    move-object v2, v0

    invoke-static/range {v2 .. v10}, LQ0/d;->J0(LQ0/d;JJJLQ0/g;I)V

    :cond_11
    add-int/lit8 v15, v15, 0x1

    goto :goto_a

    :cond_12
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_d
    check-cast v0, LD1/f;

    iget v0, v0, LD1/f;->I:F

    iget-object v2, v1, LE0/e;->J:Ljava/lang/Object;

    check-cast v2, LL2/f;

    iget v2, v2, LL2/f;->b:F

    add-float/2addr v0, v2

    new-instance v2, LD1/f;

    invoke-direct {v2, v0}, LD1/f;-><init>(F)V

    return-object v2

    :pswitch_e
    check-cast v0, Landroid/content/Context;

    const-string v2, "it"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v1, LE0/e;->J:Ljava/lang/Object;

    check-cast v0, LL/m;

    return-object v0

    :pswitch_f
    check-cast v0, LD1/l;

    iget-wide v2, v0, LD1/l;->a:J

    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    long-to-int v0, v2

    int-to-float v0, v0

    iget-object v2, v1, LE0/e;->J:Ljava/lang/Object;

    check-cast v2, Lv0/c0;

    invoke-virtual {v2, v0}, Lv0/c0;->i(F)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_10
    check-cast v0, LN0/b;

    iget-object v2, v1, LE0/e;->J:Ljava/lang/Object;

    check-cast v2, LV/X0;

    iget-object v3, v2, LV/X0;->k:LV/z0;

    iget-wide v4, v0, LN0/b;->a:J

    iget v0, v2, LV/X0;->j:I

    invoke-virtual {v2, v3, v4, v5, v0}, LV/X0;->c(LV/z0;JI)J

    move-result-wide v2

    new-instance v0, LN0/b;

    invoke-direct {v0, v2, v3}, LN0/b;-><init>(J)V

    return-object v0

    :pswitch_11
    check-cast v0, Le1/v;

    iget-object v2, v1, LE0/e;->J:Ljava/lang/Object;

    check-cast v2, LV/P0;

    iget-object v2, v2, LV/P0;->o0:LV/i;

    iput-object v0, v2, LV/i;->b0:Le1/v;

    iget-boolean v0, v2, LV/i;->d0:Z

    if-eqz v0, :cond_13

    invoke-virtual {v2}, LV/i;->l1()LN0/c;

    move-result-object v0

    if-eqz v0, :cond_13

    iget-wide v3, v2, LV/i;->e0:J

    invoke-virtual {v2, v0, v3, v4}, LV/i;->m1(LN0/c;J)Z

    move-result v0

    if-nez v0, :cond_13

    const/4 v0, 0x1

    iput-boolean v0, v2, LV/i;->c0:Z

    invoke-virtual {v2}, LV/i;->n1()V

    :cond_13
    const/4 v0, 0x0

    iput-boolean v0, v2, LV/i;->d0:Z

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_12
    check-cast v0, La1/r;

    const/4 v2, 0x0

    invoke-static {v0, v2}, La1/q;->h(La1/r;Z)J

    move-result-wide v2

    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    iget-object v3, v1, LE0/e;->J:Ljava/lang/Object;

    check-cast v3, LP2/v;

    invoke-virtual {v3, v0, v2}, LP2/v;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, La1/r;->a()V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_13
    check-cast v0, La1/r;

    iget-object v0, v1, LE0/e;->J:Ljava/lang/Object;

    check-cast v0, Lf0/V;

    invoke-virtual {v0}, Lf0/V;->invoke()Ljava/lang/Object;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_14
    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    iget-object v2, v1, LE0/e;->J:Ljava/lang/Object;

    check-cast v2, LT/H0;

    iget-object v3, v2, LT/H0;->a:Lv0/d0;

    invoke-virtual {v3}, Lv0/d0;->h()I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v3, v0

    iget v4, v2, LT/H0;->e:F

    add-float/2addr v3, v4

    iget-object v4, v2, LT/H0;->d:Lv0/d0;

    invoke-virtual {v4}, Lv0/d0;->h()I

    move-result v4

    int-to-float v4, v4

    const/4 v5, 0x0

    invoke-static {v3, v5, v4}, LO3/y3;->d(FFF)F

    move-result v4

    cmpg-float v3, v3, v4

    if-nez v3, :cond_14

    const/4 v3, 0x1

    goto :goto_b

    :cond_14
    const/4 v3, 0x0

    :goto_b
    iget-object v5, v2, LT/H0;->a:Lv0/d0;

    invoke-virtual {v5}, Lv0/d0;->h()I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v4, v6

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v5}, Lv0/d0;->h()I

    move-result v7

    add-int/2addr v7, v6

    invoke-virtual {v5, v7}, Lv0/d0;->i(I)V

    int-to-float v5, v6

    sub-float v5, v4, v5

    iput v5, v2, LT/H0;->e:F

    if-nez v3, :cond_15

    move v0, v4

    :cond_15
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    return-object v0

    :pswitch_15
    check-cast v0, Lg1/G0;

    iget-object v2, v1, LE0/e;->J:Ljava/lang/Object;

    check-cast v2, Lkotlin/jvm/internal/q;

    iget-boolean v3, v2, Lkotlin/jvm/internal/q;->I:Z

    const/4 v4, 0x1

    if-nez v3, :cond_17

    const-string v3, "null cannot be cast to non-null type androidx.compose.foundation.gestures.ScrollableContainerNode"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, LV/A0;

    iget-boolean v0, v0, LV/A0;->W:Z

    if-eqz v0, :cond_16

    goto :goto_c

    :cond_16
    const/4 v0, 0x0

    goto :goto_d

    :cond_17
    :goto_c
    move v0, v4

    :goto_d
    iput-boolean v0, v2, Lkotlin/jvm/internal/q;->I:Z

    xor-int/2addr v0, v4

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_16
    check-cast v0, LL0/e;

    iget-object v2, v1, LE0/e;->J:Ljava/lang/Object;

    check-cast v2, LT/z;

    iget v3, v2, LT/z;->Z:F

    invoke-virtual {v0}, LL0/e;->j()F

    move-result v4

    mul-float/2addr v4, v3

    const/4 v3, 0x0

    cmpl-float v4, v4, v3

    if-ltz v4, :cond_33

    iget-object v4, v0, LL0/e;->I:LL0/b;

    invoke-interface {v4}, LL0/b;->a()J

    move-result-wide v4

    invoke-static {v4, v5}, LN0/e;->c(J)F

    move-result v4

    cmpl-float v4, v4, v3

    if-lez v4, :cond_33

    iget v4, v2, LT/z;->Z:F

    invoke-static {v4, v3}, LD1/f;->a(FF)Z

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    if-eqz v3, :cond_18

    move v3, v4

    goto :goto_e

    :cond_18
    iget v3, v2, LT/z;->Z:F

    invoke-virtual {v0}, LL0/e;->j()F

    move-result v5

    mul-float/2addr v5, v3

    float-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v5

    double-to-float v3, v5

    :goto_e
    iget-object v5, v0, LL0/e;->I:LL0/b;

    invoke-interface {v5}, LL0/b;->a()J

    move-result-wide v5

    invoke-static {v5, v6}, LN0/e;->c(J)F

    move-result v5

    const/4 v6, 0x2

    int-to-float v6, v6

    div-float/2addr v5, v6

    float-to-double v7, v5

    invoke-static {v7, v8}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v7

    double-to-float v5, v7

    invoke-static {v3, v5}, Ljava/lang/Math;->min(FF)F

    move-result v3

    div-float v5, v3, v6

    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v7

    int-to-long v7, v7

    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v9

    int-to-long v9, v9

    const/16 v11, 0x20

    shl-long/2addr v7, v11

    const-wide v12, 0xffffffffL

    and-long/2addr v9, v12

    or-long v14, v7, v9

    iget-object v7, v0, LL0/e;->I:LL0/b;

    invoke-interface {v7}, LL0/b;->a()J

    move-result-wide v7

    shr-long/2addr v7, v11

    long-to-int v7, v7

    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    sub-float/2addr v7, v3

    iget-object v8, v0, LL0/e;->I:LL0/b;

    invoke-interface {v8}, LL0/b;->a()J

    move-result-wide v8

    and-long/2addr v8, v12

    long-to-int v8, v8

    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    sub-float/2addr v8, v3

    invoke-static {v7}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v7

    int-to-long v9, v7

    invoke-static {v8}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v7

    int-to-long v7, v7

    shl-long/2addr v9, v11

    and-long/2addr v7, v12

    or-long v16, v9, v7

    mul-float v19, v3, v6

    iget-object v6, v0, LL0/e;->I:LL0/b;

    invoke-interface {v6}, LL0/b;->a()J

    move-result-wide v6

    invoke-static {v6, v7}, LN0/e;->c(J)F

    move-result v6

    cmpl-float v6, v19, v6

    const/4 v10, 0x0

    if-lez v6, :cond_19

    const/4 v6, 0x1

    goto :goto_f

    :cond_19
    move v6, v10

    :goto_f
    iget-object v8, v2, LT/z;->b0:LO0/P;

    iget-object v9, v0, LL0/e;->I:LL0/b;

    invoke-interface {v9}, LL0/b;->a()J

    move-result-wide v12

    iget-object v9, v0, LL0/e;->I:LL0/b;

    invoke-interface {v9}, LL0/b;->getLayoutDirection()LD1/m;

    move-result-object v9

    invoke-interface {v8, v12, v13, v9, v0}, LO0/P;->a(JLD1/m;LD1/c;)LO0/q;

    move-result-object v8

    instance-of v9, v8, LO0/H;

    if-eqz v9, :cond_29

    iget-object v3, v2, LT/z;->a0:LO0/S;

    check-cast v8, LO0/H;

    if-eqz v6, :cond_1a

    new-instance v2, LL2/n;

    const/16 v4, 0xb

    invoke-direct {v2, v8, v4, v3}, LL2/n;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v0, v2}, LL0/e;->c(LK4/c;)LC/f;

    move-result-object v0

    goto/16 :goto_1e

    :cond_1a
    if-eqz v3, :cond_1b

    iget-wide v12, v3, LO0/S;->e:J

    invoke-static {v12, v13, v4}, LO0/u;->b(JF)J

    move-result-wide v12

    new-instance v4, LO0/n;

    const/4 v6, 0x5

    invoke-direct {v4, v6, v12, v13}, LO0/n;-><init>(IJ)V

    const/4 v6, 0x1

    goto :goto_10

    :cond_1b
    move v6, v10

    const/4 v4, 0x0

    :goto_10
    iget-object v9, v8, LO0/H;->e:LO0/j;

    invoke-virtual {v9}, LO0/j;->c()LN0/c;

    move-result-object v9

    iget-object v12, v2, LT/z;->Y:LT/v;

    if-nez v12, :cond_1c

    new-instance v12, LT/v;

    invoke-direct {v12}, LT/v;-><init>()V

    iput-object v12, v2, LT/z;->Y:LT/v;

    :cond_1c
    iget-object v12, v2, LT/z;->Y:LT/v;

    invoke-static {v12}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v13, v12, LT/v;->d:LO0/j;

    if-nez v13, :cond_1d

    invoke-static {}, LO0/l;->a()LO0/j;

    move-result-object v13

    iput-object v13, v12, LT/v;->d:LO0/j;

    :cond_1d
    invoke-virtual {v13}, LO0/j;->g()V

    invoke-static {v13, v9}, LO0/j;->a(LO0/j;LN0/c;)V

    iget-object v12, v8, LO0/H;->e:LO0/j;

    invoke-virtual {v13, v13, v12, v10}, LO0/j;->f(LO0/j;LO0/j;I)Z

    new-instance v12, Lkotlin/jvm/internal/u;

    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    iget v14, v9, LN0/c;->c:F

    iget v15, v9, LN0/c;->a:F

    sub-float/2addr v14, v15

    move-object/from16 v16, v8

    float-to-double v7, v14

    invoke-static {v7, v8}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v7

    double-to-float v7, v7

    float-to-int v7, v7

    iget v8, v9, LN0/c;->d:F

    iget v14, v9, LN0/c;->b:F

    sub-float/2addr v8, v14

    move/from16 v18, v6

    float-to-double v5, v8

    invoke-static {v5, v6}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v5

    double-to-float v5, v5

    float-to-int v5, v5

    int-to-long v6, v7

    shl-long/2addr v6, v11

    move-object v8, v12

    int-to-long v11, v5

    const-wide v20, 0xffffffffL

    and-long v11, v11, v20

    or-long v5, v6, v11

    iget-object v2, v2, LT/z;->Y:LT/v;

    invoke-static {v2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v7, v2, LT/v;->a:LO0/g;

    iget-object v11, v2, LT/v;->b:LO0/s;

    if-eqz v7, :cond_1e

    invoke-virtual {v7}, LO0/g;->a()I

    move-result v12

    new-instance v10, LO0/D;

    invoke-direct {v10, v12}, LO0/D;-><init>(I)V

    goto :goto_11

    :cond_1e
    const/4 v10, 0x0

    :goto_11
    if-nez v10, :cond_1f

    const/4 v10, 0x0

    const/4 v12, 0x0

    goto :goto_12

    :cond_1f
    iget v10, v10, LO0/D;->a:I

    const/4 v12, 0x0

    invoke-static {v10, v12}, LO0/D;->a(II)Z

    move-result v10

    :goto_12
    if-nez v10, :cond_24

    if-eqz v7, :cond_20

    invoke-virtual {v7}, LO0/g;->a()I

    move-result v10

    new-instance v12, LO0/D;

    invoke-direct {v12, v10}, LO0/D;-><init>(I)V

    goto :goto_13

    :cond_20
    const/4 v12, 0x0

    :goto_13
    if-nez v12, :cond_21

    move/from16 v12, v18

    :goto_14
    const/4 v10, 0x0

    goto :goto_15

    :cond_21
    iget v10, v12, LO0/D;->a:I

    move/from16 v12, v18

    if-eq v12, v10, :cond_22

    goto :goto_14

    :cond_22
    const/4 v10, 0x1

    :goto_15
    if-eqz v10, :cond_23

    goto :goto_16

    :cond_23
    const/4 v10, 0x0

    goto :goto_17

    :cond_24
    move/from16 v12, v18

    :goto_16
    const/4 v10, 0x1

    :goto_17
    if-eqz v7, :cond_27

    if-eqz v11, :cond_27

    move-object/from16 v17, v11

    iget-object v11, v0, LL0/e;->I:LL0/b;

    invoke-interface {v11}, LL0/b;->a()J

    move-result-wide v20

    move-object/from16 v31, v8

    move-object/from16 v30, v9

    const/16 v11, 0x20

    shr-long v8, v20, v11

    long-to-int v8, v8

    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    iget-object v9, v7, LO0/g;->a:Landroid/graphics/Bitmap;

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v11

    int-to-float v11, v11

    cmpl-float v8, v8, v11

    if-gtz v8, :cond_25

    iget-object v8, v0, LL0/e;->I:LL0/b;

    invoke-interface {v8}, LL0/b;->a()J

    move-result-wide v20

    move-object v11, v7

    const-wide v22, 0xffffffffL

    and-long v7, v20, v22

    long-to-int v7, v7

    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    int-to-float v8, v8

    cmpl-float v7, v7, v8

    if-gtz v7, :cond_25

    if-nez v10, :cond_26

    :cond_25
    :goto_18
    const/16 v7, 0x20

    goto :goto_19

    :cond_26
    move-object v7, v11

    move-object/from16 v11, v17

    goto :goto_1a

    :cond_27
    move-object/from16 v31, v8

    move-object/from16 v30, v9

    goto :goto_18

    :goto_19
    shr-long v8, v5, v7

    long-to-int v7, v8

    const-wide v8, 0xffffffffL

    and-long v10, v5, v8

    long-to-int v8, v10

    invoke-static {v7, v8, v12}, LO0/q;->f(III)LO0/g;

    move-result-object v7

    iput-object v7, v2, LT/v;->a:LO0/g;

    invoke-static {v7}, LO0/q;->a(LO0/g;)LO0/b;

    move-result-object v11

    iput-object v11, v2, LT/v;->b:LO0/s;

    :goto_1a
    iget-object v8, v2, LT/v;->c:LQ0/b;

    if-nez v8, :cond_28

    new-instance v8, LQ0/b;

    invoke-direct {v8}, LQ0/b;-><init>()V

    iput-object v8, v2, LT/v;->c:LQ0/b;

    :cond_28
    invoke-static {v5, v6}, LO3/C;->a(J)J

    move-result-wide v9

    iget-object v2, v0, LL0/e;->I:LL0/b;

    invoke-interface {v2}, LL0/b;->getLayoutDirection()LD1/m;

    move-result-object v2

    iget-object v12, v8, LQ0/b;->I:LQ0/a;

    iget-object v1, v12, LQ0/a;->a:LD1/c;

    move-object/from16 v17, v4

    iget-object v4, v12, LQ0/a;->b:LD1/m;

    move-wide/from16 v41, v5

    iget-object v5, v12, LQ0/a;->c:LO0/s;

    move-object/from16 v43, v7

    iget-wide v6, v12, LQ0/a;->d:J

    iput-object v0, v12, LQ0/a;->a:LD1/c;

    iput-object v2, v12, LQ0/a;->b:LD1/m;

    iput-object v11, v12, LQ0/a;->c:LO0/s;

    iput-wide v9, v12, LQ0/a;->d:J

    invoke-interface {v11}, LO0/s;->g()V

    sget-wide v33, LO0/u;->b:J

    const/16 v39, 0x0

    const/16 v40, 0x3a

    const-wide/16 v35, 0x0

    move-object/from16 v32, v8

    move-wide/from16 v37, v9

    invoke-static/range {v32 .. v40}, LQ0/d;->J0(LQ0/d;JJJLQ0/g;I)V

    neg-float v2, v15

    neg-float v9, v14

    iget-object v10, v8, LQ0/b;->J:LB/d;

    iget-object v14, v10, LB/d;->J:Ljava/lang/Object;

    check-cast v14, LC/f;

    invoke-virtual {v14, v2, v9}, LC/f;->x(FF)V

    move-object/from16 v14, v16

    :try_start_0
    iget-object v14, v14, LO0/H;->e:LO0/j;

    new-instance v28, LQ0/g;

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x1e

    const/16 v20, 0x0

    move-object/from16 v18, v28

    invoke-direct/range {v18 .. v23}, LQ0/g;-><init>(FFIII)V

    const/16 v29, 0x34

    const/16 v27, 0x0

    move-object/from16 v24, v8

    move-object/from16 v25, v14

    move-object/from16 v26, v3

    invoke-static/range {v24 .. v29}, LQ0/d;->J(LQ0/d;LO0/j;LO0/q;FLQ0/g;I)V

    invoke-interface {v8}, LQ0/d;->a()J

    move-result-wide v14

    const/16 v16, 0x20

    shr-long v14, v14, v16

    long-to-int v14, v14

    invoke-static {v14}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v14

    const/4 v15, 0x1

    int-to-float v15, v15

    add-float/2addr v14, v15

    invoke-interface {v8}, LQ0/d;->a()J

    move-result-wide v18

    move-wide/from16 v20, v6

    shr-long v6, v18, v16

    long-to-int v6, v6

    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    div-float/2addr v14, v6

    invoke-interface {v8}, LQ0/d;->a()J

    move-result-wide v6

    const-wide v18, 0xffffffffL

    and-long v6, v6, v18

    long-to-int v6, v6

    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    add-float/2addr v6, v15

    invoke-interface {v8}, LQ0/d;->a()J

    move-result-wide v15

    move-object v7, v4

    move-object/from16 v22, v5

    and-long v4, v15, v18

    long-to-int v4, v4

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    div-float/2addr v6, v4

    invoke-interface {v8}, LQ0/d;->S()J

    move-result-wide v4

    move-object v15, v11

    move-object/from16 v16, v12

    invoke-virtual {v10}, LB/d;->s()J

    move-result-wide v11

    invoke-virtual {v10}, LB/d;->j()LO0/s;

    move-result-object v18

    invoke-interface/range {v18 .. v18}, LO0/s;->g()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object/from16 p1, v0

    :try_start_1
    iget-object v0, v10, LB/d;->J:Ljava/lang/Object;

    check-cast v0, LC/f;

    invoke-virtual {v0, v14, v6, v4, v5}, LC/f;->u(FFJ)V

    const/16 v29, 0x1c

    const/16 v27, 0x0

    const/16 v28, 0x0

    move-object/from16 v24, v8

    move-object/from16 v25, v13

    move-object/from16 v26, v3

    invoke-static/range {v24 .. v29}, LQ0/d;->J(LQ0/d;LO0/j;LO0/q;FLQ0/g;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-virtual {v10}, LB/d;->j()LO0/s;

    move-result-object v0

    invoke-interface {v0}, LO0/s;->b()V

    invoke-virtual {v10, v11, v12}, LB/d;->G(J)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    iget-object v0, v10, LB/d;->J:Ljava/lang/Object;

    check-cast v0, LC/f;

    neg-float v2, v2

    neg-float v3, v9

    invoke-virtual {v0, v2, v3}, LC/f;->x(FF)V

    invoke-interface {v15}, LO0/s;->b()V

    move-object/from16 v0, v16

    iput-object v1, v0, LQ0/a;->a:LD1/c;

    iput-object v7, v0, LQ0/a;->b:LD1/m;

    move-object/from16 v1, v22

    iput-object v1, v0, LQ0/a;->c:LO0/s;

    move-wide/from16 v1, v20

    iput-wide v1, v0, LQ0/a;->d:J

    move-object/from16 v7, v43

    iget-object v0, v7, LO0/g;->a:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->prepareToDraw()V

    move-object/from16 v0, v31

    iput-object v7, v0, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    new-instance v1, LT/y;

    move-object/from16 v24, v1

    move-object/from16 v25, v30

    move-object/from16 v26, v0

    move-wide/from16 v27, v41

    move-object/from16 v29, v17

    invoke-direct/range {v24 .. v29}, LT/y;-><init>(LN0/c;Lkotlin/jvm/internal/u;JLO0/n;)V

    move-object/from16 v0, p1

    invoke-virtual {v0, v1}, LL0/e;->c(LK4/c;)LC/f;

    move-result-object v0

    goto/16 :goto_1e

    :catchall_0
    move-exception v0

    goto :goto_1b

    :catchall_1
    move-exception v0

    :try_start_3
    invoke-virtual {v10}, LB/d;->j()LO0/s;

    move-result-object v1

    invoke-interface {v1}, LO0/s;->b()V

    invoke-virtual {v10, v11, v12}, LB/d;->G(J)V

    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_1b
    iget-object v1, v10, LB/d;->J:Ljava/lang/Object;

    check-cast v1, LC/f;

    neg-float v2, v2

    neg-float v3, v9

    invoke-virtual {v1, v2, v3}, LC/f;->x(FF)V

    throw v0

    :cond_29
    instance-of v1, v8, LO0/J;

    if-eqz v1, :cond_2e

    iget-object v1, v2, LT/z;->a0:LO0/S;

    check-cast v8, LO0/J;

    iget-object v4, v8, LO0/J;->e:LN0/d;

    invoke-static {v4}, LO3/Z2;->b(LN0/d;)Z

    move-result v4

    iget-object v13, v8, LO0/J;->e:LN0/d;

    if-eqz v4, :cond_2a

    new-instance v18, LQ0/g;

    const/4 v10, 0x0

    const/16 v12, 0x1e

    const/4 v9, 0x0

    const/4 v11, 0x0

    move-object/from16 v7, v18

    move v8, v3

    invoke-direct/range {v7 .. v12}, LQ0/g;-><init>(FFIII)V

    new-instance v2, LT/x;

    iget-wide v10, v13, LN0/d;->e:J

    move-object v7, v2

    move v8, v6

    move-object v9, v1

    move v12, v5

    move v13, v3

    invoke-direct/range {v7 .. v18}, LT/x;-><init>(ZLO0/S;JFFJJLQ0/g;)V

    invoke-virtual {v0, v2}, LL0/e;->c(LK4/c;)LC/f;

    move-result-object v0

    goto/16 :goto_1e

    :cond_2a
    iget-object v4, v2, LT/z;->Y:LT/v;

    if-nez v4, :cond_2b

    new-instance v4, LT/v;

    invoke-direct {v4}, LT/v;-><init>()V

    iput-object v4, v2, LT/z;->Y:LT/v;

    :cond_2b
    iget-object v2, v2, LT/z;->Y:LT/v;

    invoke-static {v2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v4, v2, LT/v;->d:LO0/j;

    if-nez v4, :cond_2c

    invoke-static {}, LO0/l;->a()LO0/j;

    move-result-object v4

    iput-object v4, v2, LT/v;->d:LO0/j;

    :cond_2c
    invoke-virtual {v4}, LO0/j;->g()V

    invoke-static {v4, v13}, LO0/j;->b(LO0/j;LN0/d;)V

    if-nez v6, :cond_2d

    invoke-static {}, LO0/l;->a()LO0/j;

    move-result-object v2

    invoke-virtual {v13}, LN0/d;->b()F

    move-result v5

    sub-float v10, v5, v3

    invoke-virtual {v13}, LN0/d;->a()F

    move-result v5

    sub-float v11, v5, v3

    iget-wide v5, v13, LN0/d;->e:J

    invoke-static {v5, v6, v3}, LO3/H3;->b(JF)J

    move-result-wide v5

    iget-wide v7, v13, LN0/d;->f:J

    invoke-static {v7, v8, v3}, LO3/H3;->b(JF)J

    move-result-wide v14

    iget-wide v7, v13, LN0/d;->h:J

    invoke-static {v7, v8, v3}, LO3/H3;->b(JF)J

    move-result-wide v18

    iget-wide v7, v13, LN0/d;->g:J

    invoke-static {v7, v8, v3}, LO3/H3;->b(JF)J

    move-result-wide v16

    new-instance v12, LN0/d;

    move-object v7, v12

    move v8, v3

    move v9, v3

    const/4 v3, 0x0

    move-object v3, v12

    move-wide v12, v5

    invoke-direct/range {v7 .. v19}, LN0/d;-><init>(FFFFJJJJ)V

    invoke-static {v2, v3}, LO0/j;->b(LO0/j;LN0/d;)V

    const/4 v3, 0x0

    invoke-virtual {v4, v4, v2, v3}, LO0/j;->f(LO0/j;LO0/j;I)Z

    :cond_2d
    new-instance v2, LL2/n;

    const/16 v3, 0xa

    invoke-direct {v2, v4, v3, v1}, LL2/n;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v0, v2}, LL0/e;->c(LK4/c;)LC/f;

    move-result-object v0

    goto :goto_1e

    :cond_2e
    instance-of v1, v8, LO0/I;

    if-eqz v1, :cond_32

    iget-object v1, v2, LT/z;->a0:LO0/S;

    if-eqz v6, :cond_2f

    const-wide/16 v14, 0x0

    :cond_2f
    if-eqz v6, :cond_30

    iget-object v2, v0, LL0/e;->I:LL0/b;

    invoke-interface {v2}, LL0/b;->a()J

    move-result-wide v16

    :cond_30
    if-eqz v6, :cond_31

    sget-object v2, LQ0/f;->b:LQ0/f;

    :goto_1c
    move-object v13, v2

    goto :goto_1d

    :cond_31
    new-instance v2, LQ0/g;

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v9, 0x0

    const/16 v12, 0x1e

    move-object v7, v2

    move v8, v3

    invoke-direct/range {v7 .. v12}, LQ0/g;-><init>(FFIII)V

    goto :goto_1c

    :goto_1d
    new-instance v2, LT/w;

    move-object v7, v2

    move-object v8, v1

    move-wide v9, v14

    move-wide/from16 v11, v16

    invoke-direct/range {v7 .. v13}, LT/w;-><init>(LO0/S;JJLQ0/c;)V

    invoke-virtual {v0, v2}, LL0/e;->c(LK4/c;)LC/f;

    move-result-object v0

    goto :goto_1e

    :cond_32
    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :cond_33
    new-instance v1, LR/F0;

    const/16 v2, 0xc

    invoke-direct {v1, v2}, LR/F0;-><init>(I)V

    invoke-virtual {v0, v1}, LL0/e;->c(LK4/c;)LC/f;

    move-result-object v0

    :goto_1e
    return-object v0

    :pswitch_17
    check-cast v0, LS2/l;

    const-string v1, "ev"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    move-object/from16 v1, p0

    iget-object v2, v1, LE0/e;->J:Ljava/lang/Object;

    check-cast v2, LL2/j;

    packed-switch v0, :pswitch_data_1

    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :pswitch_18
    invoke-virtual {v2}, LL2/j;->e()V

    goto :goto_1f

    :pswitch_19
    invoke-virtual {v2}, LL2/j;->g()V

    goto :goto_1f

    :pswitch_1a
    invoke-virtual {v2}, LL2/j;->f()V

    goto :goto_1f

    :pswitch_1b
    invoke-virtual {v2}, LL2/j;->d()V

    goto :goto_1f

    :pswitch_1c
    invoke-virtual {v2}, LL2/j;->b()V

    goto :goto_1f

    :pswitch_1d
    invoke-virtual {v2}, LL2/j;->f()V

    goto :goto_1f

    :pswitch_1e
    invoke-virtual {v2}, LL2/j;->a()V

    :goto_1f
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_1f
    check-cast v0, LD1/l;

    iget-wide v2, v0, LD1/l;->a:J

    iget-object v0, v1, LE0/e;->J:Ljava/lang/Object;

    check-cast v0, LN2/a;

    iget-object v0, v0, LN2/a;->a:Lv0/g0;

    new-instance v4, LD1/l;

    invoke-direct {v4, v2, v3}, LD1/l;-><init>(J)V

    invoke-virtual {v0, v4}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_20
    iget-object v2, v1, LE0/e;->J:Ljava/lang/Object;

    check-cast v2, Landroid/graphics/RuntimeShader;

    check-cast v0, LO0/B;

    const-string v3, "$this$graphicsLayer"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0}, LO0/B;->a()J

    move-result-wide v3

    const/16 v5, 0x20

    shr-long/2addr v3, v5

    long-to-int v3, v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    invoke-interface {v0}, LO0/B;->a()J

    move-result-wide v4

    const-wide v6, 0xffffffffL

    and-long/2addr v4, v6

    long-to-int v4, v4

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float v6, v3, v5

    div-float v5, v4, v5

    invoke-static {v2, v6, v5}, LL2/i;->p(Landroid/graphics/RuntimeShader;FF)V

    invoke-static {v2, v6, v5}, LL2/i;->v(Landroid/graphics/RuntimeShader;FF)V

    invoke-static {v2, v5}, LL2/i;->x(Landroid/graphics/RuntimeShader;F)V

    invoke-interface {v0}, LD1/c;->j()F

    move-result v5

    const/high16 v6, 0x41600000    # 14.0f

    mul-float/2addr v5, v6

    invoke-static {v2, v5}, LL2/i;->z(Landroid/graphics/RuntimeShader;F)V

    invoke-static {v2}, LL2/i;->y(Landroid/graphics/RuntimeShader;)V

    invoke-static {v2}, LL2/i;->i(Landroid/graphics/RuntimeShader;)V

    invoke-static {v2}, LL2/i;->A(Landroid/graphics/RuntimeShader;)V

    invoke-static {v2}, LL2/i;->B(Landroid/graphics/RuntimeShader;)V

    invoke-static {v2}, LL2/i;->q(Landroid/graphics/RuntimeShader;)V

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float/2addr v3, v5

    sub-float/2addr v4, v5

    invoke-static {v2, v3, v4}, LL2/i;->k(Landroid/graphics/RuntimeShader;FF)V

    invoke-static {v2}, LL2/i;->w(Landroid/graphics/RuntimeShader;)V

    sget-object v3, LN2/i;->a:Lv0/c0;

    invoke-virtual {v3}, Lv0/c0;->h()F

    move-result v3

    sget-object v4, LN2/i;->b:Lv0/c0;

    invoke-virtual {v4}, Lv0/c0;->h()F

    move-result v4

    invoke-static {v2, v3, v4}, LL2/i;->s(Landroid/graphics/RuntimeShader;FF)V

    invoke-static {v2}, LL2/i;->t(Landroid/graphics/RuntimeShader;)V

    sget-object v3, LN2/i;->c:Lv0/c0;

    invoke-virtual {v3}, Lv0/c0;->h()F

    move-result v3

    invoke-static {v2, v3}, LL2/i;->u(Landroid/graphics/RuntimeShader;F)V

    invoke-static {v2}, LL2/i;->a(Landroid/graphics/RuntimeShader;)Landroid/graphics/RenderEffect;

    move-result-object v2

    const-string v3, "createRuntimeShaderEffect(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, LO0/m;

    invoke-direct {v3, v2}, LO0/m;-><init>(Landroid/graphics/RenderEffect;)V

    invoke-interface {v0, v3}, LO0/B;->v(LG0/a;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_21
    check-cast v0, LS4/f;

    const-string v2, "m"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, LS4/f;->a()Ljava/util/List;

    move-result-object v0

    const/4 v2, 0x1

    check-cast v0, LS4/e;

    invoke-virtual {v0, v2}, LS4/e;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iget-object v2, v1, LE0/e;->J:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    invoke-static {v0, v2}, Ly4/l;->s(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_34

    const-string v0, ""

    :cond_34
    return-object v0

    :pswitch_22
    iget-object v2, v1, LE0/e;->J:Ljava/lang/Object;

    check-cast v2, LF0/z;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, v2, LF0/z;->g:Ljava/lang/Object;

    monitor-enter v3

    :try_start_4
    iget-object v2, v2, LF0/z;->i:LF0/y;

    invoke-static {v2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v4, v2, LF0/y;->b:Ljava/lang/Object;

    invoke-static {v4}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget v5, v2, LF0/y;->d:I

    iget-object v6, v2, LF0/y;->c:LO/D;

    if-nez v6, :cond_35

    new-instance v6, LO/D;

    invoke-direct {v6}, LO/D;-><init>()V

    iput-object v6, v2, LF0/y;->c:LO/D;

    iget-object v7, v2, LF0/y;->f:LO/L;

    invoke-virtual {v7, v4, v6}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_35
    invoke-virtual {v2, v0, v5, v4, v6}, LF0/y;->c(Ljava/lang/Object;ILjava/lang/Object;LO/D;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    monitor-exit v3

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :catchall_2
    move-exception v0

    monitor-exit v3

    throw v0

    :pswitch_23
    iget-object v2, v1, LE0/e;->J:Ljava/lang/Object;

    check-cast v2, LE0/i;

    iget-object v2, v2, LE0/i;->K:LE0/k;

    if-eqz v2, :cond_36

    invoke-interface {v2, v0}, LE0/k;->e(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_20

    :cond_36
    const/4 v0, 0x1

    :goto_20
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
    .end packed-switch
.end method
