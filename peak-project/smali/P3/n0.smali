.class public abstract LP3/n0;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(Lr1/J;I)LC1/j;
    .locals 4

    iget-object v0, p0, Lr1/J;->a:Lr1/I;

    iget-object v1, v0, Lr1/I;->a:Lr1/g;

    iget-object v1, v1, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lr1/J;->b:Lr1/o;

    invoke-virtual {v1, p1}, Lr1/o;->d(I)I

    move-result v2

    if-eqz p1, :cond_1

    add-int/lit8 v3, p1, -0x1

    invoke-virtual {v1, v3}, Lr1/o;->d(I)I

    move-result v3

    if-eq v2, v3, :cond_2

    :cond_1
    iget-object v0, v0, Lr1/I;->a:Lr1/g;

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-eq p1, v0, :cond_3

    add-int/lit8 v0, p1, 0x1

    invoke-virtual {v1, v0}, Lr1/o;->d(I)I

    move-result v0

    if-eq v2, v0, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {p0, p1}, Lr1/J;->a(I)LC1/j;

    move-result-object p0

    goto :goto_1

    :cond_3
    :goto_0
    invoke-virtual {p0, p1}, Lr1/J;->h(I)LC1/j;

    move-result-object p0

    :goto_1
    return-object p0
.end method
