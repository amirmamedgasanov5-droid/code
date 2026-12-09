.class public final LF0/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    iput p2, p0, LF0/a;->I:I

    iput-object p1, p0, LF0/a;->J:Ljava/lang/Object;

    iput-object p3, p0, LF0/a;->K:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    iget v0, p0, LF0/a;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Ljava/lang/Throwable;

    iget-object p1, p0, LF0/a;->J:Ljava/lang/Object;

    check-cast p1, LD/j;

    iget-object v0, p1, LD/j;->c:Ljava/lang/Object;

    iget-object v1, p0, LF0/a;->K:Ljava/lang/Object;

    check-cast v1, LU4/g;

    monitor-enter v0

    :try_start_0
    iget-object p1, p1, LD/j;->d:Ljava/lang/Object;

    check-cast p1, Ljava/util/ArrayList;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit v0

    throw p1

    :pswitch_0
    check-cast p1, LY0/b;

    iget-object p1, p1, LY0/b;->a:Landroid/view/KeyEvent;

    invoke-virtual {p1}, Landroid/view/InputEvent;->getDevice()Landroid/view/InputDevice;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    goto/16 :goto_0

    :cond_0
    const/16 v2, 0x201

    invoke-virtual {v0, v2}, Landroid/view/InputDevice;->supportsSource(I)Z

    move-result v2

    if-nez v2, :cond_1

    goto/16 :goto_0

    :cond_1
    invoke-virtual {v0}, Landroid/view/InputDevice;->isVirtual()Z

    move-result v0

    if-eqz v0, :cond_2

    goto/16 :goto_0

    :cond_2
    invoke-static {p1}, LY0/c;->b(Landroid/view/KeyEvent;)I

    move-result v0

    const/4 v2, 0x2

    invoke-static {v0, v2}, LO3/i4;->a(II)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getSource()I

    move-result v0

    const/16 v2, 0x101

    if-ne v0, v2, :cond_4

    goto :goto_0

    :cond_4
    const/16 v0, 0x13

    invoke-static {v0, p1}, Lf0/O;->i(ILandroid/view/KeyEvent;)Z

    move-result v0

    iget-object v2, p0, LF0/a;->J:Ljava/lang/Object;

    check-cast v2, LM0/j;

    if-eqz v0, :cond_5

    const/4 p1, 0x5

    check-cast v2, LM0/m;

    invoke-virtual {v2, p1}, LM0/m;->f(I)Z

    move-result v1

    goto :goto_0

    :cond_5
    const/16 v0, 0x14

    invoke-static {v0, p1}, Lf0/O;->i(ILandroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_6

    const/4 p1, 0x6

    check-cast v2, LM0/m;

    invoke-virtual {v2, p1}, LM0/m;->f(I)Z

    move-result v1

    goto :goto_0

    :cond_6
    const/16 v0, 0x15

    invoke-static {v0, p1}, Lf0/O;->i(ILandroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 p1, 0x3

    check-cast v2, LM0/m;

    invoke-virtual {v2, p1}, LM0/m;->f(I)Z

    move-result v1

    goto :goto_0

    :cond_7
    const/16 v0, 0x16

    invoke-static {v0, p1}, Lf0/O;->i(ILandroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p1, 0x4

    check-cast v2, LM0/m;

    invoke-virtual {v2, p1}, LM0/m;->f(I)Z

    move-result v1

    goto :goto_0

    :cond_8
    const/16 v0, 0x17

    invoke-static {v0, p1}, Lf0/O;->i(ILandroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_a

    iget-object p1, p0, LF0/a;->K:Ljava/lang/Object;

    check-cast p1, Lf0/T;

    iget-object p1, p1, Lf0/T;->c:Lh1/J0;

    if-eqz p1, :cond_9

    check-cast p1, Lh1/o0;

    invoke-virtual {p1}, Lh1/o0;->b()V

    :cond_9
    const/4 v1, 0x1

    :cond_a
    :goto_0
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_1
    check-cast p1, LY0/b;

    iget-object p1, p1, LY0/b;->a:Landroid/view/KeyEvent;

    iget-object v0, p0, LF0/a;->J:Ljava/lang/Object;

    check-cast v0, Lf0/T;

    invoke-virtual {v0}, Lf0/T;->a()Lf0/G;

    move-result-object v0

    sget-object v1, Lf0/G;->J:Lf0/G;

    if-ne v0, v1, :cond_b

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_b

    invoke-static {p1}, LY0/c;->b(Landroid/view/KeyEvent;)I

    move-result p1

    const/4 v0, 0x1

    invoke-static {p1, v0}, LO3/i4;->a(II)Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, p0, LF0/a;->K:Ljava/lang/Object;

    check-cast p1, Lq0/Z;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lq0/Z;->g(LN0/b;)V

    goto :goto_1

    :cond_b
    const/4 v0, 0x0

    :goto_1
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_2
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    iget-object v0, p0, LF0/a;->K:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    iget-object v0, p0, LF0/a;->J:Ljava/lang/Object;

    check-cast v0, LV2/n;

    invoke-virtual {v0, p1}, LV2/n;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :pswitch_3
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, LF0/a;->K:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    iget-object v1, p0, LF0/a;->J:Ljava/lang/Object;

    check-cast v1, LB4/b;

    invoke-virtual {v1, v0, p1}, LB4/b;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :pswitch_4
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    iget-object v0, p0, LF0/a;->K:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    iget-object v0, p0, LF0/a;->J:Ljava/lang/Object;

    check-cast v0, LV2/n;

    invoke-virtual {v0, p1}, LV2/n;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :pswitch_5
    move-object v3, p1

    check-cast v3, LF0/n;

    sget-object p1, LF0/q;->c:Ljava/lang/Object;

    monitor-enter p1

    :try_start_1
    sget-wide v1, LF0/q;->e:J

    const/4 v0, 0x1

    int-to-long v4, v0

    add-long/2addr v4, v1

    sput-wide v4, LF0/q;->e:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    monitor-exit p1

    iget-object p1, p0, LF0/a;->J:Ljava/lang/Object;

    move-object v4, p1

    check-cast v4, LK4/c;

    iget-object p1, p0, LF0/a;->K:Ljava/lang/Object;

    move-object v5, p1

    check-cast v5, LK4/c;

    new-instance p1, LF0/d;

    move-object v0, p1

    invoke-direct/range {v0 .. v5}, LF0/d;-><init>(JLF0/n;LK4/c;LK4/c;)V

    return-object p1

    :catchall_1
    move-exception v0

    monitor-exit p1

    throw v0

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
