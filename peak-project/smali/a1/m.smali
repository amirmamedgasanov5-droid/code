.class public final La1/m;
.super La1/e;
.source "SourceFile"


# virtual methods
.method public final bridge synthetic Q()Ljava/lang/Object;
    .locals 1

    const-string v0, "androidx.compose.ui.input.pointer.PointerHoverIcon"

    return-object v0
.end method

.method public final l1(La1/o;)V
    .locals 2

    sget-object v0, Lh1/n0;->u:Lv0/U0;

    invoke-static {p0, v0}, Lg1/f;->i(Lg1/l;Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La1/p;

    if-eqz v0, :cond_1

    check-cast v0, Lh1/s;

    if-nez p1, :cond_0

    sget-object p1, La1/o;->a:La1/n;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, La1/q;->a:La1/a;

    :cond_0
    sget-object v1, Lh1/H;->a:Lh1/H;

    iget-object v0, v0, Lh1/s;->b:Lh1/v;

    invoke-virtual {v1, v0, p1}, Lh1/H;->a(Landroid/view/View;La1/o;)V

    :cond_1
    return-void
.end method

.method public final n1(I)Z
    .locals 1

    const/4 v0, 0x3

    invoke-static {p1, v0}, La1/q;->f(II)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x4

    invoke-static {p1, v0}, La1/q;->f(II)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
