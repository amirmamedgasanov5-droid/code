.class public final Ly2/B;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:Ljava/lang/Object;

.field public final synthetic L:Ljava/lang/Object;

.field public final synthetic M:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    iput p5, p0, Ly2/B;->I:I

    iput-object p1, p0, Ly2/B;->J:Ljava/lang/Object;

    iput-object p2, p0, Ly2/B;->K:Ljava/lang/Object;

    iput-object p3, p0, Ly2/B;->L:Ljava/lang/Object;

    iput-object p4, p0, Ly2/B;->M:Ljava/lang/Object;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    const/4 v0, 0x0

    const-string v1, "null cannot be cast to non-null type androidx.navigation.compose.ComposeNavigator.Destination"

    iget-object v2, p0, Ly2/B;->K:Ljava/lang/Object;

    iget-object v3, p0, Ly2/B;->M:Ljava/lang/Object;

    iget-object v4, p0, Ly2/B;->L:Ljava/lang/Object;

    iget-object v5, p0, Ly2/B;->J:Ljava/lang/Object;

    iget v6, p0, Ly2/B;->I:I

    packed-switch v6, :pswitch_data_0

    check-cast p1, Lx2/k;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Lkotlin/jvm/internal/q;

    const/4 v0, 0x1

    iput-boolean v0, v5, Lkotlin/jvm/internal/q;->I:Z

    sget-object v0, Ly4/s;->I:Ly4/s;

    check-cast v4, Lx2/w;

    check-cast v3, Landroid/os/Bundle;

    check-cast v2, Lx2/C;

    invoke-virtual {v2, v4, v3, p1, v0}, Lx2/C;->a(Lx2/w;Landroid/os/Bundle;Lx2/k;Ljava/util/List;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    check-cast p1, LQ/q;

    invoke-virtual {p1}, LQ/q;->a()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lx2/k;

    iget-object v6, v6, Lx2/k;->J:Lx2/w;

    invoke-static {v6, v1}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Ly2/h;

    check-cast v5, Ly2/i;

    iget-object v1, v5, Ly2/i;->c:Lv0/g0;

    invoke-virtual {v1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_5

    check-cast v3, Lv0/Y;

    invoke-static {v3}, LP3/r5;->c(Lv0/Y;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    :cond_0
    sget v1, Lx2/w;->Q:I

    invoke-static {v6}, Lx2/g;->b(Lx2/w;)LR4/g;

    move-result-object v1

    invoke-interface {v1}, LR4/g;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lx2/w;

    instance-of v3, v2, Ly2/h;

    if-eqz v3, :cond_3

    check-cast v2, Ly2/h;

    iget-object v2, v2, Ly2/h;->T:LK4/c;

    if-eqz v2, :cond_2

    invoke-interface {v2, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LQ/Q;

    goto :goto_1

    :cond_2
    :goto_0
    move-object v2, v0

    goto :goto_1

    :cond_3
    instance-of v3, v2, Ly2/f;

    if-eqz v3, :cond_2

    check-cast v2, Ly2/f;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_0

    :goto_1
    if-eqz v2, :cond_1

    move-object v0, v2

    :cond_4
    if-nez v0, :cond_a

    check-cast v4, LK4/c;

    invoke-interface {v4, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v0, p1

    check-cast v0, LQ/Q;

    goto :goto_5

    :cond_5
    :goto_2
    sget v1, Lx2/w;->Q:I

    invoke-static {v6}, Lx2/g;->b(Lx2/w;)LR4/g;

    move-result-object v1

    invoke-interface {v1}, LR4/g;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lx2/w;

    instance-of v4, v3, Ly2/h;

    if-eqz v4, :cond_8

    check-cast v3, Ly2/h;

    iget-object v3, v3, Ly2/h;->V:LK4/c;

    if-eqz v3, :cond_7

    invoke-interface {v3, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LQ/Q;

    goto :goto_4

    :cond_7
    :goto_3
    move-object v3, v0

    goto :goto_4

    :cond_8
    instance-of v4, v3, Ly2/f;

    if-eqz v4, :cond_7

    check-cast v3, Ly2/f;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_3

    :goto_4
    if-eqz v3, :cond_6

    move-object v0, v3

    :cond_9
    if-nez v0, :cond_a

    check-cast v2, LK4/c;

    invoke-interface {v2, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v0, p1

    check-cast v0, LQ/Q;

    :cond_a
    :goto_5
    return-object v0

    :pswitch_1
    check-cast p1, LQ/q;

    invoke-virtual {p1}, LQ/q;->b()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lx2/k;

    iget-object v6, v6, Lx2/k;->J:Lx2/w;

    invoke-static {v6, v1}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Ly2/h;

    check-cast v5, Ly2/i;

    iget-object v1, v5, Ly2/i;->c:Lv0/g0;

    invoke-virtual {v1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_10

    check-cast v3, Lv0/Y;

    invoke-static {v3}, LP3/r5;->c(Lv0/Y;)Z

    move-result v1

    if-eqz v1, :cond_b

    goto :goto_8

    :cond_b
    sget v1, Lx2/w;->Q:I

    invoke-static {v6}, Lx2/g;->b(Lx2/w;)LR4/g;

    move-result-object v1

    invoke-interface {v1}, LR4/g;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lx2/w;

    instance-of v3, v2, Ly2/h;

    if-eqz v3, :cond_e

    check-cast v2, Ly2/h;

    iget-object v2, v2, Ly2/h;->S:LK4/c;

    if-eqz v2, :cond_d

    invoke-interface {v2, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LQ/P;

    goto :goto_7

    :cond_d
    :goto_6
    move-object v2, v0

    goto :goto_7

    :cond_e
    instance-of v3, v2, Ly2/f;

    if-eqz v3, :cond_d

    check-cast v2, Ly2/f;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_6

    :goto_7
    if-eqz v2, :cond_c

    move-object v0, v2

    :cond_f
    if-nez v0, :cond_15

    check-cast v4, LK4/c;

    invoke-interface {v4, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v0, p1

    check-cast v0, LQ/P;

    goto :goto_b

    :cond_10
    :goto_8
    sget v1, Lx2/w;->Q:I

    invoke-static {v6}, Lx2/g;->b(Lx2/w;)LR4/g;

    move-result-object v1

    invoke-interface {v1}, LR4/g;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_14

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lx2/w;

    instance-of v4, v3, Ly2/h;

    if-eqz v4, :cond_13

    check-cast v3, Ly2/h;

    iget-object v3, v3, Ly2/h;->U:LK4/c;

    if-eqz v3, :cond_12

    invoke-interface {v3, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LQ/P;

    goto :goto_a

    :cond_12
    :goto_9
    move-object v3, v0

    goto :goto_a

    :cond_13
    instance-of v4, v3, Ly2/f;

    if-eqz v4, :cond_12

    check-cast v3, Ly2/f;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_9

    :goto_a
    if-eqz v3, :cond_11

    move-object v0, v3

    :cond_14
    if-nez v0, :cond_15

    check-cast v2, LK4/c;

    invoke-interface {v2, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v0, p1

    check-cast v0, LQ/P;

    :cond_15
    :goto_b
    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
