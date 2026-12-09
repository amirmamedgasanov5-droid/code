.class public LV1/J;
.super LV1/L;
.source "SourceFile"


# instance fields
.field public final c:Landroid/view/WindowInsets$Builder;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, LV1/L;-><init>()V

    .line 2
    invoke-static {}, LR0/g;->d()Landroid/view/WindowInsets$Builder;

    move-result-object v0

    iput-object v0, p0, LV1/J;->c:Landroid/view/WindowInsets$Builder;

    return-void
.end method

.method public constructor <init>(LV1/V;)V
    .locals 0

    .line 3
    invoke-direct {p0, p1}, LV1/L;-><init>(LV1/V;)V

    .line 4
    invoke-virtual {p1}, LV1/V;->b()Landroid/view/WindowInsets;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 5
    invoke-static {p1}, LR0/g;->e(Landroid/view/WindowInsets;)Landroid/view/WindowInsets$Builder;

    move-result-object p1

    goto :goto_0

    .line 6
    :cond_0
    invoke-static {}, LR0/g;->d()Landroid/view/WindowInsets$Builder;

    move-result-object p1

    :goto_0
    iput-object p1, p0, LV1/J;->c:Landroid/view/WindowInsets$Builder;

    return-void
.end method


# virtual methods
.method public b()LV1/V;
    .locals 3

    invoke-virtual {p0}, LV1/L;->a()V

    iget-object v0, p0, LV1/J;->c:Landroid/view/WindowInsets$Builder;

    invoke-static {v0}, LR0/g;->f(Landroid/view/WindowInsets$Builder;)Landroid/view/WindowInsets;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, LV1/V;->c(Landroid/view/View;Landroid/view/WindowInsets;)LV1/V;

    move-result-object v0

    iget-object v1, p0, LV1/L;->b:[LN1/b;

    iget-object v2, v0, LV1/V;->a:LV1/S;

    invoke-virtual {v2, v1}, LV1/S;->r([LN1/b;)V

    return-object v0
.end method

.method public d(LN1/b;)V
    .locals 1

    iget-object v0, p0, LV1/J;->c:Landroid/view/WindowInsets$Builder;

    invoke-virtual {p1}, LN1/b;->d()Landroid/graphics/Insets;

    move-result-object p1

    invoke-static {v0, p1}, LR0/g;->B(Landroid/view/WindowInsets$Builder;Landroid/graphics/Insets;)V

    return-void
.end method

.method public e(LN1/b;)V
    .locals 1

    iget-object v0, p0, LV1/J;->c:Landroid/view/WindowInsets$Builder;

    invoke-virtual {p1}, LN1/b;->d()Landroid/graphics/Insets;

    move-result-object p1

    invoke-static {v0, p1}, LR0/g;->w(Landroid/view/WindowInsets$Builder;Landroid/graphics/Insets;)V

    return-void
.end method

.method public f(LN1/b;)V
    .locals 1

    iget-object v0, p0, LV1/J;->c:Landroid/view/WindowInsets$Builder;

    invoke-virtual {p1}, LN1/b;->d()Landroid/graphics/Insets;

    move-result-object p1

    invoke-static {v0, p1}, LR0/g;->z(Landroid/view/WindowInsets$Builder;Landroid/graphics/Insets;)V

    return-void
.end method

.method public g(LN1/b;)V
    .locals 1

    iget-object v0, p0, LV1/J;->c:Landroid/view/WindowInsets$Builder;

    invoke-virtual {p1}, LN1/b;->d()Landroid/graphics/Insets;

    move-result-object p1

    invoke-static {v0, p1}, LR0/g;->p(Landroid/view/WindowInsets$Builder;Landroid/graphics/Insets;)V

    return-void
.end method

.method public h(LN1/b;)V
    .locals 1

    iget-object v0, p0, LV1/J;->c:Landroid/view/WindowInsets$Builder;

    invoke-virtual {p1}, LN1/b;->d()Landroid/graphics/Insets;

    move-result-object p1

    invoke-static {v0, p1}, LR0/g;->D(Landroid/view/WindowInsets$Builder;Landroid/graphics/Insets;)V

    return-void
.end method
