.class public abstract LP3/Z;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static a(Landroid/view/inputmethod/HandwritingGesture;Lf0/a;)I
    .locals 2

    invoke-static {p0}, Lo0/m;->r(Landroid/view/inputmethod/HandwritingGesture;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x3

    return p0

    :cond_0
    new-instance v0, Lw1/a;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p0}, Lw1/a;-><init>(ILjava/lang/String;)V

    invoke-virtual {p1, v0}, Lf0/a;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x5

    return p0
.end method

.method public static b(JLr1/g;ZLf0/a;)V
    .locals 7

    const/4 v0, 0x0

    const-wide v1, 0xffffffffL

    if-eqz p3, :cond_7

    sget p3, Lr1/M;->c:I

    const/16 p3, 0x20

    shr-long v3, p0, p3

    long-to-int p3, v3

    and-long v3, p0, v1

    long-to-int v3, v3

    const/16 v4, 0xa

    if-lez p3, :cond_0

    invoke-static {p2, p3}, Ljava/lang/Character;->codePointBefore(Ljava/lang/CharSequence;I)I

    move-result v5

    goto :goto_0

    :cond_0
    move v5, v4

    :goto_0
    iget-object v6, p2, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v3, v6, :cond_1

    invoke-static {p2, v3}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v4

    :cond_1
    invoke-static {v5}, LP3/a0;->i(I)Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-static {v4}, LP3/a0;->h(I)Z

    move-result v6

    if-nez v6, :cond_2

    invoke-static {v4}, LP3/a0;->g(I)Z

    move-result v6

    if-eqz v6, :cond_4

    :cond_2
    invoke-static {v5}, Ljava/lang/Character;->charCount(I)I

    move-result p0

    sub-int/2addr p3, p0

    if-eqz p3, :cond_3

    invoke-static {p2, p3}, Ljava/lang/Character;->codePointBefore(Ljava/lang/CharSequence;I)I

    move-result v5

    invoke-static {v5}, LP3/a0;->i(I)Z

    move-result p0

    if-nez p0, :cond_2

    :cond_3
    invoke-static {p3, v3}, Lr1/D;->b(II)J

    move-result-wide p0

    goto :goto_1

    :cond_4
    invoke-static {v4}, LP3/a0;->i(I)Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-static {v5}, LP3/a0;->h(I)Z

    move-result v6

    if-nez v6, :cond_5

    invoke-static {v5}, LP3/a0;->g(I)Z

    move-result v5

    if-eqz v5, :cond_7

    :cond_5
    invoke-static {v4}, Ljava/lang/Character;->charCount(I)I

    move-result p0

    add-int/2addr v3, p0

    iget-object p0, p2, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-eq v3, p0, :cond_6

    invoke-static {p2, v3}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v4

    invoke-static {v4}, LP3/a0;->i(I)Z

    move-result p0

    if-nez p0, :cond_5

    :cond_6
    invoke-static {p3, v3}, Lr1/D;->b(II)J

    move-result-wide p0

    :cond_7
    :goto_1
    new-instance p2, Lw1/t;

    and-long/2addr v1, p0

    long-to-int p3, v1

    invoke-direct {p2, p3, p3}, Lw1/t;-><init>(II)V

    invoke-static {p0, p1}, Lr1/M;->d(J)I

    move-result p0

    new-instance p1, Lw1/e;

    invoke-direct {p1, p0, v0}, Lw1/e;-><init>(II)V

    const/4 p0, 0x2

    new-array p0, p0, [Lw1/g;

    aput-object p2, p0, v0

    const/4 p2, 0x1

    aput-object p1, p0, p2

    new-instance p1, Lo0/o;

    invoke-direct {p1, p0}, Lo0/o;-><init>([Lw1/g;)V

    invoke-virtual {p4, p1}, Lf0/a;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
