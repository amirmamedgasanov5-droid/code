.class public final Lj/r;
.super Lj/j;
.source "SourceFile"

# interfaces
.implements Landroid/widget/PopupWindow$OnDismissListener;
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field public final J:Landroid/content/Context;

.field public final K:Lj/h;

.field public final L:Lj/f;

.field public final M:Z

.field public final N:I

.field public final O:I

.field public final P:Lk/l0;

.field public final Q:Lj/c;

.field public final R:LO0/e;

.field public S:Lj/k;

.field public T:Landroid/view/View;

.field public U:Landroid/view/View;

.field public V:Lj/n;

.field public W:Landroid/view/ViewTreeObserver;

.field public X:Z

.field public Y:Z

.field public Z:I

.field public a0:I

.field public b0:Z


# direct methods
.method public constructor <init>(ILandroid/content/Context;Landroid/view/View;Lj/h;Z)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lj/c;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lj/c;-><init>(Lj/j;I)V

    iput-object v0, p0, Lj/r;->Q:Lj/c;

    new-instance v0, LO0/e;

    const/4 v1, 0x5

    invoke-direct {v0, v1, p0}, LO0/e;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, Lj/r;->R:LO0/e;

    const/4 v0, 0x0

    iput v0, p0, Lj/r;->a0:I

    iput-object p2, p0, Lj/r;->J:Landroid/content/Context;

    iput-object p4, p0, Lj/r;->K:Lj/h;

    iput-boolean p5, p0, Lj/r;->M:Z

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    new-instance v1, Lj/f;

    const v2, 0x7f0c0013

    invoke-direct {v1, p4, v0, p5, v2}, Lj/f;-><init>(Lj/h;Landroid/view/LayoutInflater;ZI)V

    iput-object v1, p0, Lj/r;->L:Lj/f;

    iput p1, p0, Lj/r;->O:I

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p5

    invoke-virtual {p5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    div-int/lit8 v0, v0, 0x2

    const v1, 0x7f060017

    invoke-virtual {p5, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p5

    invoke-static {v0, p5}, Ljava/lang/Math;->max(II)I

    move-result p5

    iput p5, p0, Lj/r;->N:I

    iput-object p3, p0, Lj/r;->T:Landroid/view/View;

    new-instance p3, Lk/l0;

    invoke-direct {p3, p2, p1}, Lk/f0;-><init>(Landroid/content/Context;I)V

    iput-object p3, p0, Lj/r;->P:Lk/l0;

    invoke-virtual {p4, p0, p2}, Lj/h;->b(Lj/o;Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 8

    invoke-virtual {p0}, Lj/r;->g()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_3

    :cond_0
    iget-boolean v0, p0, Lj/r;->X:Z

    if-nez v0, :cond_8

    iget-object v0, p0, Lj/r;->T:Landroid/view/View;

    if-eqz v0, :cond_8

    iput-object v0, p0, Lj/r;->U:Landroid/view/View;

    iget-object v0, p0, Lj/r;->P:Lk/l0;

    iget-object v1, v0, Lk/f0;->d0:Lk/r;

    invoke-virtual {v1, p0}, Landroid/widget/PopupWindow;->setOnDismissListener(Landroid/widget/PopupWindow$OnDismissListener;)V

    iput-object p0, v0, Lk/f0;->U:Lj/j;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lk/f0;->c0:Z

    iget-object v2, v0, Lk/f0;->d0:Lk/r;

    invoke-virtual {v2, v1}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    iget-object v2, p0, Lj/r;->U:Landroid/view/View;

    iget-object v3, p0, Lj/r;->W:Landroid/view/ViewTreeObserver;

    const/4 v4, 0x0

    if-nez v3, :cond_1

    move v3, v1

    goto :goto_0

    :cond_1
    move v3, v4

    :goto_0
    invoke-virtual {v2}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v5

    iput-object v5, p0, Lj/r;->W:Landroid/view/ViewTreeObserver;

    if-eqz v3, :cond_2

    iget-object v3, p0, Lj/r;->Q:Lj/c;

    invoke-virtual {v5, v3}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :cond_2
    iget-object v3, p0, Lj/r;->R:LO0/e;

    invoke-virtual {v2, v3}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    iput-object v2, v0, Lk/f0;->T:Landroid/view/View;

    iget v2, p0, Lj/r;->a0:I

    iput v2, v0, Lk/f0;->R:I

    iget-boolean v2, p0, Lj/r;->Y:Z

    iget-object v3, p0, Lj/r;->J:Landroid/content/Context;

    iget-object v5, p0, Lj/r;->L:Lj/f;

    if-nez v2, :cond_3

    iget v2, p0, Lj/r;->N:I

    invoke-static {v5, v3, v2}, Lj/j;->m(Landroid/widget/ListAdapter;Landroid/content/Context;I)I

    move-result v2

    iput v2, p0, Lj/r;->Z:I

    iput-boolean v1, p0, Lj/r;->Y:Z

    :cond_3
    iget v1, p0, Lj/r;->Z:I

    iget-object v2, v0, Lk/f0;->d0:Lk/r;

    invoke-virtual {v2}, Landroid/widget/PopupWindow;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    if-eqz v2, :cond_4

    iget-object v6, v0, Lk/f0;->a0:Landroid/graphics/Rect;

    invoke-virtual {v2, v6}, Landroid/graphics/drawable/Drawable;->getPadding(Landroid/graphics/Rect;)Z

    iget v2, v6, Landroid/graphics/Rect;->left:I

    iget v6, v6, Landroid/graphics/Rect;->right:I

    add-int/2addr v2, v6

    add-int/2addr v2, v1

    iput v2, v0, Lk/f0;->L:I

    goto :goto_1

    :cond_4
    iput v1, v0, Lk/f0;->L:I

    :goto_1
    const/4 v1, 0x2

    iget-object v2, v0, Lk/f0;->d0:Lk/r;

    invoke-virtual {v2, v1}, Landroid/widget/PopupWindow;->setInputMethodMode(I)V

    iget-object v1, p0, Lj/j;->I:Landroid/graphics/Rect;

    const/4 v2, 0x0

    if-eqz v1, :cond_5

    new-instance v6, Landroid/graphics/Rect;

    invoke-direct {v6, v1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    goto :goto_2

    :cond_5
    move-object v6, v2

    :goto_2
    iput-object v6, v0, Lk/f0;->b0:Landroid/graphics/Rect;

    invoke-virtual {v0}, Lk/f0;->a()V

    iget-object v1, v0, Lk/f0;->K:Lk/k0;

    invoke-virtual {v1, p0}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    iget-boolean v6, p0, Lj/r;->b0:Z

    if-eqz v6, :cond_7

    iget-object v6, p0, Lj/r;->K:Lj/h;

    iget-object v7, v6, Lj/h;->l:Ljava/lang/CharSequence;

    if-eqz v7, :cond_7

    invoke-static {v3}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v3

    const v7, 0x7f0c0012

    invoke-virtual {v3, v7, v1, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/FrameLayout;

    const v7, 0x1020016

    invoke-virtual {v3, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    if-eqz v7, :cond_6

    iget-object v6, v6, Lj/h;->l:Ljava/lang/CharSequence;

    invoke-virtual {v7, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_6
    invoke-virtual {v3, v4}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {v1, v3, v2, v4}, Landroid/widget/ListView;->addHeaderView(Landroid/view/View;Ljava/lang/Object;Z)V

    :cond_7
    invoke-virtual {v0, v5}, Lk/f0;->b(Landroid/widget/ListAdapter;)V

    invoke-virtual {v0}, Lk/f0;->a()V

    :goto_3
    return-void

    :cond_8
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "StandardMenuPopup cannot be used without an anchor"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final b(Lj/h;Z)V
    .locals 1

    iget-object v0, p0, Lj/r;->K:Lj/h;

    if-eq p1, v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lj/r;->dismiss()V

    iget-object v0, p0, Lj/r;->V:Lj/n;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1, p2}, Lj/n;->b(Lj/h;Z)V

    :cond_1
    return-void
.end method

.method public final d()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final dismiss()V
    .locals 1

    invoke-virtual {p0}, Lj/r;->g()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lj/r;->P:Lk/l0;

    invoke-virtual {v0}, Lk/f0;->dismiss()V

    :cond_0
    return-void
.end method

.method public final f()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lj/r;->Y:Z

    iget-object v0, p0, Lj/r;->L:Lj/f;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lj/f;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method

.method public final g()Z
    .locals 1

    iget-boolean v0, p0, Lj/r;->X:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lj/r;->P:Lk/l0;

    iget-object v0, v0, Lk/f0;->d0:Lk/r;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final h()Landroid/widget/ListView;
    .locals 1

    iget-object v0, p0, Lj/r;->P:Lk/l0;

    iget-object v0, v0, Lk/f0;->K:Lk/k0;

    return-object v0
.end method

.method public final j(Lj/n;)V
    .locals 0

    iput-object p1, p0, Lj/r;->V:Lj/n;

    return-void
.end method

.method public final k(Lj/s;)Z
    .locals 8

    invoke-virtual {p1}, Lj/h;->hasVisibleItems()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    new-instance v0, Lj/m;

    iget-object v5, p0, Lj/r;->U:Landroid/view/View;

    iget-object v4, p0, Lj/r;->J:Landroid/content/Context;

    iget-boolean v7, p0, Lj/r;->M:Z

    iget v3, p0, Lj/r;->O:I

    move-object v2, v0

    move-object v6, p1

    invoke-direct/range {v2 .. v7}, Lj/m;-><init>(ILandroid/content/Context;Landroid/view/View;Lj/h;Z)V

    iget-object v2, p0, Lj/r;->V:Lj/n;

    iput-object v2, v0, Lj/m;->h:Lj/n;

    iget-object v3, v0, Lj/m;->i:Lj/j;

    if-eqz v3, :cond_0

    invoke-interface {v3, v2}, Lj/o;->j(Lj/n;)V

    :cond_0
    invoke-static {p1}, Lj/j;->u(Lj/h;)Z

    move-result v2

    iput-boolean v2, v0, Lj/m;->g:Z

    iget-object v3, v0, Lj/m;->i:Lj/j;

    if-eqz v3, :cond_1

    invoke-virtual {v3, v2}, Lj/j;->o(Z)V

    :cond_1
    iget-object v2, p0, Lj/r;->S:Lj/k;

    iput-object v2, v0, Lj/m;->j:Lj/k;

    const/4 v2, 0x0

    iput-object v2, p0, Lj/r;->S:Lj/k;

    iget-object v2, p0, Lj/r;->K:Lj/h;

    invoke-virtual {v2, v1}, Lj/h;->c(Z)V

    iget-object v2, p0, Lj/r;->P:Lk/l0;

    iget v3, v2, Lk/f0;->M:I

    iget-boolean v4, v2, Lk/f0;->O:Z

    if-nez v4, :cond_2

    move v2, v1

    goto :goto_0

    :cond_2
    iget v2, v2, Lk/f0;->N:I

    :goto_0
    iget v4, p0, Lj/r;->a0:I

    iget-object v5, p0, Lj/r;->T:Landroid/view/View;

    sget-object v6, LV1/x;->a:Ljava/lang/reflect/Field;

    invoke-virtual {v5}, Landroid/view/View;->getLayoutDirection()I

    move-result v5

    invoke-static {v4, v5}, Landroid/view/Gravity;->getAbsoluteGravity(II)I

    move-result v4

    and-int/lit8 v4, v4, 0x7

    const/4 v5, 0x5

    if-ne v4, v5, :cond_3

    iget-object v4, p0, Lj/r;->T:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v4

    add-int/2addr v3, v4

    :cond_3
    invoke-virtual {v0}, Lj/m;->b()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_4

    goto :goto_1

    :cond_4
    iget-object v4, v0, Lj/m;->e:Landroid/view/View;

    if-nez v4, :cond_5

    goto :goto_2

    :cond_5
    invoke-virtual {v0, v3, v2, v5, v5}, Lj/m;->d(IIZZ)V

    :goto_1
    iget-object v0, p0, Lj/r;->V:Lj/n;

    if-eqz v0, :cond_6

    invoke-interface {v0, p1}, Lj/n;->c(Lj/h;)Z

    :cond_6
    return v5

    :cond_7
    :goto_2
    return v1
.end method

.method public final l(Lj/h;)V
    .locals 0

    return-void
.end method

.method public final n(Landroid/view/View;)V
    .locals 0

    iput-object p1, p0, Lj/r;->T:Landroid/view/View;

    return-void
.end method

.method public final o(Z)V
    .locals 1

    iget-object v0, p0, Lj/r;->L:Lj/f;

    iput-boolean p1, v0, Lj/f;->K:Z

    return-void
.end method

.method public final onDismiss()V
    .locals 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lj/r;->X:Z

    iget-object v1, p0, Lj/r;->K:Lj/h;

    invoke-virtual {v1, v0}, Lj/h;->c(Z)V

    iget-object v0, p0, Lj/r;->W:Landroid/view/ViewTreeObserver;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lj/r;->U:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iput-object v0, p0, Lj/r;->W:Landroid/view/ViewTreeObserver;

    :cond_0
    iget-object v0, p0, Lj/r;->W:Landroid/view/ViewTreeObserver;

    iget-object v1, p0, Lj/r;->Q:Lj/c;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeGlobalOnLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lj/r;->W:Landroid/view/ViewTreeObserver;

    :cond_1
    iget-object v0, p0, Lj/r;->U:Landroid/view/View;

    iget-object v1, p0, Lj/r;->R:LO0/e;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    iget-object v0, p0, Lj/r;->S:Lj/k;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lj/k;->onDismiss()V

    :cond_2
    return-void
.end method

.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 p3, 0x1

    if-ne p1, p3, :cond_0

    const/16 p1, 0x52

    if-ne p2, p1, :cond_0

    invoke-virtual {p0}, Lj/r;->dismiss()V

    return p3

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final p(I)V
    .locals 0

    iput p1, p0, Lj/r;->a0:I

    return-void
.end method

.method public final q(I)V
    .locals 1

    iget-object v0, p0, Lj/r;->P:Lk/l0;

    iput p1, v0, Lk/f0;->M:I

    return-void
.end method

.method public final r(Landroid/widget/PopupWindow$OnDismissListener;)V
    .locals 0

    check-cast p1, Lj/k;

    iput-object p1, p0, Lj/r;->S:Lj/k;

    return-void
.end method

.method public final s(Z)V
    .locals 0

    iput-boolean p1, p0, Lj/r;->b0:Z

    return-void
.end method

.method public final t(I)V
    .locals 1

    iget-object v0, p0, Lj/r;->P:Lk/l0;

    iput p1, v0, Lk/f0;->N:I

    const/4 p1, 0x1

    iput-boolean p1, v0, Lk/f0;->O:Z

    return-void
.end method
