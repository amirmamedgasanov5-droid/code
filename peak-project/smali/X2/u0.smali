.class public final synthetic LX2/u0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:F


# direct methods
.method public synthetic constructor <init>(IF)V
    .locals 0

    iput p1, p0, LX2/u0;->I:I

    iput p2, p0, LX2/u0;->J:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    iget v0, p0, LX2/u0;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, LO0/B;

    const-string v0, "$this$graphicsLayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    iget v2, p0, LX2/u0;->J:F

    invoke-static {v2, v0, v1}, LO3/y3;->d(FFF)F

    move-result v0

    invoke-interface {p1, v0}, LO0/B;->f(F)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    check-cast p1, LO0/B;

    const-string v0, "$this$graphicsLayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x3d8f5c29    # 0.07f

    iget v1, p0, LX2/u0;->J:F

    mul-float/2addr v1, v0

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, v1

    invoke-interface {p1, v0}, LO0/B;->s(F)V

    invoke-interface {p1, v0}, LO0/B;->h(F)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    move-object v0, p1

    check-cast v0, LQ0/d;

    const-string p1, "$this$drawBehind"

    invoke-static {v0, p1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget p1, p0, LX2/u0;->J:F

    const/4 v1, 0x0

    cmpl-float v1, p1, v1

    if-lez v1, :cond_0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v2, p1, v1

    if-gez v2, :cond_0

    sget-wide v2, LO2/a;->g:J

    sub-float/2addr v1, p1

    const v4, 0x3f0ccccd    # 0.55f

    mul-float/2addr v1, v4

    invoke-static {v2, v3, v1}, LO0/u;->b(JF)J

    move-result-wide v1

    const/16 v3, 0x1c

    int-to-float v3, v3

    invoke-interface {v0, v3}, LD1/c;->o0(F)F

    move-result v3

    const/16 v4, 0x1e

    int-to-float v4, v4

    invoke-interface {v0, v4}, LD1/c;->o0(F)F

    move-result v4

    mul-float/2addr v4, p1

    add-float/2addr v3, v4

    invoke-interface {v0}, LQ0/d;->a()J

    move-result-wide v4

    const/16 p1, 0x20

    shr-long/2addr v4, p1

    long-to-int v4, v4

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    const/4 v5, 0x2

    int-to-float v5, v5

    div-float/2addr v4, v5

    invoke-interface {v0}, LQ0/d;->a()J

    move-result-wide v6

    const-wide v8, 0xffffffffL

    and-long/2addr v6, v8

    long-to-int v6, v6

    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    div-float/2addr v6, v5

    invoke-static {v4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v4

    int-to-long v10, v4

    invoke-static {v6}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v4

    int-to-long v6, v4

    shl-long/2addr v10, p1

    and-long/2addr v6, v8

    or-long/2addr v6, v10

    new-instance p1, LQ0/g;

    invoke-interface {v0, v5}, LD1/c;->o0(F)F

    move-result v9

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v10, 0x0

    const/16 v13, 0x1e

    move-object v8, p1

    invoke-direct/range {v8 .. v13}, LQ0/g;-><init>(FFIII)V

    const/16 v8, 0x68

    move-wide v4, v6

    move-object v6, p1

    move v7, v8

    invoke-static/range {v0 .. v7}, LQ0/d;->W(LQ0/d;JFJLQ0/g;I)V

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_2
    check-cast p1, LO0/B;

    const-string v0, "$this$graphicsLayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x3ee66666    # 0.45f

    iget v1, p0, LX2/u0;->J:F

    sub-float/2addr v1, v0

    const v0, 0x3f0ccccd    # 0.55f

    div-float/2addr v1, v0

    const/4 v0, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v1, v0, v2}, LO3/y3;->d(FFF)F

    move-result v0

    invoke-interface {p1, v0}, LO0/B;->f(F)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_3
    check-cast p1, LO0/B;

    const-string v0, "$this$graphicsLayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const/high16 v0, 0x43340000    # 180.0f

    invoke-interface {p1, v0}, LO0/B;->l(F)V

    const/high16 v0, 0x40200000    # 2.5f

    iget v1, p0, LX2/u0;->J:F

    mul-float/2addr v1, v0

    const/4 v0, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v1, v0, v2}, LO3/y3;->d(FFF)F

    move-result v0

    sub-float/2addr v2, v0

    invoke-interface {p1, v2}, LO0/B;->f(F)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
