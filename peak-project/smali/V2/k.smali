.class public final LV2/k;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:Lv0/Y;

.field public N:I

.field public final synthetic O:Landroid/content/Context;

.field public final synthetic P:Lv0/Y;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LV2/k;->O:Landroid/content/Context;

    iput-object p2, p0, LV2/k;->P:Lv0/Y;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance p2, LV2/k;

    iget-object v0, p0, LV2/k;->O:Landroid/content/Context;

    iget-object v1, p0, LV2/k;->P:Lv0/Y;

    invoke-direct {p2, v0, v1, p1}, LV2/k;-><init>(Landroid/content/Context;Lv0/Y;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LV2/k;->N:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v0, p0, LV2/k;->M:Lv0/Y;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    sget-object p1, LU4/F;->b:Lb5/d;

    new-instance v1, LV2/j;

    iget-object v3, p0, LV2/k;->O:Landroid/content/Context;

    const/4 v4, 0x0

    invoke-direct {v1, v3, v4}, LV2/j;-><init>(Landroid/content/Context;LB4/d;)V

    iget-object v3, p0, LV2/k;->P:Lv0/Y;

    iput-object v3, p0, LV2/k;->M:Lv0/Y;

    iput v2, p0, LV2/k;->N:I

    invoke-static {p1, v1, p0}, LU4/y;->y(LB4/i;LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    move-object v0, v3

    :goto_0
    check-cast p1, Ljava/lang/Integer;

    invoke-interface {v0, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LV2/k;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV2/k;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV2/k;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
