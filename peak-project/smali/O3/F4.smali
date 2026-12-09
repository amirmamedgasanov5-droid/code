.class public abstract LO3/F4;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(Ljava/util/ArrayList;)Z
    .locals 14

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-ge v0, v1, :cond_0

    return v2

    :cond_0
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    const-wide v3, 0xffffffffL

    const/16 v5, 0x20

    if-gt v0, v2, :cond_1

    sget-object p0, Ly4/s;->I:Ly4/s;

    goto/16 :goto_1

    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-static {p0}, LP3/v5;->c(Ljava/util/List;)I

    move-result v7

    move v8, v1

    :goto_0
    if-ge v8, v7, :cond_2

    add-int/lit8 v8, v8, 0x1

    invoke-virtual {p0, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    move-object v10, v9

    check-cast v10, Lo1/o;

    check-cast v6, Lo1/o;

    invoke-virtual {v6}, Lo1/o;->g()LN0/c;

    move-result-object v11

    invoke-virtual {v11}, LN0/c;->b()J

    move-result-wide v11

    shr-long/2addr v11, v5

    long-to-int v11, v11

    invoke-static {v11}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v11

    invoke-virtual {v10}, Lo1/o;->g()LN0/c;

    move-result-object v12

    invoke-virtual {v12}, LN0/c;->b()J

    move-result-wide v12

    shr-long/2addr v12, v5

    long-to-int v12, v12

    invoke-static {v12}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v12

    sub-float/2addr v11, v12

    invoke-static {v11}, Ljava/lang/Math;->abs(F)F

    move-result v11

    invoke-virtual {v6}, Lo1/o;->g()LN0/c;

    move-result-object v6

    invoke-virtual {v6}, LN0/c;->b()J

    move-result-wide v12

    and-long/2addr v12, v3

    long-to-int v6, v12

    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    invoke-virtual {v10}, Lo1/o;->g()LN0/c;

    move-result-object v10

    invoke-virtual {v10}, LN0/c;->b()J

    move-result-wide v12

    and-long/2addr v12, v3

    long-to-int v10, v12

    invoke-static {v10}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v10

    sub-float/2addr v6, v10

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    invoke-static {v11}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v10

    int-to-long v10, v10

    invoke-static {v6}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v6

    int-to-long v12, v6

    shl-long/2addr v10, v5

    and-long/2addr v12, v3

    or-long/2addr v10, v12

    new-instance v6, LN0/b;

    invoke-direct {v6, v10, v11}, LN0/b;-><init>(J)V

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object v6, v9

    goto :goto_0

    :cond_2
    move-object p0, v0

    :goto_1
    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result v0

    if-ne v0, v2, :cond_3

    invoke-static {p0}, Ly4/l;->q(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, LN0/b;

    iget-wide v6, p0, LN0/b;->a:J

    goto :goto_3

    :cond_3
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "Empty collection can\'t be reduced."

    invoke-static {v0}, LF1/a;->b(Ljava/lang/String;)V

    :cond_4
    invoke-static {p0}, Ly4/l;->q(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0}, LP3/v5;->c(Ljava/util/List;)I

    move-result v6

    if-gt v2, v6, :cond_5

    move v7, v2

    :goto_2
    invoke-interface {p0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, LN0/b;

    iget-wide v8, v8, LN0/b;->a:J

    check-cast v0, LN0/b;

    iget-wide v10, v0, LN0/b;->a:J

    invoke-static {v10, v11, v8, v9}, LN0/b;->h(JJ)J

    move-result-wide v8

    new-instance v0, LN0/b;

    invoke-direct {v0, v8, v9}, LN0/b;-><init>(J)V

    if-eq v7, v6, :cond_5

    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_5
    check-cast v0, LN0/b;

    iget-wide v6, v0, LN0/b;->a:J

    :goto_3
    shr-long v8, v6, v5

    long-to-int p0, v8

    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p0

    and-long/2addr v3, v6

    long-to-int v0, v3

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    cmpg-float p0, v0, p0

    if-gez p0, :cond_6

    goto :goto_4

    :cond_6
    move v2, v1

    :goto_4
    return v2
.end method

.method public static final b(LW1/e;Lo1/o;)V
    .locals 8

    invoke-virtual {p1}, Lo1/o;->k()Lo1/j;

    move-result-object v0

    sget-object v1, Lo1/t;->f:Lo1/w;

    iget-object v0, v0, Lo1/j;->I:LO/L;

    invoke-virtual {v0, v1}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move-object v0, v1

    :cond_0
    check-cast v0, Lo1/b;

    const/4 v2, 0x0

    iget-object p0, p0, LW1/e;->a:Landroid/view/accessibility/AccessibilityNodeInfo;

    if-eqz v0, :cond_1

    iget p1, v0, Lo1/b;->a:I

    iget v0, v0, Lo1/b;->b:I

    invoke-static {p1, v0, v2, v2}, Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo;->obtain(IIZI)Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setCollectionInfo(Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo;)V

    return-void

    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p1}, Lo1/o;->k()Lo1/j;

    move-result-object v3

    sget-object v4, Lo1/t;->e:Lo1/w;

    iget-object v3, v3, Lo1/j;->I:LO/L;

    invoke-virtual {v3, v4}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_2

    goto :goto_0

    :cond_2
    move-object v1, v3

    :goto_0
    const/4 v3, 0x1

    if-eqz v1, :cond_4

    const/4 v1, 0x4

    invoke-static {p1, v3, v1}, Lo1/o;->j(Lo1/o;ZI)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v1

    move v4, v2

    :goto_1
    if-ge v4, v1, :cond_4

    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lo1/o;

    invoke-virtual {v5}, Lo1/o;->k()Lo1/j;

    move-result-object v6

    sget-object v7, Lo1/t;->G:Lo1/w;

    iget-object v6, v6, Lo1/j;->I:LO/L;

    invoke-virtual {v6, v7}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_4
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_7

    invoke-static {v0}, LO3/F4;->a(Ljava/util/ArrayList;)Z

    move-result p1

    if-eqz p1, :cond_5

    move v1, v3

    goto :goto_2

    :cond_5
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    :goto_2
    if-eqz p1, :cond_6

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    :cond_6
    invoke-static {v1, v3, v2, v2}, Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo;->obtain(IIZI)Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setCollectionInfo(Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo;)V

    :cond_7
    return-void
.end method

.method public static final c(LW1/e;Lo1/o;)V
    .locals 12

    invoke-virtual {p1}, Lo1/o;->k()Lo1/j;

    move-result-object v0

    sget-object v1, Lo1/t;->g:Lo1/w;

    iget-object v0, v0, Lo1/j;->I:LO/L;

    invoke-virtual {v0, v1}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move-object v0, v1

    :cond_0
    if-nez v0, :cond_d

    invoke-virtual {p1}, Lo1/o;->l()Lo1/o;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-virtual {v0}, Lo1/o;->k()Lo1/j;

    move-result-object v2

    sget-object v3, Lo1/t;->e:Lo1/w;

    iget-object v2, v2, Lo1/j;->I:LO/L;

    invoke-virtual {v2, v3}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_2

    move-object v2, v1

    :cond_2
    if-eqz v2, :cond_c

    invoke-virtual {v0}, Lo1/o;->k()Lo1/j;

    move-result-object v2

    sget-object v3, Lo1/t;->f:Lo1/w;

    iget-object v2, v2, Lo1/j;->I:LO/L;

    invoke-virtual {v2, v3}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_3

    goto :goto_0

    :cond_3
    move-object v1, v2

    :goto_0
    check-cast v1, Lo1/b;

    if-eqz v1, :cond_5

    iget v2, v1, Lo1/b;->a:I

    if-ltz v2, :cond_4

    iget v1, v1, Lo1/b;->b:I

    if-gez v1, :cond_5

    :cond_4
    return-void

    :cond_5
    invoke-virtual {p1}, Lo1/o;->k()Lo1/j;

    move-result-object v1

    sget-object v2, Lo1/t;->G:Lo1/w;

    iget-object v1, v1, Lo1/j;->I:LO/L;

    invoke-virtual {v1, v2}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return-void

    :cond_6
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x4

    const/4 v3, 0x1

    invoke-static {v0, v3, v2}, Lo1/o;->j(Lo1/o;ZI)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v2

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    :goto_1
    if-ge v4, v2, :cond_8

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lo1/o;

    invoke-virtual {v6}, Lo1/o;->k()Lo1/j;

    move-result-object v7

    sget-object v8, Lo1/t;->G:Lo1/w;

    iget-object v7, v7, Lo1/j;->I:LO/L;

    invoke-virtual {v7, v8}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_7

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v6, v6, Lo1/o;->c:Lg1/I;

    invoke-virtual {v6}, Lg1/I;->v()I

    move-result v6

    iget-object v7, p1, Lo1/o;->c:Lg1/I;

    invoke-virtual {v7}, Lg1/I;->v()I

    move-result v7

    if-ge v6, v7, :cond_7

    add-int/lit8 v5, v5, 0x1

    :cond_7
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_8
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_c

    invoke-static {v1}, LO3/F4;->a(Ljava/util/ArrayList;)Z

    move-result v0

    if-eqz v0, :cond_9

    move v6, v3

    goto :goto_2

    :cond_9
    move v6, v5

    :goto_2
    if-eqz v0, :cond_a

    move v8, v5

    goto :goto_3

    :cond_a
    move v8, v3

    :goto_3
    invoke-virtual {p1}, Lo1/o;->k()Lo1/j;

    move-result-object p1

    sget-object v0, Lo1/t;->G:Lo1/w;

    iget-object p1, p1, Lo1/j;->I:LO/L;

    invoke-virtual {p1, v0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_b

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :cond_b
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v11

    const/4 v9, 0x1

    const/4 v10, 0x0

    const/4 v7, 0x1

    invoke-static/range {v6 .. v11}, Landroid/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo;->obtain(IIIIZZ)Landroid/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo;

    move-result-object p1

    iget-object p0, p0, LW1/e;->a:Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-virtual {p0, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setCollectionItemInfo(Landroid/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo;)V

    :cond_c
    return-void

    :cond_d
    new-instance p0, Ljava/lang/ClassCastException;

    invoke-direct {p0}, Ljava/lang/ClassCastException;-><init>()V

    throw p0
.end method
