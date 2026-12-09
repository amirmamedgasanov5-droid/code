.class public final LH1/n;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public synthetic N:Ljava/lang/Object;

.field public final synthetic O:LH1/J;


# direct methods
.method public constructor <init>(LH1/J;LB4/d;)V
    .locals 0

    iput-object p1, p0, LH1/n;->O:LH1/J;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance v0, LH1/n;

    iget-object v1, p0, LH1/n;->O:LH1/J;

    invoke-direct {v0, v1, p1}, LH1/n;-><init>(LH1/J;LB4/d;)V

    iput-object p2, v0, LH1/n;->N:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LH1/n;->M:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v1, p0, LH1/n;->N:Ljava/lang/Object;

    check-cast v1, LU4/w;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LH1/n;->N:Ljava/lang/Object;

    check-cast p1, LU4/w;

    move-object v1, p1

    :cond_2
    :goto_0
    invoke-static {v1}, LU4/y;->p(LU4/w;)Z

    move-result p1

    if-eqz p1, :cond_6

    sget-object p1, LH1/f;->K:LH1/f;

    iput-object v1, p0, LH1/n;->N:Ljava/lang/Object;

    iput v2, p0, LH1/n;->M:I

    iget-object v3, p0, LD4/c;->J:LB4/i;

    invoke-static {v3}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    sget-object v4, Lh1/w0;->I:Lh1/w0;

    invoke-interface {v3, v4}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object v4

    if-nez v4, :cond_5

    invoke-static {v3}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-static {v3}, Lv0/b;->p(LB4/i;)Lv0/V;

    move-result-object v3

    invoke-interface {v3, p1, p0}, Lv0/V;->x(LK4/c;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_1
    iget-object p1, p0, LH1/n;->O:LH1/J;

    iget-object v3, p1, LH1/J;->l0:[I

    const/4 v4, 0x0

    aget v5, v3, v4

    aget v6, v3, v2

    iget-object v7, p1, LH1/J;->T:Landroid/view/View;

    invoke-virtual {v7, v3}, Landroid/view/View;->getLocationOnScreen([I)V

    aget v4, v3, v4

    if-ne v5, v4, :cond_4

    aget v3, v3, v2

    if-eq v6, v3, :cond_2

    :cond_4
    invoke-virtual {p1}, LH1/J;->k()V

    goto :goto_0

    :cond_5
    new-instance p1, Ljava/lang/ClassCastException;

    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    throw p1

    :cond_6
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LH1/n;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LH1/n;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LH1/n;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
