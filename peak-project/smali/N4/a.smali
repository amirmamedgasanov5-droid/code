.class public abstract LN4/a;
.super LN4/d;
.source "SourceFile"


# virtual methods
.method public final a()I
    .locals 1

    invoke-virtual {p0}, LN4/a;->e()Ljava/util/Random;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Random;->nextInt()I

    move-result v0

    return v0
.end method

.method public final c()J
    .locals 2

    invoke-virtual {p0}, LN4/a;->e()Ljava/util/Random;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Random;->nextLong()J

    move-result-wide v0

    return-wide v0
.end method

.method public abstract e()Ljava/util/Random;
.end method

.method public final f(I)I
    .locals 1

    invoke-virtual {p0}, LN4/a;->e()Ljava/util/Random;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/Random;->nextInt(I)I

    move-result p1

    return p1
.end method
