.class public final Lv2/a;
.super Landroidx/lifecycle/E;
.source "SourceFile"


# instance fields
.field public final l:Lq3/d;

.field public m:Landroidx/lifecycle/u;

.field public n:LV/H0;


# direct methods
.method public constructor <init>(Lq3/d;)V
    .locals 1

    invoke-direct {p0}, Landroidx/lifecycle/C;-><init>()V

    iput-object p1, p0, Lv2/a;->l:Lq3/d;

    iget-object v0, p1, Lq3/d;->a:Lv2/a;

    if-nez v0, :cond_0

    iput-object p0, p1, Lq3/d;->a:Lv2/a;

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "There is already a listener registered"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final g()V
    .locals 2

    iget-object v0, p0, Lv2/a;->l:Lq3/d;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lq3/d;->b:Z

    const/4 v1, 0x0

    iput-boolean v1, v0, Lq3/d;->d:Z

    iput-boolean v1, v0, Lq3/d;->c:Z

    iget-object v1, v0, Lq3/d;->i:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v1}, Ljava/util/concurrent/Semaphore;->drainPermits()I

    invoke-virtual {v0}, Lq3/d;->a()V

    new-instance v1, Lw2/a;

    invoke-direct {v1, v0}, Lw2/a;-><init>(Lq3/d;)V

    iput-object v1, v0, Lq3/d;->g:Lw2/a;

    invoke-virtual {v0}, Lq3/d;->b()V

    return-void
.end method

.method public final h()V
    .locals 2

    const/4 v0, 0x0

    iget-object v1, p0, Lv2/a;->l:Lq3/d;

    iput-boolean v0, v1, Lq3/d;->b:Z

    return-void
.end method

.method public final i(Landroidx/lifecycle/F;)V
    .locals 0

    invoke-super {p0, p1}, Landroidx/lifecycle/C;->i(Landroidx/lifecycle/F;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lv2/a;->m:Landroidx/lifecycle/u;

    iput-object p1, p0, Lv2/a;->n:LV/H0;

    return-void
.end method

.method public final l()V
    .locals 2

    iget-object v0, p0, Lv2/a;->m:Landroidx/lifecycle/u;

    iget-object v1, p0, Lv2/a;->n:LV/H0;

    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    invoke-super {p0, v1}, Landroidx/lifecycle/C;->i(Landroidx/lifecycle/F;)V

    invoke-virtual {p0, v0, v1}, Landroidx/lifecycle/C;->e(Landroidx/lifecycle/u;Landroidx/lifecycle/F;)V

    :cond_0
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x40

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "LoaderInfo{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " #0 : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lv2/a;->l:Lq3/d;

    invoke-static {v1, v0}, LO3/R3;->a(Ljava/lang/Object;Ljava/lang/StringBuilder;)V

    const-string v1, "}}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
