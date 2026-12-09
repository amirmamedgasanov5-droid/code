.class public abstract LO3/P2;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(Lv0/r;)LL2/j;
    .locals 4

    sget-object v0, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    invoke-virtual {p0, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->f:Lv0/U0;

    invoke-virtual {p0, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {p0, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {p0}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v2, :cond_0

    sget-object v2, Lv0/n;->a:Lv0/U;

    if-ne v3, v2, :cond_1

    :cond_0
    new-instance v3, LL2/j;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-direct {v3, v0, v1}, LL2/j;-><init>(Landroid/content/Context;Landroid/view/View;)V

    invoke-virtual {p0, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1
    check-cast v3, LL2/j;

    return-object v3
.end method
