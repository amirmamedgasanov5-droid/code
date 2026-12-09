.class public final synthetic LV2/j0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:F


# direct methods
.method public synthetic constructor <init>(IF)V
    .locals 0

    iput p1, p0, LV2/j0;->I:I

    iput p2, p0, LV2/j0;->J:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    iget v0, p0, LV2/j0;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    check-cast p2, Lv0/r;

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    and-int/lit8 v0, p3, 0x6

    if-nez v0, :cond_1

    invoke-virtual {p2, p1}, Lv0/r;->g(Z)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr p3, v0

    :cond_1
    and-int/lit8 v0, p3, 0x13

    const/16 v1, 0x12

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eq v0, v1, :cond_2

    move v0, v2

    goto :goto_1

    :cond_2
    move v0, v3

    :goto_1
    and-int/2addr p3, v2

    invoke-virtual {p2, p3, v0}, Lv0/r;->R(IZ)Z

    move-result p3

    if-eqz p3, :cond_c

    sget-object p3, LH0/n;->a:LH0/n;

    const/16 v0, 0xc8

    int-to-float v0, v0

    const/16 v1, 0x28

    int-to-float v1, v1

    invoke-static {p3, v0, v1}, Landroidx/compose/foundation/layout/c;->m(LH0/q;FF)LH0/q;

    move-result-object v0

    sget-object v1, LH0/c;->M:LH0/h;

    invoke-static {v1, v3}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v1

    iget-wide v4, p2, Lv0/r;->T:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v4

    invoke-virtual {p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v5

    invoke-static {v0, p2}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v0

    sget-object v6, Lg1/k;->f:Lg1/j;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lg1/j;->b:Lg1/i;

    invoke-virtual {p2}, Lv0/r;->d0()V

    iget-boolean v7, p2, Lv0/r;->S:Z

    if-eqz v7, :cond_3

    invoke-virtual {p2, v6}, Lv0/r;->k(LK4/a;)V

    goto :goto_2

    :cond_3
    invoke-virtual {p2}, Lv0/r;->n0()V

    :goto_2
    sget-object v7, Lg1/j;->f:Lg1/h;

    invoke-static {v7, v1, p2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, Lg1/j;->e:Lg1/h;

    invoke-static {v1, v5, p2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v5, Lg1/j;->g:Lg1/h;

    iget-boolean v8, p2, Lv0/r;->S:Z

    if-nez v8, :cond_4

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v8, v9}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_5

    :cond_4
    invoke-static {v4, p2, v4, v5}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_5
    sget-object v4, Lg1/j;->d:Lg1/h;

    invoke-static {v4, v0, p2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    if-eqz p1, :cond_8

    const p1, 0x2c267805

    invoke-virtual {p2, p1}, Lv0/r;->Z(I)V

    iget p1, p0, LV2/j0;->J:F

    invoke-virtual {p2, p1}, Lv0/r;->c(F)Z

    move-result p3

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-nez p3, :cond_6

    sget-object p3, Lv0/n;->a:Lv0/U;

    if-ne v0, p3, :cond_7

    :cond_6
    new-instance v0, LX2/v1;

    invoke-direct {v0, p1}, LX2/v1;-><init>(F)V

    invoke-virtual {p2, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_7
    check-cast v0, LK4/a;

    invoke-static {v0, p2, v3}, LX2/r1;->b(LK4/a;Lv0/r;I)V

    invoke-virtual {p2, v3}, Lv0/r;->p(Z)V

    goto :goto_4

    :cond_8
    const p1, 0x2c27a854

    invoke-virtual {p2, p1}, Lv0/r;->Z(I)V

    sget-object p1, LY/i;->a:LY/b;

    sget-object v0, LH0/c;->R:LH0/g;

    invoke-static {p1, v0, p2, v3}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object p1

    iget-wide v8, p2, Lv0/r;->T:J

    invoke-static {v8, v9}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    invoke-virtual {p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v8

    invoke-static {p3, p2}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object p3

    invoke-virtual {p2}, Lv0/r;->d0()V

    iget-boolean v9, p2, Lv0/r;->S:Z

    if-eqz v9, :cond_9

    invoke-virtual {p2, v6}, Lv0/r;->k(LK4/a;)V

    goto :goto_3

    :cond_9
    invoke-virtual {p2}, Lv0/r;->n0()V

    :goto_3
    invoke-static {v7, p1, p2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v1, v8, p2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean p1, p2, Lv0/r;->S:Z

    if-nez p1, :cond_a

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p1, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b

    :cond_a
    invoke-static {v0, p2, v0, v5}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_b
    invoke-static {v4, p3, p2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const-string p1, "0.44"

    const/16 p3, 0x36

    invoke-static {p1, v2, p2, p3}, LX2/r1;->e(Ljava/lang/String;ZLv0/r;I)V

    const-string p1, "0.12"

    invoke-static {p1, v3, p2, p3}, LX2/r1;->e(Ljava/lang/String;ZLv0/r;I)V

    invoke-virtual {p2, v2}, Lv0/r;->p(Z)V

    invoke-virtual {p2, v3}, Lv0/r;->p(Z)V

    :goto_4
    invoke-virtual {p2, v2}, Lv0/r;->p(Z)V

    goto :goto_5

    :cond_c
    invoke-virtual {p2}, Lv0/r;->U()V

    :goto_5
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    check-cast p1, Le1/N;

    check-cast p2, Le1/K;

    check-cast p3, LD1/a;

    const-string v0, "$this$layout"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "measurable"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-wide v0, p3, LD1/a;->a:J

    invoke-interface {p2, v0, v1}, Le1/K;->q(J)Le1/X;

    move-result-object p2

    sget-object p3, Le1/c;->a:Le1/l;

    invoke-virtual {p2, p3}, Le1/X;->A0(Le1/l;)I

    move-result p3

    invoke-interface {p1}, LD1/c;->j()F

    move-result v0

    iget v1, p0, LV2/j0;->J:F

    mul-float/2addr v0, v1

    invoke-static {v0}, LM4/a;->f(F)I

    move-result v0

    sub-int/2addr v0, p3

    iget p3, p2, Le1/X;->I:I

    iget v1, p2, Le1/X;->J:I

    add-int/2addr v1, v0

    new-instance v2, LF0/t;

    const/4 v3, 0x1

    invoke-direct {v2, v0, v3, p2}, LF0/t;-><init>(IILjava/lang/Object;)V

    sget-object p2, Ly4/t;->I:Ly4/t;

    invoke-interface {p1, p3, v1, p2, v2}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
