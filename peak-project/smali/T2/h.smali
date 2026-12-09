.class public final synthetic LT2/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LR/c;

.field public final synthetic K:LR/c;

.field public final synthetic L:Lv0/d0;


# direct methods
.method public synthetic constructor <init>(LR/c;LR/c;Lv0/d0;I)V
    .locals 0

    iput p4, p0, LT2/h;->I:I

    iput-object p1, p0, LT2/h;->J:LR/c;

    iput-object p2, p0, LT2/h;->K:LR/c;

    iput-object p3, p0, LT2/h;->L:Lv0/d0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    iget v0, p0, LT2/h;->I:I

    check-cast p1, LO0/B;

    packed-switch v0, :pswitch_data_0

    const-string v0, "$this$graphicsLayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, LT2/h;->L:Lv0/d0;

    invoke-virtual {v0}, Lv0/d0;->h()I

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    if-lez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-interface {p1, v1}, LO0/B;->f(F)V

    iget-object v1, p0, LT2/h;->J:LR/c;

    invoke-virtual {v1}, LR/c;->d()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    sub-float/2addr v2, v1

    invoke-virtual {v0}, Lv0/d0;->h()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v2, v0

    iget-object v0, p0, LT2/h;->K:LR/c;

    invoke-virtual {v0}, LR/c;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    add-float/2addr v0, v2

    invoke-interface {p1, v0}, LO0/B;->n(F)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    const-string v0, "$this$graphicsLayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, LT2/h;->L:Lv0/d0;

    invoke-virtual {v0}, Lv0/d0;->h()I

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    if-lez v1, :cond_1

    iget-object v1, p0, LT2/h;->J:LR/c;

    invoke-virtual {v1}, LR/c;->d()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    invoke-virtual {v0}, Lv0/d0;->h()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v1, v0

    invoke-static {v1, v3, v2}, LO3/y3;->d(FFF)F

    move-result v0

    goto :goto_1

    :cond_1
    move v0, v3

    :goto_1
    iget-object v1, p0, LT2/h;->K:LR/c;

    invoke-virtual {v1}, LR/c;->d()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    sub-float v0, v2, v0

    mul-float/2addr v0, v1

    invoke-static {v0, v3, v2}, LO3/y3;->d(FFF)F

    move-result v0

    invoke-interface {p1, v0}, LO0/B;->f(F)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
