.class public abstract LO3/B;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(LN0/c;)LD1/k;
    .locals 4

    new-instance v0, LD1/k;

    iget v1, p0, LN0/c;->a:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iget v2, p0, LN0/c;->b:F

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iget v3, p0, LN0/c;->c:F

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iget p0, p0, LN0/c;->d:F

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-direct {v0, v1, v2, v3, p0}, LD1/k;-><init>(IIII)V

    return-object v0
.end method
