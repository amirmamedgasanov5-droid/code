.class public final LN4/c;
.super LN4/d;
.source "SourceFile"

# interfaces
.implements Ljava/io/Serializable;


# virtual methods
.method public final a()I
    .locals 1

    sget-object v0, LN4/d;->J:LN4/a;

    invoke-virtual {v0}, LN4/a;->a()I

    move-result v0

    return v0
.end method

.method public final b()I
    .locals 0

    const/4 p0, 0x0

    throw p0
.end method

.method public final c()J
    .locals 2

    sget-object v0, LN4/d;->J:LN4/a;

    invoke-virtual {v0}, LN4/a;->c()J

    move-result-wide v0

    return-wide v0
.end method

.method public final d()J
    .locals 0

    const/4 p0, 0x0

    throw p0
.end method

.method public final e()F
    .locals 1

    sget-object v0, LN4/d;->J:LN4/a;

    invoke-virtual {v0}, LN4/a;->e()Ljava/util/Random;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Random;->nextFloat()F

    move-result v0

    return v0
.end method
