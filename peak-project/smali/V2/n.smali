.class public final synthetic LV2/n;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, LV2/n;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 16

    const-string v1, "$this$semantics"

    const v3, 0x3f666666    # 0.9f

    const/16 v4, 0x50

    const-string v6, "$this$graphicsLayer"

    const/4 v8, 0x4

    const/4 v9, 0x6

    const-string v10, "$this$AnimatedContent"

    sget-object v11, Lx4/n;->a:Lx4/n;

    const/4 v12, 0x3

    const/4 v13, 0x0

    const/4 v14, 0x1

    const-string v15, "it"

    const/4 v0, 0x2

    const/4 v5, 0x0

    move-object/from16 v7, p0

    iget v2, v7, LV2/n;->I:I

    packed-switch v2, :pswitch_data_0

    move-object/from16 v0, p1

    check-cast v0, LY2/b;

    invoke-static {v0, v15}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget-object v0, v0, LY2/b;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "toLowerCase(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0

    :pswitch_0
    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/String;

    const-string v2, "line"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-array v2, v14, [C

    const/16 v3, 0x7c

    aput-char v3, v2, v5

    invoke-static {v1, v2}, LS4/j;->v(Ljava/lang/CharSequence;[C)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v2, v12, :cond_0

    goto :goto_1

    :cond_0
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, LS4/j;->y(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, LS4/j;->y(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, LS4/j;->y(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v12, v1}, Ly4/l;->s(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_2

    invoke-static {v1}, LS4/j;->y(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_1

    goto :goto_0

    :cond_1
    move-object v13, v1

    :cond_2
    :goto_0
    new-instance v1, LY2/b;

    invoke-direct {v1, v0, v2, v3, v13}, LY2/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    move-object v13, v1

    :goto_1
    return-object v13

    :pswitch_1
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/String;

    invoke-static {v0, v15}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_3

    const-string v1, "#"

    invoke-static {v0, v1}, LS4/q;->i(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_2

    :cond_3
    move v14, v5

    :goto_2
    invoke-static {v14}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_2
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/String;

    invoke-static {v0, v15}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, LS4/j;->y(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_3
    move-object/from16 v1, p1

    check-cast v1, LQ/q;

    invoke-static {v1, v10}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, LQ/q;->b()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-virtual {v1}, LQ/q;->a()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    if-le v2, v1, :cond_4

    goto :goto_3

    :cond_4
    const/4 v14, -0x1

    :goto_3
    const/16 v1, 0x104

    invoke-static {v1, v4, v13, v8}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v1

    invoke-static {v1, v0}, LQ/K;->c(LR/D0;I)LQ/P;

    move-result-object v1

    const/high16 v2, 0x43820000    # 260.0f

    invoke-static {v3, v2, v13, v8}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v2

    new-instance v3, LP2/p;

    invoke-direct {v3, v14, v0}, LP2/p;-><init>(II)V

    invoke-static {v2, v3}, LQ/K;->i(LR/i0;LK4/c;)LQ/P;

    move-result-object v2

    invoke-virtual {v1, v2}, LQ/P;->a(LQ/P;)LQ/P;

    move-result-object v1

    const/16 v2, 0x8c

    invoke-static {v2, v5, v13, v9}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v2

    invoke-static {v2, v0}, LQ/K;->d(LR/D0;I)LQ/Q;

    move-result-object v0

    const/16 v2, 0xc8

    invoke-static {v2, v5, v13, v9}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v2

    new-instance v3, LP2/p;

    invoke-direct {v3, v14, v12}, LP2/p;-><init>(II)V

    invoke-static {v3, v2}, LQ/K;->k(LK4/c;LR/z;)LQ/Q;

    move-result-object v2

    invoke-virtual {v0, v2}, LQ/Q;->a(LQ/Q;)LQ/Q;

    move-result-object v0

    invoke-static {v1, v0}, Landroidx/compose/animation/a;->d(LQ/P;LQ/Q;)LQ/B;

    move-result-object v0

    return-object v0

    :pswitch_4
    move-object/from16 v0, p1

    check-cast v0, LY2/b;

    invoke-static {v0, v15}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v0, LY2/b;->a:Ljava/lang/String;

    return-object v0

    :pswitch_5
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    float-to-int v0, v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_6
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    sget-object v1, LJ2/e;->a:LJ2/e;

    invoke-static {v0}, LJ2/e;->g(F)F

    move-result v0

    const/high16 v1, 0x43160000    # 150.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, LO3/y3;->d(FFF)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    return-object v0

    :pswitch_7
    move-object/from16 v0, p1

    check-cast v0, LY2/g;

    invoke-static {v0, v15}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-wide v0, v0, LY2/g;->a:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0

    :pswitch_8
    move-object/from16 v1, p1

    check-cast v1, LQ/q;

    invoke-static {v1, v10}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v1, 0xa0

    const/16 v2, 0x5a

    invoke-static {v1, v2, v13, v8}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v1

    invoke-static {v1, v0}, LQ/K;->c(LR/D0;I)LQ/P;

    move-result-object v1

    const v2, 0x3f4ccccd    # 0.8f

    const/high16 v6, 0x43c80000    # 400.0f

    invoke-static {v2, v6, v13, v8}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v2

    const/high16 v6, 0x3f000000    # 0.5f

    const/4 v8, 0x0

    invoke-static {v8, v6}, LO0/q;->h(FF)J

    move-result-wide v10

    invoke-static {v3, v10, v11, v2}, LQ/K;->e(FJLR/z;)LQ/P;

    move-result-object v2

    invoke-virtual {v1, v2}, LQ/P;->a(LQ/P;)LQ/P;

    move-result-object v1

    invoke-static {v4, v5, v13, v9}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v2

    invoke-static {v2, v0}, LQ/K;->d(LR/D0;I)LQ/Q;

    move-result-object v0

    invoke-static {v1, v0}, Landroidx/compose/animation/a;->d(LQ/P;LQ/Q;)LQ/B;

    move-result-object v0

    return-object v0

    :pswitch_9
    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    mul-int/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :pswitch_a
    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    mul-int/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :pswitch_b
    move-object/from16 v0, p1

    check-cast v0, LO0/B;

    invoke-static {v0, v6}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v1, 0x3eb851ec    # 0.36f

    invoke-interface {v0, v1}, LO0/B;->f(F)V

    invoke-interface {v0, v14}, LO0/B;->h0(I)V

    return-object v11

    :pswitch_c
    move-object/from16 v0, p1

    check-cast v0, Lo1/j;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, v5}, Lo1/v;->c(Lo1/j;I)V

    return-object v11

    :pswitch_d
    move-object/from16 v0, p1

    check-cast v0, Lo1/j;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, v5}, Lo1/v;->c(Lo1/j;I)V

    return-object v11

    :pswitch_e
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, LX2/q;->a:Ljava/util/List;

    return-object v11

    :pswitch_f
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    neg-int v0, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :pswitch_10
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    neg-int v0, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :pswitch_11
    move-object/from16 v1, p1

    check-cast v1, LQ/q;

    invoke-static {v1, v10}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v1, 0x78

    invoke-static {v1, v5, v13, v9}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v1

    invoke-static {v1, v0}, LQ/K;->c(LR/D0;I)LQ/P;

    move-result-object v1

    const/16 v2, 0x5a

    invoke-static {v2, v5, v13, v9}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v2

    invoke-static {v2, v0}, LQ/K;->d(LR/D0;I)LQ/Q;

    move-result-object v0

    invoke-static {v1, v0}, Landroidx/compose/animation/a;->d(LQ/P;LQ/Q;)LQ/B;

    move-result-object v0

    return-object v0

    :pswitch_12
    move-object/from16 v1, p1

    check-cast v1, LQ/q;

    invoke-static {v1, v10}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v1, 0xb4

    invoke-static {v1, v5, v13, v9}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v1

    invoke-static {v1, v0}, LQ/K;->c(LR/D0;I)LQ/P;

    move-result-object v1

    const/16 v2, 0x78

    invoke-static {v2, v5, v13, v9}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v2

    invoke-static {v2, v0}, LQ/K;->d(LR/D0;I)LQ/Q;

    move-result-object v0

    invoke-static {v1, v0}, Landroidx/compose/animation/a;->d(LQ/P;LQ/Q;)LQ/B;

    move-result-object v0

    return-object v0

    :pswitch_13
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    div-int/2addr v0, v12

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :pswitch_14
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    div-int/2addr v0, v12

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :pswitch_15
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    neg-int v0, v0

    div-int/2addr v0, v12

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :pswitch_16
    move-object/from16 v0, p1

    check-cast v0, Ljava/util/Map$Entry;

    invoke-static {v0, v15}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lx4/f;

    iget-object v1, v1, Lx4/f;->J:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :cond_5
    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lx4/f;

    iget-object v2, v2, Lx4/f;->J:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Integer;->compareTo(Ljava/lang/Object;)I

    move-result v3

    if-gez v3, :cond_5

    move-object v1, v2

    goto :goto_4

    :cond_6
    return-object v1

    :cond_7
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    :pswitch_17
    move-object/from16 v0, p1

    check-cast v0, Ljava/util/Map$Entry;

    invoke-static {v0, v15}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :pswitch_18
    move-object/from16 v0, p1

    check-cast v0, LO0/B;

    invoke-static {v0, v6}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const/high16 v1, 0x43340000    # 180.0f

    invoke-interface {v0, v1}, LO0/B;->l(F)V

    return-object v11

    :pswitch_19
    move-object/from16 v1, p1

    check-cast v1, LQ/q;

    invoke-static {v1, v10}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, LQ/q;->b()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    invoke-virtual {v1}, LQ/q;->a()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    cmpl-float v1, v2, v1

    if-lez v1, :cond_8

    goto :goto_5

    :cond_8
    move v14, v5

    :goto_5
    const v1, 0x3f59999a    # 0.85f

    const/high16 v2, 0x442f0000    # 700.0f

    invoke-static {v1, v2, v13, v8}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v3

    new-instance v4, LT2/f;

    invoke-direct {v4, v0, v14}, LT2/f;-><init>(IZ)V

    invoke-static {v3, v4}, LQ/K;->j(LR/i0;LK4/c;)LQ/P;

    move-result-object v3

    const/16 v4, 0x78

    invoke-static {v4, v5, v13, v9}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v4

    invoke-static {v4, v0}, LQ/K;->c(LR/D0;I)LQ/P;

    move-result-object v4

    invoke-virtual {v3, v4}, LQ/P;->a(LQ/P;)LQ/P;

    move-result-object v3

    invoke-static {v1, v2, v13, v8}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v1

    new-instance v2, LT2/f;

    invoke-direct {v2, v12, v14}, LT2/f;-><init>(IZ)V

    invoke-static {v2, v1}, LQ/K;->l(LK4/c;LR/z;)LQ/Q;

    move-result-object v1

    const/16 v2, 0x5a

    invoke-static {v2, v5, v13, v9}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v2

    invoke-static {v2, v0}, LQ/K;->d(LR/D0;I)LQ/Q;

    move-result-object v2

    invoke-virtual {v1, v2}, LQ/Q;->a(LQ/Q;)LQ/Q;

    move-result-object v1

    invoke-static {v3, v1}, Landroidx/compose/animation/a;->d(LQ/P;LQ/Q;)LQ/B;

    move-result-object v1

    invoke-static {v0}, Landroidx/compose/animation/a;->c(I)LQ/Z;

    move-result-object v0

    iput-object v0, v1, LQ/B;->d:LQ/Z;

    return-object v1

    :pswitch_1a
    move-object/from16 v0, p1

    check-cast v0, LO0/B;

    invoke-static {v0, v6}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const/high16 v1, 0x43340000    # 180.0f

    invoke-interface {v0, v1}, LO0/B;->l(F)V

    return-object v11

    :pswitch_1b
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const-string v1, " sets/workout"

    invoke-static {v0, v1}, LA/f;->j(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_1c
    move-object/from16 v0, p1

    check-cast v0, LV2/o;

    invoke-static {v0, v15}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget v0, v0, LV2/o;->g:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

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
