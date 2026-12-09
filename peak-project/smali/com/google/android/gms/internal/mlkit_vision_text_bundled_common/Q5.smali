.class public final Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Q5;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V5;


# instance fields
.field public final a:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;

.field public final b:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;

.field public final c:Z


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;)V
    .locals 1

    sget-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/m5;->a:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Q5;->b:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;

    instance-of p1, p2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;

    iput-boolean p1, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Q5;->c:Z

    iput-object p2, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Q5;->a:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;[BIILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)V
    .locals 10

    const/4 v0, 0x3

    move-object v1, p1

    check-cast v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    iget-object v2, v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->zbc:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;

    sget-object v3, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;->f:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;

    if-ne v2, v3, :cond_0

    invoke-static {}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;->b()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;

    move-result-object v2

    iput-object v2, v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->zbc:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;

    :cond_0
    check-cast p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;

    invoke-virtual {p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;->o()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;

    const/4 p1, 0x0

    :goto_0
    if-ge p3, p4, :cond_8

    invoke-static {p2, p3, p5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->x([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v5

    iget v3, p5, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    const/16 p3, 0xb

    iget-object v1, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Q5;->a:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;

    const/4 v4, 0x2

    iget-object v6, p5, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->d:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k5;

    if-eq v3, p3, :cond_2

    and-int/lit8 p3, v3, 0x7

    if-ne p3, v4, :cond_1

    ushr-int/lit8 p3, v3, 0x3

    invoke-virtual {v6, v1, p3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k5;->a(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/v5;

    move-object v4, p2

    move v6, p4

    move-object v7, v2

    move-object v8, p5

    invoke-static/range {v3 .. v8}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->w(I[BIILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result p3

    goto :goto_0

    :cond_1
    invoke-static {v3, p2, v5, p4, p5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->D(I[BIILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result p3

    goto :goto_0

    :cond_2
    const/4 p3, 0x0

    move-object v3, p1

    :goto_1
    if-ge v5, p4, :cond_6

    invoke-static {p2, v5, p5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->x([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v5

    iget v7, p5, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    ushr-int/lit8 v8, v7, 0x3

    and-int/lit8 v9, v7, 0x7

    if-eq v8, v4, :cond_4

    if-eq v8, v0, :cond_3

    goto :goto_2

    :cond_3
    if-ne v9, v4, :cond_5

    invoke-static {p2, v5, p5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->b([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v5

    iget-object v3, p5, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->c:Ljava/lang/Object;

    check-cast v3, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;

    goto :goto_1

    :cond_4
    if-nez v9, :cond_5

    invoke-static {p2, v5, p5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->x([BILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v5

    iget p3, p5, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;->a:I

    invoke-virtual {v6, v1, p3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k5;->a(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/v5;

    goto :goto_1

    :cond_5
    :goto_2
    const/16 v8, 0xc

    if-eq v7, v8, :cond_6

    invoke-static {v7, p2, v5, p4, p5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->D(I[BIILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d5;)I

    move-result v5

    goto :goto_1

    :cond_6
    if-eqz v3, :cond_7

    shl-int/2addr p3, v0

    or-int/2addr p3, v4

    invoke-virtual {v2, p3, v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;->c(ILjava/lang/Object;)V

    :cond_7
    move p3, v5

    goto :goto_0

    :cond_8
    if-ne p3, p4, :cond_9

    return-void

    :cond_9
    new-instance p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/F5;

    const-string p2, "Failed to parse the message."

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final b(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1

    invoke-static {p1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->t(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-boolean v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Q5;->c:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/m5;->a:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;

    invoke-static {p1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/W5;->s(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final c(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Q5;->b:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;->g(Ljava/lang/Object;)V

    sget-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/m5;->a:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;

    invoke-static {p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l5;->e(Ljava/lang/Object;)V

    return-void
.end method

.method public final d(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)I
    .locals 8

    iget-object v0, p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->zbc:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;

    iget v1, v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;->d:I

    const/4 v2, -0x1

    const/4 v3, 0x0

    if-ne v1, v2, :cond_1

    move v1, v3

    move v2, v1

    :goto_0
    iget v4, v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;->a:I

    if-ge v2, v4, :cond_0

    iget-object v4, v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;->b:[I

    aget v4, v4, v2

    ushr-int/lit8 v4, v4, 0x3

    iget-object v5, v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;->c:[Ljava/lang/Object;

    aget-object v5, v5, v2

    check-cast v5, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;

    const/16 v6, 0x8

    invoke-static {v6}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v6

    add-int/2addr v6, v6

    const/16 v7, 0x10

    invoke-static {v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v7

    invoke-static {v4}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v4

    add-int/2addr v4, v7

    const/16 v7, 0x18

    invoke-static {v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result v7

    invoke-virtual {v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;->d()I

    move-result v5

    invoke-static {v5, v5, v7}, LA/f;->A(III)I

    move-result v5

    add-int/2addr v6, v4

    add-int/2addr v6, v5

    add-int/2addr v1, v6

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    iput v1, v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;->d:I

    :cond_1
    iget-boolean v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Q5;->c:Z

    if-eqz v0, :cond_4

    check-cast p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;

    iget-object p1, p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;

    iget-object p1, p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;->a:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Y5;

    iget v0, p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Y5;->J:I

    const/4 v2, 0x0

    if-gtz v0, :cond_3

    invoke-virtual {p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Y5;->b()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_2

    return v1

    :cond_2
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map$Entry;

    invoke-static {p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;->k(Ljava/util/Map$Entry;)I

    throw v2

    :cond_3
    invoke-virtual {p1, v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Y5;->e(I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z5;

    move-result-object p1

    invoke-static {p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;->k(Ljava/util/Map$Entry;)I

    throw v2

    :cond_4
    return v1
.end method

.method public final e(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;Ljava/lang/Object;)Z
    .locals 2

    iget-object v0, p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->zbc:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;

    move-object v1, p2

    check-cast v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    iget-object v1, v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->zbc:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    iget-boolean v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Q5;->c:Z

    if-eqz v0, :cond_1

    check-cast p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;

    iget-object p1, p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;

    check-cast p2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;

    iget-object p2, p2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;

    invoke-virtual {p1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method public final f(Ljava/lang/Object;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;)V
    .locals 9

    move-object v0, p1

    check-cast v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;

    iget-object v0, v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;->d()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_2

    check-cast p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    iget-object p1, p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->zbc:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;

    const/4 v0, 0x0

    :goto_0
    iget v1, p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;->a:I

    if-ge v0, v1, :cond_1

    iget-object v1, p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;->b:[I

    aget v1, v1, v0

    ushr-int/lit8 v1, v1, 0x3

    iget-object v2, p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;->c:[Ljava/lang/Object;

    aget-object v2, v2, v0

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v3, v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;

    const/16 v4, 0x1a

    const/16 v5, 0xc

    const/4 v6, 0x2

    const/16 v7, 0xb

    iget-object v8, p2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/J5;->a:Ljava/lang/Object;

    check-cast v8, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;

    if-eqz v3, :cond_0

    check-cast v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;

    invoke-virtual {v8, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->V(I)V

    invoke-virtual {v8, v6, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->U(II)V

    invoke-virtual {v8, v4}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->V(I)V

    invoke-virtual {v8, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->L(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;)V

    invoke-virtual {v8, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->V(I)V

    goto :goto_1

    :cond_0
    check-cast v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;

    invoke-virtual {v8, v7}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->V(I)V

    invoke-virtual {v8, v6, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->U(II)V

    invoke-virtual {v8, v4}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->V(I)V

    check-cast v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    invoke-virtual {v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->j()I

    move-result v1

    invoke-virtual {v8, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->V(I)V

    invoke-virtual {v2, v8}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->h(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;)V

    invoke-virtual {v8, v5}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->V(I)V

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map$Entry;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/u5;

    const/4 p1, 0x0

    throw p1
.end method

.method public final g(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)I
    .locals 2

    iget-object v0, p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->zbc:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c6;->hashCode()I

    move-result v0

    iget-boolean v1, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Q5;->c:Z

    if-eqz v1, :cond_0

    check-cast p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;

    iget-object p1, p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;

    mul-int/lit8 v0, v0, 0x35

    iget-object p1, p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;->a:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Y5;

    invoke-virtual {p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Y5;->hashCode()I

    move-result p1

    add-int/2addr p1, v0

    return p1

    :cond_0
    return v0
.end method

.method public final h(Ljava/lang/Object;)Z
    .locals 0

    check-cast p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;

    iget-object p1, p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;

    invoke-virtual {p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;->h()Z

    move-result p1

    return p1
.end method

.method public final i()Ljava/lang/Object;
    .locals 3

    iget-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Q5;->a:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;

    instance-of v1, v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    check-cast v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    const/4 v1, 0x4

    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->i(ILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    return-object v0

    :cond_0
    check-cast v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    const/4 v1, 0x5

    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->i(ILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->c()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;

    move-result-object v0

    return-object v0
.end method
