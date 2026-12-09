.class public final synthetic LL2/l;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LR/c;

.field public final synthetic K:F


# direct methods
.method public synthetic constructor <init>(LR/c;FI)V
    .locals 0

    iput p3, p0, LL2/l;->I:I

    iput-object p1, p0, LL2/l;->J:LR/c;

    iput p2, p0, LL2/l;->K:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    iget v0, p0, LL2/l;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, LO0/B;

    const-string v0, "$this$graphicsLayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, LL2/l;->J:LR/c;

    invoke-virtual {v0}, LR/c;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    const/high16 v1, 0x41400000    # 12.0f

    sub-float/2addr v0, v1

    iget v1, p0, LL2/l;->K:F

    div-float/2addr v0, v1

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2}, LO3/y3;->d(FFF)F

    move-result v0

    invoke-interface {p1, v0}, LO0/B;->f(F)V

    const/16 v0, 0x8

    int-to-float v0, v0

    invoke-interface {p1}, LD1/c;->j()F

    move-result v1

    mul-float/2addr v1, v0

    neg-float v0, v1

    invoke-interface {p1, v0}, LO0/B;->d(F)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    check-cast p1, LO0/B;

    const-string v0, "$this$graphicsLayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, LL2/l;->J:LR/c;

    invoke-virtual {v0}, LR/c;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    neg-float v0, v0

    iget v1, p0, LL2/l;->K:F

    div-float/2addr v0, v1

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2}, LO3/y3;->d(FFF)F

    move-result v0

    invoke-interface {p1, v0}, LO0/B;->f(F)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    move-object v0, p1

    check-cast v0, LQ0/d;

    const-string p1, "$this$Canvas"

    invoke-static {v0, p1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, LL2/l;->J:LR/c;

    invoke-virtual {p1}, LR/c;->d()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    const/4 v1, 0x0

    cmpl-float v1, p1, v1

    if-lez v1, :cond_0

    const/16 v1, 0x19

    int-to-float v1, v1

    iget v2, p0, LL2/l;->K:F

    add-float/2addr v2, v1

    invoke-interface {v0, v2}, LD1/c;->o0(F)F

    move-result v1

    sget-wide v2, LO2/a;->g:J

    invoke-interface {v0}, LQ0/d;->a()J

    move-result-wide v4

    const/16 v6, 0x20

    shr-long/2addr v4, v6

    long-to-int v4, v4

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    invoke-interface {v0}, LQ0/d;->a()J

    move-result-wide v7

    const-wide v9, 0xffffffffL

    and-long/2addr v7, v9

    long-to-int v5, v7

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    float-to-double v7, v4

    float-to-double v4, v5

    invoke-static {v7, v8, v4, v5}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr p1, v4

    invoke-interface {v0}, LQ0/d;->a()J

    move-result-wide v4

    shr-long/2addr v4, v6

    long-to-int v4, v4

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v4

    int-to-long v4, v4

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v7, v1

    shl-long/2addr v4, v6

    and-long v6, v7, v9

    or-long/2addr v4, v6

    const/16 v7, 0x78

    const/4 v6, 0x0

    move-wide v1, v2

    move v3, p1

    invoke-static/range {v0 .. v7}, LQ0/d;->W(LQ0/d;JFJLQ0/g;I)V

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_2
    check-cast p1, LO0/B;

    const-string v0, "$this$graphicsLayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, LL2/l;->J:LR/c;

    invoke-virtual {v0}, LR/c;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, v0

    iget v0, p0, LL2/l;->K:F

    mul-float/2addr v1, v0

    invoke-interface {p1, v1}, LO0/B;->d(F)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_3
    check-cast p1, LO0/B;

    const-string v0, "$this$graphicsLayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, LL2/l;->J:LR/c;

    invoke-virtual {v0}, LR/c;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    neg-float v0, v0

    iget v1, p0, LL2/l;->K:F

    mul-float/2addr v0, v1

    const v1, 0x3e8f5c29    # 0.28f

    mul-float/2addr v0, v1

    invoke-interface {p1, v0}, LO0/B;->d(F)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_4
    check-cast p1, LO0/B;

    const-string v0, "$this$graphicsLayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, LL2/l;->J:LR/c;

    invoke-virtual {v0}, LR/c;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, v0

    iget v0, p0, LL2/l;->K:F

    mul-float/2addr v1, v0

    invoke-interface {p1, v1}, LO0/B;->d(F)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_5
    check-cast p1, LO0/B;

    const-string v0, "$this$graphicsLayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, LL2/l;->J:LR/c;

    invoke-virtual {v0}, LR/c;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    neg-float v0, v0

    iget v1, p0, LL2/l;->K:F

    div-float/2addr v0, v1

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2}, LO3/y3;->d(FFF)F

    move-result v0

    invoke-interface {p1, v0}, LO0/B;->f(F)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_6
    check-cast p1, LD1/c;

    const-string v0, "$this$offset"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, LL2/l;->J:LR/c;

    invoke-virtual {p1}, LR/c;->d()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    const/high16 v0, 0x40800000    # 4.0f

    add-float/2addr p1, v0

    iget v1, p0, LL2/l;->K:F

    mul-float/2addr p1, v1

    invoke-static {p1}, LM4/a;->f(F)I

    move-result p1

    mul-float/2addr v1, v0

    invoke-static {v1}, LM4/a;->f(F)I

    move-result v0

    int-to-long v1, p1

    const/16 p1, 0x20

    shl-long/2addr v1, p1

    int-to-long v3, v0

    const-wide v5, 0xffffffffL

    and-long/2addr v3, v5

    or-long v0, v1, v3

    new-instance p1, LD1/j;

    invoke-direct {p1, v0, v1}, LD1/j;-><init>(J)V

    return-object p1

    :pswitch_7
    check-cast p1, LD1/c;

    const-string v0, "$this$offset"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, LL2/l;->J:LR/c;

    invoke-virtual {p1}, LR/c;->d()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    const/high16 v0, 0x40800000    # 4.0f

    add-float/2addr p1, v0

    iget v1, p0, LL2/l;->K:F

    mul-float/2addr p1, v1

    invoke-static {p1}, LM4/a;->f(F)I

    move-result p1

    mul-float/2addr v1, v0

    invoke-static {v1}, LM4/a;->f(F)I

    move-result v0

    int-to-long v1, p1

    const/16 p1, 0x20

    shl-long/2addr v1, p1

    int-to-long v3, v0

    const-wide v5, 0xffffffffL

    and-long/2addr v3, v5

    or-long v0, v1, v3

    new-instance p1, LD1/j;

    invoke-direct {p1, v0, v1}, LD1/j;-><init>(J)V

    return-object p1

    :pswitch_8
    check-cast p1, LD1/c;

    const-string v0, "$this$offset"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, LL2/l;->J:LR/c;

    invoke-virtual {p1}, LR/c;->d()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    const/high16 v0, 0x40800000    # 4.0f

    add-float/2addr p1, v0

    iget v1, p0, LL2/l;->K:F

    mul-float/2addr p1, v1

    invoke-static {p1}, LM4/a;->f(F)I

    move-result p1

    mul-float/2addr v1, v0

    invoke-static {v1}, LM4/a;->f(F)I

    move-result v0

    int-to-long v1, p1

    const/16 p1, 0x20

    shl-long/2addr v1, p1

    int-to-long v3, v0

    const-wide v5, 0xffffffffL

    and-long/2addr v3, v5

    or-long v0, v1, v3

    new-instance p1, LD1/j;

    invoke-direct {p1, v0, v1}, LD1/j;-><init>(J)V

    return-object p1

    :pswitch_9
    check-cast p1, LO0/B;

    const-string v0, "$this$graphicsLayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, LL2/l;->J:LR/c;

    invoke-virtual {v0}, LR/c;->d()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v1, v2, v3}, LO3/y3;->d(FFF)F

    move-result v1

    invoke-interface {p1, v1}, LO0/B;->f(F)V

    invoke-virtual {v0}, LR/c;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    sub-float/2addr v3, v0

    iget v0, p0, LL2/l;->K:F

    mul-float/2addr v3, v0

    invoke-interface {p1, v3}, LO0/B;->n(F)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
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
