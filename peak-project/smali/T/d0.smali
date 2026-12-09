.class public final LT/d0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    iput p2, p0, LT/d0;->I:I

    iput-object p1, p0, LT/d0;->J:Ljava/lang/Object;

    iput-object p3, p0, LT/d0;->K:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    iget v0, p0, LT/d0;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, LH0/q;

    check-cast p2, Lv0/r;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    const p1, 0x2d4acc1b

    invoke-virtual {p2, p1}, Lv0/r;->Z(I)V

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object p1

    sget-object p3, Lv0/n;->a:Lv0/U;

    if-ne p1, p3, :cond_0

    iget-object p1, p0, LT/d0;->J:Ljava/lang/Object;

    check-cast p1, LK4/a;

    invoke-static {p1}, Lv0/b;->m(LK4/a;)Lv0/E;

    move-result-object p1

    invoke-virtual {p2, p1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_0
    check-cast p1, Lv0/T0;

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p3, :cond_1

    new-instance v0, LR/c;

    invoke-interface {p1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LN0/b;

    iget-wide v1, v1, LN0/b;->a:J

    new-instance v3, LN0/b;

    invoke-direct {v3, v1, v2}, LN0/b;-><init>(J)V

    sget-object v1, Lq0/J;->b:LR/E0;

    new-instance v2, LN0/b;

    sget-wide v4, Lq0/J;->c:J

    invoke-direct {v2, v4, v5}, LN0/b;-><init>(J)V

    const/16 v4, 0x8

    invoke-direct {v0, v3, v1, v2, v4}, LR/c;-><init>(Ljava/lang/Object;LR/E0;Ljava/lang/Object;I)V

    invoke-virtual {p2, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1
    check-cast v0, LR/c;

    sget-object v1, Lx4/n;->a:Lx4/n;

    invoke-virtual {p2, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v2, :cond_2

    if-ne v3, p3, :cond_3

    :cond_2
    new-instance v3, Lq0/I;

    const/4 v2, 0x0

    invoke-direct {v3, p1, v0, v2}, Lq0/I;-><init>(Lv0/T0;LR/c;LB4/d;)V

    invoke-virtual {p2, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3
    check-cast v3, LK4/e;

    invoke-static {v3, v1, p2}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-object p1, v0, LR/c;->c:LR/m;

    invoke-virtual {p2, p1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_4

    if-ne v1, p3, :cond_5

    :cond_4
    new-instance v1, LR/m0;

    const/4 p3, 0x2

    invoke-direct {v1, p1, p3}, LR/m0;-><init>(LR/m;I)V

    invoke-virtual {p2, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5
    check-cast v1, LK4/a;

    iget-object p1, p0, LT/d0;->K:Ljava/lang/Object;

    check-cast p1, LK4/c;

    invoke-interface {p1, v1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LH0/q;

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Lv0/r;->p(Z)V

    return-object p1

    :pswitch_0
    check-cast p1, LH0/q;

    check-cast p2, Lv0/r;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    const p1, -0x620472b

    invoke-virtual {p2, p1}, Lv0/r;->Z(I)V

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object p1

    sget-object p3, Lv0/n;->a:Lv0/U;

    if-ne p1, p3, :cond_6

    invoke-static {p2}, Lv0/b;->k(Lv0/r;)LU4/w;

    move-result-object p1

    invoke-virtual {p2, p1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_6
    check-cast p1, LU4/w;

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p3, :cond_7

    const/4 v0, 0x0

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    invoke-virtual {p2, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_7
    check-cast v0, Lv0/Y;

    iget-object v1, p0, LT/d0;->J:Ljava/lang/Object;

    check-cast v1, LK4/c;

    invoke-static {v1, p2}, Lv0/b;->x(Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object v1

    iget-object v2, p0, LT/d0;->K:Ljava/lang/Object;

    check-cast v2, LW/i;

    invoke-virtual {p2, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v3, :cond_8

    if-ne v4, p3, :cond_9

    :cond_8
    new-instance v4, LZ2/d;

    const/4 v3, 0x4

    invoke-direct {v4, v0, v3, v2}, LZ2/d;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {p2, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_9
    check-cast v4, LK4/c;

    invoke-static {v2, v4, p2}, Lv0/b;->c(Ljava/lang/Object;LK4/c;Lv0/r;)V

    sget-object v3, LH0/n;->a:LH0/n;

    invoke-virtual {p2, p1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    invoke-virtual {p2, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    or-int/2addr v4, v5

    invoke-virtual {p2, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    or-int/2addr v4, v5

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v4, :cond_a

    if-ne v5, p3, :cond_b

    :cond_a
    new-instance v5, LI2/l;

    invoke-direct {v5, p1, v0, v2, v1}, LI2/l;-><init>(LU4/w;Lv0/Y;LW/i;Lv0/Y;)V

    invoke-virtual {p2, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_b
    check-cast v5, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    invoke-static {v3, v2, v5}, La1/B;->a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;

    move-result-object p1

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Lv0/r;->p(Z)V

    return-object p1

    :pswitch_1
    check-cast p1, LY/v;

    check-cast p2, Lv0/r;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p1

    and-int/lit8 p3, p1, 0x11

    const/16 v0, 0x10

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq p3, v0, :cond_c

    move p3, v2

    goto :goto_0

    :cond_c
    move p3, v1

    :goto_0
    and-int/2addr p1, v2

    invoke-virtual {p2, p1, p3}, Lv0/r;->R(IZ)Z

    move-result p1

    if-eqz p1, :cond_e

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object p1

    sget-object p3, Lv0/n;->a:Lv0/U;

    if-ne p1, p3, :cond_d

    new-instance p1, LU/e;

    invoke-direct {p1}, LU/e;-><init>()V

    invoke-virtual {p2, p1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_d
    check-cast p1, LU/e;

    iget-object p3, p1, LU/e;->a:LF0/v;

    invoke-virtual {p3}, LF0/v;->clear()V

    iget-object p3, p0, LT/d0;->J:Ljava/lang/Object;

    check-cast p3, LK4/c;

    invoke-interface {p3, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p3, p0, LT/d0;->K:Ljava/lang/Object;

    check-cast p3, LU/c;

    invoke-virtual {p1, p3, p2, v1}, LU/e;->a(LU/c;Lv0/r;I)V

    goto :goto_1

    :cond_e
    invoke-virtual {p2}, Lv0/r;->U()V

    :goto_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_2
    check-cast p1, LH0/q;

    check-cast p2, Lv0/r;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    const p1, -0x15193045

    invoke-virtual {p2, p1}, Lv0/r;->Z(I)V

    iget-object p1, p0, LT/d0;->J:Ljava/lang/Object;

    check-cast p1, LT/b0;

    iget-object p3, p0, LT/d0;->K:Ljava/lang/Object;

    check-cast p3, LW/i;

    invoke-interface {p1, p3, p2}, LT/b0;->a(LW/i;Lv0/r;)LT/c0;

    move-result-object p1

    invoke-virtual {p2, p1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result p3

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-nez p3, :cond_f

    sget-object p3, Lv0/n;->a:Lv0/U;

    if-ne v0, p3, :cond_10

    :cond_f
    new-instance v0, LT/e0;

    invoke-direct {v0, p1}, LT/e0;-><init>(LT/c0;)V

    invoke-virtual {p2, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_10
    check-cast v0, LT/e0;

    const/4 p1, 0x0

    invoke-virtual {p2, p1}, Lv0/r;->p(Z)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
