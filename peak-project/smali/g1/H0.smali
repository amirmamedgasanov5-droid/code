.class public final Lg1/H0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv0/c;


# instance fields
.field public final I:Lg1/I;

.field public final J:Ljava/util/ArrayList;

.field public K:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lg1/I;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lg1/H0;->I:Lg1/I;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lg1/H0;->J:Ljava/util/ArrayList;

    iput-object p1, p0, Lg1/H0;->K:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a(ILjava/lang/Object;)V
    .locals 1

    check-cast p2, Lg1/I;

    iget-object v0, p0, Lg1/H0;->K:Ljava/lang/Object;

    check-cast v0, Lg1/I;

    invoke-virtual {v0, p1, p2}, Lg1/I;->A(ILg1/I;)V

    return-void
.end method

.method public final b()V
    .locals 1

    iget-object v0, p0, Lg1/H0;->J:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lg1/H0;->I:Lg1/I;

    iput-object v0, p0, Lg1/H0;->K:Ljava/lang/Object;

    iget-object v0, p0, Lg1/H0;->I:Lg1/I;

    invoke-virtual {v0}, Lg1/I;->R()V

    return-void
.end method

.method public final d(Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Lg1/H0;->K:Ljava/lang/Object;

    iget-object v1, p0, Lg1/H0;->J:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iput-object p1, p0, Lg1/H0;->K:Ljava/lang/Object;

    return-void
.end method

.method public final e()V
    .locals 9

    iget-object v0, p0, Lg1/H0;->K:Ljava/lang/Object;

    check-cast v0, Lg1/I;

    invoke-virtual {v0}, Lg1/I;->H()Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "onReuse is only expected on attached node"

    invoke-static {v1}, Ld1/a;->a(Ljava/lang/String;)V

    :cond_0
    iget-object v1, v0, Lg1/I;->V:LG1/w;

    if-eqz v1, :cond_2

    iget-object v2, v1, LG1/n;->J:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    if-eq v3, v1, :cond_1

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_0

    :cond_1
    iget-object v1, v1, LG1/n;->N:LK4/a;

    invoke-interface {v1}, LK4/a;->invoke()Ljava/lang/Object;

    :cond_2
    :goto_0
    iget-object v1, v0, Lg1/I;->o0:Le1/H;

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    invoke-virtual {v1, v2}, Le1/H;->e(Z)V

    :cond_3
    iput-boolean v2, v0, Lg1/I;->a0:Z

    iget-boolean v1, v0, Lg1/I;->x0:Z

    iget-object v3, v0, Lg1/I;->m0:Lg1/f0;

    if-eqz v1, :cond_4

    iput-boolean v2, v0, Lg1/I;->x0:Z

    goto :goto_4

    :cond_4
    iget-object v1, v3, Lg1/f0;->e:Lg1/D0;

    :goto_1
    if-eqz v1, :cond_6

    iget-boolean v4, v1, LH0/p;->V:Z

    if-eqz v4, :cond_5

    invoke-virtual {v1}, LH0/p;->f1()V

    :cond_5
    iget-object v1, v1, LH0/p;->M:LH0/p;

    goto :goto_1

    :cond_6
    iget-object v1, v3, Lg1/f0;->e:Lg1/D0;

    move-object v4, v1

    :goto_2
    if-eqz v4, :cond_8

    iget-boolean v5, v4, LH0/p;->V:Z

    if-eqz v5, :cond_7

    invoke-virtual {v4}, LH0/p;->h1()V

    :cond_7
    iget-object v4, v4, LH0/p;->M:LH0/p;

    goto :goto_2

    :cond_8
    :goto_3
    if-eqz v1, :cond_a

    iget-boolean v4, v1, LH0/p;->V:Z

    if-eqz v4, :cond_9

    invoke-virtual {v1}, LH0/p;->b1()V

    :cond_9
    iget-object v1, v1, LH0/p;->M:LH0/p;

    goto :goto_3

    :cond_a
    :goto_4
    iget v1, v0, Lg1/I;->J:I

    sget-object v4, Lo1/l;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Ljava/util/concurrent/atomic/AtomicInteger;->addAndGet(I)I

    move-result v4

    iput v4, v0, Lg1/I;->J:I

    iget-object v4, v0, Lg1/I;->U:Lh1/v;

    if-eqz v4, :cond_b

    invoke-virtual {v4}, Lh1/v;->getLayoutNodes()LO/y;

    move-result-object v6

    invoke-virtual {v6, v1}, LO/y;->g(I)Ljava/lang/Object;

    invoke-virtual {v4}, Lh1/v;->getLayoutNodes()LO/y;

    move-result-object v4

    iget v6, v0, Lg1/I;->J:I

    invoke-virtual {v4, v6, v0}, LO/y;->h(ILjava/lang/Object;)V

    :cond_b
    iget-object v4, v3, Lg1/f0;->f:LH0/p;

    :goto_5
    if-eqz v4, :cond_c

    invoke-virtual {v4}, LH0/p;->a1()V

    iget-object v4, v4, LH0/p;->N:LH0/p;

    goto :goto_5

    :cond_c
    invoke-virtual {v3}, Lg1/f0;->e()V

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Lg1/f0;->d(I)Z

    move-result v3

    if-eqz v3, :cond_d

    invoke-virtual {v0}, Lg1/I;->F()V

    :cond_d
    invoke-static {v0}, Lg1/I;->Y(Lg1/I;)V

    iget-object v3, v0, Lg1/I;->U:Lh1/v;

    if-eqz v3, :cond_10

    iget-object v4, v3, Lh1/v;->q0:LI0/d;

    if-eqz v4, :cond_f

    iget-object v6, v4, LI0/d;->h:LO/z;

    invoke-virtual {v6, v1}, LO/z;->e(I)Z

    move-result v7

    iget-object v8, v4, LI0/d;->c:Lh1/v;

    iget-object v4, v4, LI0/d;->a:Lh4/c;

    if-eqz v7, :cond_e

    invoke-virtual {v4, v8, v1, v2}, Lh4/c;->p(Landroid/view/View;IZ)V

    :cond_e
    invoke-virtual {v0}, Lg1/I;->w()Lo1/j;

    move-result-object v1

    if-eqz v1, :cond_f

    sget-object v2, Lo1/t;->p:Lo1/w;

    iget-object v1, v1, Lo1/j;->I:LO/L;

    invoke-virtual {v1, v2}, LO/L;->b(Ljava/lang/Object;)Z

    move-result v1

    if-ne v1, v5, :cond_f

    iget v1, v0, Lg1/I;->J:I

    invoke-virtual {v6, v1}, LO/z;->a(I)Z

    iget v1, v0, Lg1/I;->J:I

    invoke-virtual {v4, v8, v1, v5}, Lh4/c;->p(Landroid/view/View;IZ)V

    :cond_f
    invoke-virtual {v3}, Lh1/v;->getRectManager()Lp1/a;

    move-result-object v1

    invoke-virtual {v1, v0, v5}, Lp1/a;->g(Lg1/I;Z)V

    :cond_10
    return-void
.end method

.method public final g()V
    .locals 2

    iget-object v0, p0, Lg1/H0;->J:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lg1/H0;->K:Ljava/lang/Object;

    return-void
.end method

.method public final bridge synthetic i(ILjava/lang/Object;)V
    .locals 0

    check-cast p2, Lg1/I;

    return-void
.end method

.method public final j()V
    .locals 1

    iget-object v0, p0, Lg1/H0;->I:Lg1/I;

    iget-object v0, v0, Lg1/I;->U:Lh1/v;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lh1/v;->v()V

    :cond_0
    return-void
.end method

.method public final k(III)V
    .locals 1

    iget-object v0, p0, Lg1/H0;->K:Ljava/lang/Object;

    check-cast v0, Lg1/I;

    invoke-virtual {v0, p1, p2, p3}, Lg1/I;->L(III)V

    return-void
.end method

.method public final l()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lg1/H0;->K:Ljava/lang/Object;

    return-object v0
.end method

.method public final m(II)V
    .locals 1

    iget-object v0, p0, Lg1/H0;->K:Ljava/lang/Object;

    check-cast v0, Lg1/I;

    invoke-virtual {v0, p1, p2}, Lg1/I;->S(II)V

    return-void
.end method
