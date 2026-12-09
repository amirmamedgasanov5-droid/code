.class public final LX2/l;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public N:I

.field public final synthetic O:LL2/j;

.field public final synthetic P:LX2/c;

.field public final synthetic Q:Lv0/Y;

.field public final synthetic R:Lv0/Y;

.field public final synthetic S:Lv0/Y;


# direct methods
.method public constructor <init>(LL2/j;LX2/c;Lv0/Y;Lv0/Y;Lv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LX2/l;->O:LL2/j;

    iput-object p2, p0, LX2/l;->P:LX2/c;

    iput-object p3, p0, LX2/l;->Q:Lv0/Y;

    iput-object p4, p0, LX2/l;->R:Lv0/Y;

    iput-object p5, p0, LX2/l;->S:Lv0/Y;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 7

    new-instance p2, LX2/l;

    iget-object v4, p0, LX2/l;->R:Lv0/Y;

    iget-object v5, p0, LX2/l;->S:Lv0/Y;

    iget-object v1, p0, LX2/l;->O:LL2/j;

    iget-object v2, p0, LX2/l;->P:LX2/c;

    iget-object v3, p0, LX2/l;->Q:Lv0/Y;

    move-object v0, p2

    move-object v6, p1

    invoke-direct/range {v0 .. v6}, LX2/l;-><init>(LL2/j;LX2/c;Lv0/Y;Lv0/Y;Lv0/Y;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LX2/l;->N:I

    iget-object v2, p0, LX2/l;->Q:Lv0/Y;

    iget-object v3, p0, LX2/l;->P:LX2/c;

    const-wide/16 v4, 0x0

    iget-object v6, p0, LX2/l;->S:Lv0/Y;

    iget-object v7, p0, LX2/l;->O:LL2/j;

    const/4 v8, 0x1

    const/4 v9, 0x2

    if-eqz v1, :cond_2

    if-eq v1, v8, :cond_1

    if-ne v1, v9, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_2

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    iget v1, p0, LX2/l;->M:I

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    sget-object p1, LX2/q;->a:Ljava/util/List;

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    if-ne p1, v8, :cond_5

    const/4 p1, 0x5

    move v1, p1

    :goto_0
    if-lez v1, :cond_4

    sget-object p1, LX2/q;->a:Ljava/util/List;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object v10, p0, LX2/l;->R:Lv0/Y;

    invoke-interface {v10, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v7}, LL2/j;->d()V

    iput v1, p0, LX2/l;->M:I

    iput v8, p0, LX2/l;->N:I

    const-wide/16 v10, 0x3e8

    invoke-static {v10, v11, p0}, LU4/y;->f(JLB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_1
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_4
    invoke-virtual {v7}, LL2/j;->f()V

    sget-object p1, LX2/q;->a:Ljava/util/List;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v6, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v3}, LX2/c;->a()V

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v2, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    goto :goto_3

    :cond_5
    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    if-ne p1, v9, :cond_8

    :cond_6
    iput v9, p0, LX2/l;->N:I

    const-wide/16 v10, 0x1f4

    invoke-static {v10, v11, p0}, LU4/y;->f(JLB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_7

    return-object v0

    :cond_7
    :goto_2
    sget-object p1, LX2/q;->a:Ljava/util/List;

    invoke-interface {v6}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v10

    cmp-long p1, v10, v4

    if-lez p1, :cond_6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    invoke-interface {v6}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v12

    sub-long/2addr v10, v12

    const-wide/16 v12, 0x1b58

    cmp-long p1, v10, v12

    if-lez p1, :cond_6

    invoke-virtual {v3}, LX2/c;->b()V

    invoke-virtual {v7}, LL2/j;->f()V

    const/4 p1, 0x3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v2, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    :cond_8
    :goto_3
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LX2/l;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LX2/l;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LX2/l;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
