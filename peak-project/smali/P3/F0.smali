.class public abstract LP3/F0;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static a(Lr4/e;F)V
    .locals 2

    const-string v0, "$this$blur"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-ge v0, v1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    invoke-static {v0, v0}, LO0/q;->u(II)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lr4/e;->N:Landroid/graphics/RenderEffect;

    if-eqz v1, :cond_3

    :cond_2
    iget v1, p0, Lr4/e;->M:F

    cmpl-float v1, p1, v1

    if-lez v1, :cond_3

    iput p1, p0, Lr4/e;->M:F

    :cond_3
    iget-object v1, p0, Lr4/e;->N:Landroid/graphics/RenderEffect;

    if-eqz v1, :cond_4

    invoke-static {v0}, LO0/q;->I(I)Landroid/graphics/Shader$TileMode;

    move-result-object v0

    invoke-static {p1, p1, v1, v0}, LJ0/b;->c(FFLandroid/graphics/RenderEffect;Landroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object p1

    goto :goto_0

    :cond_4
    invoke-static {v0}, LO0/q;->I(I)Landroid/graphics/Shader$TileMode;

    move-result-object v0

    invoke-static {p1, p1, v0}, LJ0/b;->d(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object p1

    :goto_0
    iput-object p1, p0, Lr4/e;->N:Landroid/graphics/RenderEffect;

    :goto_1
    return-void
.end method
