.class public final LH1/o;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LH1/J;


# direct methods
.method public synthetic constructor <init>(LH1/J;I)V
    .locals 0

    iput p2, p0, LH1/o;->I:I

    iput-object p1, p0, LH1/o;->J:LH1/J;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    iget v0, p0, LH1/o;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, LK4/a;

    iget-object v0, p0, LH1/o;->J:LH1/J;

    invoke-virtual {v0}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v2

    if-ne v1, v2, :cond_1

    invoke-interface {p1}, LK4/a;->invoke()Ljava/lang/Object;

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_2

    new-instance v1, LH1/H;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2}, LH1/H;-><init>(LK4/a;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_2
    :goto_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    check-cast p1, LD1/l;

    iget-wide v0, p1, LD1/l;->a:J

    new-instance p1, LD1/l;

    invoke-direct {p1, v0, v1}, LD1/l;-><init>(J)V

    iget-object v0, p0, LH1/o;->J:LH1/J;

    invoke-virtual {v0, p1}, LH1/J;->setPopupContentSize-fhxjrPA(LD1/l;)V

    invoke-virtual {v0}, LH1/J;->m()V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    check-cast p1, Le1/v;

    invoke-interface {p1}, Le1/v;->Z()Le1/v;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v0, p0, LH1/o;->J:LH1/J;

    invoke-virtual {v0, p1}, LH1/J;->l(Le1/v;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
