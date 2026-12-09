.class public final synthetic LM2/v;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lv0/T0;

.field public final synthetic K:LM2/L;


# direct methods
.method public synthetic constructor <init>(Lv0/T0;LM2/L;I)V
    .locals 0

    iput p3, p0, LM2/v;->I:I

    iput-object p1, p0, LM2/v;->J:Lv0/T0;

    iput-object p2, p0, LM2/v;->K:LM2/L;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    iget v0, p0, LM2/v;->I:I

    check-cast p1, LO0/B;

    packed-switch v0, :pswitch_data_0

    const-string v0, "$this$drawBackdrop"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, LM2/v;->J:Lv0/T0;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    sget-object v1, LN2/n;->f:Lv0/c0;

    invoke-virtual {v1}, Lv0/c0;->h()F

    move-result v1

    mul-float/2addr v1, v0

    const/high16 v2, 0x3f800000    # 1.0f

    add-float/2addr v1, v2

    iget-object v3, p0, LM2/v;->K:LM2/L;

    iget-object v4, v3, LM2/L;->a:Lv0/c0;

    invoke-virtual {v4}, Lv0/c0;->h()F

    move-result v4

    invoke-static {v1, v4}, LM2/e;->b(FF)F

    move-result v4

    invoke-interface {p1, v4}, LO0/B;->s(F)V

    iget-object v3, v3, LM2/L;->a:Lv0/c0;

    invoke-virtual {v3}, Lv0/c0;->h()F

    move-result v3

    invoke-static {v1, v3}, LM2/e;->c(FF)F

    move-result v1

    invoke-interface {p1, v1}, LO0/B;->h(F)V

    const/high16 v1, 0x41000000    # 8.0f

    mul-float/2addr v0, v1

    const/4 v1, 0x0

    invoke-static {v0, v1, v2}, LO3/y3;->d(FFF)F

    move-result v0

    invoke-interface {p1, v0}, LO0/B;->f(F)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    const-string v0, "$this$graphicsLayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, LM2/v;->J:Lv0/T0;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    const v2, 0x3ec28f5c    # 0.38f

    mul-float/2addr v1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    add-float/2addr v1, v2

    iget-object v3, p0, LM2/v;->K:LM2/L;

    iget-object v4, v3, LM2/L;->a:Lv0/c0;

    invoke-virtual {v4}, Lv0/c0;->h()F

    move-result v4

    invoke-static {v1, v4}, LM2/e;->b(FF)F

    move-result v4

    invoke-interface {p1, v4}, LO0/B;->s(F)V

    iget-object v3, v3, LM2/L;->a:Lv0/c0;

    invoke-virtual {v3}, Lv0/c0;->h()F

    move-result v3

    invoke-static {v1, v3}, LM2/e;->c(FF)F

    move-result v1

    invoke-interface {p1, v1}, LO0/B;->h(F)V

    new-instance v1, LM2/K;

    invoke-interface {p1}, LO0/B;->g()F

    move-result v3

    invoke-interface {p1}, LO0/B;->r()F

    move-result v4

    invoke-direct {v1, v3, v4}, LM2/K;-><init>(FF)V

    invoke-interface {p1, v1}, LO0/B;->R0(LO0/P;)V

    const/4 v1, 0x1

    invoke-interface {p1, v1}, LO0/B;->w(Z)V

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    const/high16 v1, 0x40200000    # 2.5f

    mul-float/2addr v0, v1

    const/4 v1, 0x0

    invoke-static {v0, v1, v2}, LO3/y3;->d(FFF)F

    move-result v0

    sub-float/2addr v2, v0

    invoke-interface {p1, v2}, LO0/B;->f(F)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
