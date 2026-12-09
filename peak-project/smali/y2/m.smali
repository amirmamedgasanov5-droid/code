.class public final synthetic Ly2/m;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/lifecycle/s;


# instance fields
.field public final synthetic I:Z

.field public final synthetic J:LF0/v;

.field public final synthetic K:Lx2/k;


# direct methods
.method public synthetic constructor <init>(LF0/v;Lx2/k;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p3, p0, Ly2/m;->I:Z

    iput-object p1, p0, Ly2/m;->J:LF0/v;

    iput-object p2, p0, Ly2/m;->K:Lx2/k;

    return-void
.end method


# virtual methods
.method public final i(Landroidx/lifecycle/u;Landroidx/lifecycle/o;)V
    .locals 2

    iget-object p1, p0, Ly2/m;->K:Lx2/k;

    iget-boolean v0, p0, Ly2/m;->I:Z

    iget-object v1, p0, Ly2/m;->J:LF0/v;

    if-eqz v0, :cond_0

    invoke-virtual {v1, p1}, LF0/v;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {v1, p1}, LF0/v;->add(Ljava/lang/Object;)Z

    :cond_0
    sget-object v0, Landroidx/lifecycle/o;->ON_START:Landroidx/lifecycle/o;

    if-ne p2, v0, :cond_1

    invoke-virtual {v1, p1}, LF0/v;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {v1, p1}, LF0/v;->add(Ljava/lang/Object;)Z

    :cond_1
    sget-object v0, Landroidx/lifecycle/o;->ON_STOP:Landroidx/lifecycle/o;

    if-ne p2, v0, :cond_2

    invoke-virtual {v1, p1}, LF0/v;->remove(Ljava/lang/Object;)Z

    :cond_2
    return-void
.end method
