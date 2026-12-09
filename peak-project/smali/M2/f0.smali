.class public final LM2/f0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LX4/f;


# instance fields
.field public final synthetic I:I

.field public final J:Ljava/lang/Object;

.field public final K:Ljava/lang/Object;

.field public final L:Ljava/lang/Object;


# direct methods
.method public constructor <init>(LX4/f;LB4/i;)V
    .locals 1

    const/4 v0, 0x4

    iput v0, p0, LM2/f0;->I:I

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    iput-object p2, p0, LM2/f0;->K:Ljava/lang/Object;

    .line 5
    invoke-static {p2}, LZ4/a;->l(LB4/i;)Ljava/lang/Object;

    move-result-object p2

    iput-object p2, p0, LM2/f0;->L:Ljava/lang/Object;

    .line 6
    new-instance p2, LY4/y;

    const/4 v0, 0x0

    invoke-direct {p2, p1, v0}, LY4/y;-><init>(LX4/f;LB4/d;)V

    iput-object p2, p0, LM2/f0;->J:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    .line 1
    iput p4, p0, LM2/f0;->I:I

    iput-object p1, p0, LM2/f0;->K:Ljava/lang/Object;

    iput-object p2, p0, LM2/f0;->L:Ljava/lang/Object;

    iput-object p3, p0, LM2/f0;->J:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lv0/Y;Lv0/Y;Lv0/c0;)V
    .locals 1

    const/4 v0, 0x5

    iput v0, p0, LM2/f0;->I:I

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LM2/f0;->J:Ljava/lang/Object;

    iput-object p2, p0, LM2/f0;->K:Ljava/lang/Object;

    iput-object p3, p0, LM2/f0;->L:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;LB4/d;)Ljava/lang/Object;
    .locals 11

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    const/high16 v1, -0x80000000

    sget-object v2, LC4/a;->I:LC4/a;

    const/4 v3, 0x1

    sget-object v4, Lx4/n;->a:Lx4/n;

    iget-object v5, p0, LM2/f0;->L:Ljava/lang/Object;

    iget-object v6, p0, LM2/f0;->K:Ljava/lang/Object;

    iget-object v7, p0, LM2/f0;->J:Ljava/lang/Object;

    iget v8, p0, LM2/f0;->I:I

    packed-switch v8, :pswitch_data_0

    check-cast p1, Lb/b;

    check-cast v7, Lv0/Y;

    invoke-interface {v7}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-le p2, v3, :cond_0

    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    check-cast v6, Lv0/Y;

    invoke-interface {v6, p2}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    iget p1, p1, Lb/b;->c:F

    check-cast v5, Lv0/c0;

    invoke-virtual {v5, p1}, Lv0/c0;->i(F)V

    :cond_0
    return-object v4

    :pswitch_0
    check-cast v6, LB4/i;

    check-cast v7, LY4/y;

    invoke-static {v6, p1, v5, v7, p2}, LY4/b;->a(LB4/i;Ljava/lang/Object;Ljava/lang/Object;LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v2, :cond_1

    move-object v4, p1

    :cond_1
    return-object v4

    :pswitch_1
    instance-of v8, p2, LX4/o;

    if-eqz v8, :cond_2

    move-object v8, p2

    check-cast v8, LX4/o;

    iget v9, v8, LX4/o;->P:I

    and-int v10, v9, v1

    if-eqz v10, :cond_2

    sub-int/2addr v9, v1

    iput v9, v8, LX4/o;->P:I

    goto :goto_0

    :cond_2
    new-instance v8, LX4/o;

    invoke-direct {v8, p0, p2}, LX4/o;-><init>(LM2/f0;LB4/d;)V

    :goto_0
    iget-object p2, v8, LX4/o;->N:Ljava/lang/Object;

    iget v1, v8, LX4/o;->P:I

    const/4 v9, 0x3

    const/4 v10, 0x2

    if-eqz v1, :cond_6

    if-eq v1, v3, :cond_5

    if-eq v1, v10, :cond_4

    if-ne v1, v9, :cond_3

    goto :goto_1

    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4
    iget-object p1, v8, LX4/o;->M:Ljava/lang/Object;

    iget-object v0, v8, LX4/o;->L:LM2/f0;

    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_3

    :cond_5
    :goto_1
    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_2

    :cond_6
    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    check-cast v6, Lkotlin/jvm/internal/q;

    iget-boolean p2, v6, Lkotlin/jvm/internal/q;->I:Z

    if-eqz p2, :cond_8

    iput v3, v8, LX4/o;->P:I

    check-cast v5, LX4/f;

    invoke-interface {v5, p1, v8}, LX4/f;->b(Ljava/lang/Object;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v2, :cond_7

    goto :goto_4

    :cond_7
    :goto_2
    move-object v2, v4

    goto :goto_4

    :cond_8
    iput-object p0, v8, LX4/o;->L:LM2/f0;

    iput-object p1, v8, LX4/o;->M:Ljava/lang/Object;

    iput v10, v8, LX4/o;->P:I

    check-cast v7, LX4/L;

    invoke-virtual {v7, p1, v8}, LX4/L;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v2, :cond_9

    goto :goto_4

    :cond_9
    move-object v0, p0

    :goto_3
    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-nez p2, :cond_7

    iget-object p2, v0, LM2/f0;->K:Ljava/lang/Object;

    check-cast p2, Lkotlin/jvm/internal/q;

    iput-boolean v3, p2, Lkotlin/jvm/internal/q;->I:Z

    const/4 p2, 0x0

    iput-object p2, v8, LX4/o;->L:LM2/f0;

    iput-object p2, v8, LX4/o;->M:Ljava/lang/Object;

    iput v9, v8, LX4/o;->P:I

    iget-object p2, v0, LM2/f0;->L:Ljava/lang/Object;

    check-cast p2, LX4/f;

    invoke-interface {p2, p1, v8}, LX4/f;->b(Ljava/lang/Object;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v2, :cond_7

    :goto_4
    return-object v2

    :pswitch_2
    instance-of v8, p2, LX4/c;

    if-eqz v8, :cond_a

    move-object v8, p2

    check-cast v8, LX4/c;

    iget v9, v8, LX4/c;->N:I

    and-int v10, v9, v1

    if-eqz v10, :cond_a

    sub-int/2addr v9, v1

    iput v9, v8, LX4/c;->N:I

    goto :goto_5

    :cond_a
    new-instance v8, LX4/c;

    invoke-direct {v8, p0, p2}, LX4/c;-><init>(LM2/f0;LB4/d;)V

    :goto_5
    iget-object p2, v8, LX4/c;->L:Ljava/lang/Object;

    iget v1, v8, LX4/c;->N:I

    if-eqz v1, :cond_c

    if-ne v1, v3, :cond_b

    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_6

    :cond_b
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_c
    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    check-cast v6, LX4/d;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v5, Lkotlin/jvm/internal/u;

    iget-object p2, v5, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    sget-object v0, LY4/b;->b:LZ4/u;

    if-eq p2, v0, :cond_e

    sget-object v0, LX4/h;->I:LX4/h;

    invoke-virtual {v0, p2, p1}, LX4/h;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-nez p2, :cond_d

    goto :goto_7

    :cond_d
    :goto_6
    move-object v2, v4

    goto :goto_8

    :cond_e
    :goto_7
    iput-object p1, v5, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    iput v3, v8, LX4/c;->N:I

    check-cast v7, LX4/f;

    invoke-interface {v7, p1, v8}, LX4/f;->b(Ljava/lang/Object;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v2, :cond_d

    :goto_8
    return-object v2

    :pswitch_3
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_f

    check-cast v7, Lv0/Y;

    invoke-interface {v7}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LK4/e;

    check-cast v5, LR/x0;

    iget-object p2, v5, LR/x0;->a:LG0/a;

    invoke-virtual {p2}, LG0/a;->o()Ljava/lang/Object;

    move-result-object p2

    iget-object v0, v5, LR/x0;->d:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p1, p2, v0}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    goto :goto_9

    :cond_f
    const/4 p1, 0x0

    :goto_9
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    check-cast v6, Lv0/n0;

    invoke-virtual {v6, p1}, Lv0/n0;->setValue(Ljava/lang/Object;)V

    return-object v4

    :pswitch_4
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    check-cast v6, Lkotlin/jvm/internal/t;

    iget-wide v2, v6, Lkotlin/jvm/internal/t;->I:J

    sub-long v2, v0, v2

    const-wide/16 v8, 0x19

    cmp-long p2, v2, v8

    if-ltz p2, :cond_10

    check-cast v5, LL2/j;

    invoke-virtual {v5}, LL2/j;->d()V

    iput-wide v0, v6, Lkotlin/jvm/internal/t;->I:J

    :cond_10
    sget p2, LM2/o0;->a:F

    check-cast v7, Lv0/Y;

    invoke-interface {v7}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, LK4/c;

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    invoke-interface {p2, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-object v4

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
