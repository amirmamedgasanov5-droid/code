.class public abstract LP3/L4;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(ILv1/y;)I
    .locals 2

    sget-object v0, Lv1/y;->L:Lv1/y;

    invoke-virtual {p1, v0}, Lv1/y;->a(Lv1/y;)I

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ltz p1, :cond_0

    move p1, v1

    goto :goto_0

    :cond_0
    move p1, v0

    :goto_0
    invoke-static {p0, v1}, Lv1/u;->a(II)Z

    move-result p0

    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    const/4 v0, 0x3

    goto :goto_1

    :cond_1
    if-eqz p1, :cond_2

    move v0, v1

    goto :goto_1

    :cond_2
    if-eqz p0, :cond_3

    const/4 v0, 0x2

    :cond_3
    :goto_1
    return v0
.end method
