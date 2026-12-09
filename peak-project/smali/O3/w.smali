.class public abstract LO3/w;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(Landroid/content/Context;)LD1/e;
    .locals 3

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->fontScale:F

    new-instance v1, LD1/e;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    invoke-static {v0}, LE1/b;->a(F)LE1/a;

    move-result-object v2

    if-nez v2, :cond_0

    new-instance v2, LD1/n;

    invoke-direct {v2, v0}, LD1/n;-><init>(F)V

    :cond_0
    invoke-direct {v1, p0, v0, v2}, LD1/e;-><init>(FFLE1/a;)V

    return-object v1
.end method
