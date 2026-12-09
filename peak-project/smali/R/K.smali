.class public final LR/K;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv0/G;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    iput p2, p0, LR/K;->a:I

    iput-object p1, p0, LR/K;->b:Ljava/lang/Object;

    iput-object p3, p0, LR/K;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 5

    const/4 v0, 0x0

    iget-object v1, p0, LR/K;->c:Ljava/lang/Object;

    iget-object v2, p0, LR/K;->b:Ljava/lang/Object;

    iget v3, p0, LR/K;->a:I

    packed-switch v3, :pswitch_data_0

    check-cast v2, Lv0/T0;

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lx2/k;

    move-object v3, v1

    check-cast v3, Ly2/i;

    invoke-virtual {v3}, Lx2/M;->b()Lx2/m;

    move-result-object v3

    invoke-virtual {v3, v2}, Lx2/m;->b(Lx2/k;)V

    goto :goto_0

    :cond_0
    return-void

    :pswitch_0
    check-cast v2, Lx2/k;

    iget-object v0, v2, Lx2/k;->P:Landroidx/lifecycle/w;

    check-cast v1, Ly2/m;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/w;->f(Landroidx/lifecycle/t;)V

    return-void

    :pswitch_1
    check-cast v2, Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    check-cast v1, Lh1/O;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    return-void

    :pswitch_2
    check-cast v2, Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    check-cast v1, Lh1/N;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    return-void

    :pswitch_3
    check-cast v2, Lv0/Y;

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LW/k;

    if-eqz v3, :cond_2

    new-instance v4, LW/j;

    invoke-direct {v4, v3}, LW/j;-><init>(LW/k;)V

    check-cast v1, LW/i;

    if-eqz v1, :cond_1

    invoke-virtual {v1, v4}, LW/i;->b(LW/h;)V

    :cond_1
    invoke-interface {v2, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    :cond_2
    return-void

    :pswitch_4
    check-cast v2, Lb0/W;

    iget-object v0, v2, Lb0/W;->K:LO/M;

    invoke-virtual {v0, v1}, LO/M;->k(Ljava/lang/Object;)V

    return-void

    :pswitch_5
    check-cast v2, LY/q0;

    iget v3, v2, LY/q0;->s:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v2, LY/q0;->s:I

    if-nez v3, :cond_3

    sget-object v3, LV1/x;->a:Ljava/lang/reflect/Field;

    check-cast v1, Landroid/view/View;

    invoke-static {v1, v0}, LV1/r;->g(Landroid/view/View;LV1/h;)V

    invoke-static {v1, v0}, LV1/x;->f(Landroid/view/View;LV1/z;)V

    iget-object v0, v2, LY/q0;->t:LY/O;

    invoke-virtual {v1, v0}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    :cond_3
    return-void

    :pswitch_6
    check-cast v2, Ljava/lang/Integer;

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v0

    check-cast v1, Landroid/app/Activity;

    invoke-virtual {v1, v0}, Landroid/app/Activity;->setRequestedOrientation(I)V

    :cond_4
    return-void

    :pswitch_7
    check-cast v2, Landroidx/lifecycle/u;

    invoke-interface {v2}, Landroidx/lifecycle/u;->i()Landroidx/lifecycle/w;

    move-result-object v0

    check-cast v1, LU2/e;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/w;->f(Landroidx/lifecycle/t;)V

    return-void

    :pswitch_8
    check-cast v2, LR/x0;

    iget-object v0, v2, LR/x0;->i:LF0/v;

    check-cast v1, LR/u0;

    invoke-virtual {v0, v1}, LF0/v;->remove(Ljava/lang/Object;)Z

    return-void

    :pswitch_9
    check-cast v2, LR/x0;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v1, LR/r0;

    iget-object v0, v1, LR/r0;->b:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LR/q0;

    if-eqz v0, :cond_5

    iget-object v0, v0, LR/q0;->I:LR/u0;

    iget-object v1, v2, LR/x0;->i:LF0/v;

    invoke-virtual {v1, v0}, LF0/v;->remove(Ljava/lang/Object;)Z

    :cond_5
    return-void

    :pswitch_a
    check-cast v2, LR/x0;

    iget-object v0, v2, LR/x0;->j:LF0/v;

    check-cast v1, LR/x0;

    invoke-virtual {v0, v1}, LF0/v;->remove(Ljava/lang/Object;)Z

    return-void

    :pswitch_b
    check-cast v2, LR/I;

    iget-object v0, v2, LR/I;->a:Lx0/b;

    check-cast v1, LR/F;

    invoke-virtual {v0, v1}, Lx0/b;->k(Ljava/lang/Object;)Z

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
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
