.class public final Lx2/j;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lx2/k;


# direct methods
.method public synthetic constructor <init>(Lx2/k;I)V
    .locals 0

    iput p2, p0, Lx2/j;->I:I

    iput-object p1, p0, Lx2/j;->J:Lx2/k;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 5

    iget v0, p0, Lx2/j;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Lx2/j;->J:Lx2/k;

    iget-boolean v1, v0, Lx2/k;->R:Z

    if-eqz v1, :cond_1

    iget-object v1, v0, Lx2/k;->P:Landroidx/lifecycle/w;

    iget-object v2, v1, Landroidx/lifecycle/w;->c:Landroidx/lifecycle/p;

    sget-object v3, Landroidx/lifecycle/p;->I:Landroidx/lifecycle/p;

    if-eq v2, v3, :cond_0

    new-instance v2, Landroidx/lifecycle/b0;

    new-instance v3, Lx2/h;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iget-object v4, v0, Lx2/k;->Q:Lo0/p;

    iget-object v4, v4, Lo0/p;->K:Ljava/lang/Object;

    check-cast v4, Lo0/p;

    iput-object v4, v3, Lx2/h;->a:Lo0/p;

    iput-object v1, v3, Lx2/h;->b:Landroidx/lifecycle/w;

    invoke-virtual {v0}, Lx2/k;->f()Landroidx/lifecycle/c0;

    move-result-object v1

    invoke-virtual {v0}, Lx2/k;->a()Ls2/c;

    move-result-object v0

    invoke-direct {v2, v1, v3, v0}, Landroidx/lifecycle/b0;-><init>(Landroidx/lifecycle/c0;Landroidx/lifecycle/Y;Ls2/b;)V

    const-class v0, Lx2/i;

    invoke-static {v0}, Lkotlin/jvm/internal/v;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroidx/lifecycle/b0;->a(Lkotlin/jvm/internal/e;)Landroidx/lifecycle/W;

    move-result-object v0

    check-cast v0, Lx2/i;

    iget-object v0, v0, Lx2/i;->b:Landroidx/lifecycle/N;

    return-object v0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "You cannot access the NavBackStackEntry\'s SavedStateHandle after the NavBackStackEntry is destroyed."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "You cannot access the NavBackStackEntry\'s SavedStateHandle until it is added to the NavController\'s back stack (i.e., the Lifecycle of the NavBackStackEntry reaches the CREATED state)."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    new-instance v0, Landroidx/lifecycle/U;

    iget-object v1, p0, Lx2/j;->J:Lx2/k;

    iget-object v2, v1, Lx2/k;->I:Landroid/content/Context;

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    goto :goto_0

    :cond_2
    move-object v2, v3

    :goto_0
    instance-of v4, v2, Landroid/app/Application;

    if-eqz v4, :cond_3

    move-object v3, v2

    check-cast v3, Landroid/app/Application;

    :cond_3
    invoke-virtual {v1}, Lx2/k;->b()Landroid/os/Bundle;

    move-result-object v2

    invoke-direct {v0, v3, v1, v2}, Landroidx/lifecycle/U;-><init>(Landroid/app/Application;LA2/f;Landroid/os/Bundle;)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
