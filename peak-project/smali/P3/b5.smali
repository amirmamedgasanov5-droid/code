.class public abstract LP3/b5;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(Lw1/u;)Lr1/g;
    .locals 3

    iget-object v0, p0, Lw1/u;->a:Lr1/g;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-wide v1, p0, Lw1/u;->b:J

    invoke-static {v1, v2}, Lr1/M;->f(J)I

    move-result p0

    invoke-static {v1, v2}, Lr1/M;->e(J)I

    move-result v1

    invoke-virtual {v0, p0, v1}, Lr1/g;->a(II)Lr1/g;

    move-result-object p0

    return-object p0
.end method

.method public static final b(Lw1/u;I)Lr1/g;
    .locals 4

    iget-object v0, p0, Lw1/u;->a:Lr1/g;

    iget-wide v1, p0, Lw1/u;->b:J

    invoke-static {v1, v2}, Lr1/M;->e(J)I

    move-result v3

    invoke-static {v1, v2}, Lr1/M;->e(J)I

    move-result v1

    add-int/2addr v1, p1

    iget-object p0, p0, Lw1/u;->a:Lr1/g;

    iget-object p0, p0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-virtual {v0, v3, p0}, Lr1/g;->a(II)Lr1/g;

    move-result-object p0

    return-object p0
.end method

.method public static final c(Lw1/u;I)Lr1/g;
    .locals 3

    iget-object v0, p0, Lw1/u;->a:Lr1/g;

    iget-wide v1, p0, Lw1/u;->b:J

    invoke-static {v1, v2}, Lr1/M;->f(J)I

    move-result p0

    sub-int/2addr p0, p1

    const/4 p1, 0x0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-static {v1, v2}, Lr1/M;->f(J)I

    move-result p1

    invoke-virtual {v0, p0, p1}, Lr1/g;->a(II)Lr1/g;

    move-result-object p0

    return-object p0
.end method
