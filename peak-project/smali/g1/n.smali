.class public abstract Lg1/n;
.super LH0/p;
.source "SourceFile"


# instance fields
.field public final W:I

.field public X:LH0/p;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, LH0/p;-><init>()V

    invoke-static {p0}, Lg1/k0;->e(LH0/p;)I

    move-result v0

    iput v0, p0, Lg1/n;->W:I

    return-void
.end method


# virtual methods
.method public final a1()V
    .locals 2

    invoke-super {p0}, LH0/p;->a1()V

    iget-object v0, p0, Lg1/n;->X:LH0/p;

    :goto_0
    if-eqz v0, :cond_1

    iget-object v1, p0, LH0/p;->P:Lg1/j0;

    invoke-virtual {v0, v1}, LH0/p;->j1(Lg1/j0;)V

    iget-boolean v1, v0, LH0/p;->V:Z

    if-nez v1, :cond_0

    invoke-virtual {v0}, LH0/p;->a1()V

    :cond_0
    iget-object v0, v0, LH0/p;->N:LH0/p;

    goto :goto_0

    :cond_1
    return-void
.end method

.method public final b1()V
    .locals 1

    iget-object v0, p0, Lg1/n;->X:LH0/p;

    :goto_0
    if-eqz v0, :cond_0

    invoke-virtual {v0}, LH0/p;->b1()V

    iget-object v0, v0, LH0/p;->N:LH0/p;

    goto :goto_0

    :cond_0
    invoke-super {p0}, LH0/p;->b1()V

    return-void
.end method

.method public final f1()V
    .locals 1

    invoke-super {p0}, LH0/p;->f1()V

    iget-object v0, p0, Lg1/n;->X:LH0/p;

    :goto_0
    if-eqz v0, :cond_0

    invoke-virtual {v0}, LH0/p;->f1()V

    iget-object v0, v0, LH0/p;->N:LH0/p;

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final g1()V
    .locals 1

    iget-object v0, p0, Lg1/n;->X:LH0/p;

    :goto_0
    if-eqz v0, :cond_0

    invoke-virtual {v0}, LH0/p;->g1()V

    iget-object v0, v0, LH0/p;->N:LH0/p;

    goto :goto_0

    :cond_0
    invoke-super {p0}, LH0/p;->g1()V

    return-void
.end method

.method public final h1()V
    .locals 1

    invoke-super {p0}, LH0/p;->h1()V

    iget-object v0, p0, Lg1/n;->X:LH0/p;

    :goto_0
    if-eqz v0, :cond_0

    invoke-virtual {v0}, LH0/p;->h1()V

    iget-object v0, v0, LH0/p;->N:LH0/p;

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final i1(LH0/p;)V
    .locals 1

    iput-object p1, p0, LH0/p;->I:LH0/p;

    iget-object v0, p0, Lg1/n;->X:LH0/p;

    :goto_0
    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, LH0/p;->i1(LH0/p;)V

    iget-object v0, v0, LH0/p;->N:LH0/p;

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final j1(Lg1/j0;)V
    .locals 1

    iput-object p1, p0, LH0/p;->P:Lg1/j0;

    iget-object v0, p0, Lg1/n;->X:LH0/p;

    :goto_0
    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, LH0/p;->j1(Lg1/j0;)V

    iget-object v0, v0, LH0/p;->N:LH0/p;

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final k1(Lg1/m;)Lg1/m;
    .locals 7

    move-object v0, p1

    check-cast v0, LH0/p;

    iget-object v0, v0, LH0/p;->I:LH0/p;

    const/4 v1, 0x0

    if-eq v0, p1, :cond_3

    instance-of v2, p1, LH0/p;

    if-eqz v2, :cond_0

    move-object v2, p1

    check-cast v2, LH0/p;

    goto :goto_0

    :cond_0
    move-object v2, v1

    :goto_0
    if-eqz v2, :cond_1

    iget-object v1, v2, LH0/p;->M:LH0/p;

    :cond_1
    iget-object v2, p0, LH0/p;->I:LH0/p;

    if-ne v0, v2, :cond_2

    invoke-static {v1, p0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    return-object p1

    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Cannot delegate to an already delegated node"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    iget-boolean v2, v0, LH0/p;->V:Z

    if-eqz v2, :cond_4

    const-string v2, "Cannot delegate to an already attached node"

    invoke-static {v2}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_4
    iget-object v2, p0, LH0/p;->I:LH0/p;

    invoke-virtual {v0, v2}, LH0/p;->i1(LH0/p;)V

    iget v2, p0, LH0/p;->K:I

    invoke-static {v0}, Lg1/k0;->f(LH0/p;)I

    move-result v3

    iput v3, v0, LH0/p;->K:I

    iget v4, p0, LH0/p;->K:I

    and-int/lit8 v5, v3, 0x2

    if-eqz v5, :cond_5

    and-int/lit8 v4, v4, 0x2

    if-eqz v4, :cond_5

    instance-of v4, p0, Lg1/z;

    if-nez v4, :cond_5

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "Delegating to multiple LayoutModifierNodes without the delegating node implementing LayoutModifierNode itself is not allowed.\nDelegating Node: "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, "\nDelegate Node: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_5
    iget-object v4, p0, Lg1/n;->X:LH0/p;

    iput-object v4, v0, LH0/p;->N:LH0/p;

    iput-object v0, p0, Lg1/n;->X:LH0/p;

    iput-object p0, v0, LH0/p;->M:LH0/p;

    iget v4, p0, LH0/p;->K:I

    or-int/2addr v3, v4

    const/4 v4, 0x0

    invoke-virtual {p0, v3, v4}, Lg1/n;->m1(IZ)V

    iget-boolean v3, p0, LH0/p;->V:Z

    if-eqz v3, :cond_9

    if-eqz v5, :cond_7

    and-int/lit8 v2, v2, 0x2

    if-eqz v2, :cond_6

    goto :goto_1

    :cond_6
    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v2

    iget-object v2, v2, Lg1/I;->m0:Lg1/f0;

    iget-object v3, p0, LH0/p;->I:LH0/p;

    invoke-virtual {v3, v1}, LH0/p;->j1(Lg1/j0;)V

    invoke-virtual {v2}, Lg1/f0;->g()V

    goto :goto_2

    :cond_7
    :goto_1
    iget-object v1, p0, LH0/p;->P:Lg1/j0;

    invoke-virtual {p0, v1}, Lg1/n;->j1(Lg1/j0;)V

    :goto_2
    invoke-virtual {v0}, LH0/p;->a1()V

    invoke-virtual {v0}, LH0/p;->g1()V

    iget-boolean v1, v0, LH0/p;->V:Z

    if-nez v1, :cond_8

    const-string v1, "autoInvalidateInsertedNode called on unattached node"

    invoke-static {v1}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_8
    const/4 v1, -0x1

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lg1/k0;->a(LH0/p;II)V

    :cond_9
    return-object p1
.end method

.method public final l1(Lg1/m;)V
    .locals 6

    iget-object v0, p0, Lg1/n;->X:LH0/p;

    const/4 v1, 0x0

    move-object v2, v1

    :goto_0
    if-eqz v0, :cond_6

    if-ne v0, p1, :cond_5

    iget-boolean p1, v0, LH0/p;->V:Z

    const/4 v3, 0x2

    if-eqz p1, :cond_1

    sget-object v4, Lg1/k0;->a:LO/D;

    if-nez p1, :cond_0

    const-string p1, "autoInvalidateRemovedNode called on unattached node"

    invoke-static {p1}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_0
    const/4 p1, -0x1

    invoke-static {v0, p1, v3}, Lg1/k0;->a(LH0/p;II)V

    invoke-virtual {v0}, LH0/p;->h1()V

    invoke-virtual {v0}, LH0/p;->b1()V

    :cond_1
    invoke-virtual {v0, v0}, LH0/p;->i1(LH0/p;)V

    const/4 p1, 0x0

    iput p1, v0, LH0/p;->L:I

    if-nez v2, :cond_2

    iget-object p1, v0, LH0/p;->N:LH0/p;

    iput-object p1, p0, Lg1/n;->X:LH0/p;

    goto :goto_1

    :cond_2
    iget-object p1, v0, LH0/p;->N:LH0/p;

    iput-object p1, v2, LH0/p;->N:LH0/p;

    :goto_1
    iput-object v1, v0, LH0/p;->N:LH0/p;

    iput-object v1, v0, LH0/p;->M:LH0/p;

    iget p1, p0, LH0/p;->K:I

    invoke-static {p0}, Lg1/k0;->f(LH0/p;)I

    move-result v0

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v2}, Lg1/n;->m1(IZ)V

    iget-boolean v2, p0, LH0/p;->V:Z

    if-eqz v2, :cond_4

    and-int/2addr p1, v3

    if-eqz p1, :cond_4

    and-int/lit8 p1, v0, 0x2

    if-eqz p1, :cond_3

    goto :goto_2

    :cond_3
    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object p1

    iget-object p1, p1, Lg1/I;->m0:Lg1/f0;

    iget-object v0, p0, LH0/p;->I:LH0/p;

    invoke-virtual {v0, v1}, LH0/p;->j1(Lg1/j0;)V

    invoke-virtual {p1}, Lg1/f0;->g()V

    :cond_4
    :goto_2
    return-void

    :cond_5
    iget-object v2, v0, LH0/p;->N:LH0/p;

    move-object v5, v2

    move-object v2, v0

    move-object v0, v5

    goto :goto_0

    :cond_6
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Could not find delegate: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final m1(IZ)V
    .locals 3

    iget v0, p0, LH0/p;->K:I

    iput p1, p0, LH0/p;->K:I

    if-eq v0, p1, :cond_4

    iget-object v0, p0, LH0/p;->I:LH0/p;

    if-ne v0, p0, :cond_0

    iput p1, p0, LH0/p;->L:I

    :cond_0
    iget-boolean v1, p0, LH0/p;->V:Z

    if-eqz v1, :cond_4

    move-object v1, p0

    :goto_0
    if-eqz v1, :cond_1

    iget v2, v1, LH0/p;->K:I

    or-int/2addr p1, v2

    iput p1, v1, LH0/p;->K:I

    if-eq v1, v0, :cond_1

    iget-object v1, v1, LH0/p;->M:LH0/p;

    goto :goto_0

    :cond_1
    if-eqz p2, :cond_2

    if-ne v1, v0, :cond_2

    invoke-static {v0}, Lg1/k0;->f(LH0/p;)I

    move-result p1

    iput p1, v0, LH0/p;->K:I

    :cond_2
    if-eqz v1, :cond_3

    iget-object p2, v1, LH0/p;->N:LH0/p;

    if-eqz p2, :cond_3

    iget p2, p2, LH0/p;->L:I

    goto :goto_1

    :cond_3
    const/4 p2, 0x0

    :goto_1
    or-int/2addr p1, p2

    :goto_2
    if-eqz v1, :cond_4

    iget p2, v1, LH0/p;->K:I

    or-int/2addr p1, p2

    iput p1, v1, LH0/p;->L:I

    iget-object v1, v1, LH0/p;->M:LH0/p;

    goto :goto_2

    :cond_4
    return-void
.end method
