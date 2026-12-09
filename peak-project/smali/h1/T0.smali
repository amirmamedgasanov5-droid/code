.class public final Lh1/T0;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:Lv0/v0;

.field public final synthetic O:Landroid/view/View;


# direct methods
.method public constructor <init>(Lv0/v0;Landroid/view/View;LB4/d;)V
    .locals 0

    iput-object p1, p0, Lh1/T0;->N:Lv0/v0;

    iput-object p2, p0, Lh1/T0;->O:Landroid/view/View;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance p2, Lh1/T0;

    iget-object v0, p0, Lh1/T0;->N:Lv0/v0;

    iget-object v1, p0, Lh1/T0;->O:Landroid/view/View;

    invoke-direct {p2, v0, v1, p1}, Lh1/T0;-><init>(Lv0/v0;Landroid/view/View;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Lh1/T0;->M:I

    sget-object v2, Lx4/n;->a:Lx4/n;

    iget-object v3, p0, Lh1/T0;->O:Landroid/view/View;

    const v4, 0x7f09003f

    const/4 v5, 0x1

    const/4 v6, 0x0

    iget-object v7, p0, Lh1/T0;->N:Lv0/v0;

    if-eqz v1, :cond_1

    if-ne v1, v5, :cond_0

    :try_start_0
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_2

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    :try_start_1
    iput v5, p0, Lh1/T0;->M:I

    iget-object p1, v7, Lv0/v0;->t:LX4/P;

    new-instance v1, Lv0/r0;

    const/4 v5, 0x2

    invoke-direct {v1, v5, v6}, LD4/j;-><init>(ILB4/d;)V

    invoke-static {p1, v1, p0}, LX4/F;->g(LX4/e;LK4/e;LD4/c;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne p1, v0, :cond_2

    goto :goto_0

    :cond_2
    move-object p1, v2

    :goto_0
    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_1
    invoke-static {v3}, Lh1/b1;->c(Landroid/view/View;)Lv0/u;

    move-result-object p1

    if-ne p1, v7, :cond_4

    invoke-virtual {v3, v4, v6}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    :cond_4
    return-object v2

    :goto_2
    invoke-static {v3}, Lh1/b1;->c(Landroid/view/View;)Lv0/u;

    move-result-object v0

    if-ne v0, v7, :cond_5

    invoke-virtual {v3, v4, v6}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    :cond_5
    throw p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lh1/T0;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lh1/T0;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lh1/T0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
