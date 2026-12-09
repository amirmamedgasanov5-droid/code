.class public abstract LP3/S;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(Lg1/m;)Li0/c;
    .locals 13

    new-instance v8, Lh0/a;

    invoke-direct {v8}, Lh0/a;-><init>()V

    new-instance v9, LT/d;

    const-class v3, Lh0/a;

    const-string v4, "addFilter"

    const/4 v1, 0x1

    const-string v5, "addFilter$foundation_release(Lkotlin/jvm/functions/Function1;)V"

    const/4 v6, 0x0

    const/16 v7, 0x8

    move-object v0, v9

    move-object v2, v8

    invoke-direct/range {v0 .. v7}, LT/d;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;II)V

    new-instance v0, Lf0/a;

    const/4 v1, 0x4

    invoke-direct {v0, v1, v8}, Lf0/a;-><init>(ILjava/lang/Object;)V

    sget-object v1, Ll0/c;->a:Ll0/c;

    new-instance v2, Lf0/a;

    invoke-direct {v2, v0, v9}, Lf0/a;-><init>(Lf0/a;LT/d;)V

    invoke-static {p0, v1, v2}, Lg1/f;->B(Lg1/m;Ljava/lang/Object;LK4/c;)V

    new-instance p0, LO/H;

    invoke-direct {p0}, LO/H;-><init>()V

    iget-object v0, v8, Lh0/a;->a:LO/H;

    iget-object v1, v0, LO/H;->a:[Ljava/lang/Object;

    iget v0, v0, LO/H;->b:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    move v6, v2

    move v5, v3

    move-object v7, v4

    :goto_0
    sget-object v9, Li0/f;->b:Li0/f;

    if-ge v5, v0, :cond_6

    aget-object v10, v1, v5

    check-cast v10, Li0/b;

    if-eqz v6, :cond_0

    if-eq v10, v9, :cond_5

    :cond_0
    if-ne v10, v9, :cond_1

    if-ne v7, v9, :cond_1

    goto :goto_2

    :cond_1
    if-ne v10, v9, :cond_2

    goto :goto_3

    :cond_2
    iget-object v6, v8, Lh0/a;->b:LO/H;

    iget-object v9, v6, LO/H;->a:[Ljava/lang/Object;

    iget v6, v6, LO/H;->b:I

    move v11, v3

    :goto_1
    if-ge v11, v6, :cond_4

    aget-object v12, v9, v11

    check-cast v12, LK4/c;

    invoke-interface {v12, v10}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Boolean;

    invoke-virtual {v12}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v12

    if-nez v12, :cond_3

    :goto_2
    move v6, v3

    goto :goto_4

    :cond_3
    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    :cond_4
    :goto_3
    invoke-virtual {p0, v10}, LO/H;->a(Ljava/lang/Object;)V

    move v6, v3

    move-object v7, v10

    :cond_5
    :goto_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_6
    invoke-virtual {p0}, LO/H;->g()Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_5

    :cond_7
    iget-object v0, p0, LO/H;->a:[Ljava/lang/Object;

    iget v1, p0, LO/H;->b:I

    sub-int/2addr v1, v2

    aget-object v4, v0, v1

    :goto_5
    check-cast v4, Li0/b;

    if-ne v4, v9, :cond_8

    iget v0, p0, LO/H;->b:I

    sub-int/2addr v0, v2

    invoke-virtual {p0, v0}, LO/H;->j(I)Ljava/lang/Object;

    :cond_8
    new-instance v0, Li0/c;

    iget-object v1, p0, LO/H;->c:LO/F;

    if-eqz v1, :cond_9

    goto :goto_6

    :cond_9
    new-instance v1, LO/F;

    invoke-direct {v1, p0}, LO/F;-><init>(LO/H;)V

    iput-object v1, p0, LO/H;->c:LO/F;

    :goto_6
    invoke-direct {v0, v1}, Li0/c;-><init>(Ljava/util/List;)V

    return-object v0
.end method
