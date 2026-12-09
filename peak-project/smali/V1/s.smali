.class public abstract LV1/s;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static a(Landroid/view/View;)LV1/V;
    .locals 2

    invoke-virtual {p0}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    invoke-static {v1, v0}, LV1/V;->c(Landroid/view/View;Landroid/view/WindowInsets;)LV1/V;

    move-result-object v0

    iget-object v1, v0, LV1/V;->a:LV1/S;

    invoke-virtual {v1, v0}, LV1/S;->t(LV1/V;)V

    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {v1, p0}, LV1/S;->d(Landroid/view/View;)V

    return-object v0
.end method
