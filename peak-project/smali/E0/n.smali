.class public final LE0/n;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LE0/k;
.implements LA2/f;


# instance fields
.field public final synthetic I:LE0/l;

.field public final J:Lo0/p;

.field public final K:Landroidx/lifecycle/w;

.field public final L:Lo0/p;


# direct methods
.method public constructor <init>(LE0/l;)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LE0/n;->I:LE0/l;

    new-instance v0, LC2/b;

    new-instance v1, LA2/e;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p0}, LA2/e;-><init>(ILjava/lang/Object;)V

    invoke-direct {v0, p0, v1}, LC2/b;-><init>(LA2/f;LA2/e;)V

    new-instance v1, Lo0/p;

    const/4 v2, 0x2

    invoke-direct {v1, v0, v2}, Lo0/p;-><init>(LC2/b;I)V

    iput-object v1, p0, LE0/n;->J:Lo0/p;

    new-instance v0, Landroidx/lifecycle/w;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Landroidx/lifecycle/w;-><init>(Landroidx/lifecycle/u;Z)V

    iput-object v0, p0, LE0/n;->K:Landroidx/lifecycle/w;

    iget-object v0, v1, Lo0/p;->K:Ljava/lang/Object;

    check-cast v0, Lo0/p;

    iput-object v0, p0, LE0/n;->L:Lo0/p;

    const-string v0, "androidx.savedstate.SavedStateRegistry"

    invoke-virtual {p1, v0}, LE0/l;->h(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Landroid/os/Bundle;

    if-eqz v3, :cond_0

    check-cast v2, Landroid/os/Bundle;

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {v1, v2}, Lo0/p;->s(Landroid/os/Bundle;)V

    new-instance v1, LA2/e;

    const/4 v2, 0x3

    invoke-direct {v1, v2, p0}, LA2/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p1, v0, v1}, LE0/l;->f(Ljava/lang/String;LK4/a;)LE0/j;

    return-void
.end method


# virtual methods
.method public final d()Lo0/p;
    .locals 1

    iget-object v0, p0, LE0/n;->L:Lo0/p;

    return-object v0
.end method

.method public final e(Ljava/lang/Object;)Z
    .locals 1

    iget-object v0, p0, LE0/n;->I:LE0/l;

    invoke-virtual {v0, p1}, LE0/l;->e(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final f(Ljava/lang/String;LK4/a;)LE0/j;
    .locals 1

    iget-object v0, p0, LE0/n;->I:LE0/l;

    invoke-virtual {v0, p1, p2}, LE0/l;->f(Ljava/lang/String;LK4/a;)LE0/j;

    move-result-object p1

    return-object p1
.end method

.method public final g()Ljava/util/Map;
    .locals 1

    iget-object v0, p0, LE0/n;->I:LE0/l;

    invoke-virtual {v0}, LE0/l;->g()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public final h(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, LE0/n;->I:LE0/l;

    invoke-virtual {v0, p1}, LE0/l;->h(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final i()Landroidx/lifecycle/w;
    .locals 1

    iget-object v0, p0, LE0/n;->K:Landroidx/lifecycle/w;

    return-object v0
.end method
