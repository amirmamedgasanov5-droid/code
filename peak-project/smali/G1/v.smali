.class public final LG1/v;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements LM0/q;


# virtual methods
.method public final y(LM0/n;)V
    .locals 1

    iget-object v0, p0, LH0/p;->I:LH0/p;

    iget-boolean v0, v0, LH0/p;->V:Z

    if-eqz v0, :cond_0

    invoke-static {p0}, LG1/o;->c(LH0/p;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->hasFocusable()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-interface {p1, v0}, LM0/n;->d(Z)V

    return-void
.end method
