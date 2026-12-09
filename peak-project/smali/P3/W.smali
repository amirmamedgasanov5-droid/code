.class public abstract LP3/W;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(Lo1/o;ILn1/k;)V
    .locals 8

    new-instance v0, Lx0/b;

    const/16 v1, 0x10

    new-array v1, v1, [Lo1/o;

    invoke-direct {v0, v1}, Lx0/b;-><init>([Ljava/lang/Object;)V

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v1, v1}, Lo1/o;->i(ZZZ)Ljava/util/List;

    move-result-object p0

    :goto_0
    iget v2, v0, Lx0/b;->K:I

    invoke-virtual {v0, v2, p0}, Lx0/b;->c(ILjava/util/List;)V

    :cond_0
    :goto_1
    iget p0, v0, Lx0/b;->K:I

    if-eqz p0, :cond_7

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {v0, p0}, Lx0/b;->l(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lo1/o;

    invoke-static {p0}, Lo1/r;->e(Lo1/o;)Z

    move-result v2

    if-nez v2, :cond_0

    sget-object v2, Lo1/t;->i:Lo1/w;

    iget-object v3, p0, Lo1/o;->d:Lo1/j;

    iget-object v4, v3, Lo1/j;->I:LO/L;

    invoke-virtual {v4, v2}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lo1/o;->d()Lg1/j0;

    move-result-object v2

    if-eqz v2, :cond_6

    invoke-static {v2}, Le1/d0;->f(Le1/v;)LN0/c;

    move-result-object v5

    invoke-static {v5}, LO3/B;->a(LN0/c;)LD1/k;

    move-result-object v5

    iget v6, v5, LD1/k;->a:I

    iget v7, v5, LD1/k;->c:I

    if-ge v6, v7, :cond_0

    iget v6, v5, LD1/k;->b:I

    iget v7, v5, LD1/k;->d:I

    if-lt v6, v7, :cond_2

    goto :goto_1

    :cond_2
    sget-object v6, Lo1/i;->e:Lo1/w;

    iget-object v3, v3, Lo1/j;->I:LO/L;

    invoke-virtual {v3, v6}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    const/4 v6, 0x0

    if-nez v3, :cond_3

    move-object v3, v6

    :cond_3
    check-cast v3, LK4/e;

    sget-object v7, Lo1/t;->t:Lo1/w;

    invoke-virtual {v4, v7}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_4

    goto :goto_2

    :cond_4
    move-object v6, v4

    :goto_2
    check-cast v6, Lo1/h;

    if-eqz v3, :cond_5

    if-eqz v6, :cond_5

    iget-object v3, v6, Lo1/h;->b:LK4/a;

    invoke-interface {v3}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    const/4 v4, 0x0

    cmpl-float v3, v3, v4

    if-lez v3, :cond_5

    add-int/lit8 v3, p1, 0x1

    new-instance v4, Ln1/l;

    invoke-direct {v4, p0, v3, v5, v2}, Ln1/l;-><init>(Lo1/o;ILD1/k;Lg1/j0;)V

    invoke-virtual {p2, v4}, Ln1/k;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p0, v3, p2}, LP3/W;->a(Lo1/o;ILn1/k;)V

    goto :goto_1

    :cond_5
    invoke-virtual {p0, v1, v1, v1}, Lo1/o;->i(ZZZ)Ljava/util/List;

    move-result-object p0

    goto/16 :goto_0

    :cond_6
    const-string p0, "Expected semantics node to have a coordinator."

    invoke-static {p0}, LA/f;->e(Ljava/lang/String;)LD2/c;

    move-result-object p0

    throw p0

    :cond_7
    return-void
.end method
