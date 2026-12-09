.class public abstract Lo1/x;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:[Ljava/util/Comparator;

.field public static final b:Lo1/s;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/util/Comparator;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    if-nez v2, :cond_0

    sget-object v3, Lo1/e;->K:Lo1/e;

    goto :goto_1

    :cond_0
    sget-object v3, Lo1/e;->J:Lo1/e;

    :goto_1
    new-instance v4, LM3/q;

    invoke-direct {v4, v3}, LM3/q;-><init>(Ljava/util/Comparator;)V

    new-instance v3, LM3/q;

    const/4 v5, 0x2

    invoke-direct {v3, v4, v5}, LM3/q;-><init>(Ljava/util/Comparator;I)V

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    sput-object v1, Lo1/x;->a:[Ljava/util/Comparator;

    sget-object v0, Lo1/s;->b0:Lo1/s;

    sput-object v0, Lo1/x;->b:Lo1/s;

    return-void
.end method

.method public static final a(Lo1/o;Ljava/util/ArrayList;LG1/e;LG1/e;LO/y;)V
    .locals 3

    iget-object v0, p0, Lo1/o;->d:Lo1/j;

    sget-object v1, Lo1/t;->l:Lo1/w;

    iget-object v0, v0, Lo1/j;->I:LO/L;

    invoke-virtual {v0, v1}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :cond_0
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p3, p0}, LG1/e;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_1
    invoke-virtual {p2, p0}, LG1/e;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    const/4 v1, 0x7

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    invoke-static {p0, v2, v1}, Lo1/o;->j(Lo1/o;ZI)Ljava/util/List;

    move-result-object p1

    invoke-static {p0, p2, p3, p1}, Lo1/x;->b(Lo1/o;LG1/e;LG1/e;Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object p1

    iget p0, p0, Lo1/o;->g:I

    invoke-virtual {p4, p0, p1}, LO/y;->h(ILjava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-static {p0, v2, v1}, Lo1/o;->j(Lo1/o;ZI)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result v0

    :goto_0
    if-ge v2, v0, :cond_4

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lo1/o;

    invoke-static {v1, p1, p2, p3, p4}, Lo1/x;->a(Lo1/o;Ljava/util/ArrayList;LG1/e;LG1/e;LO/y;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    :goto_1
    return-void
.end method

.method public static final b(Lo1/o;LG1/e;LG1/e;Ljava/util/List;)Ljava/util/ArrayList;
    .locals 18

    move-object/from16 v0, p2

    const/4 v1, 0x2

    const/4 v2, 0x1

    sget-object v3, LO/n;->a:LO/y;

    new-instance v3, LO/y;

    invoke-direct {v3}, LO/y;-><init>()V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface/range {p3 .. p3}, Ljava/util/Collection;->size()I

    move-result v5

    const/4 v7, 0x0

    :goto_0
    if-ge v7, v5, :cond_0

    move-object/from16 v8, p3

    invoke-interface {v8, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lo1/o;

    move-object/from16 v10, p1

    invoke-static {v9, v4, v10, v0, v3}, Lo1/x;->a(Lo1/o;Ljava/util/ArrayList;LG1/e;LG1/e;LO/y;)V

    add-int/2addr v7, v2

    goto :goto_0

    :cond_0
    move-object/from16 v7, p0

    iget-object v5, v7, Lo1/o;->c:Lg1/I;

    iget-object v5, v5, Lg1/I;->g0:LD1/m;

    sget-object v7, LD1/m;->J:LD1/m;

    if-ne v5, v7, :cond_1

    move v5, v2

    goto :goto_1

    :cond_1
    const/4 v5, 0x0

    :goto_1
    new-instance v7, Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v8

    div-int/2addr v8, v1

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    invoke-static {v4}, LP3/v5;->c(Ljava/util/List;)I

    move-result v8

    if-ltz v8, :cond_6

    const/4 v9, 0x0

    :goto_2
    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lo1/o;

    if-eqz v9, :cond_5

    invoke-virtual {v10}, Lo1/o;->h()LN0/c;

    move-result-object v11

    invoke-virtual {v10}, Lo1/o;->h()LN0/c;

    move-result-object v12

    iget v11, v11, LN0/c;->b:F

    iget v12, v12, LN0/c;->d:F

    cmpl-float v13, v11, v12

    if-ltz v13, :cond_2

    move v13, v2

    goto :goto_3

    :cond_2
    const/4 v13, 0x0

    :goto_3
    invoke-static {v7}, LP3/v5;->c(Ljava/util/List;)I

    move-result v14

    if-ltz v14, :cond_5

    const/4 v15, 0x0

    :goto_4
    invoke-virtual {v7, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v6, v16

    check-cast v6, Lx4/f;

    iget-object v6, v6, Lx4/f;->I:Ljava/lang/Object;

    check-cast v6, LN0/c;

    iget v1, v6, LN0/c;->b:F

    iget v2, v6, LN0/c;->d:F

    cmpl-float v17, v1, v2

    if-ltz v17, :cond_3

    const/16 v17, 0x1

    goto :goto_5

    :cond_3
    const/16 v17, 0x0

    :goto_5
    if-nez v13, :cond_4

    if-nez v17, :cond_4

    invoke-static {v11, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-static {v12, v2}, Ljava/lang/Math;->min(FF)F

    move-result v17

    cmpg-float v1, v1, v17

    if-gez v1, :cond_4

    new-instance v1, LN0/c;

    iget v13, v6, LN0/c;->a:F

    const/4 v14, 0x0

    invoke-static {v13, v14}, Ljava/lang/Math;->max(FF)F

    move-result v13

    iget v14, v6, LN0/c;->b:F

    invoke-static {v14, v11}, Ljava/lang/Math;->max(FF)F

    move-result v11

    iget v6, v6, LN0/c;->c:F

    const/high16 v14, 0x7f800000    # Float.POSITIVE_INFINITY

    invoke-static {v6, v14}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-static {v2, v12}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-direct {v1, v13, v11, v6, v2}, LN0/c;-><init>(FFFF)V

    new-instance v2, Lx4/f;

    invoke-virtual {v7, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lx4/f;

    iget-object v6, v6, Lx4/f;->J:Ljava/lang/Object;

    invoke-direct {v2, v1, v6}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v7, v15, v2}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v7, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lx4/f;

    iget-object v1, v1, Lx4/f;->J:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    invoke-interface {v1, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_4
    if-eq v15, v14, :cond_5

    const/4 v1, 0x1

    add-int/2addr v15, v1

    move v2, v1

    const/4 v1, 0x2

    goto :goto_4

    :cond_5
    invoke-virtual {v10}, Lo1/o;->h()LN0/c;

    move-result-object v1

    new-instance v2, Lx4/f;

    filled-new-array {v10}, [Lo1/o;

    move-result-object v6

    invoke-static {v6}, LP3/v5;->f([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v6

    invoke-direct {v2, v1, v6}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v7, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_6
    const/4 v1, 0x1

    if-eq v9, v8, :cond_7

    add-int/2addr v9, v1

    move v2, v1

    const/4 v1, 0x2

    goto/16 :goto_2

    :cond_6
    move v1, v2

    :cond_7
    sget-object v2, Lo1/e;->L:Lo1/e;

    invoke-static {v7, v2}, Ly4/p;->l(Ljava/util/List;Ljava/util/Comparator;)V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    xor-int/lit8 v4, v5, 0x1

    sget-object v1, Lo1/x;->a:[Ljava/util/Comparator;

    aget-object v1, v1, v4

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    :goto_7
    if-ge v5, v4, :cond_8

    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lx4/f;

    iget-object v8, v6, Lx4/f;->J:Ljava/lang/Object;

    check-cast v8, Ljava/util/List;

    invoke-static {v8, v1}, Ly4/p;->l(Ljava/util/List;Ljava/util/Comparator;)V

    iget-object v6, v6, Lx4/f;->J:Ljava/lang/Object;

    check-cast v6, Ljava/util/Collection;

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    const/4 v6, 0x1

    add-int/2addr v5, v6

    goto :goto_7

    :cond_8
    new-instance v1, LA4/a;

    sget-object v4, Lo1/x;->b:Lo1/s;

    const/4 v5, 0x2

    invoke-direct {v1, v5, v4}, LA4/a;-><init>(ILjava/lang/Object;)V

    invoke-static {v2, v1}, Ly4/p;->l(Ljava/util/List;Ljava/util/Comparator;)V

    const/4 v6, 0x0

    :goto_8
    invoke-static {v2}, LP3/v5;->c(Ljava/util/List;)I

    move-result v1

    if-gt v6, v1, :cond_b

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lo1/o;

    iget v1, v1, Lo1/o;->g:I

    invoke-virtual {v3, v1}, LO/m;->b(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    if-eqz v1, :cond_a

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v0, v4}, LG1/e;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-nez v4, :cond_9

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    const/4 v4, 0x1

    goto :goto_9

    :cond_9
    const/4 v4, 0x1

    add-int/2addr v6, v4

    :goto_9
    invoke-virtual {v2, v6, v1}, Ljava/util/ArrayList;->addAll(ILjava/util/Collection;)Z

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/2addr v6, v1

    goto :goto_8

    :cond_a
    const/4 v4, 0x1

    add-int/2addr v6, v4

    goto :goto_8

    :cond_b
    return-object v2
.end method
