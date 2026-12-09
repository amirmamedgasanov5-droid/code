.class public final synthetic LM2/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Landroid/graphics/RuntimeShader;

.field public final synthetic K:LK4/a;

.field public final synthetic L:F

.field public final synthetic M:LK4/a;

.field public final synthetic N:LK4/a;

.field public final synthetic O:F

.field public final synthetic P:F


# direct methods
.method public synthetic constructor <init>(Landroid/graphics/RuntimeShader;FLK4/a;LK4/a;LK4/a;FF)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    iput v0, p0, LM2/j;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LM2/j;->J:Landroid/graphics/RuntimeShader;

    iput p2, p0, LM2/j;->L:F

    iput-object p3, p0, LM2/j;->K:LK4/a;

    iput-object p4, p0, LM2/j;->M:LK4/a;

    iput-object p5, p0, LM2/j;->N:LK4/a;

    iput p6, p0, LM2/j;->O:F

    iput p7, p0, LM2/j;->P:F

    return-void
.end method

.method public synthetic constructor <init>(Landroid/graphics/RuntimeShader;LK4/a;FLK4/a;LK4/a;FF)V
    .locals 1

    .line 2
    const/4 v0, 0x1

    iput v0, p0, LM2/j;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LM2/j;->J:Landroid/graphics/RuntimeShader;

    iput-object p2, p0, LM2/j;->K:LK4/a;

    iput p3, p0, LM2/j;->L:F

    iput-object p4, p0, LM2/j;->M:LK4/a;

    iput-object p5, p0, LM2/j;->N:LK4/a;

    iput p6, p0, LM2/j;->O:F

    iput p7, p0, LM2/j;->P:F

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    iget v0, p0, LM2/j;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LM2/j;->J:Landroid/graphics/RuntimeShader;

    check-cast p1, LO0/B;

    const-string v1, "$this$graphicsLayer"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x1

    invoke-interface {p1, v1}, LO0/B;->w(Z)V

    sget-object v1, LO0/q;->a:LO0/L;

    invoke-interface {p1, v1}, LO0/B;->R0(LO0/P;)V

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget v5, p0, LM2/j;->O:F

    iget v6, p0, LM2/j;->P:F

    iget-object v1, p0, LM2/j;->K:LK4/a;

    iget v2, p0, LM2/j;->L:F

    iget-object v3, p0, LM2/j;->M:LK4/a;

    iget-object v4, p0, LM2/j;->N:LK4/a;

    const/high16 v8, 0x3f800000    # 1.0f

    move-object v7, v0

    invoke-static/range {v1 .. v8}, LM2/r;->c(LK4/a;FLK4/a;LK4/a;FFLandroid/graphics/RuntimeShader;F)V

    invoke-static {v0}, LL2/i;->a(Landroid/graphics/RuntimeShader;)Landroid/graphics/RenderEffect;

    move-result-object v0

    const-string v1, "createRuntimeShaderEffect(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, LO0/m;

    invoke-direct {v1, v0}, LO0/m;-><init>(Landroid/graphics/RenderEffect;)V

    invoke-interface {p1, v1}, LO0/B;->v(LG0/a;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    iget-object v8, p0, LM2/j;->J:Landroid/graphics/RuntimeShader;

    check-cast p1, LO0/B;

    const-string v0, "$this$graphicsLayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-interface {p1, v0}, LO0/B;->w(Z)V

    sget-object v0, LO0/q;->a:LO0/L;

    invoke-interface {p1, v0}, LO0/B;->R0(LO0/P;)V

    invoke-static {v8}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget v4, p0, LM2/j;->O:F

    iget v5, p0, LM2/j;->P:F

    iget-object v0, p0, LM2/j;->K:LK4/a;

    iget v9, p0, LM2/j;->L:F

    iget-object v2, p0, LM2/j;->M:LK4/a;

    iget-object v3, p0, LM2/j;->N:LK4/a;

    const/4 v7, 0x0

    move v1, v9

    move-object v6, v8

    invoke-static/range {v0 .. v7}, LM2/r;->c(LK4/a;FLK4/a;LK4/a;FFLandroid/graphics/RuntimeShader;F)V

    const/high16 v0, 0x41100000    # 9.0f

    mul-float/2addr v9, v0

    sget-object v0, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-static {v9, v9, v0}, LJ0/b;->d(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v0

    const-string v1, "createBlurEffect(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v8}, LL2/i;->a(Landroid/graphics/RuntimeShader;)Landroid/graphics/RenderEffect;

    move-result-object v1

    const-string v2, "createRuntimeShaderEffect(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v0}, LJ0/b;->e(Landroid/graphics/RenderEffect;Landroid/graphics/RenderEffect;)Landroid/graphics/RenderEffect;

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
        :pswitch_0
    .end packed-switch
.end method
