.class public final Lh1/f1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv0/t;
.implements Landroidx/lifecycle/s;


# instance fields
.field public final I:Lh1/v;

.field public final J:Lv0/x;

.field public K:Z

.field public L:Landroidx/lifecycle/w;

.field public M:LD0/g;


# direct methods
.method public constructor <init>(Lh1/v;Lv0/x;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh1/f1;->I:Lh1/v;

    iput-object p2, p0, Lh1/f1;->J:Lv0/x;

    sget-object p1, Lh1/l0;->a:LD0/g;

    iput-object p1, p0, Lh1/f1;->M:LD0/g;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    iget-boolean v0, p0, Lh1/f1;->K:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lh1/f1;->K:Z

    iget-object v0, p0, Lh1/f1;->I:Lh1/v;

    invoke-virtual {v0}, Lh1/v;->getView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0900d0

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    iget-object v0, p0, Lh1/f1;->L:Landroidx/lifecycle/w;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Landroidx/lifecycle/w;->f(Landroidx/lifecycle/t;)V

    :cond_0
    iget-object v0, p0, Lh1/f1;->J:Lv0/x;

    invoke-virtual {v0}, Lv0/x;->m()V

    return-void
.end method

.method public final b(LK4/e;)V
    .locals 2

    new-instance v0, LG1/d;

    check-cast p1, LD0/g;

    const/16 v1, 0xf

    invoke-direct {v0, p0, v1, p1}, LG1/d;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iget-object p1, p0, Lh1/f1;->I:Lh1/v;

    invoke-virtual {p1, v0}, Lh1/v;->setOnViewTreeOwnersAvailable(LK4/c;)V

    return-void
.end method

.method public final i(Landroidx/lifecycle/u;Landroidx/lifecycle/o;)V
    .locals 0

    sget-object p1, Landroidx/lifecycle/o;->ON_DESTROY:Landroidx/lifecycle/o;

    if-ne p2, p1, :cond_0

    invoke-virtual {p0}, Lh1/f1;->a()V

    goto :goto_0

    :cond_0
    sget-object p1, Landroidx/lifecycle/o;->ON_CREATE:Landroidx/lifecycle/o;

    if-ne p2, p1, :cond_1

    iget-boolean p1, p0, Lh1/f1;->K:Z

    if-nez p1, :cond_1

    iget-object p1, p0, Lh1/f1;->M:LD0/g;

    invoke-virtual {p0, p1}, Lh1/f1;->b(LK4/e;)V

    :cond_1
    :goto_0
    return-void
.end method
