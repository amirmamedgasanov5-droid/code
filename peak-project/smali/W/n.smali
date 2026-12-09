.class public final LW/n;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LX4/f;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:Ljava/lang/Object;


# direct methods
.method public constructor <init>(LK4/e;Lkotlin/jvm/internal/u;)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, LW/n;->I:I

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    check-cast p1, LD4/j;

    iput-object p1, p0, LW/n;->J:Ljava/lang/Object;

    iput-object p2, p0, LW/n;->K:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p2, p0, LW/n;->I:I

    iput-object p1, p0, LW/n;->J:Ljava/lang/Object;

    iput-object p3, p0, LW/n;->K:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;LB4/d;)Ljava/lang/Object;
    .locals 11

    iget v0, p0, LW/n;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, LW/h;

    instance-of p2, p1, LW/k;

    const/4 v0, 0x1

    iget-object v1, p0, LW/n;->J:Ljava/lang/Object;

    check-cast v1, Lkotlin/jvm/internal/s;

    if-eqz p2, :cond_0

    iget p1, v1, Lkotlin/jvm/internal/s;->I:I

    add-int/2addr p1, v0

    iput p1, v1, Lkotlin/jvm/internal/s;->I:I

    goto :goto_0

    :cond_0
    instance-of p2, p1, LW/l;

    if-eqz p2, :cond_1

    iget p1, v1, Lkotlin/jvm/internal/s;->I:I

    add-int/lit8 p1, p1, -0x1

    iput p1, v1, Lkotlin/jvm/internal/s;->I:I

    goto :goto_0

    :cond_1
    instance-of p1, p1, LW/j;

    if-eqz p1, :cond_2

    iget p1, v1, Lkotlin/jvm/internal/s;->I:I

    add-int/lit8 p1, p1, -0x1

    iput p1, v1, Lkotlin/jvm/internal/s;->I:I

    :cond_2
    :goto_0
    iget p1, v1, Lkotlin/jvm/internal/s;->I:I

    if-lez p1, :cond_3

    goto :goto_1

    :cond_3
    const/4 v0, 0x0

    :goto_1
    iget-object p1, p0, LW/n;->K:Ljava/lang/Object;

    check-cast p1, Ls0/j0;

    iget-boolean p2, p1, Ls0/j0;->Y:Z

    if-eq p2, v0, :cond_4

    iput-boolean v0, p1, Ls0/j0;->Y:Z

    invoke-static {p1}, Lg1/f;->n(Lg1/z;)V

    :cond_4
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    check-cast p1, LW/h;

    instance-of p2, p1, LW/m;

    iget-object v0, p0, LW/n;->J:Ljava/lang/Object;

    check-cast v0, Lr0/x;

    if-eqz p2, :cond_6

    iget-boolean p2, v0, Lr0/x;->e0:Z

    if-eqz p2, :cond_5

    check-cast p1, LW/m;

    invoke-virtual {v0, p1}, Lr0/x;->m1(LW/m;)V

    goto :goto_2

    :cond_5
    iget-object p2, v0, Lr0/x;->f0:LO/H;

    invoke-virtual {p2, p1}, LO/H;->a(Ljava/lang/Object;)V

    goto :goto_2

    :cond_6
    iget-object p2, v0, Lr0/x;->b0:LR0/a;

    if-nez p2, :cond_7

    new-instance p2, LR0/a;

    iget-object v1, v0, Lr0/x;->a0:Ls0/n;

    iget-boolean v2, v0, Lr0/x;->X:Z

    invoke-direct {p2, v1, v2}, LR0/a;-><init>(LK4/a;Z)V

    invoke-static {v0}, Lg1/f;->m(Lg1/p;)V

    iput-object p2, v0, Lr0/x;->b0:LR0/a;

    :cond_7
    iget-object v0, p0, LW/n;->K:Ljava/lang/Object;

    check-cast v0, LU4/w;

    invoke-virtual {p2, p1, v0}, LR0/a;->f(LW/h;LU4/w;)V

    :goto_2
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    check-cast p1, LW/h;

    instance-of p2, p1, LW/k;

    iget-object v0, p0, LW/n;->J:Ljava/lang/Object;

    check-cast v0, Lr0/a;

    if-eqz p2, :cond_9

    move-object v2, p1

    check-cast v2, LW/k;

    iget-object p1, v0, Lr0/a;->P:Lr0/r;

    if-eqz p1, :cond_8

    goto :goto_3

    :cond_8
    iget-object p1, v0, Lr0/a;->O:Landroid/view/ViewGroup;

    invoke-static {p1}, Lr0/B;->a(Landroid/view/ViewGroup;)Lr0/r;

    move-result-object p1

    iput-object p1, v0, Lr0/a;->P:Lr0/r;

    invoke-static {p1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    :goto_3
    invoke-virtual {p1, v0}, Lr0/r;->a(Lr0/s;)Lr0/t;

    move-result-object p1

    iget-wide v4, v0, Lr0/a;->S:J

    iget v6, v0, Lr0/a;->T:I

    iget-object p2, v0, Lr0/a;->M:Lv0/Y;

    invoke-interface {p2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, LO0/u;

    iget-wide v7, p2, LO0/u;->a:J

    iget-object p2, v0, Lr0/a;->N:Lv0/Y;

    invoke-interface {p2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lr0/h;

    iget v9, p2, Lr0/h;->d:F

    iget-object v10, v0, Lr0/a;->U:LH1/G;

    iget-boolean v3, v0, Lr0/a;->K:Z

    move-object v1, p1

    invoke-virtual/range {v1 .. v10}, Lr0/t;->b(LW/k;ZJIJFLK4/a;)V

    iget-object p2, v0, Lr0/a;->Q:Lv0/g0;

    invoke-virtual {p2, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    goto :goto_4

    :cond_9
    instance-of p2, p1, LW/l;

    if-eqz p2, :cond_a

    check-cast p1, LW/l;

    iget-object p1, p1, LW/l;->a:LW/k;

    iget-object p1, v0, Lr0/a;->Q:Lv0/g0;

    invoke-virtual {p1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lr0/t;

    if-eqz p1, :cond_c

    invoke-virtual {p1}, Lr0/t;->d()V

    goto :goto_4

    :cond_a
    instance-of p2, p1, LW/j;

    if-eqz p2, :cond_b

    check-cast p1, LW/j;

    iget-object p1, p1, LW/j;->a:LW/k;

    iget-object p1, v0, Lr0/a;->Q:Lv0/g0;

    invoke-virtual {p1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lr0/t;

    if-eqz p1, :cond_c

    invoke-virtual {p1}, Lr0/t;->d()V

    goto :goto_4

    :cond_b
    iget-object p2, v0, Lr0/a;->J:LR0/a;

    iget-object v0, p0, LW/n;->K:Ljava/lang/Object;

    check-cast v0, LU4/w;

    invoke-virtual {p2, p1, v0}, LR0/a;->f(LW/h;LU4/w;)V

    :cond_c
    :goto_4
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_2
    check-cast p1, LN0/b;

    iget-wide v0, p1, LN0/b;->a:J

    iget-object p1, p0, LW/n;->J:Ljava/lang/Object;

    check-cast p1, LR/c;

    invoke-virtual {p1}, LR/c;->d()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LN0/b;

    iget-wide v2, v2, LN0/b;->a:J

    const-wide v4, 0x7fffffff7fffffffL

    and-long/2addr v2, v4

    const-wide v6, 0x7fc000007fc00000L    # 2.247117487993712E307

    cmp-long v2, v2, v6

    sget-object v3, Lx4/n;->a:Lx4/n;

    if-eqz v2, :cond_e

    and-long/2addr v4, v0

    cmp-long v2, v4, v6

    if-eqz v2, :cond_e

    invoke-virtual {p1}, LR/c;->d()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LN0/b;

    iget-wide v4, v2, LN0/b;->a:J

    const-wide v6, 0xffffffffL

    and-long/2addr v4, v6

    long-to-int v2, v4

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    and-long v4, v0, v6

    long-to-int v4, v4

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    cmpg-float v2, v2, v4

    if-nez v2, :cond_d

    goto :goto_5

    :cond_d
    new-instance p2, Lq0/H;

    const/4 v2, 0x0

    invoke-direct {p2, p1, v0, v1, v2}, Lq0/H;-><init>(LR/c;JLB4/d;)V

    iget-object p1, p0, LW/n;->K:Ljava/lang/Object;

    check-cast p1, LU4/w;

    const/4 v0, 0x3

    invoke-static {p1, v2, v2, p2, v0}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    goto :goto_6

    :cond_e
    :goto_5
    new-instance v2, LN0/b;

    invoke-direct {v2, v0, v1}, LN0/b;-><init>(J)V

    invoke-virtual {p1, p2, v2}, LR/c;->g(LB4/d;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_f

    move-object v3, p1

    :cond_f
    :goto_6
    return-object v3

    :pswitch_3
    instance-of v0, p2, LX4/s;

    if-eqz v0, :cond_10

    move-object v0, p2

    check-cast v0, LX4/s;

    iget v1, v0, LX4/s;->N:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_10

    sub-int/2addr v1, v2

    iput v1, v0, LX4/s;->N:I

    goto :goto_7

    :cond_10
    new-instance v0, LX4/s;

    invoke-direct {v0, p0, p2}, LX4/s;-><init>(LW/n;LB4/d;)V

    :goto_7
    iget-object p2, v0, LX4/s;->M:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LX4/s;->N:I

    const/4 v3, 0x1

    if-eqz v2, :cond_12

    if-ne v2, v3, :cond_11

    iget-object p1, v0, LX4/s;->P:Ljava/lang/Object;

    iget-object v0, v0, LX4/s;->L:LW/n;

    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_8

    :cond_11
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_12
    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    iput-object p0, v0, LX4/s;->L:LW/n;

    iput-object p1, v0, LX4/s;->P:Ljava/lang/Object;

    iput v3, v0, LX4/s;->N:I

    iget-object p2, p0, LW/n;->J:Ljava/lang/Object;

    check-cast p2, LD4/j;

    invoke-interface {p2, p1, v0}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_13

    goto :goto_9

    :cond_13
    move-object v0, p0

    :goto_8
    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-nez p2, :cond_14

    sget-object v1, Lx4/n;->a:Lx4/n;

    :goto_9
    return-object v1

    :cond_14
    iget-object p2, v0, LW/n;->K:Ljava/lang/Object;

    check-cast p2, Lkotlin/jvm/internal/u;

    iput-object p1, p2, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    new-instance p1, LY4/a;

    invoke-direct {p1, v0}, LY4/a;-><init>(LX4/f;)V

    throw p1

    :pswitch_4
    instance-of v0, p2, LX4/m;

    if-eqz v0, :cond_15

    move-object v0, p2

    check-cast v0, LX4/m;

    iget v1, v0, LX4/m;->N:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_15

    sub-int/2addr v1, v2

    iput v1, v0, LX4/m;->N:I

    goto :goto_a

    :cond_15
    new-instance v0, LX4/m;

    invoke-direct {v0, p0, p2}, LX4/m;-><init>(LW/n;LB4/d;)V

    :goto_a
    iget-object p2, v0, LX4/m;->L:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LX4/m;->N:I

    sget-object v3, Lx4/n;->a:Lx4/n;

    const/4 v4, 0x1

    if-eqz v2, :cond_17

    if-ne v2, v4, :cond_16

    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_b

    :cond_16
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_17
    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p2, p0, LW/n;->J:Ljava/lang/Object;

    check-cast p2, Lkotlin/jvm/internal/s;

    iget v2, p2, Lkotlin/jvm/internal/s;->I:I

    if-lt v2, v4, :cond_19

    iput v4, v0, LX4/m;->N:I

    iget-object p2, p0, LW/n;->K:Ljava/lang/Object;

    check-cast p2, LX4/f;

    invoke-interface {p2, p1, v0}, LX4/f;->b(Ljava/lang/Object;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_18

    goto :goto_c

    :cond_18
    :goto_b
    move-object v1, v3

    goto :goto_c

    :cond_19
    add-int/2addr v2, v4

    iput v2, p2, Lkotlin/jvm/internal/s;->I:I

    goto :goto_b

    :goto_c
    return-object v1

    :pswitch_5
    check-cast p1, LW/h;

    instance-of p2, p1, LW/k;

    iget-object v0, p0, LW/n;->J:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    if-eqz p2, :cond_1a

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_1a
    instance-of p2, p1, LW/l;

    if-eqz p2, :cond_1b

    check-cast p1, LW/l;

    iget-object p1, p1, LW/l;->a:LW/k;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_1b
    instance-of p2, p1, LW/j;

    if-eqz p2, :cond_1c

    check-cast p1, LW/j;

    iget-object p1, p1, LW/j;->a:LW/k;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    :cond_1c
    :goto_d
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iget-object p2, p0, LW/n;->K:Ljava/lang/Object;

    check-cast p2, Lv0/Y;

    invoke-interface {p2, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
