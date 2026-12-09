.class public final synthetic Lh1/p;
.super Lkotlin/jvm/internal/i;
.source "SourceFile"

# interfaces
.implements LK4/f;


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    if-nez p1, :cond_0

    check-cast p2, LN0/e;

    iget-wide p1, p2, LN0/e;->a:J

    check-cast p3, LK4/c;

    iget-object v0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast v0, Lh1/v;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->fontScale:F

    new-instance v3, LD1/d;

    invoke-direct {v3, v2, v1}, LD1/d;-><init>(FF)V

    new-instance v1, LK0/b;

    invoke-direct {v1, v3, p1, p2, p3}, LK0/b;-><init>(LD1/d;JLK4/c;)V

    sget-object p1, Lh1/E;->a:Lh1/E;

    const/4 p2, 0x0

    invoke-virtual {p1, v0, p2, v1}, Lh1/E;->a(Landroid/view/View;LK0/f;LK0/b;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :cond_0
    new-instance p1, Ljava/lang/ClassCastException;

    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    throw p1
.end method
