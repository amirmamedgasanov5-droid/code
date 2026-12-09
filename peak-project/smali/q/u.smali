.class public final Lq/u;
.super Landroidx/lifecycle/E;
.source "SourceFile"


# instance fields
.field public l:Lm/f;

.field public m:Landroidx/lifecycle/E;

.field public final n:Lx/d;


# direct methods
.method public constructor <init>(Lx/d;)V
    .locals 1

    invoke-direct {p0}, Landroidx/lifecycle/C;-><init>()V

    new-instance v0, Lm/f;

    invoke-direct {v0}, Lm/f;-><init>()V

    iput-object v0, p0, Lq/u;->l:Lm/f;

    iput-object p1, p0, Lq/u;->n:Lx/d;

    return-void
.end method


# virtual methods
.method public final d()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lq/u;->m:Landroidx/lifecycle/E;

    if-nez v0, :cond_0

    iget-object v0, p0, Lq/u;->n:Lx/d;

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroidx/lifecycle/C;->d()Ljava/lang/Object;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public final g()V
    .locals 3

    iget-object v0, p0, Lq/u;->l:Lm/f;

    invoke-virtual {v0}, Lm/f;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    move-object v1, v0

    check-cast v1, Lm/b;

    invoke-virtual {v1}, Lm/b;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Lm/b;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/lifecycle/D;

    invoke-virtual {v1}, Landroidx/lifecycle/D;->a()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final h()V
    .locals 3

    iget-object v0, p0, Lq/u;->l:Lm/f;

    invoke-virtual {v0}, Lm/f;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    move-object v1, v0

    check-cast v1, Lm/b;

    invoke-virtual {v1}, Lm/b;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Lm/b;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/lifecycle/D;

    iget-object v2, v1, Landroidx/lifecycle/D;->I:Landroidx/lifecycle/E;

    invoke-virtual {v2, v1}, Landroidx/lifecycle/C;->i(Landroidx/lifecycle/F;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final l(Landroidx/lifecycle/E;)V
    .locals 4

    iget-object v0, p0, Lq/u;->m:Landroidx/lifecycle/E;

    iget-object v1, p0, Lq/u;->l:Lm/f;

    if-eqz v0, :cond_0

    invoke-virtual {v1, v0}, Lm/f;->c(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/lifecycle/D;

    if-eqz v0, :cond_0

    iget-object v2, v0, Landroidx/lifecycle/D;->I:Landroidx/lifecycle/E;

    invoke-virtual {v2, v0}, Landroidx/lifecycle/C;->i(Landroidx/lifecycle/F;)V

    :cond_0
    iput-object p1, p0, Lq/u;->m:Landroidx/lifecycle/E;

    new-instance v0, LC/e;

    const/16 v2, 0xc

    invoke-direct {v0, v2, p0}, LC/e;-><init>(ILjava/lang/Object;)V

    if-eqz p1, :cond_7

    new-instance v2, Landroidx/lifecycle/D;

    invoke-direct {v2, p1, v0}, Landroidx/lifecycle/D;-><init>(Landroidx/lifecycle/E;LC/e;)V

    invoke-virtual {v1, p1}, Lm/f;->b(Ljava/lang/Object;)Lm/c;

    move-result-object v3

    if-eqz v3, :cond_1

    iget-object p1, v3, Lm/c;->J:Ljava/lang/Object;

    goto :goto_1

    :cond_1
    new-instance v3, Lm/c;

    invoke-direct {v3, p1, v2}, Lm/c;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iget p1, v1, Lm/f;->L:I

    add-int/lit8 p1, p1, 0x1

    iput p1, v1, Lm/f;->L:I

    iget-object p1, v1, Lm/f;->J:Lm/c;

    if-nez p1, :cond_2

    iput-object v3, v1, Lm/f;->I:Lm/c;

    iput-object v3, v1, Lm/f;->J:Lm/c;

    goto :goto_0

    :cond_2
    iput-object v3, p1, Lm/c;->K:Lm/c;

    iput-object p1, v3, Lm/c;->L:Lm/c;

    iput-object v3, v1, Lm/f;->J:Lm/c;

    :goto_0
    const/4 p1, 0x0

    :goto_1
    check-cast p1, Landroidx/lifecycle/D;

    if-eqz p1, :cond_4

    iget-object v1, p1, Landroidx/lifecycle/D;->J:LC/e;

    if-ne v1, v0, :cond_3

    goto :goto_2

    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "This source was already added with the different observer"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4
    :goto_2
    if-eqz p1, :cond_5

    goto :goto_3

    :cond_5
    iget p1, p0, Landroidx/lifecycle/C;->c:I

    if-lez p1, :cond_6

    invoke-virtual {v2}, Landroidx/lifecycle/D;->a()V

    :cond_6
    :goto_3
    return-void

    :cond_7
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "source cannot be null"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
