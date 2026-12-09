.class public Lb/s;
.super Lb/r;
.source "SourceFile"


# virtual methods
.method public b(Lb/G;Lb/G;Landroid/view/Window;Landroid/view/View;ZZ)V
    .locals 1

    const-string v0, "statusBarStyle"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "navigationBarStyle"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "window"

    invoke-static {p3, p1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "view"

    invoke-static {p4, p1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x0

    invoke-static {p3, p1}, LO3/Z3;->a(Landroid/view/Window;Z)V

    invoke-virtual {p3, p1}, Landroid/view/Window;->setStatusBarColor(I)V

    invoke-virtual {p3, p1}, Landroid/view/Window;->setNavigationBarColor(I)V

    invoke-static {p3}, LW1/c;->r(Landroid/view/Window;)V

    invoke-static {p3}, LW1/c;->w(Landroid/view/Window;)V

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x1e

    if-lt p1, p2, :cond_0

    new-instance p1, LV1/k;

    const/16 v0, 0xc

    invoke-direct {p1, v0, p4}, Lh4/c;-><init>(ILjava/lang/Object;)V

    iput-object p4, p1, LV1/k;->K:Landroid/view/View;

    :cond_0
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p4, 0x23

    if-lt p1, p4, :cond_1

    new-instance p1, LV1/Y;

    invoke-direct {p1, p3}, LV1/X;-><init>(Landroid/view/Window;)V

    goto :goto_0

    :cond_1
    if-lt p1, p2, :cond_2

    new-instance p1, LV1/X;

    invoke-direct {p1, p3}, LV1/X;-><init>(Landroid/view/Window;)V

    goto :goto_0

    :cond_2
    new-instance p1, LV1/W;

    invoke-direct {p1, p3}, LV1/W;-><init>(Landroid/view/Window;)V

    :goto_0
    xor-int/lit8 p2, p5, 0x1

    invoke-virtual {p1, p2}, LO3/b4;->b(Z)V

    xor-int/lit8 p2, p6, 0x1

    invoke-virtual {p1, p2}, LO3/b4;->a(Z)V

    return-void
.end method
