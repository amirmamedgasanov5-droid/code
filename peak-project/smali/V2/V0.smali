.class public final synthetic LV2/V0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LR/F;


# direct methods
.method public synthetic constructor <init>(LR/F;I)V
    .locals 0

    iput p2, p0, LV2/V0;->I:I

    iput-object p1, p0, LV2/V0;->J:LR/F;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    iget v0, p0, LV2/V0;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, LO0/B;

    const-string v0, "$this$graphicsLayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, LV2/V0;->J:LR/F;

    iget-object v0, v0, LR/F;->K:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-interface {p1, v0}, LO0/B;->f(F)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    move-object v0, p1

    check-cast v0, Lg1/K;

    const-string p1, "$this$drawWithContent"

    invoke-static {v0, p1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, v0, Lg1/K;->I:LQ0/b;

    invoke-interface {p1}, LQ0/d;->a()J

    move-result-wide v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    long-to-int p1, v1

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    iget-object v1, p0, LV2/V0;->J:LR/F;

    iget-object v1, v1, LR/F;->K:Lv0/g0;

    invoke-virtual {v1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    mul-float/2addr v1, p1

    sget-wide v2, LO0/u;->f:J

    new-instance p1, LO0/u;

    invoke-direct {p1, v2, v3}, LO0/u;-><init>(J)V

    sget-wide v4, LO2/a;->g:J

    const v6, 0x3eb33333    # 0.35f

    invoke-static {v4, v5, v6}, LO0/u;->b(JF)J

    move-result-wide v4

    new-instance v6, LO0/u;

    invoke-direct {v6, v4, v5}, LO0/u;-><init>(J)V

    new-instance v4, LO0/u;

    invoke-direct {v4, v2, v3}, LO0/u;-><init>(J)V

    filled-new-array {p1, v6, v4}, [LO0/u;

    move-result-object p1

    invoke-static {p1}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    const/16 v2, 0x78

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Lg1/K;->o0(F)F

    move-result v3

    sub-float v3, v1, v3

    invoke-virtual {v0, v2}, Lg1/K;->o0(F)F

    move-result v2

    add-float/2addr v2, v1

    invoke-static {p1, v3, v2}, LN3/v;->i(Ljava/util/List;FF)LO0/F;

    move-result-object v1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x0

    const/16 v8, 0x7e

    invoke-static/range {v0 .. v8}, LQ0/d;->w0(LQ0/d;LO0/q;JJFLQ0/c;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    check-cast p1, LO0/B;

    const-string v0, "$this$graphicsLayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, LV2/V0;->J:LR/F;

    iget-object v0, v0, LR/F;->K:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-interface {p1, v0}, LO0/B;->f(F)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
