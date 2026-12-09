.class public final LC/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic I:I

.field public J:Ljava/lang/Object;

.field public final K:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;Z)V
    .locals 0

    .line 1
    iput p1, p0, LC/g;->I:I

    iput-object p2, p0, LC/g;->K:Ljava/lang/Object;

    iput-object p3, p0, LC/g;->J:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(LP3/V7;LC/f;)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, LC/g;->I:I

    sget-object v0, LP3/D5;->J:LP3/D5;

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LC/g;->J:Ljava/lang/Object;

    iput-object p2, p0, LC/g;->K:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    .line 3
    iput p2, p0, LC/g;->I:I

    iput-object p1, p0, LC/g;->J:Ljava/lang/Object;

    iput-object p3, p0, LC/g;->K:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final a()V
    .locals 4

    iget-object v0, p0, LC/g;->J:Ljava/lang/Object;

    check-cast v0, LX3/r;

    iget-object v1, p0, LC/g;->K:Ljava/lang/Object;

    check-cast v1, Ld4/a;

    iget-object v2, v0, LX3/r;->b:Ld4/a;

    sget-object v3, LX3/g;->c:LX3/g;

    if-ne v2, v3, :cond_0

    monitor-enter v0

    :try_start_0
    iget-object v2, v0, LX3/r;->a:LX3/q;

    const/4 v3, 0x0

    iput-object v3, v0, LX3/r;->a:LX3/q;

    iput-object v1, v0, LX3/r;->b:Ld4/a;

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "provide() can be called only once."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private final b()V
    .locals 3

    iget-object v0, p0, LC/g;->J:Ljava/lang/Object;

    check-cast v0, LX3/p;

    iget-object v1, p0, LC/g;->K:Ljava/lang/Object;

    check-cast v1, Ld4/a;

    monitor-enter v0

    :try_start_0
    iget-object v2, v0, LX3/p;->b:Ljava/util/Set;

    if-nez v2, :cond_0

    iget-object v2, v0, LX3/p;->a:Ljava/util/Set;

    invoke-interface {v2, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    :cond_0
    iget-object v2, v0, LX3/p;->b:Ljava/util/Set;

    invoke-interface {v1}, Ld4/a;->get()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    monitor-exit v0

    return-void

    :goto_1
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private final c()V
    .locals 3

    iget-object v0, p0, LC/g;->J:Ljava/lang/Object;

    check-cast v0, Lo4/a;

    iget-object v1, p0, LC/g;->K:Ljava/lang/Object;

    check-cast v1, LT3/e;

    iget-object v2, v0, Li4/e;->b:Ljava/lang/Object;

    check-cast v2, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    move-result v2

    if-ltz v2, :cond_1

    if-nez v2, :cond_0

    monitor-enter v0

    const/4 v2, 0x1

    :try_start_0
    sput-boolean v2, Lo4/a;->i:Z

    iget-object v2, v0, Lo4/a;->d:Lo4/d;

    invoke-interface {v2}, Lo4/d;->c()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    iget-object v0, v0, Li4/e;->c:Ljava/io/Serializable;

    check-cast v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    goto :goto_0

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1

    :cond_0
    :goto_0
    sget-object v0, LN3/o;->I:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    sget-object v0, LN3/u;->a:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, LT3/e;->b(Ljava/lang/Object;)V

    return-void

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method private final d()V
    .locals 8

    const/16 v0, 0x12

    const/4 v1, 0x0

    iget-object v2, p0, LC/g;->K:Ljava/lang/Object;

    check-cast v2, Lt3/n;

    iget-boolean v2, v2, Lt3/n;->J:Z

    if-nez v2, :cond_0

    return-void

    :cond_0
    iget-object v2, p0, LC/g;->J:Ljava/lang/Object;

    check-cast v2, Lt3/D;

    iget-object v2, v2, Lt3/D;->b:Lr3/a;

    iget v3, v2, Lr3/a;->J:I

    const/4 v4, 0x1

    if-eqz v3, :cond_1

    iget-object v3, v2, Lr3/a;->K:Landroid/app/PendingIntent;

    if-eqz v3, :cond_1

    move v3, v4

    goto :goto_0

    :cond_1
    move v3, v1

    :goto_0
    if-eqz v3, :cond_2

    iget-object v0, p0, LC/g;->K:Ljava/lang/Object;

    check-cast v0, Lt3/n;

    iget-object v3, v0, Lcom/google/android/gms/common/api/internal/LifecycleCallback;->I:Ljava/lang/Object;

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/internal/LifecycleCallback;->a()Landroid/app/Activity;

    move-result-object v0

    iget-object v2, v2, Lr3/a;->K:Landroid/app/PendingIntent;

    invoke-static {v2}, Lu3/s;->f(Ljava/lang/Object;)V

    iget-object v5, p0, LC/g;->J:Ljava/lang/Object;

    check-cast v5, Lt3/D;

    iget v5, v5, Lt3/D;->a:I

    sget v6, Lcom/google/android/gms/common/api/GoogleApiActivity;->J:I

    new-instance v6, Landroid/content/Intent;

    const-class v7, Lcom/google/android/gms/common/api/GoogleApiActivity;

    invoke-direct {v6, v0, v7}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "pending_intent"

    invoke-virtual {v6, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string v0, "failing_client_id"

    invoke-virtual {v6, v0, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v0, "notify_manager"

    invoke-virtual {v6, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    invoke-interface {v3, v6, v4}, Lt3/g;->startActivityForResult(Landroid/content/Intent;I)V

    return-void

    :cond_2
    iget-object v3, p0, LC/g;->K:Ljava/lang/Object;

    check-cast v3, Lt3/n;

    invoke-virtual {v3}, Lcom/google/android/gms/common/api/internal/LifecycleCallback;->a()Landroid/app/Activity;

    move-result-object v5

    iget v6, v2, Lr3/a;->J:I

    iget-object v3, v3, Lt3/n;->M:Lr3/d;

    const/4 v7, 0x0

    invoke-virtual {v3, v6, v5, v7}, Lr3/e;->a(ILandroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    if-eqz v3, :cond_3

    iget-object v0, p0, LC/g;->K:Ljava/lang/Object;

    check-cast v0, Lt3/n;

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/internal/LifecycleCallback;->a()Landroid/app/Activity;

    move-result-object v1

    iget-object v3, v0, Lcom/google/android/gms/common/api/internal/LifecycleCallback;->I:Ljava/lang/Object;

    iget v2, v2, Lr3/a;->J:I

    iget-object v4, p0, LC/g;->K:Ljava/lang/Object;

    check-cast v4, Lt3/n;

    iget-object v0, v0, Lt3/n;->M:Lr3/d;

    invoke-virtual {v0, v1, v3, v2, v4}, Lr3/d;->g(Landroid/app/Activity;Lt3/g;ILandroid/content/DialogInterface$OnCancelListener;)V

    return-void

    :cond_3
    iget v3, v2, Lr3/a;->J:I

    if-ne v3, v0, :cond_9

    iget-object v2, p0, LC/g;->K:Ljava/lang/Object;

    check-cast v2, Lt3/n;

    iget-object v3, v2, Lt3/n;->M:Lr3/d;

    invoke-virtual {v2}, Lcom/google/android/gms/common/api/internal/LifecycleCallback;->a()Landroid/app/Activity;

    move-result-object v5

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Landroid/widget/ProgressBar;

    const v6, 0x101007a

    invoke-direct {v3, v5, v7, v6}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-virtual {v3, v4}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    invoke-virtual {v3, v1}, Landroid/view/View;->setVisibility(I)V

    new-instance v4, Landroid/app/AlertDialog$Builder;

    invoke-direct {v4, v5}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    invoke-static {v5, v0}, Lu3/l;->b(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const-string v3, ""

    invoke-virtual {v4, v3, v7}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v4}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v3

    const-string v4, "GooglePlayServicesUpdatingDialog"

    invoke-static {v5, v3, v4, v2}, Lr3/d;->e(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;Landroid/content/DialogInterface$OnCancelListener;)V

    iget-object v2, p0, LC/g;->K:Ljava/lang/Object;

    check-cast v2, Lt3/n;

    invoke-virtual {v2}, Lcom/google/android/gms/common/api/internal/LifecycleCallback;->a()Landroid/app/Activity;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    new-instance v5, Lk/t;

    invoke-direct {v5, v0, p0, v3, v1}, Lk/t;-><init>(ILjava/lang/Object;Ljava/lang/Object;Z)V

    iget-object v0, v2, Lt3/n;->M:Lr3/d;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.PACKAGE_ADDED"

    invoke-direct {v0, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const-string v2, "package"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    new-instance v2, Lt3/s;

    invoke-direct {v2, v5}, Lt3/s;-><init>(Lk/t;)V

    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x21

    if-lt v5, v6, :cond_5

    if-lt v5, v6, :cond_4

    const/4 v1, 0x2

    :cond_4
    invoke-virtual {v4, v2, v0, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    goto :goto_1

    :cond_5
    invoke-virtual {v4, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    :goto_1
    iput-object v4, v2, Lt3/s;->a:Landroid/content/Context;

    invoke-static {v4}, Lr3/f;->a(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_8

    iget-object v0, p0, LC/g;->K:Ljava/lang/Object;

    check-cast v0, Lt3/n;

    iget-object v1, v0, Lt3/n;->K:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1, v7}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    iget-object v0, v0, Lt3/n;->O:Lt3/d;

    iget-object v0, v0, Lt3/d;->n:LK3/d;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    invoke-virtual {v3}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {v3}, Landroid/app/Dialog;->dismiss()V

    :cond_6
    monitor-enter v2

    :try_start_0
    iget-object v0, v2, Lt3/s;->a:Landroid/content/Context;

    if-eqz v0, :cond_7

    invoke-virtual {v0, v2}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    goto :goto_2

    :catchall_0
    move-exception v0

    goto :goto_3

    :cond_7
    :goto_2
    iput-object v7, v2, Lt3/s;->a:Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v2

    goto :goto_4

    :goto_3
    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :cond_8
    :goto_4
    return-void

    :cond_9
    iget-object v0, p0, LC/g;->K:Ljava/lang/Object;

    check-cast v0, Lt3/n;

    iget-object v1, p0, LC/g;->J:Ljava/lang/Object;

    check-cast v1, Lt3/D;

    iget v1, v1, Lt3/D;->a:I

    iget-object v3, v0, Lt3/n;->K:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v3, v7}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    iget-object v0, v0, Lt3/n;->O:Lt3/d;

    invoke-virtual {v0, v2, v1}, Lt3/d;->h(Lr3/a;I)V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 18

    move-object/from16 v1, p0

    const/4 v2, 0x1

    const/4 v0, 0x4

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x0

    iget v7, v1, LC/g;->I:I

    packed-switch v7, :pswitch_data_0

    iget-object v2, v1, LC/g;->K:Ljava/lang/Object;

    check-cast v2, Lt3/F;

    iget v5, v2, Lt3/F;->B0:I

    iget-object v7, v1, LC/g;->J:Ljava/lang/Object;

    check-cast v7, Lt3/n;

    if-lez v5, :cond_1

    iget-object v5, v2, Lt3/F;->C0:Landroid/os/Bundle;

    if-eqz v5, :cond_0

    const-string v6, "ConnectionlessLifecycleHelper"

    invoke-virtual {v5, v6}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v6

    :cond_0
    invoke-virtual {v7, v6}, Lt3/n;->c(Landroid/os/Bundle;)V

    :cond_1
    iget v5, v2, Lt3/F;->B0:I

    if-lt v5, v4, :cond_2

    invoke-virtual {v7}, Lt3/n;->f()V

    :cond_2
    iget v4, v2, Lt3/F;->B0:I

    if-lt v4, v3, :cond_3

    invoke-virtual {v7}, Lt3/n;->d()V

    :cond_3
    iget v2, v2, Lt3/F;->B0:I

    if-lt v2, v0, :cond_4

    invoke-virtual {v7}, Lt3/n;->g()V

    :cond_4
    return-void

    :pswitch_0
    iget-object v2, v1, LC/g;->K:Ljava/lang/Object;

    check-cast v2, Lt3/E;

    iget v5, v2, Lt3/E;->J:I

    iget-object v7, v1, LC/g;->J:Ljava/lang/Object;

    check-cast v7, Lt3/n;

    if-lez v5, :cond_6

    iget-object v5, v2, Lt3/E;->K:Landroid/os/Bundle;

    if-eqz v5, :cond_5

    const-string v6, "ConnectionlessLifecycleHelper"

    invoke-virtual {v5, v6}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v6

    :cond_5
    invoke-virtual {v7, v6}, Lt3/n;->c(Landroid/os/Bundle;)V

    :cond_6
    iget v5, v2, Lt3/E;->J:I

    if-lt v5, v4, :cond_7

    invoke-virtual {v7}, Lt3/n;->f()V

    :cond_7
    iget v4, v2, Lt3/E;->J:I

    if-lt v4, v3, :cond_8

    invoke-virtual {v7}, Lt3/n;->d()V

    :cond_8
    iget v2, v2, Lt3/E;->J:I

    if-lt v2, v0, :cond_9

    invoke-virtual {v7}, Lt3/n;->g()V

    :cond_9
    return-void

    :pswitch_1
    invoke-direct/range {p0 .. p0}, LC/g;->d()V

    return-void

    :pswitch_2
    iget-object v3, v1, LC/g;->J:Ljava/lang/Object;

    check-cast v3, LS3/f;

    iget-object v7, v3, LS3/f;->J:Lr3/a;

    iget v8, v7, Lr3/a;->J:I

    if-nez v8, :cond_a

    goto :goto_0

    :cond_a
    move v2, v5

    :goto_0
    iget-object v5, v1, LC/g;->K:Ljava/lang/Object;

    check-cast v5, Lt3/y;

    if-eqz v2, :cond_10

    iget-object v2, v3, LS3/f;->K:Lu3/o;

    invoke-static {v2}, Lu3/s;->f(Ljava/lang/Object;)V

    iget-object v3, v2, Lu3/o;->K:Lr3/a;

    iget v7, v3, Lr3/a;->J:I

    if-nez v7, :cond_f

    iget-object v3, v5, Lt3/y;->h:LL/e;

    iget-object v2, v2, Lu3/o;->J:Landroid/os/IBinder;

    if-nez v2, :cond_b

    goto :goto_2

    :cond_b
    sget v6, Lu3/a;->b:I

    const-string v6, "com.google.android.gms.common.internal.IAccountAccessor"

    invoke-interface {v2, v6}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v7

    instance-of v8, v7, Lu3/e;

    if-eqz v8, :cond_c

    check-cast v7, Lu3/e;

    :goto_1
    move-object v6, v7

    goto :goto_2

    :cond_c
    new-instance v7, Lu3/D;

    invoke-direct {v7, v2, v6, v4}, LJ3/a;-><init>(Landroid/os/IBinder;Ljava/lang/String;I)V

    goto :goto_1

    :goto_2
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v6, :cond_e

    iget-object v2, v5, Lt3/y;->e:Ljava/util/Set;

    if-nez v2, :cond_d

    goto :goto_3

    :cond_d
    iput-object v6, v3, LL/e;->d:Ljava/lang/Object;

    iput-object v2, v3, LL/e;->e:Ljava/lang/Object;

    iget-boolean v0, v3, LL/e;->a:Z

    if-eqz v0, :cond_11

    iget-object v0, v3, LL/e;->b:Ljava/lang/Object;

    check-cast v0, Ls3/c;

    invoke-interface {v0, v6, v2}, Ls3/c;->i(Lu3/e;Ljava/util/Set;)V

    goto :goto_4

    :cond_e
    :goto_3
    new-instance v2, Ljava/lang/Exception;

    invoke-direct {v2}, Ljava/lang/Exception;-><init>()V

    const-string v4, "GoogleApiManager"

    const-string v6, "Received null response from onSignInSuccess"

    invoke-static {v4, v6, v2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    new-instance v2, Lr3/a;

    invoke-direct {v2, v0}, Lr3/a;-><init>(I)V

    invoke-virtual {v3, v2}, LL/e;->d(Lr3/a;)V

    goto :goto_4

    :cond_f
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/Exception;

    invoke-direct {v2}, Ljava/lang/Exception;-><init>()V

    const-string v4, "Sign-in succeeded with resolve account failure: "

    invoke-virtual {v4, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "SignInCoordinator"

    invoke-static {v4, v0, v2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    iget-object v0, v5, Lt3/y;->h:LL/e;

    invoke-virtual {v0, v3}, LL/e;->d(Lr3/a;)V

    iget-object v0, v5, Lt3/y;->g:LS3/a;

    invoke-interface {v0}, Ls3/c;->j()V

    goto :goto_5

    :cond_10
    iget-object v0, v5, Lt3/y;->h:LL/e;

    invoke-virtual {v0, v7}, LL/e;->d(Lr3/a;)V

    :cond_11
    :goto_4
    iget-object v0, v5, Lt3/y;->g:LS3/a;

    invoke-interface {v0}, Ls3/c;->j()V

    :goto_5
    return-void

    :pswitch_3
    iget-object v0, v1, LC/g;->K:Ljava/lang/Object;

    check-cast v0, LL/e;

    iget-object v3, v0, LL/e;->f:Ljava/lang/Object;

    check-cast v3, Lt3/d;

    iget-object v3, v3, Lt3/d;->j:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v4, v0, LL/e;->c:Ljava/lang/Object;

    check-cast v4, Lt3/a;

    invoke-virtual {v3, v4}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lt3/p;

    if-nez v3, :cond_12

    goto :goto_6

    :cond_12
    iget-object v4, v1, LC/g;->J:Ljava/lang/Object;

    check-cast v4, Lr3/a;

    iget v7, v4, Lr3/a;->J:I

    if-nez v7, :cond_13

    move v5, v2

    :cond_13
    if-eqz v5, :cond_15

    iput-boolean v2, v0, LL/e;->a:Z

    iget-object v2, v0, LL/e;->b:Ljava/lang/Object;

    check-cast v2, Ls3/c;

    invoke-interface {v2}, Ls3/c;->l()Z

    move-result v4

    if-eqz v4, :cond_14

    iget-boolean v3, v0, LL/e;->a:Z

    if-eqz v3, :cond_16

    iget-object v3, v0, LL/e;->d:Ljava/lang/Object;

    check-cast v3, Lu3/e;

    if-eqz v3, :cond_16

    iget-object v0, v0, LL/e;->e:Ljava/lang/Object;

    check-cast v0, Ljava/util/Set;

    invoke-interface {v2, v3, v0}, Ls3/c;->i(Lu3/e;Ljava/util/Set;)V

    goto :goto_6

    :cond_14
    :try_start_0
    invoke-interface {v2}, Ls3/c;->h()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v2, v6, v0}, Ls3/c;->i(Lu3/e;Ljava/util/Set;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_6

    :catch_0
    move-exception v0

    const-string v4, "GoogleApiManager"

    const-string v5, "Failed to get service from broker. "

    invoke-static {v4, v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const-string v0, "Failed to get service from broker."

    invoke-interface {v2, v0}, Ls3/c;->k(Ljava/lang/String;)V

    new-instance v0, Lr3/a;

    const/16 v2, 0xa

    invoke-direct {v0, v2}, Lr3/a;-><init>(I)V

    invoke-virtual {v3, v0, v6}, Lt3/p;->o(Lr3/a;Ljava/lang/RuntimeException;)V

    goto :goto_6

    :cond_15
    invoke-virtual {v3, v4, v6}, Lt3/p;->o(Lr3/a;Ljava/lang/RuntimeException;)V

    :cond_16
    :goto_6
    return-void

    :pswitch_4
    iget-object v0, v1, LC/g;->K:Ljava/lang/Object;

    check-cast v0, Lk/i;

    iget-object v2, v0, Lk/i;->K:Lj/h;

    if-eqz v2, :cond_18

    iget-object v2, v2, Lj/h;->e:Lh4/c;

    if-eqz v2, :cond_18

    iget-object v2, v2, Lh4/c;->J:Ljava/lang/Object;

    check-cast v2, Landroidx/appcompat/widget/ActionMenuView;

    iget-object v2, v2, Landroidx/appcompat/widget/ActionMenuView;->e0:Lq3/i;

    if-eqz v2, :cond_18

    iget-object v2, v2, Lq3/i;->J:Ljava/lang/Object;

    check-cast v2, Landroidx/appcompat/widget/Toolbar;

    iget-object v3, v2, Landroidx/appcompat/widget/Toolbar;->I:Landroidx/appcompat/widget/ActionMenuView;

    iget-object v3, v3, Landroidx/appcompat/widget/ActionMenuView;->d0:Lk/i;

    if-eqz v3, :cond_17

    iget-object v3, v3, Lk/i;->Z:Lk/f;

    if-eqz v3, :cond_17

    invoke-virtual {v3}, Lj/m;->b()Z

    move-result v3

    if-eqz v3, :cond_17

    goto :goto_8

    :cond_17
    iget-object v2, v2, Landroidx/appcompat/widget/Toolbar;->r0:LB/d;

    iget-object v2, v2, LB/d;->K:Ljava/lang/Object;

    check-cast v2, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_7
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_18

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ln2/t;

    iget-object v3, v3, Ln2/t;->a:Ln2/z;

    invoke-virtual {v3}, Ln2/z;->s()Z

    goto :goto_7

    :cond_18
    :goto_8
    iget-object v2, v0, Lk/i;->O:Landroidx/appcompat/widget/ActionMenuView;

    if-eqz v2, :cond_1b

    invoke-virtual {v2}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v2

    if-eqz v2, :cond_1b

    iget-object v2, v1, LC/g;->J:Ljava/lang/Object;

    check-cast v2, Lk/f;

    invoke-virtual {v2}, Lj/m;->b()Z

    move-result v3

    if-eqz v3, :cond_19

    goto :goto_9

    :cond_19
    iget-object v3, v2, Lj/m;->e:Landroid/view/View;

    if-nez v3, :cond_1a

    goto :goto_a

    :cond_1a
    invoke-virtual {v2, v5, v5, v5, v5}, Lj/m;->d(IIZZ)V

    :goto_9
    iput-object v2, v0, Lk/i;->Z:Lk/f;

    :cond_1b
    :goto_a
    iput-object v6, v0, Lk/i;->b0:LC/g;

    return-void

    :pswitch_5
    iget-object v0, v1, LC/g;->J:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, LD/j;

    iget-object v0, v2, LD/j;->e:Ljava/lang/Object;

    check-cast v0, Ljava/util/concurrent/atomic/AtomicReference;

    iget-object v3, v2, LD/j;->e:Ljava/lang/Object;

    check-cast v3, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Thread;

    if-nez v0, :cond_1c

    iget-object v0, v1, LC/g;->K:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Runnable;

    :try_start_1
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-virtual {v3, v6}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    invoke-virtual {v2}, LD/j;->c()V

    return-void

    :catchall_0
    move-exception v0

    move-object v4, v0

    :try_start_2
    invoke-virtual {v3, v6}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    invoke-virtual {v2}, LD/j;->c()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_b

    :catchall_1
    move-exception v0

    invoke-virtual {v4, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_b
    throw v4

    :cond_1c
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    :pswitch_6
    invoke-direct/range {p0 .. p0}, LC/g;->c()V

    return-void

    :pswitch_7
    iget-object v0, v1, LC/g;->J:Ljava/lang/Object;

    check-cast v0, Ljava/util/concurrent/Callable;

    iget-object v2, v1, LC/g;->K:Ljava/lang/Object;

    check-cast v2, LT3/e;

    :try_start_3
    invoke-interface {v0}, Ljava/util/concurrent/Callable;->call()Ljava/lang/Object;

    move-result-object v0
    :try_end_3
    .catch Le4/a; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    invoke-virtual {v2, v0}, LT3/e;->b(Ljava/lang/Object;)V

    goto :goto_c

    :catch_1
    move-exception v0

    move-object v3, v0

    new-instance v0, Le4/a;

    const-string v4, "Internal error has occurred when executing ML Kit tasks"

    invoke-direct {v0, v4, v3}, Le4/a;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    invoke-virtual {v2, v0}, LT3/e;->a(Ljava/lang/Exception;)V

    goto :goto_c

    :catch_2
    move-exception v0

    move-object v3, v0

    invoke-virtual {v2, v3}, LT3/e;->a(Ljava/lang/Exception;)V

    :goto_c
    return-void

    :pswitch_8
    iget-object v0, v1, LC/g;->J:Ljava/lang/Object;

    check-cast v0, Ljava/lang/ref/ReferenceQueue;

    :catch_3
    :goto_d
    iget-object v2, v1, LC/g;->K:Ljava/lang/Object;

    check-cast v2, Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1e

    :try_start_4
    invoke-virtual {v0}, Ljava/lang/ref/ReferenceQueue;->remove()Ljava/lang/ref/Reference;

    move-result-object v2

    check-cast v2, Li4/k;

    iget-object v3, v2, Li4/k;->a:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1d

    goto :goto_d

    :cond_1d
    invoke-virtual {v2}, Ljava/lang/ref/Reference;->clear()V

    iget-object v2, v2, Li4/k;->b:Li2/l;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_3

    goto :goto_d

    :cond_1e
    return-void

    :pswitch_9
    sget v0, Lcom/google/android/datatransport/runtime/scheduling/jobscheduling/JobInfoSchedulerService;->I:I

    iget-object v0, v1, LC/g;->J:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/datatransport/runtime/scheduling/jobscheduling/JobInfoSchedulerService;

    iget-object v2, v1, LC/g;->K:Ljava/lang/Object;

    check-cast v2, Landroid/app/job/JobParameters;

    invoke-virtual {v0, v2, v5}, Landroid/app/job/JobService;->jobFinished(Landroid/app/job/JobParameters;Z)V

    return-void

    :cond_1f
    :pswitch_a
    :try_start_5
    iget-object v0, v1, LC/g;->J:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_e

    :catchall_2
    move-exception v0

    sget-object v3, LB4/j;->I:LB4/j;

    invoke-static {v3, v0}, LU4/y;->m(LB4/i;Ljava/lang/Throwable;)V

    :goto_e
    iget-object v0, v1, LC/g;->K:Ljava/lang/Object;

    check-cast v0, LZ4/h;

    invoke-virtual {v0}, LZ4/h;->B()Ljava/lang/Runnable;

    move-result-object v3

    if-nez v3, :cond_20

    goto :goto_f

    :cond_20
    iput-object v3, v1, LC/g;->J:Ljava/lang/Object;

    add-int/2addr v5, v2

    const/16 v3, 0x10

    if-lt v5, v3, :cond_1f

    iget-object v2, v0, LZ4/h;->K:Lb5/l;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2, v0, v1}, Lb5/l;->y(LB4/i;Ljava/lang/Runnable;)V

    :goto_f
    return-void

    :pswitch_b
    invoke-direct/range {p0 .. p0}, LC/g;->b()V

    return-void

    :pswitch_c
    invoke-direct/range {p0 .. p0}, LC/g;->a()V

    return-void

    :pswitch_d
    iget-object v0, v1, LC/g;->J:Ljava/lang/Object;

    check-cast v0, LU4/g;

    iget-object v2, v1, LC/g;->K:Ljava/lang/Object;

    check-cast v2, LV4/d;

    invoke-virtual {v0, v2}, LU4/g;->D(LU4/s;)V

    return-void

    :pswitch_e
    iget-object v0, v1, LC/g;->K:Ljava/lang/Object;

    check-cast v0, LT3/g;

    iget-object v2, v0, LT3/g;->c:Ljava/lang/Object;

    monitor-enter v2

    :try_start_6
    iget-object v0, v1, LC/g;->K:Ljava/lang/Object;

    check-cast v0, LT3/g;

    iget-object v0, v0, LT3/g;->d:Ljava/lang/Object;

    check-cast v0, LT3/d;

    if-eqz v0, :cond_21

    iget-object v3, v1, LC/g;->J:Ljava/lang/Object;

    check-cast v3, LT3/j;

    invoke-virtual {v3}, LT3/j;->c()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v0, v3}, LT3/d;->onSuccess(Ljava/lang/Object;)V

    goto :goto_10

    :catchall_3
    move-exception v0

    goto :goto_11

    :cond_21
    :goto_10
    monitor-exit v2

    return-void

    :goto_11
    monitor-exit v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    throw v0

    :pswitch_f
    iget-object v0, v1, LC/g;->K:Ljava/lang/Object;

    check-cast v0, LT3/g;

    iget-object v2, v0, LT3/g;->c:Ljava/lang/Object;

    monitor-enter v2

    :try_start_7
    iget-object v0, v1, LC/g;->K:Ljava/lang/Object;

    check-cast v0, LT3/g;

    iget-object v0, v0, LT3/g;->d:Ljava/lang/Object;

    check-cast v0, LT3/c;

    if-eqz v0, :cond_22

    iget-object v3, v1, LC/g;->J:Ljava/lang/Object;

    check-cast v3, LT3/j;

    iget-object v4, v3, LT3/j;->a:Ljava/lang/Object;

    monitor-enter v4
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    :try_start_8
    iget-object v3, v3, LT3/j;->f:Ljava/lang/Exception;

    monitor-exit v4
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    :try_start_9
    invoke-static {v3}, Lu3/s;->f(Ljava/lang/Object;)V

    invoke-interface {v0, v3}, LT3/c;->onFailure(Ljava/lang/Exception;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    goto :goto_12

    :catchall_4
    move-exception v0

    goto :goto_13

    :catchall_5
    move-exception v0

    :try_start_a
    monitor-exit v4
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    :try_start_b
    throw v0

    :cond_22
    :goto_12
    monitor-exit v2

    return-void

    :goto_13
    monitor-exit v2
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    throw v0

    :pswitch_10
    iget-object v0, v1, LC/g;->K:Ljava/lang/Object;

    check-cast v0, LT3/g;

    iget-object v2, v0, LT3/g;->c:Ljava/lang/Object;

    monitor-enter v2

    :try_start_c
    iget-object v0, v1, LC/g;->K:Ljava/lang/Object;

    check-cast v0, LT3/g;

    iget-object v0, v0, LT3/g;->d:Ljava/lang/Object;

    check-cast v0, LT3/b;

    iget-object v3, v1, LC/g;->J:Ljava/lang/Object;

    check-cast v3, LT3/j;

    invoke-interface {v0, v3}, LT3/b;->f(LT3/j;)V

    monitor-exit v2

    return-void

    :catchall_6
    move-exception v0

    monitor-exit v2
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    throw v0

    :pswitch_11
    iget-object v0, v1, LC/g;->J:Ljava/lang/Object;

    check-cast v0, LH/l;

    iget-object v2, v1, LC/g;->K:Ljava/lang/Object;

    invoke-virtual {v0, v2}, LH/l;->a(Ljava/lang/Object;)V

    return-void

    :pswitch_12
    iget-object v0, v1, LC/g;->J:Ljava/lang/Object;

    check-cast v0, LC/f;

    iget-object v0, v0, LC/f;->J:Ljava/lang/Object;

    check-cast v0, LM1/b;

    if-eqz v0, :cond_23

    iget-object v2, v1, LC/g;->K:Ljava/lang/Object;

    check-cast v2, Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, LM1/b;->h(Landroid/graphics/Typeface;)V

    :cond_23
    return-void

    :pswitch_13
    iget-object v0, v1, LC/g;->J:Ljava/lang/Object;

    check-cast v0, LP3/V7;

    iget-object v2, v0, LP3/V7;->j:Ljava/util/HashMap;

    sget-object v4, LP3/D5;->R1:LP3/D5;

    invoke-virtual {v2, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    move-object v13, v7

    check-cast v13, LP3/j;

    if-eqz v13, :cond_2a

    iget-object v7, v13, LP3/i;->I:LP3/d;

    if-nez v7, :cond_24

    new-instance v7, LP3/d;

    iget-object v8, v13, LP3/j;->K:LP3/o;

    invoke-direct {v7, v13, v8}, LP3/d;-><init>(LP3/j;LP3/o;)V

    iput-object v7, v13, LP3/i;->I:LP3/d;

    :cond_24
    invoke-virtual {v7}, LP3/d;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_14
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_29

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    new-instance v8, Ljava/util/ArrayList;

    iget-object v9, v13, LP3/j;->K:LP3/o;

    invoke-virtual {v9, v7}, LP3/o;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Collection;

    if-nez v9, :cond_25

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9, v3}, Ljava/util/ArrayList;-><init>(I)V

    :cond_25
    check-cast v9, Ljava/util/List;

    instance-of v10, v9, Ljava/util/RandomAccess;

    if-eqz v10, :cond_26

    new-instance v10, LP3/e;

    invoke-direct {v10, v13, v7, v9, v6}, LP3/g;-><init>(LP3/j;Ljava/lang/Object;Ljava/util/List;LP3/g;)V

    goto :goto_15

    :cond_26
    new-instance v10, LP3/g;

    invoke-direct {v10, v13, v7, v9, v6}, LP3/g;-><init>(LP3/j;Ljava/lang/Object;Ljava/util/List;LP3/g;)V

    :goto_15
    invoke-direct {v8, v10}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v8}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    new-instance v9, LP3/j5;

    invoke-direct {v9}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v10

    const-wide/16 v11, 0x0

    :goto_16
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_27

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Long;

    invoke-virtual {v15}, Ljava/lang/Long;->longValue()J

    move-result-wide v15

    add-long/2addr v11, v15

    goto :goto_16

    :cond_27
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v10

    move-object/from16 v16, v4

    int-to-long v3, v10

    div-long/2addr v11, v3

    const-wide v3, 0x7fffffffffffffffL

    and-long v10, v11, v3

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    iput-object v10, v9, LP3/j5;->K:Ljava/lang/Object;

    const-wide/high16 v10, 0x4059000000000000L    # 100.0

    invoke-static {v8, v10, v11}, LP3/V7;->a(Ljava/util/ArrayList;D)J

    move-result-wide v10

    and-long/2addr v10, v3

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    iput-object v10, v9, LP3/j5;->I:Ljava/lang/Object;

    const-wide v10, 0x4052c00000000000L    # 75.0

    invoke-static {v8, v10, v11}, LP3/V7;->a(Ljava/util/ArrayList;D)J

    move-result-wide v10

    and-long/2addr v10, v3

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    iput-object v10, v9, LP3/j5;->N:Ljava/lang/Object;

    const-wide/high16 v10, 0x4049000000000000L    # 50.0

    invoke-static {v8, v10, v11}, LP3/V7;->a(Ljava/util/ArrayList;D)J

    move-result-wide v10

    and-long/2addr v10, v3

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    iput-object v10, v9, LP3/j5;->M:Ljava/lang/Object;

    const-wide/high16 v10, 0x4039000000000000L    # 25.0

    invoke-static {v8, v10, v11}, LP3/V7;->a(Ljava/util/ArrayList;D)J

    move-result-wide v10

    and-long/2addr v10, v3

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    iput-object v10, v9, LP3/j5;->L:Ljava/lang/Object;

    const-wide/16 v10, 0x0

    invoke-static {v8, v10, v11}, LP3/V7;->a(Ljava/util/ArrayList;D)J

    move-result-wide v10

    and-long/2addr v3, v10

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    iput-object v3, v9, LP3/j5;->J:Ljava/lang/Object;

    new-instance v3, LP3/k5;

    invoke-direct {v3, v9}, LP3/k5;-><init>(LP3/j5;)V

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v4

    iget-object v8, v1, LC/g;->K:Ljava/lang/Object;

    check-cast v8, LC/f;

    check-cast v7, LP3/B0;

    new-instance v9, LP3/j5;

    invoke-direct {v9}, Ljava/lang/Object;-><init>()V

    iget-object v8, v8, LC/f;->J:Ljava/lang/Object;

    check-cast v8, Lo4/a;

    iget-object v8, v8, Lo4/a;->g:Lp4/a;

    invoke-virtual {v8}, Lp4/a;->a()Z

    move-result v8

    if-eqz v8, :cond_28

    sget-object v8, LP3/B5;->K:LP3/B5;

    goto :goto_17

    :cond_28
    sget-object v8, LP3/B5;->J:LP3/B5;

    :goto_17
    iput-object v8, v9, LP3/j5;->K:Ljava/lang/Object;

    new-instance v8, LP3/A0;

    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    const v10, 0x7fffffff

    and-int/2addr v4, v10

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iput-object v4, v8, LP3/A0;->b:Ljava/lang/Object;

    iput-object v7, v8, LP3/A0;->a:Ljava/lang/Object;

    iput-object v3, v8, LP3/A0;->c:Ljava/lang/Object;

    new-instance v3, LP3/C0;

    invoke-direct {v3, v8}, LP3/C0;-><init>(LP3/A0;)V

    iput-object v3, v9, LP3/j5;->N:Ljava/lang/Object;

    new-instance v3, LF0/A;

    invoke-direct {v3, v9, v5}, LF0/A;-><init>(LP3/j5;I)V

    invoke-virtual {v0}, LP3/V7;->c()Ljava/lang/String;

    move-result-object v11

    sget-object v4, Li4/l;->I:Li4/l;

    new-instance v12, LP3/R7;

    const/16 v17, 0x0

    move-object v7, v12

    move-object v8, v0

    move-object v9, v3

    move-object/from16 v10, v16

    move-object v3, v12

    move/from16 v12, v17

    invoke-direct/range {v7 .. v12}, LP3/R7;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v4, v3}, Li4/l;->execute(Ljava/lang/Runnable;)V

    move-object/from16 v4, v16

    const/4 v3, 0x3

    goto/16 :goto_14

    :cond_29
    move-object v3, v4

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2a
    return-void

    :pswitch_14
    :try_start_d
    iget-object v0, v1, LC/g;->K:Ljava/lang/Object;

    check-cast v0, LC/b;

    iget-object v2, v1, LC/g;->J:Ljava/lang/Object;

    check-cast v2, LW3/a;

    invoke-static {v2}, LC/h;->b(Ljava/util/concurrent/Future;)Ljava/lang/Object;

    move-result-object v2

    iget-object v0, v0, LC/d;->J:LI1/i;

    if-eqz v0, :cond_2b

    invoke-virtual {v0, v2}, LI1/i;->a(Ljava/lang/Object;)Z
    :try_end_d
    .catch Ljava/util/concurrent/CancellationException; {:try_start_d .. :try_end_d} :catch_5
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_d .. :try_end_d} :catch_4
    .catchall {:try_start_d .. :try_end_d} :catchall_7

    goto :goto_18

    :catchall_7
    move-exception v0

    goto :goto_19

    :catch_4
    move-exception v0

    :try_start_e
    iget-object v2, v1, LC/g;->K:Ljava/lang/Object;

    check-cast v2, LC/b;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    iget-object v2, v2, LC/d;->J:LI1/i;

    if-eqz v2, :cond_2b

    invoke-virtual {v2, v0}, LI1/i;->b(Ljava/lang/Throwable;)Z

    goto :goto_18

    :catch_5
    iget-object v0, v1, LC/g;->K:Ljava/lang/Object;

    check-cast v0, LC/b;

    invoke-virtual {v0, v5}, LC/b;->cancel(Z)Z
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_7

    :cond_2b
    :goto_18
    iget-object v0, v1, LC/g;->K:Ljava/lang/Object;

    check-cast v0, LC/b;

    iput-object v6, v0, LC/b;->O:LW3/a;

    return-void

    :goto_19
    iget-object v2, v1, LC/g;->K:Ljava/lang/Object;

    check-cast v2, LC/b;

    iput-object v6, v2, LC/b;->O:LW3/a;

    throw v0

    :pswitch_15
    iget-object v0, v1, LC/g;->K:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, LC/c;

    :try_start_f
    iget-object v0, v1, LC/g;->J:Ljava/lang/Object;

    check-cast v0, LW3/a;

    invoke-static {v0}, LC/h;->a(LW3/a;)Ljava/lang/Object;

    move-result-object v0
    :try_end_f
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_f .. :try_end_f} :catch_8
    .catch Ljava/lang/RuntimeException; {:try_start_f .. :try_end_f} :catch_7
    .catch Ljava/lang/Error; {:try_start_f .. :try_end_f} :catch_6

    invoke-interface {v2, v0}, LC/c;->onSuccess(Ljava/lang/Object;)V

    goto :goto_1c

    :catch_6
    move-exception v0

    goto :goto_1a

    :catch_7
    move-exception v0

    goto :goto_1a

    :catch_8
    move-exception v0

    goto :goto_1b

    :goto_1a
    invoke-interface {v2, v0}, LC/c;->n(Ljava/lang/Throwable;)V

    goto :goto_1c

    :goto_1b
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v3

    if-nez v3, :cond_2c

    invoke-interface {v2, v0}, LC/c;->n(Ljava/lang/Throwable;)V

    goto :goto_1c

    :cond_2c
    invoke-interface {v2, v3}, LC/c;->n(Ljava/lang/Throwable;)V

    :goto_1c
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    iget v0, p0, LC/g;->I:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, LC/g;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, LC/g;->K:Ljava/lang/Object;

    check-cast v1, LC/c;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
