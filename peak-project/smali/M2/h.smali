.class public final synthetic LM2/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LK4/a;

.field public final synthetic K:LK4/a;

.field public final synthetic L:F


# direct methods
.method public synthetic constructor <init>(LK4/a;LK4/a;FI)V
    .locals 0

    iput p4, p0, LM2/h;->I:I

    iput-object p1, p0, LM2/h;->J:LK4/a;

    iput-object p2, p0, LM2/h;->K:LK4/a;

    iput p3, p0, LM2/h;->L:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    iget v0, p0, LM2/h;->I:I

    check-cast p1, LO0/B;

    packed-switch v0, :pswitch_data_0

    const-string v0, "$this$graphicsLayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, LM2/h;->J:LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    const v2, 0x3ec28f5c    # 0.38f

    mul-float/2addr v1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    add-float/2addr v1, v2

    iget-object v3, p0, LM2/h;->K:LK4/a;

    invoke-interface {v3}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    move-result v4

    invoke-static {v1, v4}, LM2/e;->b(FF)F

    move-result v4

    div-float v4, v2, v4

    invoke-interface {p1, v4}, LO0/B;->s(F)V

    invoke-interface {v3}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    invoke-static {v1, v3}, LM2/e;->c(FF)F

    move-result v1

    div-float/2addr v2, v1

    invoke-interface {p1, v2}, LO0/B;->h(F)V

    const/4 v1, 0x0

    iget v2, p0, LM2/h;->L:F

    mul-float/2addr v2, v1

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    mul-float/2addr v0, v2

    invoke-interface {p1, v0}, LO0/B;->n(F)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    const-string v0, "$this$graphicsLayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, LM2/h;->J:LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    const v1, 0x3ec28f5c    # 0.38f

    mul-float/2addr v1, v0

    const/high16 v2, 0x3f800000    # 1.0f

    add-float/2addr v1, v2

    iget-object v3, p0, LM2/h;->K:LK4/a;

    invoke-interface {v3}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    move-result v4

    invoke-static {v1, v4}, LM2/e;->b(FF)F

    move-result v4

    invoke-interface {p1, v4}, LO0/B;->s(F)V

    invoke-interface {v3}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    invoke-static {v1, v3}, LM2/e;->c(FF)F

    move-result v1

    invoke-interface {p1, v1}, LO0/B;->h(F)V

    const/4 v1, 0x0

    invoke-static {v0, v1, v2}, LO3/y3;->d(FFF)F

    move-result v1

    invoke-interface {p1, v1}, LO0/B;->f(F)V

    iget v1, p0, LM2/h;->L:F

    const/high16 v2, -0x80000000

    mul-float/2addr v2, v1

    mul-float/2addr v2, v0

    invoke-interface {p1, v2}, LO0/B;->n(F)V

    const/high16 v2, 0x41a00000    # 20.0f

    mul-float/2addr v0, v2

    const/high16 v2, 0x40400000    # 3.0f

    add-float/2addr v0, v2

    mul-float/2addr v0, v1

    invoke-interface {p1, v0}, LO0/B;->i(F)V

    new-instance v0, LM2/K;

    invoke-interface {p1}, LO0/B;->g()F

    move-result v1

    invoke-interface {p1}, LO0/B;->r()F

    move-result v2

    invoke-direct {v0, v1, v2}, LM2/K;-><init>(FF)V

    invoke-interface {p1, v0}, LO0/B;->R0(LO0/P;)V

    const/4 v0, 0x0

    invoke-interface {p1, v0}, LO0/B;->w(Z)V

    sget-wide v0, LO0/u;->b:J

    const v2, 0x3e99999a    # 0.3f

    invoke-static {v0, v1, v2}, LO0/u;->b(JF)J

    move-result-wide v2

    invoke-interface {p1, v2, v3}, LO0/B;->o(J)V

    const v2, 0x3ee66666    # 0.45f

    invoke-static {v0, v1, v2}, LO0/u;->b(JF)J

    move-result-wide v0

    invoke-interface {p1, v0, v1}, LO0/B;->e(J)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
