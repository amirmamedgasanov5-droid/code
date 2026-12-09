.class public final Lt3/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/os/Handler$Callback;


# static fields
.field public static final p:Lcom/google/android/gms/common/api/Status;

.field public static final q:Lcom/google/android/gms/common/api/Status;

.field public static final r:Ljava/lang/Object;

.field public static s:Lt3/d;


# instance fields
.field public a:J

.field public b:Z

.field public c:Lu3/j;

.field public d:Lw3/b;

.field public final e:Landroid/content/Context;

.field public final f:Lr3/d;

.field public final g:Lk/t;

.field public final h:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final i:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final j:Ljava/util/concurrent/ConcurrentHashMap;

.field public k:Lt3/n;

.field public final l:LO/g;

.field public final m:LO/g;

.field public final n:LK3/d;

.field public volatile o:Z


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lcom/google/android/gms/common/api/Status;

    const/4 v1, 0x4

    const-string v2, "Sign-out occurred while this API call was in progress."

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3, v3}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;Lr3/a;)V

    sput-object v0, Lt3/d;->p:Lcom/google/android/gms/common/api/Status;

    new-instance v0, Lcom/google/android/gms/common/api/Status;

    const-string v2, "The user must be signed in to make this API call."

    invoke-direct {v0, v1, v2, v3, v3}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;Lr3/a;)V

    sput-object v0, Lt3/d;->q:Lcom/google/android/gms/common/api/Status;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lt3/d;->r:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Looper;)V
    .locals 6

    sget-object v0, Lr3/d;->d:Lr3/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v1, 0x2710

    iput-wide v1, p0, Lt3/d;->a:J

    const/4 v1, 0x0

    iput-boolean v1, p0, Lt3/d;->b:Z

    new-instance v2, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v2, p0, Lt3/d;->h:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v2, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v2, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v2, p0, Lt3/d;->i:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v2, Ljava/util/concurrent/ConcurrentHashMap;

    const/4 v4, 0x5

    const/high16 v5, 0x3f400000    # 0.75f

    invoke-direct {v2, v4, v5, v3}, Ljava/util/concurrent/ConcurrentHashMap;-><init>(IFI)V

    iput-object v2, p0, Lt3/d;->j:Ljava/util/concurrent/ConcurrentHashMap;

    const/4 v2, 0x0

    iput-object v2, p0, Lt3/d;->k:Lt3/n;

    new-instance v2, LO/g;

    invoke-direct {v2, v1}, LO/g;-><init>(I)V

    iput-object v2, p0, Lt3/d;->l:LO/g;

    new-instance v2, LO/g;

    invoke-direct {v2, v1}, LO/g;-><init>(I)V

    iput-object v2, p0, Lt3/d;->m:LO/g;

    iput-boolean v3, p0, Lt3/d;->o:Z

    iput-object p1, p0, Lt3/d;->e:Landroid/content/Context;

    new-instance v2, LK3/d;

    const/4 v3, 0x0

    invoke-direct {v2, p2, p0, v3}, LK3/d;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;I)V

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    iput-object v2, p0, Lt3/d;->n:LK3/d;

    iput-object v0, p0, Lt3/d;->f:Lr3/d;

    new-instance p2, Lk/t;

    const/16 v0, 0x16

    invoke-direct {p2, v0}, Lk/t;-><init>(I)V

    iput-object p2, p0, Lt3/d;->g:Lk/t;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    sget-object p2, LO3/o;->d:Ljava/lang/Boolean;

    if-nez p2, :cond_0

    const-string p2, "android.hardware.type.automotive"

    invoke-virtual {p1, p2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    sput-object p1, LO3/o;->d:Ljava/lang/Boolean;

    :cond_0
    sget-object p1, LO3/o;->d:Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_1

    iput-boolean v1, p0, Lt3/d;->o:Z

    :cond_1
    const/4 p1, 0x6

    invoke-virtual {v2, p1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public static a()V
    .locals 3

    sget-object v0, Lt3/d;->r:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lt3/d;->s:Lt3/d;

    if-eqz v1, :cond_0

    iget-object v2, v1, Lt3/d;->i:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    iget-object v1, v1, Lt3/d;->n:LK3/d;

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/os/Handler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    :cond_0
    :goto_0
    monitor-exit v0

    return-void

    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static e(Lt3/a;Lr3/a;)Lcom/google/android/gms/common/api/Status;
    .locals 4

    new-instance v0, Lcom/google/android/gms/common/api/Status;

    iget-object p0, p0, Lt3/a;->b:Lk/t;

    iget-object p0, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "API: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " is not available on this device. Connection failed with: "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iget-object v1, p1, Lr3/a;->K:Landroid/app/PendingIntent;

    const/16 v2, 0x11

    invoke-direct {v0, v2, p0, v1, p1}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;Lr3/a;)V

    return-object v0
.end method

.method public static g(Landroid/content/Context;)Lt3/d;
    .locals 5

    sget-object v0, Lt3/d;->r:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lt3/d;->s:Lt3/d;

    if-nez v1, :cond_1

    sget-object v1, Lu3/C;->g:Ljava/lang/Object;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    sget-object v2, Lu3/C;->i:Landroid/os/HandlerThread;

    if-eqz v2, :cond_0

    monitor-exit v1

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :cond_0
    new-instance v2, Landroid/os/HandlerThread;

    const-string v3, "GoogleApiHandler"

    const/16 v4, 0x9

    invoke-direct {v2, v3, v4}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lu3/C;->i:Landroid/os/HandlerThread;

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    sget-object v2, Lu3/C;->i:Landroid/os/HandlerThread;

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    :try_start_2
    invoke-virtual {v2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    new-instance v2, Lt3/d;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sget-object v3, Lr3/d;->c:Ljava/lang/Object;

    invoke-direct {v2, p0, v1}, Lt3/d;-><init>(Landroid/content/Context;Landroid/os/Looper;)V

    sput-object v2, Lt3/d;->s:Lt3/d;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p0

    goto :goto_3

    :goto_1
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p0

    :cond_1
    :goto_2
    sget-object p0, Lt3/d;->s:Lt3/d;

    monitor-exit v0

    return-object p0

    :goto_3
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw p0
.end method


# virtual methods
.method public final b(Lt3/n;)V
    .locals 2

    sget-object v0, Lt3/d;->r:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lt3/d;->k:Lt3/n;

    if-eq v1, p1, :cond_0

    iput-object p1, p0, Lt3/d;->k:Lt3/n;

    iget-object v1, p0, Lt3/d;->l:LO/g;

    invoke-virtual {v1}, LO/g;->clear()V

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_0
    :goto_0
    iget-object v1, p0, Lt3/d;->l:LO/g;

    iget-object p1, p1, Lt3/n;->N:LO/g;

    invoke-virtual {v1, p1}, LO/g;->addAll(Ljava/util/Collection;)Z

    monitor-exit v0

    return-void

    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public final c()Z
    .locals 4

    iget-boolean v0, p0, Lt3/d;->b:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-static {}, Lu3/h;->b()Lu3/h;

    move-result-object v0

    iget-object v0, v0, Lu3/h;->a:Ljava/lang/Object;

    check-cast v0, Lu3/i;

    if-eqz v0, :cond_2

    iget-boolean v0, v0, Lu3/i;->J:Z

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    return v1

    :cond_2
    :goto_0
    iget-object v0, p0, Lt3/d;->g:Lk/t;

    iget-object v0, v0, Lk/t;->J:Ljava/lang/Object;

    check-cast v0, Landroid/util/SparseIntArray;

    const v2, 0xc1fa340

    const/4 v3, -0x1

    invoke-virtual {v0, v2, v3}, Landroid/util/SparseIntArray;->get(II)I

    move-result v0

    if-eq v0, v3, :cond_4

    if-nez v0, :cond_3

    goto :goto_1

    :cond_3
    return v1

    :cond_4
    :goto_1
    const/4 v0, 0x1

    return v0
.end method

.method public final d(Lr3/a;I)Z
    .locals 7

    iget-object v0, p0, Lt3/d;->f:Lr3/d;

    iget-object v1, p0, Lt3/d;->e:Landroid/content/Context;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-class v2, LC3/a;

    monitor-enter v2

    :try_start_0
    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    sget-object v4, LC3/a;->a:Landroid/content/Context;

    const/4 v5, 0x0

    if-eqz v4, :cond_1

    sget-object v6, LC3/a;->b:Ljava/lang/Boolean;

    if-eqz v6, :cond_1

    if-eq v4, v3, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v2

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_5

    :cond_1
    :goto_0
    :try_start_1
    sput-object v5, LC3/a;->b:Ljava/lang/Boolean;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/pm/PackageManager;->isInstantApp()Z

    move-result v4

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    sput-object v6, LC3/a;->b:Ljava/lang/Boolean;

    sput-object v3, LC3/a;->a:Landroid/content/Context;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v2

    move v3, v4

    :goto_1
    const/4 v2, 0x0

    if-eqz v3, :cond_2

    goto :goto_4

    :cond_2
    iget v3, p1, Lr3/a;->J:I

    if-eqz v3, :cond_3

    iget-object v4, p1, Lr3/a;->K:Landroid/app/PendingIntent;

    if-eqz v4, :cond_3

    goto :goto_3

    :cond_3
    invoke-virtual {v0, v3, v1, v5}, Lr3/e;->a(ILandroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    if-nez v3, :cond_4

    goto :goto_2

    :cond_4
    const/high16 v4, 0xc000000

    invoke-static {v1, v2, v3, v4}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v5

    :goto_2
    move-object v4, v5

    :goto_3
    if-eqz v4, :cond_5

    iget p1, p1, Lr3/a;->J:I

    sget v3, Lcom/google/android/gms/common/api/GoogleApiActivity;->J:I

    new-instance v3, Landroid/content/Intent;

    const-class v5, Lcom/google/android/gms/common/api/GoogleApiActivity;

    invoke-direct {v3, v1, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v5, "pending_intent"

    invoke-virtual {v3, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string v4, "failing_client_id"

    invoke-virtual {v3, v4, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p2, "notify_manager"

    const/4 v4, 0x1

    invoke-virtual {v3, p2, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    sget p2, LK3/c;->a:I

    const/high16 v5, 0x8000000

    or-int/2addr p2, v5

    invoke-static {v1, v2, v3, p2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p2

    invoke-virtual {v0, v1, p1, p2}, Lr3/d;->f(Landroid/content/Context;ILandroid/app/PendingIntent;)V

    move v2, v4

    :cond_5
    :goto_4
    return v2

    :goto_5
    :try_start_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public final f(Ls3/f;)Lt3/p;
    .locals 3

    iget-object v0, p0, Lt3/d;->j:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v1, p1, Ls3/f;->e:Lt3/a;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lt3/p;

    if-nez v2, :cond_0

    new-instance v2, Lt3/p;

    invoke-direct {v2, p0, p1}, Lt3/p;-><init>(Lt3/d;Ls3/f;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    iget-object p1, v2, Lt3/p;->b:Ls3/c;

    invoke-interface {p1}, Ls3/c;->l()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lt3/d;->m:LO/g;

    invoke-virtual {p1, v1}, LO/g;->add(Ljava/lang/Object;)Z

    :cond_1
    invoke-virtual {v2}, Lt3/p;->m()V

    return-object v2
.end method

.method public final h(Lr3/a;I)V
    .locals 3

    invoke-virtual {p0, p1, p2}, Lt3/d;->d(Lr3/a;I)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lt3/d;->n:LK3/d;

    const/4 v1, 0x5

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p2, v2, p1}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_0
    return-void
.end method

.method public final handleMessage(Landroid/os/Message;)Z
    .locals 13

    iget v0, p1, Landroid/os/Message;->what:I

    const-wide/32 v1, 0x493e0

    const/16 v3, 0x11

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    packed-switch v0, :pswitch_data_0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Unknown message id: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "GoogleApiManager"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v4

    :pswitch_0
    iput-boolean v4, p0, Lt3/d;->b:Z

    goto/16 :goto_e

    :pswitch_1
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lt3/v;

    iget-wide v0, p1, Lt3/v;->c:J

    const-wide/16 v7, 0x0

    cmp-long v0, v0, v7

    if-nez v0, :cond_1

    new-instance v0, Lu3/j;

    iget v1, p1, Lt3/v;->b:I

    iget-object p1, p1, Lt3/v;->a:Lu3/g;

    filled-new-array {p1}, [Lu3/g;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Lu3/j;-><init>(ILjava/util/List;)V

    iget-object p1, p0, Lt3/d;->d:Lw3/b;

    if-nez p1, :cond_0

    sget-object v11, Lu3/k;->J:Lu3/k;

    new-instance p1, Lw3/b;

    sget-object v12, Ls3/e;->c:Ls3/e;

    sget-object v10, Lw3/b;->k:Lk/t;

    iget-object v8, p0, Lt3/d;->e:Landroid/content/Context;

    const/4 v9, 0x0

    move-object v7, p1

    invoke-direct/range {v7 .. v12}, Ls3/f;-><init>(Landroid/content/Context;Landroidx/credentials/playservices/HiddenActivity;Lk/t;Ls3/b;Ls3/e;)V

    iput-object p1, p0, Lt3/d;->d:Lw3/b;

    :cond_0
    iget-object p1, p0, Lt3/d;->d:Lw3/b;

    invoke-virtual {p1, v0}, Lw3/b;->c(Lu3/j;)LT3/j;

    goto/16 :goto_e

    :cond_1
    iget-object v0, p0, Lt3/d;->c:Lu3/j;

    if-eqz v0, :cond_8

    iget-object v1, v0, Lu3/j;->J:Ljava/util/List;

    iget v0, v0, Lu3/j;->I:I

    iget v2, p1, Lt3/v;->b:I

    if-ne v0, v2, :cond_4

    if-eqz v1, :cond_2

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    iget v1, p1, Lt3/v;->d:I

    if-lt v0, v1, :cond_2

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lt3/d;->c:Lu3/j;

    iget-object v1, p1, Lt3/v;->a:Lu3/g;

    iget-object v2, v0, Lu3/j;->J:Ljava/util/List;

    if-nez v2, :cond_3

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v0, Lu3/j;->J:Ljava/util/List;

    :cond_3
    iget-object v0, v0, Lu3/j;->J:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_4
    :goto_0
    iget-object v0, p0, Lt3/d;->n:LK3/d;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->removeMessages(I)V

    iget-object v0, p0, Lt3/d;->c:Lu3/j;

    if-eqz v0, :cond_8

    iget v1, v0, Lu3/j;->I:I

    if-gtz v1, :cond_5

    invoke-virtual {p0}, Lt3/d;->c()Z

    move-result v1

    if-eqz v1, :cond_7

    :cond_5
    iget-object v1, p0, Lt3/d;->d:Lw3/b;

    if-nez v1, :cond_6

    sget-object v11, Lu3/k;->J:Lu3/k;

    new-instance v1, Lw3/b;

    sget-object v12, Ls3/e;->c:Ls3/e;

    sget-object v10, Lw3/b;->k:Lk/t;

    iget-object v8, p0, Lt3/d;->e:Landroid/content/Context;

    const/4 v9, 0x0

    move-object v7, v1

    invoke-direct/range {v7 .. v12}, Ls3/f;-><init>(Landroid/content/Context;Landroidx/credentials/playservices/HiddenActivity;Lk/t;Ls3/b;Ls3/e;)V

    iput-object v1, p0, Lt3/d;->d:Lw3/b;

    :cond_6
    iget-object v1, p0, Lt3/d;->d:Lw3/b;

    invoke-virtual {v1, v0}, Lw3/b;->c(Lu3/j;)LT3/j;

    :cond_7
    iput-object v5, p0, Lt3/d;->c:Lu3/j;

    :cond_8
    :goto_1
    iget-object v0, p0, Lt3/d;->c:Lu3/j;

    if-nez v0, :cond_20

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p1, Lt3/v;->a:Lu3/g;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Lu3/j;

    iget v2, p1, Lt3/v;->b:I

    invoke-direct {v1, v2, v0}, Lu3/j;-><init>(ILjava/util/List;)V

    iput-object v1, p0, Lt3/d;->c:Lu3/j;

    iget-object v0, p0, Lt3/d;->n:LK3/d;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    iget-wide v2, p1, Lt3/v;->c:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto/16 :goto_e

    :pswitch_2
    iget-object p1, p0, Lt3/d;->c:Lu3/j;

    if-eqz p1, :cond_20

    iget v0, p1, Lu3/j;->I:I

    if-gtz v0, :cond_9

    invoke-virtual {p0}, Lt3/d;->c()Z

    move-result v0

    if-eqz v0, :cond_b

    :cond_9
    iget-object v0, p0, Lt3/d;->d:Lw3/b;

    if-nez v0, :cond_a

    sget-object v11, Lu3/k;->J:Lu3/k;

    new-instance v0, Lw3/b;

    sget-object v12, Ls3/e;->c:Ls3/e;

    sget-object v10, Lw3/b;->k:Lk/t;

    iget-object v8, p0, Lt3/d;->e:Landroid/content/Context;

    const/4 v9, 0x0

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Ls3/f;-><init>(Landroid/content/Context;Landroidx/credentials/playservices/HiddenActivity;Lk/t;Ls3/b;Ls3/e;)V

    iput-object v0, p0, Lt3/d;->d:Lw3/b;

    :cond_a
    iget-object v0, p0, Lt3/d;->d:Lw3/b;

    invoke-virtual {v0, p1}, Lw3/b;->c(Lu3/j;)LT3/j;

    :cond_b
    iput-object v5, p0, Lt3/d;->c:Lu3/j;

    goto/16 :goto_e

    :pswitch_3
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lt3/q;

    iget-object v0, p0, Lt3/d;->j:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v1, p1, Lt3/q;->a:Lt3/a;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object v0, p0, Lt3/d;->j:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v1, p1, Lt3/q;->a:Lt3/a;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lt3/p;

    iget-object v1, v0, Lt3/p;->j:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_20

    iget-object v1, v0, Lt3/p;->m:Lt3/d;

    iget-object v2, v1, Lt3/d;->n:LK3/d;

    const/16 v3, 0xf

    invoke-virtual {v2, v3, p1}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    iget-object v1, v1, Lt3/d;->n:LK3/d;

    const/16 v2, 0x10

    invoke-virtual {v1, v2, p1}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    iget-object p1, p1, Lt3/q;->b:Lr3/c;

    iget-object v1, v0, Lt3/p;->a:Ljava/util/LinkedList;

    new-instance v2, Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->size()I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_c
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lt3/C;

    instance-of v7, v5, Lt3/t;

    if-eqz v7, :cond_c

    move-object v7, v5

    check-cast v7, Lt3/t;

    invoke-virtual {v7, v0}, Lt3/t;->g(Lt3/p;)[Lr3/c;

    move-result-object v7

    if-eqz v7, :cond_c

    array-length v8, v7

    move v9, v4

    :goto_3
    if-ge v9, v8, :cond_c

    aget-object v10, v7, v9

    invoke-static {v10, p1}, Lu3/s;->i(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_d

    if-ltz v9, :cond_c

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_d
    add-int/2addr v9, v6

    goto :goto_3

    :cond_e
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    :goto_4
    if-ge v4, v0, :cond_20

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lt3/C;

    invoke-virtual {v1, v3}, Ljava/util/LinkedList;->remove(Ljava/lang/Object;)Z

    new-instance v5, Ls3/m;

    invoke-direct {v5, p1}, Ls3/m;-><init>(Lr3/c;)V

    invoke-virtual {v3, v5}, Lt3/C;->b(Ljava/lang/RuntimeException;)V

    add-int/2addr v4, v6

    goto :goto_4

    :pswitch_4
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lt3/q;

    iget-object v0, p0, Lt3/d;->j:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v1, p1, Lt3/q;->a:Lt3/a;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object v0, p0, Lt3/d;->j:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v1, p1, Lt3/q;->a:Lt3/a;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lt3/p;

    iget-object v1, v0, Lt3/p;->j:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_f

    goto/16 :goto_e

    :cond_f
    iget-boolean p1, v0, Lt3/p;->i:Z

    if-nez p1, :cond_20

    iget-object p1, v0, Lt3/p;->b:Ls3/c;

    invoke-interface {p1}, Ls3/c;->c()Z

    move-result p1

    if-nez p1, :cond_10

    invoke-virtual {v0}, Lt3/p;->m()V

    goto/16 :goto_e

    :cond_10
    invoke-virtual {v0}, Lt3/p;->g()V

    goto/16 :goto_e

    :pswitch_5
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-static {p1}, LA/f;->i(Ljava/lang/Object;)Ljava/lang/ClassCastException;

    move-result-object p1

    throw p1

    :pswitch_6
    iget-object v0, p0, Lt3/d;->j:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object v0, p0, Lt3/d;->j:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lt3/p;

    iget-object v0, p1, Lt3/p;->m:Lt3/d;

    iget-object v0, v0, Lt3/d;->n:LK3/d;

    invoke-static {v0}, Lu3/s;->c(Landroid/os/Handler;)V

    iget-object v0, p1, Lt3/p;->b:Ls3/c;

    invoke-interface {v0}, Ls3/c;->c()Z

    move-result v1

    if-eqz v1, :cond_20

    iget-object v1, p1, Lt3/p;->f:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_20

    iget-object v1, p1, Lt3/p;->d:Lk/t;

    iget-object v2, v1, Lk/t;->J:Ljava/lang/Object;

    check-cast v2, Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_12

    iget-object v1, v1, Lk/t;->K:Ljava/lang/Object;

    check-cast v1, Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_11

    goto :goto_5

    :cond_11
    const-string p1, "Timing out service connection."

    invoke-interface {v0, p1}, Ls3/c;->k(Ljava/lang/String;)V

    goto/16 :goto_e

    :cond_12
    :goto_5
    invoke-virtual {p1}, Lt3/p;->j()V

    goto/16 :goto_e

    :pswitch_7
    iget-object v0, p0, Lt3/d;->j:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object v0, p0, Lt3/d;->j:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lt3/p;

    iget-object v0, p1, Lt3/p;->m:Lt3/d;

    iget-object v1, v0, Lt3/d;->n:LK3/d;

    invoke-static {v1}, Lu3/s;->c(Landroid/os/Handler;)V

    iget-boolean v1, p1, Lt3/p;->i:Z

    if-eqz v1, :cond_20

    if-eqz v1, :cond_13

    iget-object v1, p1, Lt3/p;->m:Lt3/d;

    iget-object v2, v1, Lt3/d;->n:LK3/d;

    iget-object v3, p1, Lt3/p;->c:Lt3/a;

    const/16 v7, 0xb

    invoke-virtual {v2, v7, v3}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    iget-object v1, v1, Lt3/d;->n:LK3/d;

    const/16 v2, 0x9

    invoke-virtual {v1, v2, v3}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    iput-boolean v4, p1, Lt3/p;->i:Z

    :cond_13
    iget-object v1, v0, Lt3/d;->f:Lr3/d;

    sget v2, Lr3/e;->a:I

    iget-object v0, v0, Lt3/d;->e:Landroid/content/Context;

    invoke-virtual {v1, v0, v2}, Lr3/e;->b(Landroid/content/Context;I)I

    move-result v0

    const/16 v1, 0x12

    if-ne v0, v1, :cond_14

    new-instance v0, Lcom/google/android/gms/common/api/Status;

    const/16 v1, 0x15

    const-string v2, "Connection timed out waiting for Google Play services update to complete."

    invoke-direct {v0, v1, v2, v5, v5}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;Lr3/a;)V

    goto :goto_6

    :cond_14
    new-instance v0, Lcom/google/android/gms/common/api/Status;

    const/16 v1, 0x16

    const-string v2, "API failed to connect while resuming due to an unknown error."

    invoke-direct {v0, v1, v2, v5, v5}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;Lr3/a;)V

    :goto_6
    invoke-virtual {p1, v0}, Lt3/p;->b(Lcom/google/android/gms/common/api/Status;)V

    iget-object p1, p1, Lt3/p;->b:Ls3/c;

    const-string v0, "Timing out connection while resuming."

    invoke-interface {p1, v0}, Ls3/c;->k(Ljava/lang/String;)V

    goto/16 :goto_e

    :pswitch_8
    iget-object p1, p0, Lt3/d;->m:LO/g;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, LO/b;

    invoke-direct {v0, p1}, LO/b;-><init>(LO/g;)V

    :cond_15
    :goto_7
    invoke-virtual {v0}, LO/b;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_16

    invoke-virtual {v0}, LO/b;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lt3/a;

    iget-object v1, p0, Lt3/d;->j:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lt3/p;

    if-eqz p1, :cond_15

    invoke-virtual {p1}, Lt3/p;->q()V

    goto :goto_7

    :cond_16
    iget-object p1, p0, Lt3/d;->m:LO/g;

    invoke-virtual {p1}, LO/g;->clear()V

    goto/16 :goto_e

    :pswitch_9
    iget-object v0, p0, Lt3/d;->j:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object v0, p0, Lt3/d;->j:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lt3/p;

    iget-object v0, p1, Lt3/p;->m:Lt3/d;

    iget-object v0, v0, Lt3/d;->n:LK3/d;

    invoke-static {v0}, Lu3/s;->c(Landroid/os/Handler;)V

    iget-boolean v0, p1, Lt3/p;->i:Z

    if-eqz v0, :cond_20

    invoke-virtual {p1}, Lt3/p;->m()V

    goto/16 :goto_e

    :pswitch_a
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ls3/f;

    invoke-virtual {p0, p1}, Lt3/d;->f(Ls3/f;)Lt3/p;

    goto/16 :goto_e

    :pswitch_b
    iget-object p1, p0, Lt3/d;->e:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    instance-of p1, p1, Landroid/app/Application;

    if-eqz p1, :cond_20

    iget-object p1, p0, Lt3/d;->e:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Landroid/app/Application;

    sget-object v0, Lt3/b;->M:Lt3/b;

    monitor-enter v0

    :try_start_0
    iget-boolean v3, v0, Lt3/b;->L:Z

    if-nez v3, :cond_17

    invoke-virtual {p1, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    invoke-virtual {p1, v0}, Landroid/app/Application;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    iput-boolean v6, v0, Lt3/b;->L:Z

    goto :goto_8

    :catchall_0
    move-exception p1

    goto :goto_9

    :cond_17
    :goto_8
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    new-instance p1, Lt3/o;

    invoke-direct {p1, p0}, Lt3/o;-><init>(Lt3/d;)V

    monitor-enter v0

    :try_start_1
    iget-object v3, v0, Lt3/b;->K:Ljava/util/ArrayList;

    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    iget-object p1, v0, Lt3/b;->J:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    iget-object v0, v0, Lt3/b;->I:Ljava/util/concurrent/atomic/AtomicBoolean;

    if-nez v3, :cond_18

    new-instance v3, Landroid/app/ActivityManager$RunningAppProcessInfo;

    invoke-direct {v3}, Landroid/app/ActivityManager$RunningAppProcessInfo;-><init>()V

    invoke-static {v3}, Landroid/app/ActivityManager;->getMyMemoryState(Landroid/app/ActivityManager$RunningAppProcessInfo;)V

    invoke-virtual {p1, v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result p1

    if-nez p1, :cond_18

    iget p1, v3, Landroid/app/ActivityManager$RunningAppProcessInfo;->importance:I

    const/16 v3, 0x64

    if-le p1, v3, :cond_18

    invoke-virtual {v0, v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :cond_18
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-nez p1, :cond_20

    iput-wide v1, p0, Lt3/d;->a:J

    goto/16 :goto_e

    :catchall_1
    move-exception p1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p1

    :goto_9
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1

    :pswitch_c
    iget v0, p1, Landroid/os/Message;->arg1:I

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lr3/a;

    iget-object v1, p0, Lt3/d;->j:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_19
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lt3/p;

    iget v4, v2, Lt3/p;->g:I

    if-ne v4, v0, :cond_19

    goto :goto_a

    :cond_1a
    move-object v2, v5

    :goto_a
    if-eqz v2, :cond_1c

    iget v0, p1, Lr3/a;->J:I

    const/16 v1, 0xd

    if-ne v0, v1, :cond_1b

    iget-object v1, p0, Lt3/d;->f:Lr3/d;

    new-instance v4, Lcom/google/android/gms/common/api/Status;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget v1, Lr3/f;->e:I

    invoke-static {v0}, Lr3/a;->b(I)Ljava/lang/String;

    move-result-object v0

    iget-object p1, p1, Lr3/a;->L:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v7, "Error resolution was canceled by the user, original error message: "

    invoke-direct {v1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ": "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v4, v3, p1, v5, v5}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;Lr3/a;)V

    invoke-virtual {v2, v4}, Lt3/p;->b(Lcom/google/android/gms/common/api/Status;)V

    goto/16 :goto_e

    :cond_1b
    iget-object v0, v2, Lt3/p;->c:Lt3/a;

    invoke-static {v0, p1}, Lt3/d;->e(Lt3/a;Lr3/a;)Lcom/google/android/gms/common/api/Status;

    move-result-object p1

    invoke-virtual {v2, p1}, Lt3/p;->b(Lcom/google/android/gms/common/api/Status;)V

    goto/16 :goto_e

    :cond_1c
    const-string p1, "Could not find API instance "

    const-string v1, " while trying to fail enqueued calls."

    invoke-static {p1, v0, v1}, Lq/q;->b(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/Exception;

    invoke-direct {v0}, Ljava/lang/Exception;-><init>()V

    const-string v1, "GoogleApiManager"

    invoke-static {v1, p1, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto/16 :goto_e

    :pswitch_d
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lt3/w;

    iget-object v0, p0, Lt3/d;->j:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v1, p1, Lt3/w;->c:Ls3/f;

    iget-object v1, v1, Ls3/f;->e:Lt3/a;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lt3/p;

    if-nez v0, :cond_1d

    iget-object v0, p1, Lt3/w;->c:Ls3/f;

    invoke-virtual {p0, v0}, Lt3/d;->f(Ls3/f;)Lt3/p;

    move-result-object v0

    :cond_1d
    iget-object v1, v0, Lt3/p;->b:Ls3/c;

    invoke-interface {v1}, Ls3/c;->l()Z

    move-result v1

    if-eqz v1, :cond_1e

    iget-object v1, p0, Lt3/d;->i:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    iget v2, p1, Lt3/w;->b:I

    if-eq v1, v2, :cond_1e

    iget-object p1, p1, Lt3/w;->a:Lt3/C;

    sget-object v1, Lt3/d;->p:Lcom/google/android/gms/common/api/Status;

    invoke-virtual {p1, v1}, Lt3/C;->a(Lcom/google/android/gms/common/api/Status;)V

    invoke-virtual {v0}, Lt3/p;->q()V

    goto :goto_e

    :cond_1e
    iget-object p1, p1, Lt3/w;->a:Lt3/C;

    invoke-virtual {v0, p1}, Lt3/p;->n(Lt3/C;)V

    goto :goto_e

    :pswitch_e
    iget-object p1, p0, Lt3/d;->j:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_20

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lt3/p;

    iget-object v1, v0, Lt3/p;->m:Lt3/d;

    iget-object v1, v1, Lt3/d;->n:LK3/d;

    invoke-static {v1}, Lu3/s;->c(Landroid/os/Handler;)V

    iput-object v5, v0, Lt3/p;->k:Lr3/a;

    invoke-virtual {v0}, Lt3/p;->m()V

    goto :goto_b

    :pswitch_f
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-static {p1}, LA/f;->i(Ljava/lang/Object;)Ljava/lang/ClassCastException;

    move-result-object p1

    throw p1

    :pswitch_10
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eq v6, p1, :cond_1f

    goto :goto_c

    :cond_1f
    const-wide/16 v1, 0x2710

    :goto_c
    iput-wide v1, p0, Lt3/d;->a:J

    iget-object p1, p0, Lt3/d;->n:LK3/d;

    const/16 v0, 0xc

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    iget-object p1, p0, Lt3/d;->j:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lt3/a;

    iget-object v2, p0, Lt3/d;->n:LK3/d;

    invoke-virtual {v2, v0, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    iget-wide v3, p0, Lt3/d;->a:J

    invoke-virtual {v2, v1, v3, v4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_d

    :cond_20
    :goto_e
    return v6

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_d
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_d
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
