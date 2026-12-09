.class public abstract LP3/Q4;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(ILjava/lang/Object;Lv1/F;Lv1/y;I)Ljava/lang/Object;
    .locals 6

    instance-of v0, p1, Landroid/graphics/Typeface;

    if-nez v0, :cond_0

    return-object p1

    :cond_0
    and-int/lit8 v0, p0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p2, Lv1/F;->b:Lv1/y;

    invoke-static {v0, p3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lv1/y;->L:Lv1/y;

    invoke-virtual {p3, v0}, Lv1/y;->a(Lv1/y;)I

    move-result v3

    if-ltz v3, :cond_1

    iget-object v3, p2, Lv1/F;->b:Lv1/y;

    iget v3, v3, Lv1/y;->I:I

    iget v0, v0, Lv1/y;->I:I

    invoke-static {v3, v0}, Lkotlin/jvm/internal/k;->h(II)I

    move-result v0

    if-gez v0, :cond_1

    move v0, v2

    goto :goto_0

    :cond_1
    move v0, v1

    :goto_0
    const/4 v3, 0x2

    and-int/2addr p0, v3

    if-eqz p0, :cond_2

    iget p0, p2, Lv1/F;->c:I

    invoke-static {p4, p0}, Lv1/u;->a(II)Z

    move-result p0

    if-nez p0, :cond_2

    move p0, v2

    goto :goto_1

    :cond_2
    move p0, v1

    :goto_1
    if-nez p0, :cond_3

    if-nez v0, :cond_3

    return-object p1

    :cond_3
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1c

    if-ge v4, v5, :cond_8

    if-eqz p0, :cond_4

    invoke-static {p4, v2}, Lv1/u;->a(II)Z

    move-result p0

    if-eqz p0, :cond_4

    move p0, v2

    goto :goto_2

    :cond_4
    move p0, v1

    :goto_2
    if-eqz p0, :cond_5

    if-eqz v0, :cond_5

    const/4 v1, 0x3

    goto :goto_3

    :cond_5
    if-eqz v0, :cond_6

    move v1, v2

    goto :goto_3

    :cond_6
    if-eqz p0, :cond_7

    move v1, v3

    :cond_7
    :goto_3
    check-cast p1, Landroid/graphics/Typeface;

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p0

    goto :goto_6

    :cond_8
    if-eqz v0, :cond_9

    iget p3, p3, Lv1/y;->I:I

    goto :goto_4

    :cond_9
    iget-object p3, p2, Lv1/F;->b:Lv1/y;

    iget p3, p3, Lv1/y;->I:I

    :goto_4
    if-eqz p0, :cond_a

    invoke-static {p4, v2}, Lv1/u;->a(II)Z

    move-result p0

    goto :goto_5

    :cond_a
    iget p0, p2, Lv1/F;->c:I

    invoke-static {p0, v2}, Lv1/u;->a(II)Z

    move-result p0

    :goto_5
    check-cast p1, Landroid/graphics/Typeface;

    invoke-static {p1, p3, p0}, Lq0/k;->a(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    move-result-object p0

    :goto_6
    return-object p0
.end method
