.class public final Landroidx/lifecycle/O;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/lifecycle/s;
.implements Ljava/lang/AutoCloseable;


# instance fields
.field public final I:Ljava/lang/String;

.field public final J:Landroidx/lifecycle/N;

.field public K:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroidx/lifecycle/N;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/lifecycle/O;->I:Ljava/lang/String;

    iput-object p2, p0, Landroidx/lifecycle/O;->J:Landroidx/lifecycle/N;

    return-void
.end method


# virtual methods
.method public final c(Landroidx/lifecycle/w;Lo0/p;)V
    .locals 1

    const-string v0, "registry"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "lifecycle"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean v0, p0, Landroidx/lifecycle/O;->K:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/lifecycle/O;->K:Z

    invoke-virtual {p1, p0}, Landroidx/lifecycle/w;->a(Landroidx/lifecycle/t;)V

    iget-object p1, p0, Landroidx/lifecycle/O;->J:Landroidx/lifecycle/N;

    iget-object p1, p1, Landroidx/lifecycle/N;->b:LK/d;

    iget-object p1, p1, LK/d;->M:Ljava/lang/Object;

    check-cast p1, Lb/f;

    iget-object v0, p0, Landroidx/lifecycle/O;->I:Ljava/lang/String;

    invoke-virtual {p2, v0, p1}, Lo0/p;->u(Ljava/lang/String;LA2/d;)V

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Already attached to lifecycleOwner"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final close()V
    .locals 0

    return-void
.end method

.method public final i(Landroidx/lifecycle/u;Landroidx/lifecycle/o;)V
    .locals 1

    sget-object v0, Landroidx/lifecycle/o;->ON_DESTROY:Landroidx/lifecycle/o;

    if-ne p2, v0, :cond_0

    const/4 p2, 0x0

    iput-boolean p2, p0, Landroidx/lifecycle/O;->K:Z

    invoke-interface {p1}, Landroidx/lifecycle/u;->i()Landroidx/lifecycle/w;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroidx/lifecycle/w;->f(Landroidx/lifecycle/t;)V

    :cond_0
    return-void
.end method
