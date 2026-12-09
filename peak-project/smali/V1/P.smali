.class public LV1/P;
.super LV1/O;
.source "SourceFile"


# instance fields
.field public n:LN1/b;

.field public o:LN1/b;

.field public p:LN1/b;


# direct methods
.method public constructor <init>(LV1/V;LV1/P;)V
    .locals 0

    .line 5
    invoke-direct {p0, p1, p2}, LV1/O;-><init>(LV1/V;LV1/O;)V

    const/4 p1, 0x0

    .line 6
    iput-object p1, p0, LV1/P;->n:LN1/b;

    .line 7
    iput-object p1, p0, LV1/P;->o:LN1/b;

    .line 8
    iput-object p1, p0, LV1/P;->p:LN1/b;

    return-void
.end method

.method public constructor <init>(LV1/V;Landroid/view/WindowInsets;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, LV1/O;-><init>(LV1/V;Landroid/view/WindowInsets;)V

    const/4 p1, 0x0

    .line 2
    iput-object p1, p0, LV1/P;->n:LN1/b;

    .line 3
    iput-object p1, p0, LV1/P;->o:LN1/b;

    .line 4
    iput-object p1, p0, LV1/P;->p:LN1/b;

    return-void
.end method


# virtual methods
.method public i()LN1/b;
    .locals 1

    iget-object v0, p0, LV1/P;->o:LN1/b;

    if-nez v0, :cond_0

    iget-object v0, p0, LV1/M;->c:Landroid/view/WindowInsets;

    invoke-static {v0}, LR0/g;->q(Landroid/view/WindowInsets;)Landroid/graphics/Insets;

    move-result-object v0

    invoke-static {v0}, LN1/b;->c(Landroid/graphics/Insets;)LN1/b;

    move-result-object v0

    iput-object v0, p0, LV1/P;->o:LN1/b;

    :cond_0
    iget-object v0, p0, LV1/P;->o:LN1/b;

    return-object v0
.end method

.method public k()LN1/b;
    .locals 1

    iget-object v0, p0, LV1/P;->n:LN1/b;

    if-nez v0, :cond_0

    iget-object v0, p0, LV1/M;->c:Landroid/view/WindowInsets;

    invoke-static {v0}, LR0/g;->x(Landroid/view/WindowInsets;)Landroid/graphics/Insets;

    move-result-object v0

    invoke-static {v0}, LN1/b;->c(Landroid/graphics/Insets;)LN1/b;

    move-result-object v0

    iput-object v0, p0, LV1/P;->n:LN1/b;

    :cond_0
    iget-object v0, p0, LV1/P;->n:LN1/b;

    return-object v0
.end method

.method public m()LN1/b;
    .locals 1

    iget-object v0, p0, LV1/P;->p:LN1/b;

    if-nez v0, :cond_0

    iget-object v0, p0, LV1/M;->c:Landroid/view/WindowInsets;

    invoke-static {v0}, LR0/g;->a(Landroid/view/WindowInsets;)Landroid/graphics/Insets;

    move-result-object v0

    invoke-static {v0}, LN1/b;->c(Landroid/graphics/Insets;)LN1/b;

    move-result-object v0

    iput-object v0, p0, LV1/P;->p:LN1/b;

    :cond_0
    iget-object v0, p0, LV1/P;->p:LN1/b;

    return-object v0
.end method

.method public n(IIII)LV1/V;
    .locals 1

    iget-object v0, p0, LV1/M;->c:Landroid/view/WindowInsets;

    invoke-static {v0, p1, p2, p3, p4}, LR0/g;->g(Landroid/view/WindowInsets;IIII)Landroid/view/WindowInsets;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p2, p1}, LV1/V;->c(Landroid/view/View;Landroid/view/WindowInsets;)LV1/V;

    move-result-object p1

    return-object p1
.end method

.method public u(LN1/b;)V
    .locals 0

    return-void
.end method
