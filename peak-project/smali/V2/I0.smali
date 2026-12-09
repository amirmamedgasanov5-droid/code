.class public final LV2/I0;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:Lv0/Y;

.field public final synthetic O:LV2/T0;

.field public final synthetic P:Landroid/content/Context;

.field public final synthetic Q:Ljava/lang/String;

.field public final synthetic R:Lv0/Y;


# direct methods
.method public constructor <init>(Lv0/Y;LV2/T0;Landroid/content/Context;Ljava/lang/String;Lv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LV2/I0;->N:Lv0/Y;

    iput-object p2, p0, LV2/I0;->O:LV2/T0;

    iput-object p3, p0, LV2/I0;->P:Landroid/content/Context;

    iput-object p4, p0, LV2/I0;->Q:Ljava/lang/String;

    iput-object p5, p0, LV2/I0;->R:Lv0/Y;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 7

    new-instance p2, LV2/I0;

    iget-object v4, p0, LV2/I0;->Q:Ljava/lang/String;

    iget-object v5, p0, LV2/I0;->R:Lv0/Y;

    iget-object v1, p0, LV2/I0;->N:Lv0/Y;

    iget-object v2, p0, LV2/I0;->O:LV2/T0;

    iget-object v3, p0, LV2/I0;->P:Landroid/content/Context;

    move-object v0, p2

    move-object v6, p1

    invoke-direct/range {v0 .. v6}, LV2/I0;-><init>(Lv0/Y;LV2/T0;Landroid/content/Context;Ljava/lang/String;Lv0/Y;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LV2/I0;->M:I

    iget-object v2, p0, LV2/I0;->O:LV2/T0;

    const/4 v3, 0x1

    iget-object v4, p0, LV2/I0;->P:Landroid/content/Context;

    const/4 v5, 0x2

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v5, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_2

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

    new-instance v1, LV2/H0;

    iget-object v6, p0, LV2/I0;->Q:Ljava/lang/String;

    const/4 v7, 0x0

    invoke-direct {v1, v4, v2, v6, v7}, LV2/H0;-><init>(Landroid/content/Context;LV2/T0;Ljava/lang/String;LB4/d;)V

    iput v3, p0, LV2/I0;->M:I

    invoke-static {p1, v1, p0}, LU4/y;->y(LB4/i;LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_6

    iget-object p1, p0, LV2/I0;->N:Lv0/Y;

    invoke-interface {p1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    iget-object v2, v2, LV2/T0;->a:Ljava/lang/String;

    const-string v6, "<this>"

    invoke-static {v1, v6}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v6, Ljava/util/LinkedHashMap;

    invoke-direct {v6, v1}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    invoke-interface {v6, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v6}, Ljava/util/Map;->size()I

    move-result v1

    if-eqz v1, :cond_5

    if-eq v1, v3, :cond_4

    goto :goto_1

    :cond_4
    invoke-static {v6}, Ly4/y;->i(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v6

    goto :goto_1

    :cond_5
    sget-object v6, Ly4/t;->I:Ly4/t;

    :goto_1
    invoke-interface {p1, v6}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    iput v5, p0, LV2/I0;->M:I

    iget-object p1, p0, LV2/I0;->R:Lv0/Y;

    invoke-static {v4, p1, p0}, LV2/S0;->e(Landroid/content/Context;Lv0/Y;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_6

    return-object v0

    :cond_6
    :goto_2
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LV2/I0;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV2/I0;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV2/I0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
