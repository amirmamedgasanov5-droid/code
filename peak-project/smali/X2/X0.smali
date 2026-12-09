.class public final LX2/X0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    iput p2, p0, LX2/X0;->I:I

    iput-object p1, p0, LX2/X0;->J:Ljava/lang/Object;

    iput-object p3, p0, LX2/X0;->K:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 7

    sget-object v0, Lx4/n;->a:Lx4/n;

    iget-object v1, p0, LX2/X0;->J:Ljava/lang/Object;

    iget-object v2, p0, LX2/X0;->K:Ljava/lang/Object;

    iget v3, p0, LX2/X0;->I:I

    packed-switch v3, :pswitch_data_0

    check-cast v2, LY2/b;

    iget-object v2, v2, LY2/b;->a:Ljava/lang/String;

    check-cast v1, LK4/c;

    invoke-interface {v1, v2}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    :pswitch_0
    sget v3, LX2/u1;->b:I

    check-cast v2, Lv0/Y;

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    check-cast v1, Ljava/lang/String;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v1, 0x0

    :cond_0
    invoke-interface {v2, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    return-object v0

    :pswitch_1
    check-cast v2, LY2/g;

    iget-wide v2, v2, LY2/g;->a:J

    check-cast v1, LY2/i;

    invoke-virtual {v1}, LY2/i;->c()Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_1

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_0

    :cond_1
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, LY2/g;

    iget-wide v5, v5, LY2/g;->a:J

    cmp-long v5, v5, v2

    if-nez v5, :cond_2

    invoke-virtual {v1, v2, v3}, LY2/i;->g(J)V

    invoke-virtual {v1}, LY2/i;->e()V

    :cond_3
    :goto_0
    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
