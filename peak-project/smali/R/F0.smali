.class public final synthetic LR/F0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, LR/F0;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 27

    move-object/from16 v0, p1

    const-string v1, "date "

    const/4 v2, 0x0

    const-string v3, "$this$AnimatedContent"

    const-string v4, "$this$Canvas"

    const/4 v5, 0x6

    const-string v6, "it"

    const/4 v7, 0x2

    const/4 v8, 0x0

    const-wide v9, 0xffffffffL

    const/16 v11, 0x20

    const/4 v12, 0x1

    sget-object v13, Lx4/n;->a:Lx4/n;

    move-object/from16 v14, p0

    iget v15, v14, LR/F0;->I:I

    packed-switch v15, :pswitch_data_0

    check-cast v0, LV2/o;

    invoke-static {v0, v6}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget v0, v0, LV2/o;->k:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :pswitch_0
    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v12, :cond_0

    const-string v0, "first workout"

    goto :goto_0

    :cond_0
    const-string v1, " workouts"

    invoke-static {v0, v1}, LA/f;->j(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    :pswitch_1
    check-cast v0, LO0/B;

    const-string v1, "$this$graphicsLayer"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const/high16 v1, 0x43340000    # 180.0f

    invoke-interface {v0, v1}, LO0/B;->l(F)V

    return-object v13

    :pswitch_2
    check-cast v0, La1/r;

    iget v0, v0, La1/r;->i:I

    invoke-static {v0, v7}, La1/q;->f(II)Z

    move-result v0

    xor-int/2addr v0, v12

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_3
    check-cast v0, La1/r;

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v0

    :pswitch_4
    check-cast v0, LN0/b;

    sget v0, LV/K;->a:F

    return-object v13

    :pswitch_5
    check-cast v0, Lv0/l0;

    sget-object v1, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0, v1}, Lv0/b;->v(Lv0/l0;Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "android.software.leanback"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, LV/c;->a:LV/b;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, LV/b;->c:LV/a;

    goto :goto_1

    :cond_1
    sget-object v0, LV/e;->b:LV/d;

    :goto_1
    return-object v0

    :pswitch_6
    move-object v1, v0

    check-cast v1, LQ0/d;

    invoke-static {v1, v4}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide/high16 v2, 0x3ff8000000000000L    # 1.5

    double-to-float v0, v2

    invoke-interface {v1, v0}, LD1/c;->o0(F)F

    move-result v8

    sget-wide v2, LO2/a;->i:J

    int-to-float v0, v7

    div-float v4, v8, v0

    invoke-static {v4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    int-to-long v5, v5

    invoke-static {v4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v7

    int-to-long v14, v7

    shl-long/2addr v5, v11

    and-long/2addr v14, v9

    or-long v18, v5, v14

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v5

    shr-long/2addr v5, v11

    long-to-int v5, v5

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    sub-float/2addr v5, v4

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v6

    and-long/2addr v6, v9

    long-to-int v6, v6

    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    div-float/2addr v6, v0

    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    int-to-long v14, v5

    invoke-static {v6}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    int-to-long v5, v5

    shl-long/2addr v14, v11

    and-long/2addr v5, v9

    or-long v20, v14, v5

    const/16 v24, 0x1e0

    const/16 v23, 0x1

    move-object v15, v1

    move-wide/from16 v16, v2

    move/from16 v22, v8

    invoke-static/range {v15 .. v24}, LQ0/d;->F(LQ0/d;JJJFII)V

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v5

    shr-long/2addr v5, v11

    long-to-int v5, v5

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    sub-float/2addr v5, v4

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v6

    and-long/2addr v6, v9

    long-to-int v6, v6

    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    div-float/2addr v6, v0

    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v14, v0

    invoke-static {v6}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v5, v0

    shl-long/2addr v14, v11

    and-long/2addr v5, v9

    or-long/2addr v5, v14

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v14

    and-long/2addr v14, v9

    long-to-int v0, v14

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    sub-float/2addr v0, v4

    invoke-static {v4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v4

    int-to-long v14, v4

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    move-object/from16 v16, v13

    int-to-long v12, v0

    shl-long/2addr v14, v11

    and-long/2addr v9, v12

    or-long/2addr v9, v14

    const/16 v0, 0x1e0

    const/4 v11, 0x1

    move-wide v4, v5

    move-wide v6, v9

    move v9, v11

    move v10, v0

    invoke-static/range {v1 .. v10}, LQ0/d;->F(LQ0/d;JJJFII)V

    return-object v16

    :pswitch_7
    check-cast v0, LT2/O;

    invoke-static {v0, v6}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-wide v2, v0, LT2/O;->a:J

    invoke-static {v2, v3}, LP2/c;->c(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v0, v0, LT2/O;->b:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, v12}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    const-string v3, "%.1f"

    invoke-static {v2, v3, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "pts "

    const-string v3, " pts"

    invoke-static {v2, v0, v3}, LA/f;->B(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0

    :pswitch_8
    move-object/from16 v16, v13

    check-cast v0, LQ0/d;

    invoke-static {v0, v4}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0}, LQ0/d;->a()J

    move-result-wide v1

    shr-long/2addr v1, v11

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-interface {v0}, LQ0/d;->a()J

    move-result-wide v3

    and-long/2addr v3, v9

    long-to-int v3, v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    div-float/2addr v3, v2

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v4, v1

    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v6, v1

    shl-long v3, v4, v11

    and-long v5, v6, v9

    or-long v12, v3, v5

    sget-wide v14, LO2/a;->j:J

    invoke-interface {v0}, LQ0/d;->a()J

    move-result-wide v3

    shr-long/2addr v3, v11

    long-to-int v1, v3

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    div-float/2addr v1, v2

    const-wide v2, 0x3fe3333333333333L    # 0.6

    double-to-float v2, v2

    invoke-interface {v0, v2}, LD1/c;->o0(F)F

    move-result v2

    sub-float v4, v1, v2

    new-instance v7, LQ0/g;

    const-wide v1, 0x3ff3333333333333L    # 1.2

    double-to-float v1, v1

    invoke-interface {v0, v1}, LD1/c;->o0(F)F

    move-result v18

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v19, 0x0

    const/16 v22, 0x1e

    move-object/from16 v17, v7

    invoke-direct/range {v17 .. v22}, LQ0/g;-><init>(FFIII)V

    const/16 v8, 0x68

    move-object v1, v0

    move-wide v2, v14

    move-wide v5, v12

    invoke-static/range {v1 .. v8}, LQ0/d;->W(LQ0/d;JFJLQ0/g;I)V

    const-wide v1, 0x3feccccccccccccdL    # 0.9

    double-to-float v1, v1

    invoke-interface {v0, v1}, LD1/c;->o0(F)F

    move-result v4

    shr-long v1, v12, v11

    long-to-int v8, v1

    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    and-long v2, v12, v9

    long-to-int v12, v2

    invoke-static {v12}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    const-wide v5, 0x4007333333333333L    # 2.9

    double-to-float v3, v5

    invoke-interface {v0, v3}, LD1/c;->o0(F)F

    move-result v3

    sub-float/2addr v2, v3

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v5, v1

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v1, v1

    shl-long/2addr v5, v11

    and-long/2addr v1, v9

    or-long/2addr v5, v1

    const/16 v13, 0x78

    const/4 v7, 0x0

    move-object v1, v0

    move-wide v2, v14

    move/from16 v17, v8

    move v8, v13

    invoke-static/range {v1 .. v8}, LQ0/d;->W(LQ0/d;JFJLQ0/g;I)V

    invoke-static/range {v17 .. v17}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    invoke-static {v12}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    const-wide v3, 0x3fe6666666666666L    # 0.7

    double-to-float v3, v3

    invoke-interface {v0, v3}, LD1/c;->o0(F)F

    move-result v3

    sub-float/2addr v2, v3

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v3, v1

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v1, v1

    shl-long/2addr v3, v11

    and-long/2addr v1, v9

    or-long v4, v3, v1

    invoke-static/range {v17 .. v17}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    invoke-static {v12}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    const-wide v6, 0x400999999999999aL    # 3.2

    double-to-float v3, v6

    invoke-interface {v0, v3}, LD1/c;->o0(F)F

    move-result v3

    add-float/2addr v3, v2

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v1, v1

    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    int-to-long v6, v3

    shl-long/2addr v1, v11

    and-long/2addr v6, v9

    or-long/2addr v6, v1

    const-wide v1, 0x3ff4cccccccccccdL    # 1.3

    double-to-float v1, v1

    invoke-interface {v0, v1}, LD1/c;->o0(F)F

    move-result v8

    const/16 v10, 0x1e0

    const/4 v9, 0x1

    move-object v1, v0

    move-wide v2, v14

    invoke-static/range {v1 .. v10}, LQ0/d;->F(LQ0/d;JJJFII)V

    return-object v16

    :pswitch_9
    check-cast v0, LT2/O;

    invoke-static {v0, v6}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-wide v2, v0, LT2/O;->a:J

    invoke-static {v2, v3}, LP2/c;->c(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, LJ2/e;->a:LJ2/e;

    iget v0, v0, LT2/O;->b:F

    invoke-static {v0}, LJ2/e;->b(F)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, LJ2/e;->c()Ljava/lang/String;

    move-result-object v2

    const-string v3, "weight "

    invoke-static {v3, v0, v2}, LA/f;->B(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0

    :pswitch_a
    check-cast v0, LQ/q;

    invoke-static {v0, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v0, 0xa0

    invoke-static {v0, v8, v2, v5}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v0

    invoke-static {v0, v7}, LQ/K;->c(LR/D0;I)LQ/P;

    move-result-object v0

    const/16 v1, 0x64

    invoke-static {v1, v8, v2, v5}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v1

    invoke-static {v1, v7}, LQ/K;->d(LR/D0;I)LQ/Q;

    move-result-object v1

    invoke-static {v0, v1}, Landroidx/compose/animation/a;->d(LQ/P;LQ/Q;)LQ/B;

    move-result-object v0

    return-object v0

    :pswitch_b
    check-cast v0, LQ/q;

    invoke-static {v0, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, LQ/q;->b()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    invoke-virtual {v0}, LQ/q;->a()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    cmpl-float v0, v1, v0

    if-lez v0, :cond_2

    move v0, v12

    goto :goto_2

    :cond_2
    move v0, v8

    :goto_2
    const v1, 0x3f59999a    # 0.85f

    const/high16 v3, 0x442f0000    # 700.0f

    const/4 v4, 0x4

    invoke-static {v1, v3, v2, v4}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v6

    new-instance v9, LT2/f;

    invoke-direct {v9, v8, v0}, LT2/f;-><init>(IZ)V

    invoke-static {v6, v9}, LQ/K;->j(LR/i0;LK4/c;)LQ/P;

    move-result-object v6

    const/16 v9, 0x78

    invoke-static {v9, v8, v2, v5}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v9

    invoke-static {v9, v7}, LQ/K;->c(LR/D0;I)LQ/P;

    move-result-object v9

    invoke-virtual {v6, v9}, LQ/P;->a(LQ/P;)LQ/P;

    move-result-object v6

    invoke-static {v1, v3, v2, v4}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v1

    new-instance v3, LT2/f;

    invoke-direct {v3, v12, v0}, LT2/f;-><init>(IZ)V

    invoke-static {v3, v1}, LQ/K;->l(LK4/c;LR/z;)LQ/Q;

    move-result-object v0

    const/16 v1, 0x5a

    invoke-static {v1, v8, v2, v5}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v1

    invoke-static {v1, v7}, LQ/K;->d(LR/D0;I)LQ/Q;

    move-result-object v1

    invoke-virtual {v0, v1}, LQ/Q;->a(LQ/Q;)LQ/Q;

    move-result-object v0

    invoke-static {v6, v0}, Landroidx/compose/animation/a;->d(LQ/P;LQ/Q;)LQ/B;

    move-result-object v0

    invoke-static {v7}, Landroidx/compose/animation/a;->c(I)LQ/Z;

    move-result-object v1

    iput-object v1, v0, LQ/B;->d:LQ/Z;

    return-object v0

    :pswitch_c
    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    new-instance v1, LT/H0;

    invoke-direct {v1, v0}, LT/H0;-><init>(I)V

    return-object v1

    :pswitch_d
    check-cast v0, Lv0/l0;

    sget v1, LT/t;->a:I

    sget-object v1, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0, v1}, Lv0/b;->v(Lv0/l0;Lv0/o0;)Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Landroid/content/Context;

    sget-object v1, Lh1/n0;->h:Lv0/U0;

    invoke-static {v0, v1}, Lv0/b;->v(Lv0/l0;Lv0/o0;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, LD1/c;

    sget-object v1, LT/t0;->a:Lv0/B;

    invoke-static {v0, v1}, Lv0/b;->v(Lv0/l0;Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LT/s0;

    if-nez v0, :cond_3

    goto :goto_3

    :cond_3
    new-instance v2, LT/s;

    iget-wide v6, v0, LT/s0;->a:J

    iget-object v8, v0, LT/s0;->b:LY/b0;

    move-object v3, v2

    invoke-direct/range {v3 .. v8}, LT/s;-><init>(Landroid/content/Context;LD1/c;JLY/b0;)V

    :goto_3
    return-object v2

    :pswitch_e
    move-object/from16 v16, v13

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object v16

    :pswitch_f
    move-object/from16 v16, v13

    check-cast v0, Le1/W;

    return-object v16

    :pswitch_10
    move-object/from16 v16, v13

    check-cast v0, Lg1/K;

    invoke-virtual {v0}, Lg1/K;->c()V

    return-object v16

    :pswitch_11
    if-nez v0, :cond_4

    move v8, v12

    :cond_4
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_12
    invoke-static {v0, v6}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Le/d;->I:Le/d;

    invoke-virtual {v0}, Le/d;->invoke()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :pswitch_13
    check-cast v0, LQ/q;

    invoke-static {v0, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, LQ/q;->b()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LR2/y;

    invoke-virtual {v0}, LQ/q;->a()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Enum;

    invoke-virtual {v1, v0}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v0

    if-lez v0, :cond_5

    move v8, v12

    :cond_5
    int-to-long v0, v12

    shl-long v2, v0, v11

    and-long/2addr v0, v9

    or-long/2addr v0, v2

    new-instance v2, LD1/j;

    invoke-direct {v2, v0, v1}, LD1/j;-><init>(J)V

    new-instance v0, LR/i0;

    const/high16 v1, 0x43960000    # 300.0f

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v3, v1, v2}, LR/i0;-><init>(FFLjava/lang/Object;)V

    if-eqz v8, :cond_6

    new-instance v1, LR/F0;

    invoke-direct {v1, v5}, LR/F0;-><init>(I)V

    invoke-static {v0, v1}, LQ/K;->i(LR/i0;LK4/c;)LQ/P;

    move-result-object v1

    new-instance v2, LR/F0;

    const/4 v4, 0x7

    invoke-direct {v2, v4}, LR/F0;-><init>(I)V

    invoke-static {v2, v0}, LQ/K;->k(LK4/c;LR/z;)LQ/Q;

    move-result-object v0

    invoke-static {v1, v0}, Landroidx/compose/animation/a;->d(LQ/P;LQ/Q;)LQ/B;

    move-result-object v0

    iget-object v1, v0, LQ/B;->c:Lv0/c0;

    invoke-virtual {v1, v3}, Lv0/c0;->i(F)V

    goto :goto_4

    :cond_6
    new-instance v1, LR/F0;

    const/16 v2, 0x8

    invoke-direct {v1, v2}, LR/F0;-><init>(I)V

    invoke-static {v0, v1}, LQ/K;->i(LR/i0;LK4/c;)LQ/P;

    move-result-object v1

    new-instance v2, LR/F0;

    invoke-direct {v2, v5}, LR/F0;-><init>(I)V

    invoke-static {v2, v0}, LQ/K;->k(LK4/c;LR/z;)LQ/Q;

    move-result-object v0

    invoke-static {v1, v0}, Landroidx/compose/animation/a;->d(LQ/P;LQ/Q;)LQ/B;

    move-result-object v0

    iget-object v1, v0, LQ/B;->c:Lv0/c0;

    const/high16 v2, -0x40800000    # -1.0f

    invoke-virtual {v1, v2}, Lv0/c0;->i(F)V

    :goto_4
    return-object v0

    :pswitch_14
    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    neg-int v0, v0

    div-int/lit8 v0, v0, 0x3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :pswitch_15
    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    neg-int v0, v0

    div-int/lit8 v0, v0, 0x3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :pswitch_16
    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    return-object v0

    :pswitch_17
    move-object/from16 v16, v13

    move-object v1, v0

    check-cast v1, LQ0/d;

    invoke-static {v1, v4}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    int-to-float v0, v7

    invoke-interface {v1, v0}, LD1/c;->o0(F)F

    move-result v8

    div-float v0, v8, v0

    sget-wide v2, LO2/a;->d:J

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v4

    int-to-long v4, v4

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v6

    int-to-long v6, v6

    shl-long/2addr v4, v11

    and-long/2addr v6, v9

    or-long v20, v4, v6

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v4

    shr-long/2addr v4, v11

    long-to-int v4, v4

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    sub-float/2addr v4, v0

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v5

    and-long/2addr v5, v9

    long-to-int v5, v5

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    sub-float/2addr v5, v0

    invoke-static {v4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v4

    int-to-long v6, v4

    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v4

    int-to-long v4, v4

    shl-long/2addr v6, v11

    and-long/2addr v4, v9

    or-long v22, v6, v4

    const/16 v26, 0x1e0

    const/16 v25, 0x1

    move-object/from16 v17, v1

    move-wide/from16 v18, v2

    move/from16 v24, v8

    invoke-static/range {v17 .. v26}, LQ0/d;->F(LQ0/d;JJJFII)V

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v4

    shr-long/2addr v4, v11

    long-to-int v4, v4

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    sub-float/2addr v4, v0

    invoke-static {v4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v4

    int-to-long v4, v4

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v6

    int-to-long v6, v6

    shl-long/2addr v4, v11

    and-long/2addr v6, v9

    or-long/2addr v4, v6

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v6

    and-long/2addr v6, v9

    long-to-int v6, v6

    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    sub-float/2addr v6, v0

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v12, v0

    invoke-static {v6}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v6, v0

    shl-long v11, v12, v11

    and-long/2addr v6, v9

    or-long/2addr v6, v11

    const/16 v10, 0x1e0

    const/4 v9, 0x1

    invoke-static/range {v1 .. v10}, LQ0/d;->F(LQ0/d;JJJFII)V

    return-object v16

    :pswitch_18
    check-cast v0, LR/n;

    iget v0, v0, LR/n;->a:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    return-object v0

    :pswitch_19
    check-cast v0, LR/q;

    new-instance v1, LN0/c;

    iget v2, v0, LR/q;->a:F

    iget v3, v0, LR/q;->b:F

    iget v4, v0, LR/q;->c:F

    iget v0, v0, LR/q;->d:F

    invoke-direct {v1, v2, v3, v4, v0}, LN0/c;-><init>(FFFF)V

    return-object v1

    :pswitch_1a
    check-cast v0, LN0/c;

    new-instance v1, LR/q;

    iget v2, v0, LN0/c;->a:F

    iget v3, v0, LN0/c;->d:F

    iget v4, v0, LN0/c;->b:F

    iget v0, v0, LN0/c;->c:F

    invoke-direct {v1, v2, v4, v0, v3}, LR/q;-><init>(FFFF)V

    return-object v1

    :pswitch_1b
    check-cast v0, LR/o;

    iget v1, v0, LR/o;->a:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    if-gez v1, :cond_7

    move v1, v8

    :cond_7
    iget v0, v0, LR/o;->b:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    if-gez v0, :cond_8

    goto :goto_5

    :cond_8
    move v8, v0

    :goto_5
    int-to-long v0, v1

    shl-long/2addr v0, v11

    int-to-long v2, v8

    and-long/2addr v2, v9

    or-long/2addr v0, v2

    new-instance v2, LD1/l;

    invoke-direct {v2, v0, v1}, LD1/l;-><init>(J)V

    return-object v2

    :pswitch_1c
    check-cast v0, LD1/l;

    new-instance v1, LR/o;

    iget-wide v2, v0, LD1/l;->a:J

    shr-long v4, v2, v11

    long-to-int v0, v4

    int-to-float v0, v0

    and-long/2addr v2, v9

    long-to-int v2, v2

    int-to-float v2, v2

    invoke-direct {v1, v0, v2}, LR/o;-><init>(FF)V

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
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
.end method
