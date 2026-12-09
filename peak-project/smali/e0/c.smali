.class public final Le0/c;
.super Le0/a;
.source "SourceFile"


# virtual methods
.method public final b(Le0/b;Le0/b;Le0/b;Le0/b;)Le0/a;
    .locals 1

    new-instance v0, Le0/c;

    invoke-direct {v0, p1, p2, p3, p4}, Le0/a;-><init>(Le0/b;Le0/b;Le0/b;Le0/b;)V

    return-object v0
.end method

.method public final d(JFFFFLD1/m;)LO0/q;
    .locals 6

    add-float v0, p3, p4

    add-float/2addr v0, p6

    add-float/2addr v0, p5

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-nez v0, :cond_0

    new-instance p3, LO0/I;

    const-wide/16 p4, 0x0

    invoke-static {p4, p5, p1, p2}, LO3/Y2;->a(JJ)LN0/c;

    move-result-object p1

    invoke-direct {p3, p1}, LO0/I;-><init>(LN0/c;)V

    goto :goto_2

    :cond_0
    invoke-static {}, LO0/l;->a()LO0/j;

    move-result-object v0

    sget-object v2, LD1/m;->I:LD1/m;

    if-ne p7, v2, :cond_1

    move v3, p3

    goto :goto_0

    :cond_1
    move v3, p4

    :goto_0
    invoke-virtual {v0, v1, v3}, LO0/j;->e(FF)V

    invoke-virtual {v0, v3, v1}, LO0/j;->d(FF)V

    if-ne p7, v2, :cond_2

    move p3, p4

    :cond_2
    const/16 p4, 0x20

    shr-long v3, p1, p4

    long-to-int p4, v3

    invoke-static {p4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    sub-float/2addr v3, p3

    invoke-virtual {v0, v3, v1}, LO0/j;->d(FF)V

    invoke-static {p4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    invoke-virtual {v0, v3, p3}, LO0/j;->d(FF)V

    if-ne p7, v2, :cond_3

    move p3, p5

    goto :goto_1

    :cond_3
    move p3, p6

    :goto_1
    invoke-static {p4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    const-wide v4, 0xffffffffL

    and-long/2addr p1, v4

    long-to-int p1, p1

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p2

    sub-float/2addr p2, p3

    invoke-virtual {v0, v3, p2}, LO0/j;->d(FF)V

    invoke-static {p4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p2

    sub-float/2addr p2, p3

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p3

    invoke-virtual {v0, p2, p3}, LO0/j;->d(FF)V

    if-ne p7, v2, :cond_4

    move p5, p6

    :cond_4
    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p2

    invoke-virtual {v0, p5, p2}, LO0/j;->d(FF)V

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    sub-float/2addr p1, p5

    invoke-virtual {v0, v1, p1}, LO0/j;->d(FF)V

    iget-object p1, v0, LO0/j;->a:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->close()V

    new-instance p3, LO0/H;

    invoke-direct {p3, v0}, LO0/H;-><init>(LO0/j;)V

    :goto_2
    return-object p3
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Le0/c;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Le0/c;

    iget-object v1, p1, Le0/a;->a:Le0/b;

    iget-object v3, p0, Le0/a;->a:Le0/b;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p1, Le0/a;->b:Le0/b;

    iget-object v3, p0, Le0/a;->b:Le0/b;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p1, Le0/a;->c:Le0/b;

    iget-object v3, p0, Le0/a;->c:Le0/b;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-object p1, p1, Le0/a;->d:Le0/b;

    iget-object v1, p0, Le0/a;->d:Le0/b;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final hashCode()I
    .locals 2

    iget-object v0, p0, Le0/a;->a:Le0/b;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Le0/a;->b:Le0/b;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Le0/a;->c:Le0/b;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Le0/a;->d:Le0/b;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CutCornerShape(topStart = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Le0/a;->a:Le0/b;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", topEnd = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Le0/a;->b:Le0/b;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", bottomEnd = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Le0/a;->c:Le0/b;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", bottomStart = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Le0/a;->d:Le0/b;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
