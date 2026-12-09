.class public final synthetic Lk0/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lk0/g;


# direct methods
.method public synthetic constructor <init>(Lk0/g;I)V
    .locals 0

    iput p2, p0, Lk0/a;->I:I

    iput-object p1, p0, Lk0/a;->J:Lk0/g;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    iget v0, p0, Lk0/a;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Lv0/H;

    iget-object p1, p0, Lk0/a;->J:Lk0/g;

    iget-object v0, p1, Lk0/g;->e:LF0/z;

    invoke-virtual {v0}, LF0/z;->e()V

    new-instance v0, LH1/b;

    const/16 v1, 0xf

    invoke-direct {v0, v1, p1}, LH1/b;-><init>(ILjava/lang/Object;)V

    return-object v0

    :pswitch_0
    iget-object p1, p0, Lk0/a;->J:Lk0/g;

    iget-object p1, p1, Lk0/g;->h:Landroid/view/ActionMode;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/ActionMode;->invalidateContentRect()V

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    iget-object p1, p0, Lk0/a;->J:Lk0/g;

    iget-object p1, p1, Lk0/g;->h:Landroid/view/ActionMode;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/view/ActionMode;->invalidate()V

    :cond_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_2
    check-cast p1, LK4/a;

    iget-object v0, p0, Lk0/a;->J:Lk0/g;

    iget-object v1, v0, Lk0/g;->a:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v2

    if-ne v1, v2, :cond_3

    invoke-interface {p1}, LK4/a;->invoke()Ljava/lang/Object;

    goto :goto_1

    :cond_3
    iget-object v0, v0, Lk0/g;->a:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_4

    new-instance v1, LH1/H;

    const/4 v2, 0x2

    invoke-direct {v1, p1, v2}, LH1/H;-><init>(LK4/a;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_4
    :goto_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
