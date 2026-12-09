.class public final LG1/u;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements LM0/q;
.implements Landroid/view/ViewTreeObserver$OnGlobalFocusChangeListener;


# instance fields
.field public W:Landroid/view/View;

.field public X:Landroid/view/ViewTreeObserver;

.field public final Y:LG1/t;

.field public final Z:LG1/t;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, LH0/p;-><init>()V

    new-instance v0, LG1/t;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, LG1/t;-><init>(LG1/u;I)V

    iput-object v0, p0, LG1/u;->Y:LG1/t;

    new-instance v0, LG1/t;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, LG1/t;-><init>(LG1/u;I)V

    iput-object v0, p0, LG1/u;->Z:LG1/t;

    return-void
.end method


# virtual methods
.method public final c1()V
    .locals 1

    invoke-static {p0}, Lg1/f;->A(Lg1/m;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iput-object v0, p0, LG1/u;->X:Landroid/view/ViewTreeObserver;

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->addOnGlobalFocusChangeListener(Landroid/view/ViewTreeObserver$OnGlobalFocusChangeListener;)V

    return-void
.end method

.method public final d1()V
    .locals 2

    iget-object v0, p0, LG1/u;->X:Landroid/view/ViewTreeObserver;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnGlobalFocusChangeListener(Landroid/view/ViewTreeObserver$OnGlobalFocusChangeListener;)V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, LG1/u;->X:Landroid/view/ViewTreeObserver;

    invoke-static {p0}, Lg1/f;->A(Lg1/m;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    invoke-virtual {v1, p0}, Landroid/view/ViewTreeObserver;->removeOnGlobalFocusChangeListener(Landroid/view/ViewTreeObserver$OnGlobalFocusChangeListener;)V

    iput-object v0, p0, LG1/u;->W:Landroid/view/View;

    return-void
.end method

.method public final k1()LM0/v;
    .locals 10

    iget-object v0, p0, LH0/p;->I:LH0/p;

    iget-boolean v0, v0, LH0/p;->V:Z

    if-nez v0, :cond_0

    const-string v0, "visitLocalDescendants called on an unattached node"

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, LH0/p;->I:LH0/p;

    iget v1, v0, LH0/p;->L:I

    and-int/lit16 v1, v1, 0x400

    if-eqz v1, :cond_a

    iget-object v0, v0, LH0/p;->N:LH0/p;

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-eqz v0, :cond_a

    iget v3, v0, LH0/p;->K:I

    and-int/lit16 v3, v3, 0x400

    if-eqz v3, :cond_9

    const/4 v3, 0x0

    move-object v4, v0

    move-object v5, v3

    :goto_1
    if-eqz v4, :cond_9

    instance-of v6, v4, LM0/v;

    const/4 v7, 0x1

    if-eqz v6, :cond_2

    check-cast v4, LM0/v;

    if-eqz v2, :cond_1

    return-object v4

    :cond_1
    move v2, v7

    goto :goto_4

    :cond_2
    iget v6, v4, LH0/p;->K:I

    and-int/lit16 v6, v6, 0x400

    if-eqz v6, :cond_8

    instance-of v6, v4, Lg1/n;

    if-eqz v6, :cond_8

    move-object v6, v4

    check-cast v6, Lg1/n;

    iget-object v6, v6, Lg1/n;->X:LH0/p;

    move v8, v1

    :goto_2
    if-eqz v6, :cond_7

    iget v9, v6, LH0/p;->K:I

    and-int/lit16 v9, v9, 0x400

    if-eqz v9, :cond_6

    add-int/lit8 v8, v8, 0x1

    if-ne v8, v7, :cond_3

    move-object v4, v6

    goto :goto_3

    :cond_3
    if-nez v5, :cond_4

    new-instance v5, Lx0/b;

    const/16 v9, 0x10

    new-array v9, v9, [LH0/p;

    invoke-direct {v5, v9}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_4
    if-eqz v4, :cond_5

    invoke-virtual {v5, v4}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v4, v3

    :cond_5
    invoke-virtual {v5, v6}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_6
    :goto_3
    iget-object v6, v6, LH0/p;->N:LH0/p;

    goto :goto_2

    :cond_7
    if-ne v8, v7, :cond_8

    goto :goto_1

    :cond_8
    :goto_4
    invoke-static {v5}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v4

    goto :goto_1

    :cond_9
    iget-object v0, v0, LH0/p;->N:LH0/p;

    goto :goto_0

    :cond_a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Could not find focus target of embedded view wrapper"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final onGlobalFocusChanged(Landroid/view/View;Landroid/view/View;)V
    .locals 6

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v0

    iget-object v0, v0, Lg1/I;->U:Lh1/v;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, LG1/o;->c(LH0/p;)Landroid/view/View;

    move-result-object v0

    invoke-static {p0}, Lg1/f;->z(Lg1/m;)Lg1/s0;

    move-result-object v1

    check-cast v1, Lh1/v;

    invoke-virtual {v1}, Lh1/v;->getFocusOwner()LM0/j;

    move-result-object v1

    invoke-static {p0}, Lg1/f;->z(Lg1/m;)Lg1/s0;

    move-result-object v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz p1, :cond_1

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    invoke-static {v0, p1}, LG1/o;->a(Landroid/view/View;Landroid/view/View;)Z

    move-result p1

    if-eqz p1, :cond_1

    move p1, v3

    goto :goto_0

    :cond_1
    move p1, v4

    :goto_0
    if-eqz p2, :cond_2

    invoke-virtual {p2, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    invoke-static {v0, p2}, LG1/o;->a(Landroid/view/View;Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_2

    move v0, v3

    goto :goto_1

    :cond_2
    move v0, v4

    :goto_1
    if-eqz p1, :cond_3

    if-eqz v0, :cond_3

    iput-object p2, p0, LG1/u;->W:Landroid/view/View;

    goto :goto_2

    :cond_3
    if-eqz v0, :cond_5

    iput-object p2, p0, LG1/u;->W:Landroid/view/View;

    invoke-virtual {p0}, LG1/u;->k1()LM0/v;

    move-result-object p1

    invoke-virtual {p1}, LM0/v;->m1()LM0/u;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result p2

    if-eqz p2, :cond_7

    if-eq p2, v3, :cond_7

    const/4 v0, 0x2

    if-eq p2, v0, :cond_7

    const/4 v0, 0x3

    if-ne p2, v0, :cond_4

    invoke-static {p1}, LM0/f;->w(LM0/v;)Z

    goto :goto_2

    :cond_4
    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :cond_5
    const/4 p2, 0x0

    if-eqz p1, :cond_6

    iput-object p2, p0, LG1/u;->W:Landroid/view/View;

    invoke-virtual {p0}, LG1/u;->k1()LM0/v;

    move-result-object p1

    invoke-virtual {p1}, LM0/v;->m1()LM0/u;

    move-result-object p1

    invoke-virtual {p1}, LM0/u;->a()Z

    move-result p1

    if-eqz p1, :cond_7

    const/16 p1, 0x8

    check-cast v1, LM0/m;

    invoke-virtual {v1, p1, v4, v4}, LM0/m;->b(IZZ)Z

    goto :goto_2

    :cond_6
    iput-object p2, p0, LG1/u;->W:Landroid/view/View;

    :cond_7
    :goto_2
    return-void
.end method

.method public final y(LM0/n;)V
    .locals 1

    const/4 v0, 0x0

    invoke-interface {p1, v0}, LM0/n;->d(Z)V

    iget-object v0, p0, LG1/u;->Y:LG1/t;

    invoke-interface {p1, v0}, LM0/n;->a(LG1/t;)V

    iget-object v0, p0, LG1/u;->Z:LG1/t;

    invoke-interface {p1, v0}, LM0/n;->c(LG1/t;)V

    return-void
.end method
