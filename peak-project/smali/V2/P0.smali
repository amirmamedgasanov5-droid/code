.class public final LV2/P0;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:Landroid/content/Context;

.field public final synthetic O:Ljava/lang/String;

.field public final synthetic P:LJ2/g;

.field public final synthetic Q:Lv0/Y;

.field public final synthetic R:Lv0/Y;

.field public final synthetic S:Lv0/Y;

.field public final synthetic T:Lv0/Y;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;LJ2/g;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LV2/P0;->N:Landroid/content/Context;

    iput-object p2, p0, LV2/P0;->O:Ljava/lang/String;

    iput-object p3, p0, LV2/P0;->P:LJ2/g;

    iput-object p4, p0, LV2/P0;->Q:Lv0/Y;

    iput-object p5, p0, LV2/P0;->R:Lv0/Y;

    iput-object p6, p0, LV2/P0;->S:Lv0/Y;

    iput-object p7, p0, LV2/P0;->T:Lv0/Y;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p8}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 9

    new-instance p2, LV2/P0;

    iget-object v6, p0, LV2/P0;->S:Lv0/Y;

    iget-object v7, p0, LV2/P0;->T:Lv0/Y;

    iget-object v1, p0, LV2/P0;->N:Landroid/content/Context;

    iget-object v2, p0, LV2/P0;->O:Ljava/lang/String;

    iget-object v3, p0, LV2/P0;->P:LJ2/g;

    iget-object v4, p0, LV2/P0;->Q:Lv0/Y;

    iget-object v5, p0, LV2/P0;->R:Lv0/Y;

    move-object v0, p2

    move-object v8, p1

    invoke-direct/range {v0 .. v8}, LV2/P0;-><init>(Landroid/content/Context;Ljava/lang/String;LJ2/g;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LV2/P0;->M:I

    iget-object v8, p0, LV2/P0;->O:Ljava/lang/String;

    const/4 v9, 0x2

    const/4 v10, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v10, :cond_1

    if-ne v1, v9, :cond_0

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

    new-instance v1, LV2/O0;

    iget-object v5, p0, LV2/P0;->P:LJ2/g;

    iget-object v3, p0, LV2/P0;->N:Landroid/content/Context;

    iget-object v6, p0, LV2/P0;->Q:Lv0/Y;

    const/4 v7, 0x0

    move-object v2, v1

    move-object v4, v8

    invoke-direct/range {v2 .. v7}, LV2/O0;-><init>(Landroid/content/Context;Ljava/lang/String;LJ2/g;Lv0/Y;LB4/d;)V

    iput v10, p0, LV2/P0;->M:I

    invoke-static {p1, v1, p0}, LU4/y;->y(LB4/i;LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    sget v1, LV2/S0;->b:I

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iget-object v2, p0, LV2/P0;->R:Lv0/Y;

    invoke-interface {v2, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    iget-object v1, p0, LV2/P0;->S:Lv0/Y;

    if-eqz p1, :cond_4

    iget-object p1, p0, LV2/P0;->Q:Lv0/Y;

    const-string v2, ""

    invoke-interface {p1, v2}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    const-string p1, "sent. we will answer here"

    invoke-interface {v1, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    iput v9, p0, LV2/P0;->M:I

    iget-object p1, p0, LV2/P0;->T:Lv0/Y;

    iget-object v1, p0, LV2/P0;->N:Landroid/content/Context;

    invoke-static {v1, v8, p1, p0}, LV2/S0;->f(Landroid/content/Context;Ljava/lang/String;Lv0/Y;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_5

    return-object v0

    :cond_4
    const-string p1, "couldn\'t send. check the internet"

    invoke-interface {v1, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    :cond_5
    :goto_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LV2/P0;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV2/P0;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV2/P0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
