.class public final Lf0/u0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lf0/u0;->I:I

    iput-object p2, p0, Lf0/u0;->J:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    const/16 v0, 0x30

    sget-object v1, Lk0/q;->a:Lk0/q;

    const/16 v2, 0x10

    const/4 v3, 0x3

    sget-object v4, Lv0/n;->a:Lv0/U;

    sget-object v5, Lx4/n;->a:Lx4/n;

    const/4 v6, 0x1

    iget-object v7, p0, Lf0/u0;->J:Ljava/lang/Object;

    const/4 v8, 0x0

    iget v9, p0, Lf0/u0;->I:I

    packed-switch v9, :pswitch_data_0

    check-cast p1, LH0/q;

    check-cast p2, Lv0/r;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    const p3, 0x760d4197

    invoke-virtual {p2, p3}, Lv0/r;->Z(I)V

    sget-object p3, Lh1/n0;->h:Lv0/U0;

    invoke-virtual {p2, p3}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, LD1/c;

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v4, :cond_0

    new-instance v0, LD1/l;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, LD1/l;-><init>(J)V

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    invoke-virtual {p2, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_0
    check-cast v0, Lv0/Y;

    check-cast v7, Lq0/Z;

    invoke-virtual {p2, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v1, :cond_1

    if-ne v2, v4, :cond_2

    :cond_1
    new-instance v2, LG0/c;

    const/16 v1, 0x1c

    invoke-direct {v2, v7, v1, v0}, LG0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {p2, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2
    check-cast v2, LK4/a;

    invoke-virtual {p2, p3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v1, :cond_3

    if-ne v5, v4, :cond_4

    :cond_3
    new-instance v5, Lq0/e0;

    invoke-direct {v5, p3, v0, v8}, Lq0/e0;-><init>(LD1/c;Lv0/Y;I)V

    invoke-virtual {p2, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_4
    check-cast v5, LK4/c;

    sget-object p3, Lq0/J;->a:LR/o;

    new-instance p3, LT/d0;

    invoke-direct {p3, v2, v3, v5}, LT/d0;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {p1, p3}, LH0/a;->b(LH0/q;LK4/f;)LH0/q;

    move-result-object p1

    invoke-virtual {p2, v8}, Lv0/r;->p(Z)V

    return-object p1

    :pswitch_0
    check-cast p1, LO0/u;

    iget-wide v3, p1, LO0/u;->a:J

    check-cast p2, Lv0/r;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p1

    and-int/lit8 p3, p1, 0x11

    if-eq p3, v2, :cond_5

    move v8, v6

    :cond_5
    and-int/2addr p1, v6

    invoke-virtual {p2, p1, v8}, Lv0/r;->R(IZ)Z

    move-result p1

    if-eqz p1, :cond_6

    check-cast v7, Landroid/app/RemoteAction;

    invoke-virtual {v7}, Landroid/app/RemoteAction;->getIcon()Landroid/graphics/drawable/Icon;

    move-result-object p1

    invoke-virtual {v1, p1, p2, v0}, Lk0/q;->b(Landroid/graphics/drawable/Icon;Lv0/r;I)V

    goto :goto_0

    :cond_6
    invoke-virtual {p2}, Lv0/r;->U()V

    :goto_0
    return-object v5

    :pswitch_1
    check-cast p1, LO0/u;

    iget-wide v3, p1, LO0/u;->a:J

    check-cast p2, Lv0/r;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p1

    and-int/lit8 p3, p1, 0x11

    if-eq p3, v2, :cond_7

    move v8, v6

    :cond_7
    and-int/2addr p1, v6

    invoke-virtual {p2, p1, v8}, Lv0/r;->R(IZ)Z

    move-result p1

    if-eqz p1, :cond_8

    check-cast v7, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v7, p2, v0}, Lk0/q;->a(Landroid/graphics/drawable/Drawable;Lv0/r;I)V

    goto :goto_1

    :cond_8
    invoke-virtual {p2}, Lv0/r;->U()V

    :goto_1
    return-object v5

    :pswitch_2
    check-cast p1, LO0/u;

    iget-wide v0, p1, LO0/u;->a:J

    check-cast p2, Lv0/r;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p1

    and-int/lit8 p3, p1, 0x6

    if-nez p3, :cond_a

    invoke-virtual {p2, v0, v1}, Lv0/r;->e(J)Z

    move-result p3

    if-eqz p3, :cond_9

    const/4 p3, 0x4

    goto :goto_2

    :cond_9
    const/4 p3, 0x2

    :goto_2
    or-int/2addr p1, p3

    :cond_a
    and-int/lit8 p3, p1, 0x13

    const/16 v2, 0x12

    if-eq p3, v2, :cond_b

    move v8, v6

    :cond_b
    and-int/lit8 p3, p1, 0x1

    invoke-virtual {p2, p3, v8}, Lv0/r;->R(IZ)Z

    move-result p3

    if-eqz p3, :cond_c

    check-cast v7, Li0/d;

    iget p3, v7, Li0/d;->c:I

    shl-int/2addr p1, v3

    and-int/lit8 p1, p1, 0x70

    invoke-static {p3, v0, v1, p2, p1}, Lk0/l;->b(IJLv0/r;I)V

    goto :goto_3

    :cond_c
    invoke-virtual {p2}, Lv0/r;->U()V

    :goto_3
    return-object v5

    :pswitch_3
    check-cast p1, LH0/q;

    check-cast p2, Lv0/r;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    const p1, 0x5e56a525

    invoke-virtual {p2, p1}, Lv0/r;->Z(I)V

    sget-object p1, Lh1/n0;->h:Lv0/U0;

    invoke-virtual {p2, p1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LD1/c;

    sget-object p3, Lh1/n0;->k:Lv0/U0;

    invoke-virtual {p2, p3}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lv1/m;

    sget-object v0, Lh1/n0;->n:Lv0/U0;

    invoke-virtual {p2, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LD1/m;

    check-cast v7, Lr1/N;

    invoke-virtual {p2, v7}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    invoke-virtual {p2, v2}, Lv0/r;->d(I)Z

    move-result v2

    or-int/2addr v1, v2

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v1, :cond_d

    if-ne v2, v4, :cond_e

    :cond_d
    invoke-static {v7, v0}, Lr1/D;->k(Lr1/N;LD1/m;)Lr1/N;

    move-result-object v2

    invoke-virtual {p2, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_e
    check-cast v2, Lr1/N;

    invoke-virtual {p2, p3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {p2, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    or-int/2addr v1, v3

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v1, :cond_f

    if-ne v3, v4, :cond_13

    :cond_f
    iget-object v1, v2, Lr1/N;->a:Lr1/E;

    iget-object v3, v1, Lr1/E;->f:Lv1/n;

    iget-object v5, v1, Lr1/E;->c:Lv1/y;

    if-nez v5, :cond_10

    sget-object v5, Lv1/y;->M:Lv1/y;

    :cond_10
    iget-object v6, v1, Lr1/E;->d:Lv1/u;

    if-eqz v6, :cond_11

    iget v6, v6, Lv1/u;->a:I

    goto :goto_4

    :cond_11
    move v6, v8

    :goto_4
    iget-object v1, v1, Lr1/E;->e:Lv1/v;

    if-eqz v1, :cond_12

    iget v1, v1, Lv1/v;->a:I

    goto :goto_5

    :cond_12
    const v1, 0xffff

    :goto_5
    move-object v9, p3

    check-cast v9, Lv1/o;

    invoke-virtual {v9, v3, v5, v6, v1}, Lv1/o;->b(Lv1/n;Lv1/y;II)Lv1/L;

    move-result-object v3

    invoke-virtual {p2, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_13
    check-cast v3, Lv0/T0;

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v4, :cond_14

    new-instance v1, Lf0/t0;

    invoke-interface {v3}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v5

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v0, v1, Lf0/t0;->a:LD1/m;

    iput-object p1, v1, Lf0/t0;->b:LD1/c;

    iput-object p3, v1, Lf0/t0;->c:Lv1/m;

    iput-object v7, v1, Lf0/t0;->d:Lr1/N;

    iput-object v5, v1, Lf0/t0;->e:Ljava/lang/Object;

    invoke-static {v7, p1, p3}, Lf0/h0;->b(Lr1/N;LD1/c;Lv1/m;)J

    move-result-wide v5

    iput-wide v5, v1, Lf0/t0;->f:J

    invoke-virtual {p2, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_14
    check-cast v1, Lf0/t0;

    invoke-interface {v3}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v3

    iget-object v5, v1, Lf0/t0;->a:LD1/m;

    if-ne v0, v5, :cond_15

    iget-object v5, v1, Lf0/t0;->b:LD1/c;

    invoke-static {p1, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_15

    iget-object v5, v1, Lf0/t0;->c:Lv1/m;

    invoke-static {p3, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_15

    iget-object v5, v1, Lf0/t0;->d:Lr1/N;

    invoke-static {v2, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_15

    iget-object v5, v1, Lf0/t0;->e:Ljava/lang/Object;

    invoke-static {v3, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_16

    :cond_15
    iput-object v0, v1, Lf0/t0;->a:LD1/m;

    iput-object p1, v1, Lf0/t0;->b:LD1/c;

    iput-object p3, v1, Lf0/t0;->c:Lv1/m;

    iput-object v2, v1, Lf0/t0;->d:Lr1/N;

    iput-object v3, v1, Lf0/t0;->e:Ljava/lang/Object;

    invoke-static {v2, p1, p3}, Lf0/h0;->b(Lr1/N;LD1/c;Lv1/m;)J

    move-result-wide v2

    iput-wide v2, v1, Lf0/t0;->f:J

    :cond_16
    sget-object p1, LH0/n;->a:LH0/n;

    invoke-virtual {p2, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result p3

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-nez p3, :cond_17

    if-ne v0, v4, :cond_18

    :cond_17
    new-instance v0, LL2/r;

    const/4 p3, 0x5

    invoke-direct {v0, p3, v1}, LL2/r;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p2, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_18
    check-cast v0, LK4/f;

    invoke-static {p1, v0}, Landroidx/compose/ui/layout/a;->a(LH0/q;LK4/f;)LH0/q;

    move-result-object p1

    invoke-virtual {p2, v8}, Lv0/r;->p(Z)V

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
