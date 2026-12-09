.class public final Lh1/Y0;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public synthetic N:Ljava/lang/Object;

.field public final synthetic O:Lkotlin/jvm/internal/u;

.field public final synthetic P:Lv0/v0;

.field public final synthetic Q:Landroidx/lifecycle/u;

.field public final synthetic R:Lh1/Z0;

.field public final synthetic S:Landroid/view/View;


# direct methods
.method public constructor <init>(Lkotlin/jvm/internal/u;Lv0/v0;Landroidx/lifecycle/u;Lh1/Z0;Landroid/view/View;LB4/d;)V
    .locals 0

    iput-object p1, p0, Lh1/Y0;->O:Lkotlin/jvm/internal/u;

    iput-object p2, p0, Lh1/Y0;->P:Lv0/v0;

    iput-object p3, p0, Lh1/Y0;->Q:Landroidx/lifecycle/u;

    iput-object p4, p0, Lh1/Y0;->R:Lh1/Z0;

    iput-object p5, p0, Lh1/Y0;->S:Landroid/view/View;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 8

    new-instance v7, Lh1/Y0;

    iget-object v4, p0, Lh1/Y0;->R:Lh1/Z0;

    iget-object v5, p0, Lh1/Y0;->S:Landroid/view/View;

    iget-object v1, p0, Lh1/Y0;->O:Lkotlin/jvm/internal/u;

    iget-object v2, p0, Lh1/Y0;->P:Lv0/v0;

    iget-object v3, p0, Lh1/Y0;->Q:Landroidx/lifecycle/u;

    move-object v0, v7

    move-object v6, p1

    invoke-direct/range {v0 .. v6}, Lh1/Y0;-><init>(Lkotlin/jvm/internal/u;Lv0/v0;Landroidx/lifecycle/u;Lh1/Z0;Landroid/view/View;LB4/d;)V

    iput-object p2, v7, Lh1/Y0;->N:Ljava/lang/Object;

    return-object v7
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Lh1/Y0;->M:I

    iget-object v2, p0, Lh1/Y0;->Q:Landroidx/lifecycle/u;

    sget-object v3, Lx4/n;->a:Lx4/n;

    const/4 v4, 0x0

    iget-object v5, p0, Lh1/Y0;->R:Lh1/Z0;

    const/4 v6, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v6, :cond_0

    iget-object v0, p0, Lh1/Y0;->N:Ljava/lang/Object;

    check-cast v0, LU4/Y;

    :try_start_0
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_4

    :catchall_0
    move-exception p1

    goto/16 :goto_6

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, Lh1/Y0;->N:Ljava/lang/Object;

    check-cast p1, LU4/w;

    :try_start_1
    iget-object v1, p0, Lh1/Y0;->O:Lkotlin/jvm/internal/u;

    iget-object v1, v1, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    check-cast v1, Lh1/A0;

    if-eqz v1, :cond_2

    iget-object v7, p0, Lh1/Y0;->S:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7}, Lh1/b1;->a(Landroid/content/Context;)LX4/N;

    move-result-object v7

    invoke-interface {v7}, LX4/N;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->floatValue()F

    move-result v8

    iget-object v9, v1, Lh1/A0;->I:Lv0/c0;

    invoke-virtual {v9, v8}, Lv0/c0;->i(F)V

    new-instance v8, Lh1/X0;

    invoke-direct {v8, v7, v1, v4}, Lh1/X0;-><init>(LX4/N;Lh1/A0;LB4/d;)V

    const/4 v1, 0x3

    invoke-static {p1, v4, v4, v8, v1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :goto_0
    move-object v0, v4

    goto :goto_6

    :catchall_1
    move-exception p1

    goto :goto_0

    :cond_2
    move-object p1, v4

    :goto_1
    :try_start_2
    iget-object v1, p0, Lh1/Y0;->P:Lv0/v0;

    iput-object p1, p0, Lh1/Y0;->N:Ljava/lang/Object;

    iput v6, p0, Lh1/Y0;->M:I

    new-instance v6, LV2/l1;

    invoke-direct {v6, v1, v4}, LV2/l1;-><init>(Lv0/v0;LB4/d;)V

    iget-object v7, p0, LD4/c;->J:LB4/i;

    invoke-static {v7}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-static {v7}, Lv0/b;->p(LB4/i;)Lv0/V;

    move-result-object v7

    new-instance v8, Lv0/t0;

    invoke-direct {v8, v1, v6, v7, v4}, Lv0/t0;-><init>(Lv0/v0;LV2/l1;Lv0/V;LB4/d;)V

    iget-object v1, v1, Lv0/v0;->a:Lv0/f;

    invoke-static {v1, v8, p0}, LU4/y;->y(LB4/i;LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-ne v1, v0, :cond_3

    goto :goto_2

    :cond_3
    move-object v1, v3

    :goto_2
    if-ne v1, v0, :cond_4

    goto :goto_3

    :cond_4
    move-object v1, v3

    :goto_3
    if-ne v1, v0, :cond_5

    return-object v0

    :cond_5
    move-object v0, p1

    :goto_4
    if-eqz v0, :cond_6

    invoke-interface {v0, v4}, LU4/Y;->c(Ljava/util/concurrent/CancellationException;)V

    :cond_6
    invoke-interface {v2}, Landroidx/lifecycle/u;->i()Landroidx/lifecycle/w;

    move-result-object p1

    invoke-virtual {p1, v5}, Landroidx/lifecycle/w;->f(Landroidx/lifecycle/t;)V

    return-object v3

    :goto_5
    move-object v10, v0

    move-object v0, p1

    move-object p1, v10

    goto :goto_6

    :catchall_2
    move-exception v0

    goto :goto_5

    :goto_6
    if-eqz v0, :cond_7

    invoke-interface {v0, v4}, LU4/Y;->c(Ljava/util/concurrent/CancellationException;)V

    :cond_7
    invoke-interface {v2}, Landroidx/lifecycle/u;->i()Landroidx/lifecycle/w;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroidx/lifecycle/w;->f(Landroidx/lifecycle/t;)V

    throw p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lh1/Y0;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lh1/Y0;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lh1/Y0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
