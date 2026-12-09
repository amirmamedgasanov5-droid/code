.class public final LV2/J;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public N:I

.field public final synthetic O:LL2/j;

.field public final synthetic P:Landroid/content/Context;

.field public final synthetic Q:Lv0/Y;

.field public final synthetic R:Lv0/Y;

.field public final synthetic S:LK4/a;

.field public final synthetic T:Lv0/Y;


# direct methods
.method public constructor <init>(LL2/j;Landroid/content/Context;Lv0/Y;Lv0/Y;LK4/a;Lv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LV2/J;->O:LL2/j;

    iput-object p2, p0, LV2/J;->P:Landroid/content/Context;

    iput-object p3, p0, LV2/J;->Q:Lv0/Y;

    iput-object p4, p0, LV2/J;->R:Lv0/Y;

    iput-object p5, p0, LV2/J;->S:LK4/a;

    iput-object p6, p0, LV2/J;->T:Lv0/Y;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p7}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 8

    new-instance p2, LV2/J;

    iget-object v5, p0, LV2/J;->S:LK4/a;

    iget-object v6, p0, LV2/J;->T:Lv0/Y;

    iget-object v1, p0, LV2/J;->O:LL2/j;

    iget-object v2, p0, LV2/J;->P:Landroid/content/Context;

    iget-object v3, p0, LV2/J;->Q:Lv0/Y;

    iget-object v4, p0, LV2/J;->R:Lv0/Y;

    move-object v0, p2

    move-object v7, p1

    invoke-direct/range {v0 .. v7}, LV2/J;-><init>(LL2/j;Landroid/content/Context;Lv0/Y;Lv0/Y;LK4/a;Lv0/Y;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LV2/J;->N:I

    iget-object v2, p0, LV2/J;->Q:Lv0/Y;

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v3, :cond_0

    iget v1, p0, LV2/J;->M:I

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    sget p1, LV2/K;->b:I

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    if-ne p1, v3, :cond_4

    const/16 p1, 0xa

    move v1, p1

    :goto_0
    iget-object p1, p0, LV2/J;->O:LL2/j;

    if-lez v1, :cond_3

    sget v4, LV2/K;->b:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-object v5, p0, LV2/J;->R:Lv0/Y;

    invoke-interface {v5, v4}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    invoke-virtual {p1}, LL2/j;->d()V

    iput v1, p0, LV2/J;->M:I

    iput v3, p0, LV2/J;->N:I

    const-wide/16 v4, 0x3e8

    invoke-static {v4, v5, p0}, LU4/y;->f(JLB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_1
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_3
    sget v0, LV2/K;->b:I

    const/4 v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v2, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    sget-object v0, LJ2/a;->a:LJ2/a;

    new-instance v0, LI2/k;

    iget-object v1, p0, LV2/J;->S:LK4/a;

    iget-object v3, p0, LV2/J;->T:Lv0/Y;

    invoke-direct {v0, p1, v1, v3, v2}, LI2/k;-><init>(LL2/j;LK4/a;Lv0/Y;Lv0/Y;)V

    iget-object p1, p0, LV2/J;->P:Landroid/content/Context;

    const-string v1, "context"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    new-instance v1, LH/e;

    const/16 v2, 0x8

    invoke-direct {v1, p1, v2, v0}, LH/e;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    sget-object p1, LJ2/a;->b:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p1, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    :cond_4
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LV2/J;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV2/J;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV2/J;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
