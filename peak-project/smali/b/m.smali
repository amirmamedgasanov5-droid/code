.class public final Lb/m;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lb/n;


# direct methods
.method public synthetic constructor <init>(Lb/n;I)V
    .locals 0

    iput p2, p0, Lb/m;->I:I

    iput-object p1, p0, Lb/m;->J:Lb/n;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 5

    iget v0, p0, Lb/m;->I:I

    packed-switch v0, :pswitch_data_0

    new-instance v0, Lb/D;

    new-instance v1, Lb/d;

    iget-object v2, p0, Lb/m;->J:Lb/n;

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lb/d;-><init>(Lb/n;I)V

    invoke-direct {v0, v1}, Lb/D;-><init>(Ljava/lang/Runnable;)V

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x21

    if-lt v1, v3, :cond_1

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v1, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v3, LH/e;

    const/16 v4, 0xd

    invoke-direct {v3, v2, v4, v0}, LH/e;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    :cond_0
    new-instance v1, LU2/e;

    const/4 v3, 0x1

    invoke-direct {v1, v0, v3, v2}, LU2/e;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iget-object v2, v2, Lb/n;->I:Landroidx/lifecycle/w;

    invoke-virtual {v2, v1}, Landroidx/lifecycle/w;->a(Landroidx/lifecycle/t;)V

    :cond_1
    :goto_0
    return-object v0

    :pswitch_0
    new-instance v0, Lb/u;

    iget-object v1, p0, Lb/m;->J:Lb/n;

    new-instance v2, Lb/m;

    const/4 v3, 0x1

    invoke-direct {v2, v1, v3}, Lb/m;-><init>(Lb/n;I)V

    iget-object v1, v1, Lb/n;->N:Lb/j;

    invoke-direct {v0, v1, v2}, Lb/u;-><init>(Ljava/util/concurrent/Executor;Lb/m;)V

    return-object v0

    :pswitch_1
    iget-object v0, p0, Lb/m;->J:Lb/n;

    invoke-virtual {v0}, Lb/n;->reportFullyDrawn()V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_2
    new-instance v0, Landroidx/lifecycle/U;

    iget-object v1, p0, Lb/m;->J:Lb/n;

    invoke-virtual {v1}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v2

    invoke-virtual {v1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-virtual {v1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v3

    goto :goto_1

    :cond_2
    const/4 v3, 0x0

    :goto_1
    invoke-direct {v0, v2, v1, v3}, Landroidx/lifecycle/U;-><init>(Landroid/app/Application;LA2/f;Landroid/os/Bundle;)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
