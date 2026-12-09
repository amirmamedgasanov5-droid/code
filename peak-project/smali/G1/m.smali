.class public final LG1/m;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LG1/w;


# direct methods
.method public synthetic constructor <init>(LG1/w;I)V
    .locals 0

    iput p2, p0, LG1/m;->I:I

    iput-object p1, p0, LG1/m;->J:LG1/w;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 4

    iget v0, p0, LG1/m;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LG1/m;->J:LG1/w;

    iget-object v1, v0, LG1/w;->k0:Landroid/view/View;

    invoke-virtual {v0}, LG1/w;->getUpdateBlock()LK4/c;

    move-result-object v0

    invoke-interface {v0, v1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_0
    iget-object v0, p0, LG1/m;->J:LG1/w;

    iget-object v1, v0, LG1/w;->k0:Landroid/view/View;

    invoke-virtual {v0}, LG1/w;->getResetBlock()LK4/c;

    move-result-object v0

    invoke-interface {v0, v1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_1
    iget-object v0, p0, LG1/m;->J:LG1/w;

    iget-object v1, v0, LG1/w;->k0:Landroid/view/View;

    invoke-virtual {v0}, LG1/w;->getReleaseBlock()LK4/c;

    move-result-object v2

    invoke-interface {v2, v1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v0}, LG1/w;->n(LG1/w;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_2
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iget-object v1, p0, LG1/m;->J:LG1/w;

    iget-object v1, v1, LG1/w;->k0:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->saveHierarchyState(Landroid/util/SparseArray;)V

    return-object v0

    :pswitch_3
    iget-object v0, p0, LG1/m;->J:LG1/w;

    iget-boolean v1, v0, LG1/n;->M:Z

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, LG1/n;->getView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-ne v1, v0, :cond_0

    invoke-static {v0}, LG1/n;->j(LG1/w;)Lg1/u0;

    move-result-object v1

    sget-object v2, LG1/c;->J:LG1/c;

    invoke-virtual {v0}, LG1/n;->getUpdate()LK4/a;

    move-result-object v3

    invoke-virtual {v1, v0, v2, v3}, Lg1/u0;->a(Lg1/t0;LK4/c;LK4/a;)V

    :cond_0
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_4
    iget-object v0, p0, LG1/m;->J:LG1/w;

    invoke-virtual {v0}, LG1/n;->getLayoutNode()Lg1/I;

    move-result-object v0

    invoke-virtual {v0}, Lg1/I;->B()V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
