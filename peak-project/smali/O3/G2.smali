.class public abstract LO3/G2;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static a(LJ0/d;Landroid/util/LongSparseArray;)V
    .locals 6

    invoke-virtual {p1}, Landroid/util/LongSparseArray;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    invoke-virtual {p1, v1}, Landroid/util/LongSparseArray;->keyAt(I)J

    move-result-wide v2

    invoke-virtual {p1, v2, v3}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, LJ0/b;->p(Ljava/lang/Object;)Landroid/view/translation/ViewTranslationResponse;

    move-result-object v4

    if-eqz v4, :cond_1

    invoke-static {v4}, LJ0/b;->m(Landroid/view/translation/ViewTranslationResponse;)Landroid/view/translation/TranslationResponseValue;

    move-result-object v4

    if-eqz v4, :cond_1

    invoke-static {v4}, LJ0/b;->r(Landroid/view/translation/TranslationResponseValue;)Ljava/lang/CharSequence;

    move-result-object v4

    if-eqz v4, :cond_1

    invoke-virtual {p0}, LJ0/d;->d()LO/m;

    move-result-object v5

    long-to-int v2, v2

    invoke-virtual {v5, v2}, LO/m;->b(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lo1/p;

    if-eqz v2, :cond_1

    iget-object v2, v2, Lo1/p;->a:Lo1/o;

    if-eqz v2, :cond_1

    sget-object v3, Lo1/i;->k:Lo1/w;

    iget-object v2, v2, Lo1/o;->d:Lo1/j;

    iget-object v2, v2, Lo1/j;->I:LO/L;

    invoke-virtual {v2, v3}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_0

    const/4 v2, 0x0

    :cond_0
    check-cast v2, Lo1/a;

    if-eqz v2, :cond_1

    iget-object v2, v2, Lo1/a;->b:Lx4/c;

    check-cast v2, LK4/c;

    if-eqz v2, :cond_1

    new-instance v3, Lr1/g;

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lr1/g;-><init>(Ljava/lang/String;)V

    invoke-interface {v2, v3}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method
