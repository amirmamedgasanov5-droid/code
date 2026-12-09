.class public LV1/N;
.super LV1/M;
.source "SourceFile"


# instance fields
.field public m:LN1/b;


# direct methods
.method public constructor <init>(LV1/V;LV1/N;)V
    .locals 0

    .line 3
    invoke-direct {p0, p1, p2}, LV1/M;-><init>(LV1/V;LV1/M;)V

    const/4 p1, 0x0

    .line 4
    iput-object p1, p0, LV1/N;->m:LN1/b;

    .line 5
    iget-object p1, p2, LV1/N;->m:LN1/b;

    iput-object p1, p0, LV1/N;->m:LN1/b;

    return-void
.end method

.method public constructor <init>(LV1/V;Landroid/view/WindowInsets;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, LV1/M;-><init>(LV1/V;Landroid/view/WindowInsets;)V

    const/4 p1, 0x0

    .line 2
    iput-object p1, p0, LV1/N;->m:LN1/b;

    return-void
.end method


# virtual methods
.method public b()LV1/V;
    .locals 2

    iget-object v0, p0, LV1/M;->c:Landroid/view/WindowInsets;

    invoke-virtual {v0}, Landroid/view/WindowInsets;->consumeStableInsets()Landroid/view/WindowInsets;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, LV1/V;->c(Landroid/view/View;Landroid/view/WindowInsets;)LV1/V;

    move-result-object v0

    return-object v0
.end method

.method public c()LV1/V;
    .locals 2

    iget-object v0, p0, LV1/M;->c:Landroid/view/WindowInsets;

    invoke-virtual {v0}, Landroid/view/WindowInsets;->consumeSystemWindowInsets()Landroid/view/WindowInsets;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, LV1/V;->c(Landroid/view/View;Landroid/view/WindowInsets;)LV1/V;

    move-result-object v0

    return-object v0
.end method

.method public final j()LN1/b;
    .locals 4

    iget-object v0, p0, LV1/N;->m:LN1/b;

    if-nez v0, :cond_0

    iget-object v0, p0, LV1/M;->c:Landroid/view/WindowInsets;

    invoke-virtual {v0}, Landroid/view/WindowInsets;->getStableInsetLeft()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/WindowInsets;->getStableInsetTop()I

    move-result v2

    invoke-virtual {v0}, Landroid/view/WindowInsets;->getStableInsetRight()I

    move-result v3

    invoke-virtual {v0}, Landroid/view/WindowInsets;->getStableInsetBottom()I

    move-result v0

    invoke-static {v1, v2, v3, v0}, LN1/b;->b(IIII)LN1/b;

    move-result-object v0

    iput-object v0, p0, LV1/N;->m:LN1/b;

    :cond_0
    iget-object v0, p0, LV1/N;->m:LN1/b;

    return-object v0
.end method

.method public o()Z
    .locals 1

    iget-object v0, p0, LV1/M;->c:Landroid/view/WindowInsets;

    invoke-virtual {v0}, Landroid/view/WindowInsets;->isConsumed()Z

    move-result v0

    return v0
.end method

.method public u(LN1/b;)V
    .locals 0

    iput-object p1, p0, LV1/N;->m:LN1/b;

    return-void
.end method
