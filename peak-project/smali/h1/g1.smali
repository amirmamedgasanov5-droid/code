.class public abstract Lh1/g1;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Landroid/view/ViewGroup$LayoutParams;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    sput-object v0, Lh1/g1;->a:Landroid/view/ViewGroup$LayoutParams;

    return-void
.end method

.method public static final a(Lh1/a;Lv0/u;LD0/g;)Lh1/f1;
    .locals 6

    sget-object v0, Lh1/u0;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    const/4 v0, 0x6

    invoke-static {v2, v0, v3}, LW4/j;->a(IILW4/a;)LW4/c;

    move-result-object v0

    sget-object v2, Lh1/W;->U:Lx4/k;

    invoke-virtual {v2}, Lx4/k;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LB4/i;

    invoke-static {v2}, LU4/y;->a(LB4/i;)LZ4/d;

    move-result-object v2

    new-instance v4, Lh1/t0;

    invoke-direct {v4, v0, v3}, Lh1/t0;-><init>(LW4/c;LB4/d;)V

    const/4 v5, 0x3

    invoke-static {v2, v3, v3, v4, v5}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    new-instance v2, LG1/e;

    const/16 v4, 0x16

    invoke-direct {v2, v4, v0}, LG1/e;-><init>(ILjava/lang/Object;)V

    sget-object v0, LF0/q;->c:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-object v4, LF0/q;->i:Ljava/lang/Object;

    invoke-static {v4, v2}, Ly4/l;->D(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v2

    sput-object v2, LF0/q;->i:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    invoke-static {}, LF0/q;->a()V

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    :cond_0
    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-lez v0, :cond_2

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Lh1/v;

    if-eqz v1, :cond_1

    check-cast v0, Lh1/v;

    goto :goto_2

    :cond_1
    :goto_1
    move-object v0, v3

    goto :goto_2

    :cond_2
    invoke-virtual {p0}, Landroid/view/ViewGroup;->removeAllViews()V

    goto :goto_1

    :goto_2
    if-nez v0, :cond_3

    new-instance v0, Lh1/v;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p1}, Lv0/u;->j()LB4/i;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lh1/v;-><init>(Landroid/content/Context;LB4/i;)V

    invoke-virtual {v0}, Lh1/v;->getView()Landroid/view/View;

    move-result-object v1

    sget-object v2, Lh1/g1;->a:Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {p0, v1, v2}, Lh1/a;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_3
    invoke-virtual {v0}, Lh1/v;->getView()Landroid/view/View;

    move-result-object p0

    const v1, 0x7f0900d0

    invoke-virtual {p0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p0

    instance-of v2, p0, Lh1/f1;

    if-eqz v2, :cond_4

    move-object v3, p0

    check-cast v3, Lh1/f1;

    :cond_4
    if-nez v3, :cond_5

    new-instance v3, Lh1/f1;

    new-instance p0, Lg1/H0;

    invoke-virtual {v0}, Lh1/v;->getRoot()Lg1/I;

    move-result-object v2

    invoke-direct {p0, v2}, Lg1/H0;-><init>(Lg1/I;)V

    new-instance v2, Lv0/x;

    invoke-direct {v2, p1, p0}, Lv0/x;-><init>(Lv0/u;Lg1/H0;)V

    invoke-direct {v3, v0, v2}, Lh1/f1;-><init>(Lh1/v;Lv0/x;)V

    invoke-virtual {v0}, Lh1/v;->getView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0, v1, v3}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    :cond_5
    invoke-virtual {v3, p2}, Lh1/f1;->b(LK4/e;)V

    invoke-virtual {v0}, Lh1/v;->getCoroutineContext()LB4/i;

    move-result-object p0

    invoke-virtual {p1}, Lv0/u;->j()LB4/i;

    move-result-object p2

    invoke-static {p0, p2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    invoke-virtual {p1}, Lv0/u;->j()LB4/i;

    move-result-object p0

    invoke-virtual {v0, p0}, Lh1/v;->setCoroutineContext(LB4/i;)V

    :cond_6
    return-object v3
.end method
