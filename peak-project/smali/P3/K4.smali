.class public abstract LP3/K4;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(Lv1/F;Landroid/content/Context;)Landroid/graphics/Typeface;
    .locals 6

    iget v1, p0, Lv1/F;->a:I

    sget-object p0, LM1/l;->a:Ljava/lang/ThreadLocal;

    invoke-virtual {p1}, Landroid/content/Context;->isRestricted()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    new-instance v2, Landroid/util/TypedValue;

    invoke-direct {v2}, Landroid/util/TypedValue;-><init>()V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p1

    invoke-static/range {v0 .. v5}, LM1/l;->a(Landroid/content/Context;ILandroid/util/TypedValue;ILM1/b;Z)Landroid/graphics/Typeface;

    move-result-object p0

    :goto_0
    invoke-static {p0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    return-object p0
.end method
