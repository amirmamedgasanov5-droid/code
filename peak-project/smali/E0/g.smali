.class public final synthetic LE0/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, LE0/g;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 23

    move-object/from16 v0, p1

    const/4 v2, 0x6

    const/4 v3, 0x2

    const/4 v4, 0x4

    const/4 v5, 0x0

    const-wide/high16 v7, 0x3fe0000000000000L    # 0.5

    const/16 v9, 0x20

    const/high16 v10, 0x40000000    # 2.0f

    const-wide v11, 0xffffffffL

    const v13, 0x3d8f5c29    # 0.07f

    const v14, 0x3db851ec    # 0.09f

    const/4 v15, 0x0

    move-object/from16 v6, p0

    iget v1, v6, LE0/g;->I:I

    packed-switch v1, :pswitch_data_0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    sget-object v1, LN2/n;->f:Lv0/c0;

    invoke-virtual {v1, v0}, Lv0/c0;->i(F)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_0
    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    sget-object v1, LN2/n;->e:Lv0/c0;

    invoke-virtual {v1, v0}, Lv0/c0;->i(F)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_1
    check-cast v0, Lo1/j;

    const-string v1, "$this$clearAndSetSemantics"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_2
    move-object v7, v0

    check-cast v7, LQ0/d;

    const-string v0, "$this$drawBehind"

    invoke-static {v7, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const/high16 v0, 0x1000000

    invoke-static {v0}, LO0/q;->c(I)J

    move-result-wide v8

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const-wide/16 v10, 0x0

    const/16 v15, 0x7e

    invoke-static/range {v7 .. v15}, LQ0/d;->J0(LQ0/d;JJJLQ0/g;I)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_3
    check-cast v0, Lo1/j;

    const-string v1, "$this$clearAndSetSemantics"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_4
    move-object v7, v0

    check-cast v7, LQ0/d;

    const-string v0, "$this$drawBackdrop"

    invoke-static {v7, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-wide v0, LO0/u;->c:J

    sget-object v2, LN2/n;->e:Lv0/c0;

    invoke-virtual {v2}, Lv0/c0;->h()F

    move-result v2

    invoke-static {v0, v1, v2}, LO0/u;->b(JF)J

    move-result-wide v8

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const-wide/16 v10, 0x0

    const/16 v15, 0x7e

    invoke-static/range {v7 .. v15}, LQ0/d;->J0(LQ0/d;JJJLQ0/g;I)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_5
    check-cast v0, Lr4/e;

    const-string v1, "$this$drawBackdrop"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v1, LN2/n;->a:Lv0/c0;

    invoke-virtual {v1}, Lv0/c0;->h()F

    move-result v1

    iget v2, v0, Lr4/e;->I:F

    mul-float/2addr v2, v1

    sget-object v1, LN2/n;->b:Lv0/c0;

    invoke-virtual {v1}, Lv0/c0;->h()F

    move-result v1

    iget v3, v0, Lr4/e;->I:F

    mul-float/2addr v3, v1

    invoke-static {}, LN2/n;->d()Z

    move-result v1

    invoke-static {}, LN2/n;->c()Z

    move-result v4

    invoke-static {v0, v2, v3, v1, v4}, LP3/F4;->a(Lr4/e;FFZZ)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_6
    check-cast v0, LO0/B;

    const-string v1, "$this$graphicsLayer"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-interface {v0, v1}, LO0/B;->f(F)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_7
    check-cast v0, LQ0/d;

    const-string v1, "$this$drawBehind"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-wide v1, LO0/u;->c:J

    invoke-static {v1, v2, v14}, LO0/u;->b(JF)J

    move-result-wide v15

    const-wide/16 v19, 0x0

    const/16 v21, 0x0

    const-wide/16 v17, 0x0

    const/16 v22, 0x7e

    move-object v14, v0

    invoke-static/range {v14 .. v22}, LQ0/d;->J0(LQ0/d;JJJLQ0/g;I)V

    invoke-static {v1, v2, v13}, LO0/u;->b(JF)J

    move-result-wide v1

    invoke-interface {v0}, LQ0/d;->a()J

    move-result-wide v3

    and-long/2addr v3, v11

    long-to-int v3, v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    div-float/2addr v3, v10

    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v4

    int-to-long v4, v4

    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    int-to-long v13, v3

    shl-long v3, v4, v9

    and-long v9, v13, v11

    or-long v14, v3, v9

    new-instance v3, LQ0/g;

    double-to-float v4, v7

    invoke-interface {v0, v4}, LD1/c;->o0(F)F

    move-result v17

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v18, 0x0

    const/16 v21, 0x1e

    move-object/from16 v16, v3

    invoke-direct/range {v16 .. v21}, LQ0/g;-><init>(FFIII)V

    const-wide/16 v10, 0x0

    const-wide/16 v12, 0x0

    const/16 v17, 0xe6

    move-object v7, v0

    move-wide v8, v1

    invoke-static/range {v7 .. v17}, LQ0/d;->x(LQ0/d;JJJJLQ0/g;I)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_8
    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, LM2/a0;->b:LR/i0;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_9
    move-object v7, v0

    check-cast v7, LQ0/d;

    const-string v0, "$this$drawBackdrop"

    invoke-static {v7, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide v0, 0xff8e8e93L

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    sget-object v2, LN2/n;->j:Lv0/c0;

    invoke-virtual {v2}, Lv0/c0;->h()F

    move-result v2

    invoke-static {v0, v1, v2}, LO0/u;->b(JF)J

    move-result-wide v8

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const-wide/16 v10, 0x0

    const/16 v15, 0x7e

    invoke-static/range {v7 .. v15}, LQ0/d;->J0(LQ0/d;JJJLQ0/g;I)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_a
    check-cast v0, Lr4/e;

    const-string v1, "$this$drawBackdrop"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, LN2/n;->e()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {v0}, Lt4/b;->a(Lr4/e;)V

    :cond_0
    sget-object v1, LN2/n;->g:Lv0/c0;

    invoke-virtual {v1}, Lv0/c0;->h()F

    move-result v1

    iget v2, v0, Lr4/e;->I:F

    mul-float/2addr v2, v1

    invoke-static {v0, v2}, LP3/F0;->a(Lr4/e;F)V

    sget-object v1, LN2/n;->h:Lv0/c0;

    invoke-virtual {v1}, Lv0/c0;->h()F

    move-result v1

    iget v2, v0, Lr4/e;->I:F

    mul-float/2addr v2, v1

    sget-object v1, LN2/n;->i:Lv0/c0;

    invoke-virtual {v1}, Lv0/c0;->h()F

    move-result v1

    iget v3, v0, Lr4/e;->I:F

    mul-float/2addr v3, v1

    invoke-static {v0, v2, v3, v15, v15}, LP3/F4;->a(Lr4/e;FFZZ)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_b
    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_1

    const/4 v15, 0x1

    :cond_1
    invoke-static {v15}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_c
    check-cast v0, LQ/q;

    const-string v1, "$this$AnimatedContent"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v0, 0xdc

    const/16 v1, 0x3c

    invoke-static {v0, v1, v5, v4}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v0

    invoke-static {v0, v3}, LQ/K;->c(LR/D0;I)LQ/P;

    move-result-object v0

    const/high16 v1, 0x43be0000    # 380.0f

    const v7, 0x3f333333    # 0.7f

    invoke-static {v7, v1, v5, v4}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v1

    sget-wide v8, LO0/T;->b:J

    const v4, 0x3f19999a    # 0.6f

    invoke-static {v4, v8, v9, v1}, LQ/K;->e(FJLR/z;)LQ/P;

    move-result-object v1

    invoke-virtual {v0, v1}, LQ/P;->a(LQ/P;)LQ/P;

    move-result-object v0

    const/16 v1, 0x6e

    invoke-static {v1, v15, v5, v2}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v1

    invoke-static {v1, v3}, LQ/K;->d(LR/D0;I)LQ/Q;

    move-result-object v1

    const/16 v3, 0x8c

    invoke-static {v3, v15, v5, v2}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v2

    invoke-static {v2, v7}, LQ/K;->f(LR/D0;F)LQ/Q;

    move-result-object v2

    invoke-virtual {v1, v2}, LQ/Q;->a(LQ/Q;)LQ/Q;

    move-result-object v1

    invoke-static {v0, v1}, Landroidx/compose/animation/a;->d(LQ/P;LQ/Q;)LQ/B;

    move-result-object v0

    return-object v0

    :pswitch_d
    check-cast v0, Lr4/e;

    const-string v1, "$this$drawBackdrop"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, LN2/n;->e()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-static {v0}, Lt4/b;->a(Lr4/e;)V

    :cond_2
    sget-object v1, LN2/n;->g:Lv0/c0;

    invoke-virtual {v1}, Lv0/c0;->h()F

    move-result v1

    iget v2, v0, Lr4/e;->I:F

    mul-float/2addr v2, v1

    invoke-static {v0, v2}, LP3/F0;->a(Lr4/e;F)V

    sget-object v1, LN2/n;->h:Lv0/c0;

    invoke-virtual {v1}, Lv0/c0;->h()F

    move-result v1

    iget v2, v0, Lr4/e;->I:F

    mul-float/2addr v2, v1

    sget-object v1, LN2/n;->i:Lv0/c0;

    invoke-virtual {v1}, Lv0/c0;->h()F

    move-result v1

    iget v3, v0, Lr4/e;->I:F

    mul-float/2addr v3, v1

    invoke-static {v0, v2, v3, v15, v15}, LP3/F4;->a(Lr4/e;FFZZ)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_e
    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    return-object v0

    :pswitch_f
    check-cast v0, LQ0/d;

    const-string v1, "$this$drawBehind"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-wide v1, LO0/u;->c:J

    invoke-static {v1, v2, v14}, LO0/u;->b(JF)J

    move-result-wide v15

    const-wide/16 v19, 0x0

    const/16 v21, 0x0

    const-wide/16 v17, 0x0

    const/16 v22, 0x7e

    move-object v14, v0

    invoke-static/range {v14 .. v22}, LQ0/d;->J0(LQ0/d;JJJLQ0/g;I)V

    invoke-static {v1, v2, v13}, LO0/u;->b(JF)J

    move-result-wide v1

    invoke-interface {v0}, LQ0/d;->a()J

    move-result-wide v3

    and-long/2addr v3, v11

    long-to-int v3, v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    div-float/2addr v3, v10

    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v4

    int-to-long v4, v4

    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    int-to-long v13, v3

    shl-long v3, v4, v9

    and-long v9, v13, v11

    or-long v14, v3, v9

    new-instance v3, LQ0/g;

    double-to-float v4, v7

    invoke-interface {v0, v4}, LD1/c;->o0(F)F

    move-result v17

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v18, 0x0

    const/16 v21, 0x1e

    move-object/from16 v16, v3

    invoke-direct/range {v16 .. v21}, LQ0/g;-><init>(FFIII)V

    const-wide/16 v10, 0x0

    const-wide/16 v12, 0x0

    const/16 v17, 0xe6

    move-object v7, v0

    move-wide v8, v1

    invoke-static/range {v7 .. v17}, LQ0/d;->x(LQ0/d;JJJJLQ0/g;I)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_10
    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, LM2/I;->a:LR/i0;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_11
    move-object v7, v0

    check-cast v7, LQ0/d;

    const-string v0, "$this$drawBehind"

    invoke-static {v7, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-wide v8, LM2/r;->a:J

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const-wide/16 v10, 0x0

    const/16 v15, 0x7e

    invoke-static/range {v7 .. v15}, LQ0/d;->J0(LQ0/d;JJJLQ0/g;I)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_12
    check-cast v0, Lo1/j;

    const-string v1, "$this$clearAndSetSemantics"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_13
    check-cast v0, Lo1/j;

    const-string v1, "$this$clearAndSetSemantics"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_14
    check-cast v0, LQ/q;

    const-string v1, "$this$AnimatedContent"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v0, 0x5a

    const/16 v1, 0x8c

    invoke-static {v1, v0, v5, v4}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v0

    invoke-static {v0, v3}, LQ/K;->c(LR/D0;I)LQ/P;

    move-result-object v0

    const/high16 v1, 0x3f400000    # 0.75f

    const/high16 v7, 0x43c80000    # 400.0f

    invoke-static {v1, v7, v5, v4}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v1

    new-instance v4, LE0/g;

    const/4 v7, 0x7

    invoke-direct {v4, v7}, LE0/g;-><init>(I)V

    invoke-static {v1, v4}, LQ/K;->j(LR/i0;LK4/c;)LQ/P;

    move-result-object v1

    invoke-virtual {v0, v1}, LQ/P;->a(LQ/P;)LQ/P;

    move-result-object v0

    const/16 v1, 0x50

    invoke-static {v1, v15, v5, v2}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v1

    invoke-static {v1, v3}, LQ/K;->d(LR/D0;I)LQ/Q;

    move-result-object v1

    invoke-static {v0, v1}, Landroidx/compose/animation/a;->d(LQ/P;LQ/Q;)LQ/B;

    move-result-object v0

    return-object v0

    :pswitch_15
    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    div-int/lit8 v0, v0, 0x3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :pswitch_16
    check-cast v0, Lr1/g;

    const-string v1, "it"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    return-object v0

    :pswitch_17
    check-cast v0, LI2/m;

    const-string v1, "it"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget v0, v0, LI2/m;->c:I

    neg-int v0, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :pswitch_18
    check-cast v0, LI2/m;

    const-string v1, "it"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v0, LI2/m;->a:LN0/c;

    iget v1, v0, LN0/c;->c:F

    iget v2, v0, LN0/c;->a:F

    sub-float/2addr v1, v2

    iget v2, v0, LN0/c;->b:F

    iget v0, v0, LN0/c;->d:F

    sub-float/2addr v0, v2

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    return-object v0

    :pswitch_19
    check-cast v0, LF0/n;

    sget-object v0, LF0/q;->a:LE0/g;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_1a
    sget-object v1, LF0/q;->c:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    sget-object v2, LF0/q;->i:Ljava/lang/Object;

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v3

    :goto_0
    if-ge v15, v3, :cond_3

    invoke-interface {v2, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LK4/c;

    invoke-interface {v4, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v4, 0x1

    add-int/2addr v15, v4

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :cond_3
    monitor-exit v1

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :goto_1
    monitor-exit v1

    throw v0

    :pswitch_1b
    return-object v0

    :pswitch_1c
    check-cast v0, Ljava/util/Map;

    new-instance v1, LE0/i;

    invoke-direct {v1, v0}, LE0/i;-><init>(Ljava/util/Map;)V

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
