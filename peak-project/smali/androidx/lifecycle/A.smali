.class public final Landroidx/lifecycle/A;
.super Landroidx/lifecycle/B;
.source "SourceFile"

# interfaces
.implements Landroidx/lifecycle/s;


# instance fields
.field public final M:Landroidx/lifecycle/u;

.field public final synthetic N:Landroidx/lifecycle/C;


# direct methods
.method public constructor <init>(Landroidx/lifecycle/C;Landroidx/lifecycle/u;Landroidx/lifecycle/F;)V
    .locals 0

    iput-object p1, p0, Landroidx/lifecycle/A;->N:Landroidx/lifecycle/C;

    invoke-direct {p0, p1, p3}, Landroidx/lifecycle/B;-><init>(Landroidx/lifecycle/C;Landroidx/lifecycle/F;)V

    iput-object p2, p0, Landroidx/lifecycle/A;->M:Landroidx/lifecycle/u;

    return-void
.end method


# virtual methods
.method public final b()V
    .locals 1

    iget-object v0, p0, Landroidx/lifecycle/A;->M:Landroidx/lifecycle/u;

    invoke-interface {v0}, Landroidx/lifecycle/u;->i()Landroidx/lifecycle/w;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroidx/lifecycle/w;->f(Landroidx/lifecycle/t;)V

    return-void
.end method

.method public final c(Landroidx/lifecycle/u;)Z
    .locals 1

    iget-object v0, p0, Landroidx/lifecycle/A;->M:Landroidx/lifecycle/u;

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final d()Z
    .locals 2

    iget-object v0, p0, Landroidx/lifecycle/A;->M:Landroidx/lifecycle/u;

    invoke-interface {v0}, Landroidx/lifecycle/u;->i()Landroidx/lifecycle/w;

    move-result-object v0

    iget-object v0, v0, Landroidx/lifecycle/w;->c:Landroidx/lifecycle/p;

    sget-object v1, Landroidx/lifecycle/p;->L:Landroidx/lifecycle/p;

    invoke-virtual {v0, v1}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v0

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final i(Landroidx/lifecycle/u;Landroidx/lifecycle/o;)V
    .locals 2

    iget-object p1, p0, Landroidx/lifecycle/A;->M:Landroidx/lifecycle/u;

    invoke-interface {p1}, Landroidx/lifecycle/u;->i()Landroidx/lifecycle/w;

    move-result-object p2

    iget-object p2, p2, Landroidx/lifecycle/w;->c:Landroidx/lifecycle/p;

    sget-object v0, Landroidx/lifecycle/p;->I:Landroidx/lifecycle/p;

    if-ne p2, v0, :cond_0

    iget-object p1, p0, Landroidx/lifecycle/A;->N:Landroidx/lifecycle/C;

    iget-object p2, p0, Landroidx/lifecycle/B;->I:Landroidx/lifecycle/F;

    invoke-virtual {p1, p2}, Landroidx/lifecycle/C;->i(Landroidx/lifecycle/F;)V

    return-void

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eq v0, p2, :cond_1

    invoke-virtual {p0}, Landroidx/lifecycle/A;->d()Z

    move-result v0

    invoke-virtual {p0, v0}, Landroidx/lifecycle/B;->a(Z)V

    invoke-interface {p1}, Landroidx/lifecycle/u;->i()Landroidx/lifecycle/w;

    move-result-object v0

    iget-object v0, v0, Landroidx/lifecycle/w;->c:Landroidx/lifecycle/p;

    move-object v1, v0

    move-object v0, p2

    move-object p2, v1

    goto :goto_0

    :cond_1
    return-void
.end method
