.class public final synthetic LN2/p;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, LN2/p;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    iget v0, p0, LN2/p;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, LR/o;

    iget v0, p1, LR/o;->a:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iget p1, p1, LR/o;->b:F

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    int-to-long v0, v0

    const/16 v2, 0x20

    shl-long/2addr v0, v2

    int-to-long v2, p1

    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    or-long/2addr v0, v2

    new-instance p1, LD1/j;

    invoke-direct {p1, v0, v1}, LD1/j;-><init>(J)V

    return-object p1

    :pswitch_0
    check-cast p1, LD1/j;

    new-instance v0, LR/o;

    iget-wide v1, p1, LD1/j;->a:J

    const/16 p1, 0x20

    shr-long v3, v1, p1

    long-to-int p1, v3

    int-to-float p1, p1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    long-to-int v1, v1

    int-to-float v1, v1

    invoke-direct {v0, p1, v1}, LR/o;-><init>(FF)V

    return-object v0

    :pswitch_1
    check-cast p1, LR/o;

    iget v0, p1, LR/o;->a:F

    iget p1, p1, LR/o;->b:F

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v0, v0

    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    int-to-long v2, p1

    const/16 p1, 0x20

    shl-long/2addr v0, p1

    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    or-long/2addr v0, v2

    new-instance p1, LN0/b;

    invoke-direct {p1, v0, v1}, LN0/b;-><init>(J)V

    return-object p1

    :pswitch_2
    check-cast p1, LN0/b;

    new-instance v0, LR/o;

    iget-wide v1, p1, LN0/b;->a:J

    const/16 v3, 0x20

    shr-long/2addr v1, v3

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    const-wide v2, 0xffffffffL

    iget-wide v4, p1, LN0/b;->a:J

    and-long/2addr v2, v4

    long-to-int p1, v2

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    invoke-direct {v0, v1, p1}, LR/o;-><init>(FF)V

    return-object v0

    :pswitch_3
    check-cast p1, LR/o;

    iget v0, p1, LR/o;->a:F

    iget p1, p1, LR/o;->b:F

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v0, v0

    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    int-to-long v2, p1

    const/16 p1, 0x20

    shl-long/2addr v0, p1

    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    or-long/2addr v0, v2

    new-instance p1, LN0/e;

    invoke-direct {p1, v0, v1}, LN0/e;-><init>(J)V

    return-object p1

    :pswitch_4
    check-cast p1, LN0/e;

    new-instance v0, LR/o;

    iget-wide v1, p1, LN0/e;->a:J

    const/16 v3, 0x20

    shr-long/2addr v1, v3

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    const-wide v2, 0xffffffffL

    iget-wide v4, p1, LN0/e;->a:J

    and-long/2addr v2, v4

    long-to-int p1, v2

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    invoke-direct {v0, v1, p1}, LR/o;-><init>(FF)V

    return-object v0

    :pswitch_5
    check-cast p1, LR/o;

    iget v0, p1, LR/o;->a:F

    iget p1, p1, LR/o;->b:F

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v0, v0

    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    int-to-long v2, p1

    const/16 p1, 0x20

    shl-long/2addr v0, p1

    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    or-long/2addr v0, v2

    new-instance p1, LD1/g;

    invoke-direct {p1, v0, v1}, LD1/g;-><init>(J)V

    return-object p1

    :pswitch_6
    check-cast p1, LD1/g;

    new-instance v0, LR/o;

    iget-wide v1, p1, LD1/g;->a:J

    const/16 v3, 0x20

    shr-long/2addr v1, v3

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    const-wide v2, 0xffffffffL

    iget-wide v4, p1, LD1/g;->a:J

    and-long/2addr v2, v4

    long-to-int p1, v2

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    invoke-direct {v0, v1, p1}, LR/o;-><init>(FF)V

    return-object v0

    :pswitch_7
    check-cast p1, LR/n;

    iget p1, p1, LR/n;->a:F

    new-instance v0, LD1/f;

    invoke-direct {v0, p1}, LD1/f;-><init>(F)V

    return-object v0

    :pswitch_8
    check-cast p1, LD1/f;

    new-instance v0, LR/n;

    iget p1, p1, LD1/f;->I:F

    invoke-direct {v0, p1}, LR/n;-><init>(F)V

    return-object v0

    :pswitch_9
    check-cast p1, LR/n;

    iget p1, p1, LR/n;->a:F

    float-to-int p1, p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_a
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    new-instance v0, LR/n;

    int-to-float p1, p1

    invoke-direct {v0, p1}, LR/n;-><init>(F)V

    return-object v0

    :pswitch_b
    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    new-instance v0, LR/n;

    invoke-direct {v0, p1}, LR/n;-><init>(F)V

    return-object v0

    :pswitch_c
    check-cast p1, LK4/a;

    invoke-interface {p1}, LK4/a;->invoke()Ljava/lang/Object;

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_d
    check-cast p1, LR/f0;

    iget-wide v0, p1, LR/f0;->N:J

    sget-object v2, LR/C0;->b:Ljava/lang/Object;

    invoke-interface {v2}, Lx4/d;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LF0/z;

    sget-object v3, LR/C0;->a:LN2/p;

    iget-object v4, p1, LR/f0;->O:LA2/e;

    invoke-virtual {v2, p1, v3, v4}, LF0/z;->d(Ljava/lang/Object;LK4/c;LK4/a;)V

    iget-wide v2, p1, LR/f0;->N:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_2

    iget-object v0, p1, LR/f0;->V:LR/V;

    if-eqz v0, :cond_1

    iget-wide v4, v0, LR/V;->a:J

    cmp-long v1, v4, v2

    if-lez v1, :cond_0

    invoke-virtual {p1}, LR/f0;->y()V

    goto :goto_0

    :cond_0
    iput-wide v2, v0, LR/V;->g:J

    iget-object v1, v0, LR/V;->b:LR/J0;

    if-nez v1, :cond_2

    iget-object v1, v0, LR/V;->e:LR/n;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, LR/n;->a(I)F

    move-result v1

    float-to-double v1, v1

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v3, v1

    iget-wide v1, p1, LR/f0;->N:J

    long-to-double v1, v1

    mul-double/2addr v3, v1

    invoke-static {v3, v4}, LM4/a;->g(D)J

    move-result-wide v1

    iput-wide v1, v0, LR/V;->h:J

    goto :goto_0

    :cond_1
    const-wide/16 v0, 0x0

    cmp-long v0, v2, v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, LR/f0;->B()V

    :cond_2
    :goto_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_e
    check-cast p1, LR/k;

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_f
    check-cast p1, LN0/b;

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_10
    check-cast p1, LQ/q;

    const-string v0, "$this$AnimatedContent"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 p1, 0xa0

    const/16 v0, 0x5a

    const/4 v1, 0x0

    const/4 v2, 0x4

    invoke-static {p1, v0, v1, v2}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object p1

    const/4 v0, 0x2

    invoke-static {p1, v0}, LQ/K;->c(LR/D0;I)LQ/P;

    move-result-object p1

    const v3, 0x3f4ccccd    # 0.8f

    const/high16 v4, 0x43c80000    # 400.0f

    invoke-static {v3, v4, v1, v2}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v2

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-static {v3, v4}, LO0/q;->h(FF)J

    move-result-wide v3

    const v5, 0x3f666666    # 0.9f

    invoke-static {v5, v3, v4, v2}, LQ/K;->e(FJLR/z;)LQ/P;

    move-result-object v2

    invoke-virtual {p1, v2}, LQ/P;->a(LQ/P;)LQ/P;

    move-result-object p1

    const/4 v2, 0x0

    const/4 v3, 0x6

    const/16 v4, 0x50

    invoke-static {v4, v2, v1, v3}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v1

    invoke-static {v1, v0}, LQ/K;->d(LR/D0;I)LQ/Q;

    move-result-object v0

    invoke-static {p1, v0}, Landroidx/compose/animation/a;->d(LQ/P;LQ/Q;)LQ/B;

    move-result-object p1

    return-object p1

    :pswitch_11
    check-cast p1, LQ/q;

    const-string v0, "$this$AnimatedContent"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, LQ/q;->b()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p1}, LQ/q;->a()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    if-le v0, p1, :cond_3

    const/4 p1, 0x1

    goto :goto_1

    :cond_3
    const/4 p1, -0x1

    :goto_1
    const/16 v0, 0xdc

    const/16 v1, 0x3c

    const/4 v2, 0x0

    const/4 v3, 0x4

    invoke-static {v0, v1, v2, v3}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v0, v1}, LQ/K;->c(LR/D0;I)LQ/P;

    move-result-object v0

    const v4, 0x3f666666    # 0.9f

    const/high16 v5, 0x43960000    # 300.0f

    invoke-static {v4, v5, v2, v3}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v3

    new-instance v4, LP2/p;

    const/4 v5, 0x0

    invoke-direct {v4, p1, v5}, LP2/p;-><init>(II)V

    invoke-static {v3, v4}, LQ/K;->i(LR/i0;LK4/c;)LQ/P;

    move-result-object v3

    invoke-virtual {v0, v3}, LQ/P;->a(LQ/P;)LQ/P;

    move-result-object v0

    const/16 v3, 0x78

    const/4 v4, 0x0

    const/4 v5, 0x6

    invoke-static {v3, v4, v2, v5}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v3

    invoke-static {v3, v1}, LQ/K;->d(LR/D0;I)LQ/Q;

    move-result-object v1

    const/16 v3, 0xa0

    invoke-static {v3, v4, v2, v5}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v2

    new-instance v3, LP2/p;

    const/4 v4, 0x1

    invoke-direct {v3, p1, v4}, LP2/p;-><init>(II)V

    invoke-static {v3, v2}, LQ/K;->k(LK4/c;LR/z;)LQ/Q;

    move-result-object p1

    invoke-virtual {v1, p1}, LQ/Q;->a(LQ/Q;)LQ/Q;

    move-result-object p1

    invoke-static {v0, p1}, Landroidx/compose/animation/a;->d(LQ/P;LQ/Q;)LQ/B;

    move-result-object p1

    return-object p1

    :pswitch_12
    check-cast p1, LQ/q;

    const-string v0, "$this$AnimatedContent"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 p1, 0xc8

    const/16 v0, 0x3c

    const/4 v1, 0x0

    const/4 v2, 0x4

    invoke-static {p1, v0, v1, v2}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object p1

    const/4 v0, 0x2

    invoke-static {p1, v0}, LQ/K;->c(LR/D0;I)LQ/P;

    move-result-object p1

    const/4 v2, 0x0

    const/4 v3, 0x6

    const/16 v4, 0x64

    invoke-static {v4, v2, v1, v3}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v1

    invoke-static {v1, v0}, LQ/K;->d(LR/D0;I)LQ/Q;

    move-result-object v0

    invoke-static {p1, v0}, Landroidx/compose/animation/a;->d(LQ/P;LQ/Q;)LQ/B;

    move-result-object p1

    return-object p1

    :pswitch_13
    check-cast p1, LQ/q;

    const-string v0, "$this$AnimatedContent"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 p1, 0xdc

    const/16 v0, 0x3c

    const/4 v1, 0x0

    const/4 v2, 0x4

    invoke-static {p1, v0, v1, v2}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object p1

    const/4 v0, 0x2

    invoke-static {p1, v0}, LQ/K;->c(LR/D0;I)LQ/P;

    move-result-object p1

    const/4 v2, 0x0

    const/4 v3, 0x6

    const/16 v4, 0x78

    invoke-static {v4, v2, v1, v3}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v1

    invoke-static {v1, v0}, LQ/K;->d(LR/D0;I)LQ/Q;

    move-result-object v0

    invoke-static {p1, v0}, Landroidx/compose/animation/a;->d(LQ/P;LQ/Q;)LQ/B;

    move-result-object p1

    return-object p1

    :pswitch_14
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    sget-object v0, LN2/n;->d:Lv0/g0;

    invoke-virtual {v0, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_15
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    sget-object v0, LN2/n;->c:Lv0/g0;

    invoke-virtual {v0, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_16
    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    sget-object v0, LN2/n;->b:Lv0/c0;

    invoke-virtual {v0, p1}, Lv0/c0;->i(F)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_17
    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    sget-object v0, LN2/n;->a:Lv0/c0;

    invoke-virtual {v0, p1}, Lv0/c0;->i(F)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_18
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    sget-object v0, LN2/n;->k:Lv0/g0;

    invoke-virtual {v0, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_19
    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    sget-object v0, LN2/n;->j:Lv0/c0;

    invoke-virtual {v0, p1}, Lv0/c0;->i(F)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1a
    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    sget-object v0, LN2/n;->i:Lv0/c0;

    invoke-virtual {v0, p1}, Lv0/c0;->i(F)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1b
    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    sget-object v0, LN2/n;->h:Lv0/c0;

    invoke-virtual {v0, p1}, Lv0/c0;->i(F)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1c
    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    sget-object v0, LN2/n;->g:Lv0/c0;

    invoke-virtual {v0, p1}, Lv0/c0;->i(F)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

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
