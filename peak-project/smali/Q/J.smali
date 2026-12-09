.class public final LQ/J;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LK4/c;


# direct methods
.method public synthetic constructor <init>(ILK4/c;)V
    .locals 0

    iput p1, p0, LQ/J;->I:I

    iput-object p2, p0, LQ/J;->J:LK4/c;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    const/4 v0, 0x0

    const/16 v1, 0x20

    const-wide v2, 0xffffffffL

    iget-object v4, p0, LQ/J;->J:LK4/c;

    iget v5, p0, LQ/J;->I:I

    packed-switch v5, :pswitch_data_0

    check-cast p1, LQ/q;

    invoke-virtual {p1}, LQ/q;->b()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lx2/k;

    iget-object v0, v0, Lx2/k;->J:Lx2/w;

    const-string v1, "null cannot be cast to non-null type androidx.navigation.compose.ComposeNavigator.Destination"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ly2/h;

    sget v1, Lx2/w;->Q:I

    invoke-static {v0}, Lx2/g;->b(Lx2/w;)LR4/g;

    move-result-object v0

    invoke-interface {v0}, LR4/g;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lx2/w;

    instance-of v3, v1, Ly2/h;

    if-eqz v3, :cond_2

    check-cast v1, Ly2/h;

    iget-object v1, v1, Ly2/h;->W:LK4/c;

    if-eqz v1, :cond_1

    invoke-interface {v1, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LQ/Z;

    goto :goto_1

    :cond_1
    :goto_0
    move-object v1, v2

    goto :goto_1

    :cond_2
    instance-of v3, v1, Ly2/f;

    if-eqz v3, :cond_1

    check-cast v1, Ly2/f;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_0

    :goto_1
    if-eqz v1, :cond_0

    goto :goto_2

    :cond_3
    move-object v1, v2

    :goto_2
    if-nez v1, :cond_4

    if-eqz v4, :cond_5

    invoke-interface {v4, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v2, p1

    check-cast v2, LQ/Z;

    goto :goto_3

    :cond_4
    move-object v2, v1

    :cond_5
    :goto_3
    return-object v2

    :pswitch_0
    check-cast p1, LD1/l;

    iget-wide v5, p1, LD1/l;->a:J

    and-long/2addr v5, v2

    long-to-int p1, v5

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v4, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    int-to-long v4, v0

    shl-long v0, v4, v1

    int-to-long v4, p1

    and-long/2addr v2, v4

    or-long/2addr v0, v2

    new-instance p1, LD1/j;

    invoke-direct {p1, v0, v1}, LD1/j;-><init>(J)V

    return-object p1

    :pswitch_1
    check-cast p1, LD1/l;

    iget-wide v5, p1, LD1/l;->a:J

    shr-long/2addr v5, v1

    long-to-int p1, v5

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v4, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    int-to-long v4, p1

    shl-long/2addr v4, v1

    int-to-long v0, v0

    and-long/2addr v0, v2

    or-long/2addr v0, v4

    new-instance p1, LD1/j;

    invoke-direct {p1, v0, v1}, LD1/j;-><init>(J)V

    return-object p1

    :pswitch_2
    check-cast p1, LD1/l;

    iget-wide v5, p1, LD1/l;->a:J

    and-long/2addr v5, v2

    long-to-int p1, v5

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v4, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    int-to-long v4, v0

    shl-long v0, v4, v1

    int-to-long v4, p1

    and-long/2addr v2, v4

    or-long/2addr v0, v2

    new-instance p1, LD1/j;

    invoke-direct {p1, v0, v1}, LD1/j;-><init>(J)V

    return-object p1

    :pswitch_3
    check-cast p1, LD1/l;

    iget-wide v5, p1, LD1/l;->a:J

    shr-long/2addr v5, v1

    long-to-int p1, v5

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v4, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    int-to-long v4, p1

    shl-long/2addr v4, v1

    int-to-long v0, v0

    and-long/2addr v0, v2

    or-long/2addr v0, v4

    new-instance p1, LD1/j;

    invoke-direct {p1, v0, v1}, LD1/j;-><init>(J)V

    return-object p1

    :pswitch_4
    check-cast p1, LD1/l;

    iget-wide v5, p1, LD1/l;->a:J

    shr-long v7, v5, v1

    long-to-int p1, v7

    and-long/2addr v5, v2

    long-to-int v0, v5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v4, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    int-to-long v4, p1

    shl-long/2addr v4, v1

    int-to-long v0, v0

    and-long/2addr v0, v2

    or-long/2addr v0, v4

    new-instance p1, LD1/l;

    invoke-direct {p1, v0, v1}, LD1/l;-><init>(J)V

    return-object p1

    :pswitch_5
    check-cast p1, LD1/l;

    iget-wide v5, p1, LD1/l;->a:J

    shr-long v7, v5, v1

    long-to-int p1, v7

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v4, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    and-long v4, v5, v2

    long-to-int v0, v4

    int-to-long v4, p1

    shl-long/2addr v4, v1

    int-to-long v0, v0

    and-long/2addr v0, v2

    or-long/2addr v0, v4

    new-instance p1, LD1/l;

    invoke-direct {p1, v0, v1}, LD1/l;-><init>(J)V

    return-object p1

    :pswitch_6
    check-cast p1, LD1/l;

    iget-wide v5, p1, LD1/l;->a:J

    shr-long v7, v5, v1

    long-to-int p1, v7

    and-long/2addr v5, v2

    long-to-int v0, v5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v4, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    int-to-long v4, p1

    shl-long/2addr v4, v1

    int-to-long v0, v0

    and-long/2addr v0, v2

    or-long/2addr v0, v4

    new-instance p1, LD1/l;

    invoke-direct {p1, v0, v1}, LD1/l;-><init>(J)V

    return-object p1

    :pswitch_7
    check-cast p1, LD1/l;

    iget-wide v5, p1, LD1/l;->a:J

    shr-long v7, v5, v1

    long-to-int p1, v7

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v4, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    and-long v4, v5, v2

    long-to-int v0, v4

    int-to-long v4, p1

    shl-long/2addr v4, v1

    int-to-long v0, v0

    and-long/2addr v0, v2

    or-long/2addr v0, v4

    new-instance p1, LD1/l;

    invoke-direct {p1, v0, v1}, LD1/l;-><init>(J)V

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
