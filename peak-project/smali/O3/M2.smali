.class public abstract LO3/M2;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(LH0/q;F)LH0/q;
    .locals 3

    const/4 v0, 0x0

    int-to-float v1, v0

    invoke-static {p1, v1}, Ljava/lang/Float;->compare(FF)I

    move-result v2

    if-lez v2, :cond_0

    invoke-static {p1, v1}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    :cond_0
    new-instance v1, LL0/a;

    const/4 v2, 0x1

    invoke-direct {v1, p1, p1, v0, v2}, LL0/a;-><init>(FFIZ)V

    invoke-static {p0, v1}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object p0

    return-object p0
.end method

.method public static b(LH0/q;F)LH0/q;
    .locals 0

    invoke-static {p0, p1}, LO3/M2;->a(LH0/q;F)LH0/q;

    move-result-object p0

    return-object p0
.end method
