.class public final LG1/w;
.super LG1/n;
.source "SourceFile"


# instance fields
.field public final k0:Landroid/view/View;

.field public final l0:LZ0/d;

.field public m0:LE0/j;

.field public n0:LK4/c;

.field public o0:LK4/c;

.field public p0:LK4/c;


# direct methods
.method public constructor <init>(Landroid/content/Context;LK4/c;Lv0/q;LE0/k;ILg1/s0;)V
    .locals 8

    invoke-interface {p2, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/View;

    new-instance v7, LZ0/d;

    invoke-direct {v7}, LZ0/d;-><init>()V

    move-object v0, p0

    move-object v1, p1

    move-object v2, p3

    move v3, p5

    move-object v4, v7

    move-object v5, p2

    move-object v6, p6

    invoke-direct/range {v0 .. v6}, LG1/n;-><init>(Landroid/content/Context;Lv0/u;ILZ0/d;Landroid/view/View;Lg1/s0;)V

    iput-object p2, p0, LG1/w;->k0:Landroid/view/View;

    iput-object v7, p0, LG1/w;->l0:LZ0/d;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    invoke-static {p5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const/4 p3, 0x0

    if-eqz p4, :cond_0

    invoke-interface {p4, p1}, LE0/k;->h(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p5

    goto :goto_0

    :cond_0
    move-object p5, p3

    :goto_0
    instance-of p6, p5, Landroid/util/SparseArray;

    if-eqz p6, :cond_1

    move-object p3, p5

    check-cast p3, Landroid/util/SparseArray;

    :cond_1
    if-eqz p3, :cond_2

    invoke-virtual {p2, p3}, Landroid/view/View;->restoreHierarchyState(Landroid/util/SparseArray;)V

    :cond_2
    if-eqz p4, :cond_3

    new-instance p2, LG1/m;

    const/4 p3, 0x2

    invoke-direct {p2, p0, p3}, LG1/m;-><init>(LG1/w;I)V

    invoke-interface {p4, p1, p2}, LE0/k;->f(Ljava/lang/String;LK4/a;)LE0/j;

    move-result-object p1

    invoke-direct {p0, p1}, LG1/w;->setSavableRegistryEntry(LE0/j;)V

    :cond_3
    sget-object p1, LG1/c;->M:LG1/c;

    iput-object p1, p0, LG1/w;->n0:LK4/c;

    iput-object p1, p0, LG1/w;->o0:LK4/c;

    iput-object p1, p0, LG1/w;->p0:LK4/c;

    return-void
.end method

.method public static final n(LG1/w;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, LG1/w;->setSavableRegistryEntry(LE0/j;)V

    return-void
.end method

.method private final setSavableRegistryEntry(LE0/j;)V
    .locals 1

    iget-object v0, p0, LG1/w;->m0:LE0/j;

    if-eqz v0, :cond_0

    check-cast v0, LB/d;

    invoke-virtual {v0}, LB/d;->H()V

    :cond_0
    iput-object p1, p0, LG1/w;->m0:LE0/j;

    return-void
.end method


# virtual methods
.method public final getDispatcher()LZ0/d;
    .locals 1

    iget-object v0, p0, LG1/w;->l0:LZ0/d;

    return-object v0
.end method

.method public final getReleaseBlock()LK4/c;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "LK4/c;"
        }
    .end annotation

    iget-object v0, p0, LG1/w;->p0:LK4/c;

    return-object v0
.end method

.method public final getResetBlock()LK4/c;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "LK4/c;"
        }
    .end annotation

    iget-object v0, p0, LG1/w;->o0:LK4/c;

    return-object v0
.end method

.method public bridge synthetic getSubCompositionView()Lh1/a;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getUpdateBlock()LK4/c;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "LK4/c;"
        }
    .end annotation

    iget-object v0, p0, LG1/w;->n0:LK4/c;

    return-object v0
.end method

.method public getViewRoot()Landroid/view/View;
    .locals 0

    return-object p0
.end method

.method public final setReleaseBlock(LK4/c;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "LK4/c;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, LG1/w;->p0:LK4/c;

    new-instance p1, LG1/m;

    const/4 v0, 0x3

    invoke-direct {p1, p0, v0}, LG1/m;-><init>(LG1/w;I)V

    invoke-virtual {p0, p1}, LG1/n;->setRelease(LK4/a;)V

    return-void
.end method

.method public final setResetBlock(LK4/c;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "LK4/c;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, LG1/w;->o0:LK4/c;

    new-instance p1, LG1/m;

    const/4 v0, 0x4

    invoke-direct {p1, p0, v0}, LG1/m;-><init>(LG1/w;I)V

    invoke-virtual {p0, p1}, LG1/n;->setReset(LK4/a;)V

    return-void
.end method

.method public final setUpdateBlock(LK4/c;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "LK4/c;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, LG1/w;->n0:LK4/c;

    new-instance p1, LG1/m;

    const/4 v0, 0x5

    invoke-direct {p1, p0, v0}, LG1/m;-><init>(LG1/w;I)V

    invoke-virtual {p0, p1}, LG1/n;->setUpdate(LK4/a;)V

    return-void
.end method
