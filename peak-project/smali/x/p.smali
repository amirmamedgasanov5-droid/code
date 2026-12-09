.class public final Lx/p;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final l:Ljava/lang/Object;

.field public static final m:Landroid/util/SparseArray;


# instance fields
.field public final a:Ly/h;

.field public final b:Ljava/lang/Object;

.field public final c:Lx/q;

.field public final d:Ljava/util/concurrent/Executor;

.field public final e:Landroid/os/Handler;

.field public f:LO3/i3;

.field public g:Lk/t;

.field public h:Lq/N;

.field public i:Landroid/content/Context;

.field public final j:LI1/l;

.field public k:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lx/p;->l:Ljava/lang/Object;

    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Lx/p;->m:Landroid/util/SparseArray;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ly/h;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Ly/h;-><init>(I)V

    iput-object v0, p0, Lx/p;->a:Ly/h;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lx/p;->b:Ljava/lang/Object;

    const/4 v0, 0x1

    iput v0, p0, Lx/p;->k:I

    const-string v1, "CameraX"

    invoke-static {p1}, LB/i;->b(Landroid/content/Context;)Landroid/app/Application;

    const/4 v2, 0x0

    :try_start_0
    invoke-static {p1}, LB/i;->a(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    new-instance v5, Landroid/content/ComponentName;

    const-class v6, Landroidx/camera/core/impl/MetadataHolderService;

    invoke-direct {v5, v3, v6}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/16 v3, 0x280

    invoke-virtual {v4, v5, v3}, Landroid/content/pm/PackageManager;->getServiceInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ServiceInfo;

    move-result-object v3

    iget-object v3, v3, Landroid/content/pm/ServiceInfo;->metaData:Landroid/os/Bundle;

    if-eqz v3, :cond_0

    const-string v4, "androidx.camera.core.impl.MetadataHolderService.DEFAULT_CONFIG_PROVIDER"

    invoke-virtual {v3, v4}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :catch_0
    move-exception v3

    goto :goto_2

    :catch_1
    move-exception v3

    goto :goto_2

    :catch_2
    move-exception v3

    goto :goto_2

    :catch_3
    move-exception v3

    goto :goto_2

    :catch_4
    move-exception v3

    goto :goto_2

    :catch_5
    move-exception v3

    goto :goto_2

    :catch_6
    move-exception v3

    goto :goto_2

    :cond_0
    move-object v3, v2

    :goto_0
    if-nez v3, :cond_1

    const-string v3, "No default CameraXConfig.Provider specified in meta-data. The most likely cause is you did not include a default implementation in your build such as \'camera-camera2\'."

    invoke-static {v1, v3}, LP3/c5;->b(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    move-object v3, v2

    goto :goto_3

    :cond_1
    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/camera/camera2/Camera2Config$DefaultProvider;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_6
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :goto_2
    const-string v4, "Failed to retrieve default CameraXConfig.Provider from meta-data"

    invoke-static {v1, v4, v3}, LP3/c5;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1

    :goto_3
    if-eqz v3, :cond_c

    invoke-virtual {v3}, Landroidx/camera/camera2/Camera2Config$DefaultProvider;->getCameraXConfig()Lx/q;

    move-result-object v1

    iput-object v1, p0, Lx/p;->c:Lx/q;

    sget-object v3, Lx/q;->M:Lz/c;

    iget-object v1, v1, Lx/q;->I:Lz/P;

    :try_start_1
    invoke-virtual {v1, v3}, Lz/P;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v1
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_7

    goto :goto_4

    :catch_7
    move-object v1, v2

    :goto_4
    check-cast v1, Ljava/util/concurrent/Executor;

    iget-object v3, p0, Lx/p;->c:Lx/q;

    sget-object v4, Lx/q;->N:Lz/c;

    iget-object v3, v3, Lx/q;->I:Lz/P;

    :try_start_2
    invoke-virtual {v3, v4}, Lz/P;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v3
    :try_end_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_8

    goto :goto_5

    :catch_8
    move-object v3, v2

    :goto_5
    check-cast v3, Landroid/os/Handler;

    if-nez v1, :cond_2

    new-instance v1, Lx/l;

    invoke-direct {v1}, Lx/l;-><init>()V

    :cond_2
    iput-object v1, p0, Lx/p;->d:Ljava/util/concurrent/Executor;

    if-nez v3, :cond_3

    new-instance v1, Landroid/os/HandlerThread;

    const-string v3, "CameraX-scheduler"

    const/16 v4, 0xa

    invoke-direct {v1, v3, v4}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {v1}, LO3/B3;->a(Landroid/os/Looper;)Landroid/os/Handler;

    move-result-object v1

    iput-object v1, p0, Lx/p;->e:Landroid/os/Handler;

    goto :goto_6

    :cond_3
    iput-object v3, p0, Lx/p;->e:Landroid/os/Handler;

    :goto_6
    iget-object v1, p0, Lx/p;->c:Lx/q;

    sget-object v3, Lx/q;->O:Lz/c;

    invoke-interface {v1, v3, v2}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    sget-object v2, Lx/p;->l:Ljava/lang/Object;

    monitor-enter v2

    if-nez v1, :cond_4

    :try_start_3
    monitor-exit v2

    goto :goto_9

    :catchall_0
    move-exception p1

    goto/16 :goto_b

    :cond_4
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const-string v4, "minLogLevel"

    const/4 v5, 0x6

    const/4 v6, 0x3

    invoke-static {v3, v6, v5, v4}, LO3/S3;->c(IIILjava/lang/String;)V

    sget-object v3, Lx/p;->m:Landroid/util/SparseArray;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_5

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    add-int/2addr v4, v0

    goto :goto_7

    :cond_5
    move v4, v0

    :goto_7
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-nez v1, :cond_6

    sput v6, LP3/c5;->a:I

    goto :goto_8

    :cond_6
    invoke-virtual {v3, v6}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_7

    sput v6, LP3/c5;->a:I

    goto :goto_8

    :cond_7
    const/4 v1, 0x4

    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_8

    sput v1, LP3/c5;->a:I

    goto :goto_8

    :cond_8
    const/4 v1, 0x5

    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_9

    sput v1, LP3/c5;->a:I

    goto :goto_8

    :cond_9
    invoke-virtual {v3, v5}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_a

    sput v5, LP3/c5;->a:I

    :cond_a
    :goto_8
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_9
    iget-object v1, p0, Lx/p;->b:Ljava/lang/Object;

    monitor-enter v1

    :try_start_4
    iget v2, p0, Lx/p;->k:I

    if-ne v2, v0, :cond_b

    goto :goto_a

    :cond_b
    const/4 v0, 0x0

    :goto_a
    const-string v2, "CameraX.initInternal() should only be called once per instance"

    invoke-static {v2, v0}, LO3/S3;->e(Ljava/lang/String;Z)V

    const/4 v0, 0x2

    iput v0, p0, Lx/p;->k:I

    new-instance v0, LH/h;

    const/4 v2, 0x6

    invoke-direct {v0, p0, v2, p1}, LH/h;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {v0}, LO3/D2;->a(LI1/j;)LI1/l;

    move-result-object p1

    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    iput-object p1, p0, Lx/p;->j:LI1/l;

    return-void

    :catchall_1
    move-exception p1

    :try_start_5
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw p1

    :goto_b
    :try_start_6
    monitor-exit v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    throw p1

    :cond_c
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "CameraX is not configured properly. The most likely cause is you did not include a default implementation in your build such as \'camera-camera2\'."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final a()V
    .locals 2

    iget-object v0, p0, Lx/p;->b:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x4

    :try_start_0
    iput v1, p0, Lx/p;->k:I

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
