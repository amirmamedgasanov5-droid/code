.class public abstract LP3/J4;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(Lg1/K;Lr4/i;)[F
    .locals 3

    const/4 p1, 0x4

    const/4 v0, 0x0

    iget-object p0, p0, Lg1/K;->I:LQ0/b;

    invoke-interface {p0}, LQ0/d;->a()J

    move-result-wide v1

    invoke-static {v1, v2}, LN0/e;->c(J)F

    move-result p0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr p0, v1

    new-array v1, p1, [F

    :goto_0
    if-ge v0, p1, :cond_0

    aput p0, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method
