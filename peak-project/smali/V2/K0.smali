.class public final LV2/K0;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:Landroid/content/Context;

.field public final synthetic O:LV2/T0;

.field public final synthetic P:Lv0/Y;


# direct methods
.method public constructor <init>(Landroid/content/Context;LV2/T0;Lv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LV2/K0;->N:Landroid/content/Context;

    iput-object p2, p0, LV2/K0;->O:LV2/T0;

    iput-object p3, p0, LV2/K0;->P:Lv0/Y;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 3

    new-instance p2, LV2/K0;

    iget-object v0, p0, LV2/K0;->O:LV2/T0;

    iget-object v1, p0, LV2/K0;->P:Lv0/Y;

    iget-object v2, p0, LV2/K0;->N:Landroid/content/Context;

    invoke-direct {p2, v2, v0, v1, p1}, LV2/K0;-><init>(Landroid/content/Context;LV2/T0;Lv0/Y;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LV2/K0;->M:I

    iget-object v2, p0, LV2/K0;->N:Landroid/content/Context;

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v4, :cond_1

    if-ne v1, v3, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    sget-object p1, LU4/F;->b:Lb5/d;

    new-instance v1, LV2/J0;

    iget-object v5, p0, LV2/K0;->O:LV2/T0;

    const/4 v6, 0x0

    invoke-direct {v1, v2, v5, v6}, LV2/J0;-><init>(Landroid/content/Context;LV2/T0;LB4/d;)V

    iput v4, p0, LV2/K0;->M:I

    invoke-static {p1, v1, p0}, LU4/y;->y(LB4/i;LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    iput v3, p0, LV2/K0;->M:I

    iget-object p1, p0, LV2/K0;->P:Lv0/Y;

    invoke-static {v2, p1, p0}, LV2/S0;->e(Landroid/content/Context;Lv0/Y;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    return-object v0

    :cond_4
    :goto_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LV2/K0;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV2/K0;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV2/K0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
