.class public final synthetic LN2/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:F

.field public final synthetic K:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;FI)V
    .locals 0

    iput p3, p0, LN2/d;->I:I

    iput-object p1, p0, LN2/d;->K:Ljava/lang/Object;

    iput p2, p0, LN2/d;->J:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    iget v0, p0, LN2/d;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, La0/g;

    const-string v0, "$this$LazyColumn"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, LN2/d;->K:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-instance v2, LV2/w;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v0}, LV2/w;-><init>(ILjava/util/ArrayList;)V

    new-instance v3, LV2/x;

    iget v4, p0, LN2/d;->J:F

    invoke-direct {v3, v0, v4}, LV2/x;-><init>(Ljava/util/ArrayList;F)V

    new-instance v0, LD0/g;

    const v4, 0x799532c4

    const/4 v5, 0x1

    invoke-direct {v0, v4, v3, v5}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    const/4 v3, 0x0

    invoke-virtual {p1, v1, v3, v2, v0}, La0/g;->b(ILK4/c;LK4/c;LD0/g;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iget-object p1, p0, LN2/d;->K:Ljava/lang/Object;

    check-cast p1, LR/x0;

    invoke-virtual {p1}, LR/x0;->g()Z

    move-result v2

    if-nez v2, :cond_3

    iget-object v2, p1, LR/x0;->g:Lv0/e0;

    invoke-virtual {v2}, Lv0/e0;->h()J

    move-result-wide v3

    const-wide/high16 v5, -0x8000000000000000L

    cmp-long v3, v3, v5

    if-nez v3, :cond_0

    invoke-virtual {v2, v0, v1}, Lv0/e0;->i(J)V

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v4, p1, LR/x0;->a:LG0/a;

    iget-object v4, v4, LG0/a;->I:Ljava/lang/Object;

    check-cast v4, Lv0/g0;

    invoke-virtual {v4, v3}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    :cond_0
    invoke-virtual {v2}, Lv0/e0;->h()J

    move-result-wide v2

    sub-long/2addr v0, v2

    iget v2, p0, LN2/d;->J:F

    const/4 v3, 0x0

    cmpg-float v3, v2, v3

    if-nez v3, :cond_1

    goto :goto_0

    :cond_1
    long-to-double v0, v0

    float-to-double v4, v2

    div-double/2addr v0, v4

    invoke-static {v0, v1}, LM4/a;->g(D)J

    move-result-wide v0

    :goto_0
    invoke-virtual {p1, v0, v1}, LR/x0;->n(J)V

    if-nez v3, :cond_2

    const/4 v2, 0x1

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    :goto_1
    invoke-virtual {p1, v0, v1, v2}, LR/x0;->h(JZ)V

    :cond_3
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    iget-object v0, p0, LN2/d;->K:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/RuntimeShader;

    check-cast p1, LO0/B;

    const-string v1, "$this$graphicsLayer"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1}, LO0/B;->a()J

    move-result-wide v1

    const/16 v3, 0x20

    shr-long/2addr v1, v3

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    invoke-interface {p1}, LO0/B;->a()J

    move-result-wide v2

    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float v4, v1, v3

    div-float v3, v2, v3

    invoke-static {v0, v4, v3}, LL2/i;->p(Landroid/graphics/RuntimeShader;FF)V

    invoke-static {v0, v4, v3}, LL2/i;->v(Landroid/graphics/RuntimeShader;FF)V

    invoke-static {v0, v3}, LL2/i;->x(Landroid/graphics/RuntimeShader;F)V

    invoke-interface {p1}, LD1/c;->j()F

    move-result v3

    const/high16 v4, 0x41600000    # 14.0f

    mul-float/2addr v3, v4

    invoke-static {v0, v3}, LL2/i;->z(Landroid/graphics/RuntimeShader;F)V

    invoke-interface {p1}, LD1/c;->j()F

    move-result v3

    mul-float/2addr v3, v4

    invoke-static {v0, v3}, LL2/i;->j(Landroid/graphics/RuntimeShader;F)V

    invoke-static {v0}, LL2/i;->i(Landroid/graphics/RuntimeShader;)V

    invoke-static {v0}, LL2/i;->A(Landroid/graphics/RuntimeShader;)V

    invoke-static {v0}, LL2/i;->B(Landroid/graphics/RuntimeShader;)V

    invoke-static {v0}, LL2/i;->q(Landroid/graphics/RuntimeShader;)V

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float/2addr v1, v3

    sub-float/2addr v2, v3

    invoke-static {v0, v1, v2}, LL2/i;->k(Landroid/graphics/RuntimeShader;FF)V

    invoke-static {v0}, LL2/i;->C(Landroid/graphics/RuntimeShader;)V

    sget-object v1, LN2/i;->a:Lv0/c0;

    invoke-virtual {v1}, Lv0/c0;->h()F

    move-result v1

    sget-object v2, LN2/i;->b:Lv0/c0;

    invoke-virtual {v2}, Lv0/c0;->h()F

    move-result v2

    invoke-static {v0, v1, v2}, LL2/i;->s(Landroid/graphics/RuntimeShader;FF)V

    invoke-static {v0}, LL2/i;->D(Landroid/graphics/RuntimeShader;)V

    invoke-interface {p1}, LD1/c;->j()F

    move-result v1

    iget v2, p0, LN2/d;->J:F

    mul-float/2addr v1, v2

    invoke-interface {p1}, LD1/c;->j()F

    move-result v3

    mul-float/2addr v3, v2

    sget-object v2, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-static {v1, v3, v2}, LJ0/b;->d(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v1

    const-string v2, "createBlurEffect(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, LL2/i;->a(Landroid/graphics/RuntimeShader;)Landroid/graphics/RenderEffect;

    move-result-object v0

    const-string v2, "createRuntimeShaderEffect(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, v1}, LJ0/b;->e(Landroid/graphics/RenderEffect;Landroid/graphics/RenderEffect;)Landroid/graphics/RenderEffect;

    move-result-object v0

    const-string v1, "createChainEffect(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, LO0/m;

    invoke-direct {v1, v0}, LO0/m;-><init>(Landroid/graphics/RenderEffect;)V

    invoke-interface {p1, v1}, LO0/B;->v(LG0/a;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
