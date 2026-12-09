.class public final synthetic Lw1/w;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lw1/w;->I:I

    iput-object p2, p0, Lw1/w;->J:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 12

    iget v0, p0, Lw1/w;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Lw1/w;->J:Ljava/lang/Object;

    check-cast v0, LC/l;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, LC/l;->cancel(Z)Z

    return-void

    :pswitch_0
    iget-object v0, p0, Lw1/w;->J:Ljava/lang/Object;

    check-cast v0, Lq/p;

    iget-object v1, v0, Lq/p;->I:Ljava/lang/Object;

    check-cast v1, Lq/t;

    iget v1, v1, Lq/t;->h0:I

    const/4 v2, 0x4

    if-ne v1, v2, :cond_0

    iget-object v0, v0, Lq/p;->I:Ljava/lang/Object;

    check-cast v0, Lq/t;

    invoke-virtual {v0}, Lq/t;->z()V

    :cond_0
    return-void

    :pswitch_1
    iget-object v0, p0, Lw1/w;->J:Ljava/lang/Object;

    check-cast v0, Lq/o;

    iget-object v1, v0, Lq/o;->c:Lq/t;

    iget v1, v1, Lq/t;->h0:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    iget-object v0, v0, Lq/o;->c:Lq/t;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lq/t;->I(Z)V

    :cond_1
    return-void

    :pswitch_2
    iget-object v0, p0, Lw1/w;->J:Ljava/lang/Object;

    check-cast v0, Lx/J;

    invoke-virtual {v0}, Lx/X;->l()V

    return-void

    :pswitch_3
    iget-object v0, p0, Lw1/w;->J:Ljava/lang/Object;

    check-cast v0, Lw1/y;

    const/4 v1, 0x0

    iput-object v1, v0, Lw1/y;->n:Lw1/w;

    iget-object v2, v0, Lw1/y;->a:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->isFocused()Z

    move-result v3

    const/4 v4, 0x1

    iget-object v5, v0, Lw1/y;->m:Lx0/b;

    if-nez v3, :cond_2

    invoke-virtual {v2}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->findFocus()Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/view/View;->onCheckIsTextEditor()Z

    move-result v2

    if-ne v2, v4, :cond_2

    invoke-virtual {v5}, Lx0/b;->h()V

    goto/16 :goto_6

    :cond_2
    iget-object v2, v5, Lx0/b;->I:[Ljava/lang/Object;

    iget v3, v5, Lx0/b;->K:I

    const/4 v6, 0x0

    move-object v7, v1

    move v8, v6

    :goto_0
    if-ge v8, v3, :cond_9

    aget-object v9, v2, v8

    check-cast v9, Lw1/x;

    invoke-virtual {v9}, Ljava/lang/Enum;->ordinal()I

    move-result v10

    if-eqz v10, :cond_7

    if-eq v10, v4, :cond_6

    const/4 v11, 0x2

    if-eq v10, v11, :cond_4

    const/4 v11, 0x3

    if-ne v10, v11, :cond_3

    goto :goto_1

    :cond_3
    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :cond_4
    :goto_1
    sget-object v10, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v1, v10}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_8

    sget-object v7, Lw1/x;->K:Lw1/x;

    if-ne v9, v7, :cond_5

    move v7, v4

    goto :goto_2

    :cond_5
    move v7, v6

    :goto_2
    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    goto :goto_4

    :cond_6
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :goto_3
    move-object v7, v1

    goto :goto_4

    :cond_7
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_3

    :cond_8
    :goto_4
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_9
    invoke-virtual {v5}, Lx0/b;->h()V

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    iget-object v0, v0, Lw1/y;->b:LB/d;

    if-eqz v2, :cond_a

    iget-object v2, v0, LB/d;->K:Ljava/lang/Object;

    invoke-interface {v2}, Lx4/d;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/inputmethod/InputMethodManager;

    iget-object v3, v0, LB/d;->J:Ljava/lang/Object;

    check-cast v3, Landroid/view/View;

    invoke-virtual {v2, v3}, Landroid/view/inputmethod/InputMethodManager;->restartInput(Landroid/view/View;)V

    :cond_a
    if-eqz v7, :cond_c

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_b

    iget-object v2, v0, LB/d;->L:Ljava/lang/Object;

    check-cast v2, Lq3/i;

    iget-object v2, v2, Lq3/i;->J:Ljava/lang/Object;

    check-cast v2, Lh4/c;

    invoke-virtual {v2}, Lh4/c;->s()V

    goto :goto_5

    :cond_b
    iget-object v2, v0, LB/d;->L:Ljava/lang/Object;

    check-cast v2, Lq3/i;

    iget-object v2, v2, Lq3/i;->J:Ljava/lang/Object;

    check-cast v2, Lh4/c;

    invoke-virtual {v2}, Lh4/c;->o()V

    :cond_c
    :goto_5
    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    iget-object v1, v0, LB/d;->K:Ljava/lang/Object;

    invoke-interface {v1}, Lx4/d;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/inputmethod/InputMethodManager;

    iget-object v0, v0, LB/d;->J:Ljava/lang/Object;

    check-cast v0, Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/inputmethod/InputMethodManager;->restartInput(Landroid/view/View;)V

    :cond_d
    :goto_6
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
