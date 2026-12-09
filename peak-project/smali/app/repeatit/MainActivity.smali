.class public final Lapp/repeatit/MainActivity;
.super Lb/n;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lb/n;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCreate(Landroid/os/Bundle;)V
    .locals 10

    const/4 v0, 0x0

    new-instance v1, LL2/a;

    invoke-direct {v1, v0}, LL2/a;-><init>(I)V

    sget-object v2, Lh1/U0;->a:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt v1, v2, :cond_0

    new-instance v2, LS1/b;

    invoke-direct {v2, p0}, LS1/b;-><init>(Lapp/repeatit/MainActivity;)V

    goto :goto_0

    :cond_0
    new-instance v2, LC/f;

    const/16 v3, 0xa

    invoke-direct {v2, v3, p0}, LC/f;-><init>(ILjava/lang/Object;)V

    :goto_0
    invoke-virtual {v2}, LC/f;->q()V

    new-instance v4, Lb/G;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    new-instance v5, Lb/G;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    sget v2, Lb/p;->a:I

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v7

    const-string v2, "window.decorView"

    invoke-static {v7, v2}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v7}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "view.resources"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v7}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_1

    new-instance v1, Lb/t;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    goto :goto_1

    :cond_1
    const/16 v2, 0x1d

    if-lt v1, v2, :cond_2

    new-instance v1, Lb/s;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    goto :goto_1

    :cond_2
    const/16 v2, 0x1c

    if-lt v1, v2, :cond_3

    new-instance v1, Lb/r;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    goto :goto_1

    :cond_3
    new-instance v1, Lb/q;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    :goto_1
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v6

    const-string v2, "window"

    invoke-static {v6, v2}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v8, 0x1

    const/4 v9, 0x1

    move-object v3, v1

    invoke-virtual/range {v3 .. v9}, Lb/q;->b(Lb/G;Lb/G;Landroid/view/Window;Landroid/view/View;ZZ)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-static {v3, v2}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Lb/q;->a(Landroid/view/Window;)V

    invoke-super {p0, p1}, Lb/n;->onCreate(Landroid/os/Bundle;)V

    sget-object p1, LJ2/e;->a:LJ2/e;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v1, "user"

    invoke-virtual {p1, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v2, "unit"

    const-string v3, "kg"

    invoke-interface {p1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v2, "lb"

    invoke-static {p1, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    sget-object v2, LJ2/e;->b:Lv0/g0;

    invoke-virtual {v2, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    sget-object p1, LK2/c;->a:Lv0/g0;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v1, "lang"

    const/4 v2, 0x0

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_6

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p1

    const-string v1, "ru"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    :goto_2
    move-object p1, v1

    goto :goto_3

    :cond_4
    const-string v1, "az"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    goto :goto_2

    :cond_5
    const-string p1, "en"

    :cond_6
    :goto_3
    sget-object v1, LK2/c;->a:Lv0/g0;

    invoke-virtual {v1, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    sget-object p1, LH2/a;->c:LD0/g;

    sget-object v1, Lc/f;->a:Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    const v3, 0x1020002

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Lh1/m0;

    if-eqz v1, :cond_7

    check-cast v0, Lh1/m0;

    goto :goto_4

    :cond_7
    move-object v0, v2

    :goto_4
    if-eqz v0, :cond_8

    invoke-virtual {v0, v2}, Lh1/a;->setParentCompositionContext(Lv0/u;)V

    invoke-virtual {v0, p1}, Lh1/m0;->setContent(LK4/e;)V

    goto :goto_5

    :cond_8
    new-instance v0, Lh1/m0;

    invoke-direct {v0, p0}, Lh1/m0;-><init>(Lapp/repeatit/MainActivity;)V

    invoke-virtual {v0, v2}, Lh1/a;->setParentCompositionContext(Lv0/u;)V

    invoke-virtual {v0, p1}, Lh1/m0;->setContent(LK4/e;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-static {p1}, Landroidx/lifecycle/Q;->e(Landroid/view/View;)Landroidx/lifecycle/u;

    move-result-object v1

    if-nez v1, :cond_9

    invoke-static {p1, p0}, Landroidx/lifecycle/Q;->h(Landroid/view/View;Landroidx/lifecycle/u;)V

    :cond_9
    invoke-static {p1}, Landroidx/lifecycle/Q;->f(Landroid/view/View;)Landroidx/lifecycle/d0;

    move-result-object v1

    if-nez v1, :cond_a

    const v1, 0x7f0900cb

    invoke-virtual {p1, v1, p0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    :cond_a
    invoke-static {p1}, LO3/k;->a(Landroid/view/View;)LA2/f;

    move-result-object v1

    if-nez v1, :cond_b

    const v1, 0x7f0900ca

    invoke-virtual {p1, v1, p0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    :cond_b
    sget-object p1, Lc/f;->a:Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {p0, v0, p1}, Lb/n;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_5
    return-void
.end method
