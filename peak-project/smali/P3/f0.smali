.class public abstract LP3/f0;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static a(Lp0/b;LD1/m;Lr1/N;LD1/c;Lv1/m;)Lp0/b;
    .locals 2

    if-eqz p0, :cond_0

    iget-object v0, p0, Lp0/b;->a:LD1/m;

    if-ne p1, v0, :cond_0

    invoke-static {p2, p1}, Lr1/D;->k(Lr1/N;LD1/m;)Lr1/N;

    move-result-object v0

    iget-object v1, p0, Lp0/b;->b:Lr1/N;

    invoke-virtual {v0, v1}, Lr1/N;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p3}, LD1/c;->j()F

    move-result v0

    iget-object v1, p0, Lp0/b;->c:LD1/d;

    iget v1, v1, LD1/d;->I:F

    cmpg-float v0, v0, v1

    if-nez v0, :cond_0

    iget-object v0, p0, Lp0/b;->d:Lv1/m;

    if-ne p4, v0, :cond_0

    return-object p0

    :cond_0
    sget-object p0, Lp0/b;->h:Lp0/b;

    if-eqz p0, :cond_1

    iget-object v0, p0, Lp0/b;->a:LD1/m;

    if-ne p1, v0, :cond_1

    invoke-static {p2, p1}, Lr1/D;->k(Lr1/N;LD1/m;)Lr1/N;

    move-result-object v0

    iget-object v1, p0, Lp0/b;->b:Lr1/N;

    invoke-virtual {v0, v1}, Lr1/N;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p3}, LD1/c;->j()F

    move-result v0

    iget-object v1, p0, Lp0/b;->c:LD1/d;

    iget v1, v1, LD1/d;->I:F

    cmpg-float v0, v0, v1

    if-nez v0, :cond_1

    iget-object v0, p0, Lp0/b;->d:Lv1/m;

    if-ne p4, v0, :cond_1

    return-object p0

    :cond_1
    new-instance p0, Lp0/b;

    invoke-static {p2, p1}, Lr1/D;->k(Lr1/N;LD1/m;)Lr1/N;

    move-result-object p2

    invoke-interface {p3}, LD1/c;->j()F

    move-result v0

    invoke-interface {p3}, LD1/c;->L()F

    move-result p3

    new-instance v1, LD1/d;

    invoke-direct {v1, v0, p3}, LD1/d;-><init>(FF)V

    invoke-direct {p0, p1, p2, v1, p4}, Lp0/b;-><init>(LD1/m;Lr1/N;LD1/d;Lv1/m;)V

    sput-object p0, Lp0/b;->h:Lp0/b;

    return-object p0
.end method
