.class public final LH0/m;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, LH0/m;->I:I

    iput-object p2, p0, LH0/m;->J:Ljava/lang/Object;

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    iget v0, p0, LH0/m;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    and-int/lit8 p2, p2, 0x3

    const/4 v0, 0x2

    if-ne p2, v0, :cond_1

    invoke-virtual {p1}, Lv0/r;->D()Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lv0/r;->U()V

    goto :goto_1

    :cond_1
    :goto_0
    iget-object p2, p0, LH0/m;->J:Ljava/lang/Object;

    check-cast p2, Ls0/k0;

    iget-object p2, p2, Ls0/k0;->j:Lr1/N;

    const/4 v0, 0x0

    invoke-static {p2, p1, v0}, Ls0/e0;->a(Lr1/N;Lv0/r;I)V

    :goto_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    check-cast p1, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    and-int/lit8 v0, p2, 0x3

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v0, v1, :cond_2

    move v0, v3

    goto :goto_2

    :cond_2
    move v0, v2

    :goto_2
    and-int/2addr p2, v3

    invoke-virtual {p1, p2, v0}, Lv0/r;->R(IZ)Z

    move-result p2

    if-eqz p2, :cond_3

    iget-object p2, p0, LH0/m;->J:Ljava/lang/Object;

    check-cast p2, Lh1/a;

    invoke-virtual {p2, v2, p1}, Lh1/a;->a(ILv0/r;)V

    goto :goto_3

    :cond_3
    invoke-virtual {p1}, Lv0/r;->U()V

    :goto_3
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    check-cast p1, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    and-int/lit8 v0, p2, 0x3

    const/4 v1, 0x1

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-eq v0, v2, :cond_4

    move v0, v1

    goto :goto_4

    :cond_4
    move v0, v3

    :goto_4
    and-int/2addr p2, v1

    invoke-virtual {p1, p2, v0}, Lv0/r;->R(IZ)Z

    move-result p2

    if-eqz p2, :cond_8

    iget-object p2, p0, LH0/m;->J:Ljava/lang/Object;

    check-cast p2, Ljava/util/List;

    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v0

    move v2, v3

    :goto_5
    if-ge v2, v0, :cond_9

    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LK4/e;

    iget-wide v5, p1, Lv0/r;->T:J

    invoke-static {v5, v6}, Ljava/lang/Long;->hashCode(J)I

    move-result v5

    sget-object v6, Lg1/k;->f:Lg1/j;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lg1/j;->c:Lg1/i;

    invoke-virtual {p1}, Lv0/r;->d0()V

    iget-boolean v7, p1, Lv0/r;->S:Z

    if-eqz v7, :cond_5

    invoke-virtual {p1, v6}, Lv0/r;->k(LK4/a;)V

    goto :goto_6

    :cond_5
    invoke-virtual {p1}, Lv0/r;->n0()V

    :goto_6
    sget-object v6, Lg1/j;->g:Lg1/h;

    iget-boolean v7, p1, Lv0/r;->S:Z

    if-nez v7, :cond_6

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v7, v8}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_7

    :cond_6
    invoke-static {v5, p1, v5, v6}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_7
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, p1, v5}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p1, v1}, Lv0/r;->p(Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_8
    invoke-virtual {p1}, Lv0/r;->U()V

    :cond_9
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_2
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result v0

    check-cast p2, LB4/g;

    invoke-interface {p2}, LB4/g;->getKey()LB4/h;

    move-result-object p1

    iget-object v1, p0, LH0/m;->J:Ljava/lang/Object;

    check-cast v1, LY4/s;

    iget-object v1, v1, LY4/s;->M:LB4/i;

    invoke-interface {v1, p1}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object v1

    sget-object v2, LU4/t;->J:LU4/t;

    if-eq p1, v2, :cond_b

    if-eq p2, v1, :cond_a

    const/high16 p1, -0x80000000

    goto :goto_7

    :cond_a
    add-int/lit8 p1, v0, 0x1

    :goto_7
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    goto :goto_b

    :cond_b
    check-cast v1, LU4/Y;

    check-cast p2, LU4/Y;

    :goto_8
    if-nez p2, :cond_c

    const/4 p2, 0x0

    goto :goto_9

    :cond_c
    if-ne p2, v1, :cond_d

    goto :goto_9

    :cond_d
    instance-of p1, p2, LZ4/r;

    if-nez p1, :cond_10

    :goto_9
    if-ne p2, v1, :cond_f

    if-nez v1, :cond_e

    goto :goto_a

    :cond_e
    add-int/lit8 v0, v0, 0x1

    :goto_a
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    :goto_b
    return-object p1

    :cond_f
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Flow invariant is violated:\n\t\tEmission from another coroutine is detected.\n\t\tChild of "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, ", expected child of "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, ".\n\t\tFlowCollector is not thread-safe and concurrent emissions are prohibited.\n\t\tTo mitigate this restriction please use \'channelFlow\' builder instead of \'flow\'"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_10
    invoke-interface {p2}, LU4/Y;->getParent()LU4/Y;

    move-result-object p2

    goto :goto_8

    :pswitch_3
    check-cast p1, LQ/E;

    check-cast p2, LQ/E;

    sget-object v0, LQ/E;->K:LQ/E;

    if-ne p1, v0, :cond_11

    if-ne p2, v0, :cond_11

    iget-object p1, p0, LH0/m;->J:Ljava/lang/Object;

    check-cast p1, LQ/Q;

    iget-object p1, p1, LQ/Q;->a:LQ/c0;

    iget-boolean p1, p1, LQ/c0;->e:Z

    if-nez p1, :cond_11

    const/4 p1, 0x1

    goto :goto_c

    :cond_11
    const/4 p1, 0x0

    :goto_c
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_4
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    check-cast p2, Lo1/o;

    iget-object v0, p0, LH0/m;->J:Ljava/lang/Object;

    check-cast v0, LJ0/d;

    invoke-virtual {v0, p1, p2}, LJ0/d;->j(ILo1/o;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_5
    check-cast p1, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    and-int/lit8 v0, p2, 0x3

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eq v0, v1, :cond_12

    move v0, v2

    goto :goto_d

    :cond_12
    move v0, v3

    :goto_d
    and-int/2addr p2, v2

    invoke-virtual {p1, p2, v0}, Lv0/r;->R(IZ)Z

    move-result p2

    if-eqz p2, :cond_14

    sget-object p2, LH0/n;->a:LH0/n;

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lv0/n;->a:Lv0/U;

    if-ne v0, v1, :cond_13

    sget-object v0, LH1/f;->J:LH1/f;

    invoke-virtual {p1, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_13
    check-cast v0, LK4/c;

    invoke-static {p2, v0}, Lo1/l;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object p2

    iget-object v0, p0, LH0/m;->J:Ljava/lang/Object;

    check-cast v0, Lv0/Y;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LK4/e;

    invoke-static {p2, v0, p1, v3}, LO3/M;->b(LH0/q;LK4/e;Lv0/r;I)V

    goto :goto_e

    :cond_14
    invoke-virtual {p1}, Lv0/r;->U()V

    :goto_e
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_6
    check-cast p1, LH0/q;

    check-cast p2, LH0/o;

    instance-of v0, p2, LH0/k;

    if-eqz v0, :cond_15

    check-cast p2, LH0/k;

    iget-object p2, p2, LH0/k;->a:LK4/f;

    const/4 v0, 0x3

    invoke-static {v0, p2}, Lkotlin/jvm/internal/x;->c(ILjava/lang/Object;)V

    sget-object v0, LH0/n;->a:LH0/n;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, LH0/m;->J:Ljava/lang/Object;

    check-cast v2, Lv0/r;

    invoke-interface {p2, v0, v2, v1}, LK4/f;->d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, LH0/q;

    invoke-static {p2, v2}, LH0/a;->c(LH0/q;Lv0/r;)LH0/q;

    move-result-object p2

    :cond_15
    invoke-interface {p1, p2}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
