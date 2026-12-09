.class public final Lh1/e0;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements Ll1/a;


# instance fields
.field public W:Landroid/view/ViewGroup;


# virtual methods
.method public final e0(Lg1/j0;LL0/c;LD4/c;)Ljava/lang/Object;
    .locals 2

    const-wide/16 v0, 0x0

    invoke-virtual {p1, v0, v1}, Lg1/j0;->j0(J)J

    move-result-wide v0

    invoke-virtual {p2}, LL0/c;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LN0/c;

    if-eqz p1, :cond_0

    invoke-virtual {p1, v0, v1}, LN0/c;->i(J)LN0/c;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_1

    iget-object p2, p0, Lh1/e0;->W:Landroid/view/ViewGroup;

    invoke-static {p1}, LO0/q;->G(LN0/c;)Landroid/graphics/Rect;

    move-result-object p1

    const/4 p3, 0x0

    invoke-virtual {p2, p1, p3}, Landroid/view/View;->requestRectangleOnScreen(Landroid/graphics/Rect;Z)Z

    :cond_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
