.class public final LV2/r1;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:Ljava/lang/Float;

.field public N:I

.field public final synthetic O:Landroid/content/Context;

.field public final synthetic P:Lx/y;

.field public final synthetic Q:LL2/j;

.field public final synthetic R:Lv0/Y;

.field public final synthetic S:Lv0/Y;

.field public final synthetic T:Lv0/Y;

.field public final synthetic U:Lv0/Y;

.field public final synthetic V:Lv0/Y;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lx/y;LL2/j;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LV2/r1;->O:Landroid/content/Context;

    iput-object p2, p0, LV2/r1;->P:Lx/y;

    iput-object p3, p0, LV2/r1;->Q:LL2/j;

    iput-object p4, p0, LV2/r1;->R:Lv0/Y;

    iput-object p5, p0, LV2/r1;->S:Lv0/Y;

    iput-object p6, p0, LV2/r1;->T:Lv0/Y;

    iput-object p7, p0, LV2/r1;->U:Lv0/Y;

    iput-object p8, p0, LV2/r1;->V:Lv0/Y;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p9}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 10

    new-instance p2, LV2/r1;

    iget-object v7, p0, LV2/r1;->U:Lv0/Y;

    iget-object v8, p0, LV2/r1;->V:Lv0/Y;

    iget-object v1, p0, LV2/r1;->O:Landroid/content/Context;

    iget-object v2, p0, LV2/r1;->P:Lx/y;

    iget-object v3, p0, LV2/r1;->Q:LL2/j;

    iget-object v4, p0, LV2/r1;->R:Lv0/Y;

    iget-object v5, p0, LV2/r1;->S:Lv0/Y;

    iget-object v6, p0, LV2/r1;->T:Lv0/Y;

    move-object v0, p2

    move-object v9, p1

    invoke-direct/range {v0 .. v9}, LV2/r1;-><init>(Landroid/content/Context;Lx/y;LL2/j;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LV2/r1;->N:I

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v1, :cond_3

    if-eq v1, v4, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v0, p0, LV2/r1;->M:Ljava/lang/Float;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_2

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_3
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iput v4, p0, LV2/r1;->N:I

    const-wide/16 v4, 0x3c

    invoke-static {v4, v5, p0}, LU4/y;->f(JLB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    return-object v0

    :cond_4
    :goto_0
    iget-object p1, p0, LV2/r1;->R:Lv0/Y;

    sget v1, LV2/s1;->d:I

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {p1, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    sget-object v4, LV2/y0;->a:LV2/y0;

    iget-object p1, p0, LV2/r1;->S:Lv0/Y;

    invoke-interface {p1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LN0/b;

    iget-wide v5, v1, LN0/b;->a:J

    const/16 v1, 0x20

    shr-long/2addr v5, v1

    long-to-int v1, v5

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    invoke-interface {p1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LN0/b;

    iget-wide v5, p1, LN0/b;->a:J

    const-wide v8, 0xffffffffL

    and-long/2addr v5, v8

    long-to-int p1, v5

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    iput v3, p0, LV2/r1;->N:I

    iget-object v6, p0, LV2/r1;->P:Lx/y;

    const v9, 0x3f1f52c1

    iget-object v5, p0, LV2/r1;->O:Landroid/content/Context;

    move-object v10, p0

    invoke-virtual/range {v4 .. v10}, LV2/y0;->a(Landroid/content/Context;Lx/y;FFFLD4/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_5

    return-object v0

    :cond_5
    :goto_1
    check-cast p1, Ljava/lang/Float;

    iput-object p1, p0, LV2/r1;->M:Ljava/lang/Float;

    iput v2, p0, LV2/r1;->N:I

    const-wide/16 v1, 0x1f4

    invoke-static {v1, v2, p0}, LU4/y;->f(JLB4/d;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_6

    return-object v0

    :cond_6
    move-object v0, p1

    :goto_2
    iget-object p1, p0, LV2/r1;->U:Lv0/Y;

    iget-object v1, p0, LV2/r1;->Q:LL2/j;

    if-eqz v0, :cond_7

    sget v2, LV2/s1;->d:I

    iget-object v2, p0, LV2/r1;->T:Lv0/Y;

    invoke-interface {v2, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v1}, LL2/j;->f()V

    sget-object v0, LV2/P;->K:LV2/P;

    invoke-interface {p1, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    goto :goto_3

    :cond_7
    sget v0, LV2/s1;->d:I

    iget-object v0, p0, LV2/r1;->V:Lv0/Y;

    const-string v2, "could not read the scale"

    invoke-interface {v0, v2}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v1}, LL2/j;->a()V

    sget-object v0, LV2/P;->L:LV2/P;

    invoke-interface {p1, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    :goto_3
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LV2/r1;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV2/r1;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV2/r1;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
