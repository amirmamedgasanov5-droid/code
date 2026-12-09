.class public final LG1/f;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LG1/w;

.field public final synthetic K:Lg1/I;


# direct methods
.method public synthetic constructor <init>(LG1/w;Lg1/I;I)V
    .locals 0

    iput p3, p0, LG1/f;->I:I

    iput-object p1, p0, LG1/f;->J:LG1/w;

    iput-object p2, p0, LG1/f;->K:Lg1/I;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    iget v0, p0, LG1/f;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Le1/v;

    iget-object v0, p0, LG1/f;->J:LG1/w;

    iget-object v1, p0, LG1/f;->K:Lg1/I;

    invoke-static {v0, v1}, LG1/o;->d(LG1/w;Lg1/I;)V

    iget-object v1, v0, LG1/n;->K:Lg1/s0;

    check-cast v1, Lh1/v;

    const/4 v2, 0x1

    iput-boolean v2, v1, Lh1/v;->l0:Z

    iget-object v1, v0, LG1/n;->V:[I

    const/4 v3, 0x0

    aget v4, v1, v3

    aget v5, v1, v2

    invoke-virtual {v0}, LG1/n;->getView()Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    iget-wide v6, v0, LG1/n;->W:J

    invoke-interface {p1}, Le1/v;->e0()J

    move-result-wide v8

    iput-wide v8, v0, LG1/n;->W:J

    iget-object p1, v0, LG1/n;->a0:LV1/V;

    if-eqz p1, :cond_1

    aget v3, v1, v3

    if-ne v4, v3, :cond_0

    aget v1, v1, v2

    if-ne v5, v1, :cond_0

    invoke-static {v6, v7, v8, v9}, LD1/l;->a(JJ)Z

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    invoke-virtual {v0, p1}, LG1/n;->m(LV1/V;)LV1/V;

    move-result-object p1

    invoke-virtual {p1}, LV1/V;->b()Landroid/view/WindowInsets;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {v0}, LG1/n;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->dispatchApplyWindowInsets(Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    :cond_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    check-cast p1, Le1/W;

    iget-object p1, p0, LG1/f;->J:LG1/w;

    iget-object v0, p0, LG1/f;->K:Lg1/I;

    invoke-static {p1, v0}, LG1/o;->d(LG1/w;Lg1/I;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    check-cast p1, Lg1/s0;

    instance-of v0, p1, Lh1/v;

    if-eqz v0, :cond_2

    check-cast p1, Lh1/v;

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    iget-object v0, p0, LG1/f;->J:LG1/w;

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lh1/v;->getAndroidViewsHandler$ui_release()Lh1/b0;

    move-result-object v1

    invoke-virtual {v1}, Lh1/b0;->getHolderToLayoutNode()Ljava/util/HashMap;

    move-result-object v1

    iget-object v2, p0, LG1/f;->K:Lg1/I;

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p1}, Lh1/v;->getAndroidViewsHandler$ui_release()Lh1/b0;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {p1}, Lh1/v;->getAndroidViewsHandler$ui_release()Lh1/b0;

    move-result-object v1

    invoke-virtual {v1}, Lh1/b0;->getLayoutNodeToHolder()Ljava/util/HashMap;

    move-result-object v1

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setImportantForAccessibility(I)V

    new-instance v1, Lh1/n;

    invoke-direct {v1, p1, v2, p1}, Lh1/n;-><init>(Lh1/v;Lg1/I;Lh1/v;)V

    invoke-static {v0, v1}, LV1/x;->d(Landroid/view/View;LV1/b;)V

    :cond_3
    invoke-virtual {v0}, LG1/n;->getView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-eq p1, v0, :cond_4

    invoke-virtual {v0}, LG1/n;->getView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_4
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
