.class public final synthetic LM2/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LK4/a;

.field public final synthetic K:F


# direct methods
.method public synthetic constructor <init>(LK4/a;FI)V
    .locals 0

    iput p3, p0, LM2/g;->I:I

    iput-object p1, p0, LM2/g;->J:LK4/a;

    iput p2, p0, LM2/g;->K:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    iget v0, p0, LM2/g;->I:I

    check-cast p1, LD1/c;

    packed-switch v0, :pswitch_data_0

    const-string v0, "$this$offset"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, LM2/g;->J:LK4/a;

    invoke-interface {p1}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    const/high16 v0, 0x40800000    # 4.0f

    add-float/2addr p1, v0

    neg-float p1, p1

    const/high16 v0, 0x41c00000    # 24.0f

    sub-float/2addr p1, v0

    iget v0, p0, LM2/g;->K:F

    mul-float/2addr p1, v0

    invoke-static {p1}, LM4/a;->f(F)I

    move-result p1

    const/high16 v1, -0x3e200000    # -28.0f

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

    :pswitch_0
    const-string v0, "$this$offset"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, LM2/g;->J:LK4/a;

    invoke-interface {p1}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    const/high16 v0, 0x40800000    # 4.0f

    add-float/2addr p1, v0

    neg-float p1, p1

    iget v0, p0, LM2/g;->K:F

    mul-float/2addr p1, v0

    invoke-static {p1}, LM4/a;->f(F)I

    move-result p1

    const/high16 v1, -0x3f800000    # -4.0f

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

    :pswitch_1
    const-string v0, "$this$offset"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, LM2/g;->J:LK4/a;

    invoke-interface {p1}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    const/high16 v0, 0x40800000    # 4.0f

    add-float/2addr p1, v0

    iget v1, p0, LM2/g;->K:F

    mul-float/2addr p1, v1

    invoke-static {p1}, LM4/a;->f(F)I

    move-result p1

    mul-float/2addr v0, v1

    invoke-static {v0}, LM4/a;->f(F)I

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

    :pswitch_2
    const-string v0, "$this$offset"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, LM2/g;->J:LK4/a;

    invoke-interface {p1}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    const/high16 v0, 0x40800000    # 4.0f

    add-float/2addr p1, v0

    neg-float p1, p1

    const/high16 v0, 0x41c00000    # 24.0f

    sub-float/2addr p1, v0

    iget v0, p0, LM2/g;->K:F

    mul-float/2addr p1, v0

    invoke-static {p1}, LM4/a;->f(F)I

    move-result p1

    const/high16 v1, -0x3e200000    # -28.0f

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

    :pswitch_3
    const-string v0, "$this$offset"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, LM2/g;->J:LK4/a;

    invoke-interface {p1}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LN0/b;

    iget-wide v0, p1, LN0/b;->a:J

    const/16 p1, 0x20

    shr-long v2, v0, p1

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    neg-float v2, v2

    const/high16 v3, 0x41c00000    # 24.0f

    iget v4, p0, LM2/g;->K:F

    mul-float/2addr v4, v3

    add-float/2addr v2, v4

    invoke-static {v2}, LM4/a;->f(F)I

    move-result v2

    const-wide v5, 0xffffffffL

    and-long/2addr v0, v5

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    neg-float v0, v0

    add-float/2addr v0, v4

    invoke-static {v0}, LM4/a;->f(F)I

    move-result v0

    int-to-long v1, v2

    shl-long/2addr v1, p1

    int-to-long v3, v0

    and-long/2addr v3, v5

    or-long v0, v1, v3

    new-instance p1, LD1/j;

    invoke-direct {p1, v0, v1}, LD1/j;-><init>(J)V

    return-object p1

    :pswitch_4
    const-string v0, "$this$offset"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, LM2/g;->J:LK4/a;

    invoke-interface {p1}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    const/high16 v0, 0x40800000    # 4.0f

    add-float/2addr p1, v0

    iget v1, p0, LM2/g;->K:F

    mul-float/2addr p1, v1

    invoke-static {p1}, LM4/a;->f(F)I

    move-result p1

    mul-float/2addr v0, v1

    invoke-static {v0}, LM4/a;->f(F)I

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

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
