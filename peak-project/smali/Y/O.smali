.class public final LY/O;
.super LV1/z;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;
.implements LV1/h;
.implements Landroid/view/View$OnAttachStateChangeListener;


# instance fields
.field public final K:LY/q0;

.field public L:Z

.field public M:Z

.field public N:LV1/V;


# direct methods
.method public constructor <init>(LY/q0;)V
    .locals 1

    iget-boolean v0, p1, LY/q0;->r:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-direct {p0, v0}, LV1/z;-><init>(I)V

    iput-object p1, p0, LY/O;->K:LY/q0;

    return-void
.end method


# virtual methods
.method public final a(LV1/H;)V
    .locals 5

    const/4 v0, 0x0

    iput-boolean v0, p0, LY/O;->L:Z

    iput-boolean v0, p0, LY/O;->M:Z

    iget-object v0, p0, LY/O;->N:LV1/V;

    iget-object p1, p1, LV1/H;->a:LV1/G;

    invoke-virtual {p1}, LV1/G;->a()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long p1, v1, v3

    if-lez p1, :cond_0

    if-eqz v0, :cond_0

    iget-object p1, p0, LY/O;->K:LY/q0;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v0, LV1/V;->a:LV1/S;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, LV1/S;->g(I)LN1/b;

    move-result-object v3

    invoke-static {v3}, LY/c;->o(LN1/b;)LY/T;

    move-result-object v3

    iget-object v4, p1, LY/q0;->q:LY/o0;

    invoke-virtual {v4, v3}, LY/o0;->f(LY/T;)V

    invoke-virtual {v1, v2}, LV1/S;->g(I)LN1/b;

    move-result-object v1

    invoke-static {v1}, LY/c;->o(LN1/b;)LY/T;

    move-result-object v1

    iget-object v2, p1, LY/q0;->p:LY/o0;

    invoke-virtual {v2, v1}, LY/o0;->f(LY/T;)V

    invoke-static {p1, v0}, LY/q0;->a(LY/q0;LV1/V;)V

    :cond_0
    const/4 p1, 0x0

    iput-object p1, p0, LY/O;->N:LV1/V;

    return-void
.end method

.method public final b()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, LY/O;->L:Z

    iput-boolean v0, p0, LY/O;->M:Z

    return-void
.end method

.method public final c(LV1/V;Ljava/util/List;)LV1/V;
    .locals 0

    iget-object p2, p0, LY/O;->K:LY/q0;

    invoke-static {p2, p1}, LY/q0;->a(LY/q0;LV1/V;)V

    iget-boolean p2, p2, LY/q0;->r:Z

    if-eqz p2, :cond_0

    sget-object p1, LV1/V;->b:LV1/V;

    :cond_0
    return-object p1
.end method

.method public final d(LV1/H;Lo0/p;)Lo0/p;
    .locals 0

    const/4 p1, 0x0

    iput-boolean p1, p0, LY/O;->L:Z

    return-object p2
.end method

.method public final e(Landroid/view/View;LV1/V;)LV1/V;
    .locals 5

    iput-object p2, p0, LY/O;->N:LV1/V;

    iget-object v0, p0, LY/O;->K:LY/q0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, p2, LV1/V;->a:LV1/S;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, LV1/S;->g(I)LN1/b;

    move-result-object v3

    invoke-static {v3}, LY/c;->o(LN1/b;)LY/T;

    move-result-object v3

    iget-object v4, v0, LY/q0;->p:LY/o0;

    invoke-virtual {v4, v3}, LY/o0;->f(LY/T;)V

    iget-boolean v3, p0, LY/O;->L:Z

    if-eqz v3, :cond_0

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-ne v1, v2, :cond_1

    invoke-virtual {p1, p0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    :cond_0
    iget-boolean p1, p0, LY/O;->M:Z

    if-nez p1, :cond_1

    invoke-virtual {v1, v2}, LV1/S;->g(I)LN1/b;

    move-result-object p1

    invoke-static {p1}, LY/c;->o(LN1/b;)LY/T;

    move-result-object p1

    iget-object v1, v0, LY/q0;->q:LY/o0;

    invoke-virtual {v1, p1}, LY/o0;->f(LY/T;)V

    invoke-static {v0, p2}, LY/q0;->a(LY/q0;LV1/V;)V

    :cond_1
    :goto_0
    iget-boolean p1, v0, LY/q0;->r:Z

    if-eqz p1, :cond_2

    sget-object p2, LV1/V;->b:LV1/V;

    :cond_2
    return-object p2
.end method

.method public final onViewAttachedToWindow(Landroid/view/View;)V
    .locals 0

    invoke-virtual {p1}, Landroid/view/View;->requestApplyInsets()V

    return-void
.end method

.method public final onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method public final run()V
    .locals 4

    iget-boolean v0, p0, LY/O;->L:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, LY/O;->L:Z

    iput-boolean v0, p0, LY/O;->M:Z

    iget-object v0, p0, LY/O;->N:LV1/V;

    if-eqz v0, :cond_0

    iget-object v1, p0, LY/O;->K:LY/q0;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, v0, LV1/V;->a:LV1/S;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, LV1/S;->g(I)LN1/b;

    move-result-object v2

    invoke-static {v2}, LY/c;->o(LN1/b;)LY/T;

    move-result-object v2

    iget-object v3, v1, LY/q0;->q:LY/o0;

    invoke-virtual {v3, v2}, LY/o0;->f(LY/T;)V

    invoke-static {v1, v0}, LY/q0;->a(LY/q0;LV1/V;)V

    const/4 v0, 0x0

    iput-object v0, p0, LY/O;->N:LV1/V;

    :cond_0
    return-void
.end method
