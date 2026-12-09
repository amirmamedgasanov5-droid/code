.class public final Lh1/r;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lh1/v;


# direct methods
.method public synthetic constructor <init>(Lh1/v;I)V
    .locals 0

    iput p2, p0, Lh1/r;->I:I

    iput-object p1, p0, Lh1/r;->J:Lh1/v;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    iget v0, p0, Lh1/r;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, LU4/w;

    new-instance v0, Lh1/S;

    iget-object v1, p0, Lh1/r;->J:Lh1/v;

    invoke-virtual {v1}, Lh1/v;->getTextInputService()Lw1/v;

    move-result-object v2

    invoke-direct {v0, v1, v2, p1}, Lh1/S;-><init>(Landroid/view/View;Lw1/v;LU4/w;)V

    return-object v0

    :pswitch_0
    check-cast p1, LK4/a;

    iget-object v0, p0, Lh1/r;->J:Lh1/v;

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

    const/4 v2, 0x1

    invoke-direct {v1, p1, v2}, LH1/H;-><init>(LK4/a;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_2
    :goto_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    check-cast p1, LY0/b;

    iget-object p1, p1, LY0/b;->a:Landroid/view/KeyEvent;

    invoke-static {p1}, LY0/c;->a(Landroid/view/KeyEvent;)J

    move-result-wide v0

    sget-wide v2, LY0/a;->b:J

    invoke-static {v0, v1, v2, v3}, LY0/a;->a(JJ)Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v2, :cond_3

    new-instance v0, LM0/d;

    invoke-direct {v0, v4}, LM0/d;-><init>(I)V

    goto/16 :goto_7

    :cond_3
    sget-wide v6, LY0/a;->c:J

    invoke-static {v0, v1, v6, v7}, LY0/a;->a(JJ)Z

    move-result v2

    if-eqz v2, :cond_4

    new-instance v0, LM0/d;

    invoke-direct {v0, v5}, LM0/d;-><init>(I)V

    goto/16 :goto_7

    :cond_4
    sget-wide v6, LY0/a;->i:J

    invoke-static {v0, v1, v6, v7}, LY0/a;->a(JJ)Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-virtual {p1}, Landroid/view/KeyEvent;->isShiftPressed()Z

    move-result v0

    if-eqz v0, :cond_5

    move v0, v4

    goto :goto_2

    :cond_5
    move v0, v5

    :goto_2
    new-instance v1, LM0/d;

    invoke-direct {v1, v0}, LM0/d;-><init>(I)V

    move-object v0, v1

    goto/16 :goto_7

    :cond_6
    sget-wide v6, LY0/a;->g:J

    invoke-static {v0, v1, v6, v7}, LY0/a;->a(JJ)Z

    move-result v2

    if-eqz v2, :cond_7

    new-instance v0, LM0/d;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, LM0/d;-><init>(I)V

    goto/16 :goto_7

    :cond_7
    sget-wide v6, LY0/a;->f:J

    invoke-static {v0, v1, v6, v7}, LY0/a;->a(JJ)Z

    move-result v2

    if-eqz v2, :cond_8

    new-instance v0, LM0/d;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, LM0/d;-><init>(I)V

    goto/16 :goto_7

    :cond_8
    sget-wide v6, LY0/a;->d:J

    invoke-static {v0, v1, v6, v7}, LY0/a;->a(JJ)Z

    move-result v2

    if-nez v2, :cond_10

    sget-wide v6, LY0/a;->m:J

    invoke-static {v0, v1, v6, v7}, LY0/a;->a(JJ)Z

    move-result v2

    if-eqz v2, :cond_9

    goto :goto_6

    :cond_9
    sget-wide v6, LY0/a;->e:J

    invoke-static {v0, v1, v6, v7}, LY0/a;->a(JJ)Z

    move-result v2

    if-nez v2, :cond_f

    sget-wide v6, LY0/a;->n:J

    invoke-static {v0, v1, v6, v7}, LY0/a;->a(JJ)Z

    move-result v2

    if-eqz v2, :cond_a

    goto :goto_5

    :cond_a
    sget-wide v6, LY0/a;->h:J

    invoke-static {v0, v1, v6, v7}, LY0/a;->a(JJ)Z

    move-result v2

    if-nez v2, :cond_e

    sget-wide v6, LY0/a;->k:J

    invoke-static {v0, v1, v6, v7}, LY0/a;->a(JJ)Z

    move-result v2

    if-nez v2, :cond_e

    sget-wide v6, LY0/a;->o:J

    invoke-static {v0, v1, v6, v7}, LY0/a;->a(JJ)Z

    move-result v2

    if-eqz v2, :cond_b

    goto :goto_4

    :cond_b
    sget-wide v6, LY0/a;->a:J

    invoke-static {v0, v1, v6, v7}, LY0/a;->a(JJ)Z

    move-result v2

    if-nez v2, :cond_d

    sget-wide v6, LY0/a;->l:J

    invoke-static {v0, v1, v6, v7}, LY0/a;->a(JJ)Z

    move-result v0

    if-eqz v0, :cond_c

    goto :goto_3

    :cond_c
    move-object v0, v3

    goto :goto_7

    :cond_d
    :goto_3
    new-instance v0, LM0/d;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, LM0/d;-><init>(I)V

    goto :goto_7

    :cond_e
    :goto_4
    new-instance v0, LM0/d;

    const/4 v1, 0x7

    invoke-direct {v0, v1}, LM0/d;-><init>(I)V

    goto :goto_7

    :cond_f
    :goto_5
    new-instance v0, LM0/d;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, LM0/d;-><init>(I)V

    goto :goto_7

    :cond_10
    :goto_6
    new-instance v0, LM0/d;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, LM0/d;-><init>(I)V

    :goto_7
    if-eqz v0, :cond_20

    invoke-static {p1}, LY0/c;->b(Landroid/view/KeyEvent;)I

    move-result p1

    invoke-static {p1, v4}, LO3/i4;->a(II)Z

    move-result p1

    if-nez p1, :cond_11

    goto/16 :goto_e

    :cond_11
    iget p1, v0, LM0/d;->a:I

    invoke-static {p1}, LM0/f;->D(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lh1/r;->J:Lh1/v;

    invoke-virtual {v2}, Lh1/v;->getEmbeddedViewFocusRect()LN0/c;

    move-result-object v4

    invoke-virtual {v2}, Lh1/v;->getFocusOwner()LM0/j;

    move-result-object v6

    new-instance v7, Lh1/q;

    const/4 v8, 0x1

    invoke-direct {v7, v0, v8}, Lh1/q;-><init>(LM0/d;I)V

    check-cast v6, LM0/m;

    invoke-virtual {v6, p1, v4, v7}, LM0/m;->e(ILN0/c;LK4/c;)Ljava/lang/Boolean;

    move-result-object v6

    if-eqz v6, :cond_12

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    goto :goto_8

    :cond_12
    move v6, v5

    :goto_8
    if-eqz v6, :cond_13

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto/16 :goto_f

    :cond_13
    invoke-static {p1}, LM0/f;->o(I)Z

    move-result v6

    if-nez v6, :cond_14

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    goto/16 :goto_f

    :cond_14
    if-eqz v1, :cond_1d

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v6

    sget-object v7, Lh1/s0;->f:LA/g;

    invoke-virtual {v7}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v7

    invoke-static {v7}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    check-cast v7, Lh1/s0;

    move-object v8, v2

    :cond_15
    :goto_9
    const-string v9, "null cannot be cast to non-null type android.view.ViewGroup"

    if-eqz v8, :cond_18

    invoke-virtual {v2}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v10

    invoke-static {v10, v9}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v10, Landroid/view/ViewGroup;

    invoke-virtual {v7, v6, v8, v10}, Lh1/s0;->b(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v8

    if-eqz v8, :cond_15

    invoke-virtual {v8, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_16

    goto :goto_b

    :cond_16
    invoke-virtual {v8}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v10

    :goto_a
    if-eqz v10, :cond_19

    if-ne v10, v2, :cond_17

    goto :goto_9

    :cond_17
    invoke-interface {v10}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v10

    goto :goto_a

    :cond_18
    move-object v8, v3

    :cond_19
    :goto_b
    invoke-static {v8, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1a

    goto :goto_c

    :cond_1a
    move-object v8, v3

    :goto_c
    if-eqz v8, :cond_1d

    if-eqz v4, :cond_1b

    invoke-static {v4}, LO0/q;->G(LN0/c;)Landroid/graphics/Rect;

    move-result-object v4

    goto :goto_d

    :cond_1b
    move-object v4, v3

    :goto_d
    if-eqz v4, :cond_1c

    invoke-virtual {v2}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v6

    invoke-static {v6, v9}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Landroid/view/ViewGroup;

    invoke-virtual {v6, v2, v4}, Landroid/view/ViewGroup;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V

    invoke-virtual {v6, v8, v4}, Landroid/view/ViewGroup;->offsetRectIntoDescendantCoords(Landroid/view/View;Landroid/graphics/Rect;)V

    invoke-static {v8, v1, v4}, LM0/f;->z(Landroid/view/View;Ljava/lang/Integer;Landroid/graphics/Rect;)Z

    move-result v1

    if-eqz v1, :cond_1d

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_f

    :cond_1c
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Invalid rect"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1d
    invoke-virtual {v2}, Lh1/v;->getFocusOwner()LM0/j;

    move-result-object v1

    check-cast v1, LM0/m;

    const/4 v4, 0x0

    invoke-virtual {v1, p1, v4, v4}, LM0/m;->b(IZZ)Z

    move-result v1

    if-nez v1, :cond_1e

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_f

    :cond_1e
    invoke-virtual {v2}, Lh1/v;->getFocusOwner()LM0/j;

    move-result-object v1

    new-instance v2, Lh1/q;

    const/4 v4, 0x0

    invoke-direct {v2, v0, v4}, Lh1/q;-><init>(LM0/d;I)V

    check-cast v1, LM0/m;

    invoke-virtual {v1, p1, v3, v2}, LM0/m;->e(ILN0/c;LK4/c;)Ljava/lang/Boolean;

    move-result-object p1

    if-eqz p1, :cond_1f

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    :cond_1f
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    goto :goto_f

    :cond_20
    :goto_e
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :goto_f
    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
