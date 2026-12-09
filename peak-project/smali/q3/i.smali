.class public final Lq3/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LC/a;
.implements LC/c;
.implements Lt3/j;
.implements Lx/I;
.implements LR/B;
.implements LR/s;
.implements LR/J0;
.implements Lk/g0;
.implements Landroidx/lifecycle/F;
.implements Le/b;


# static fields
.field public static K:Lq3/i;


# instance fields
.field public final synthetic I:I

.field public final J:Ljava/lang/Object;


# direct methods
.method public constructor <init>(FFLR/r;)V
    .locals 1

    const/16 v0, 0x9

    iput v0, p0, Lq3/i;->I:I

    .line 29
    sget v0, LR/H0;->a:I

    if-eqz p3, :cond_0

    .line 30
    new-instance v0, Lq3/i;

    invoke-direct {v0, p3, p1, p2}, Lq3/i;-><init>(LR/r;FF)V

    goto :goto_0

    .line 31
    :cond_0
    new-instance v0, LC/f;

    invoke-direct {v0, p1, p2}, LC/f;-><init>(FF)V

    .line 32
    :goto_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    new-instance p1, LI0/a;

    invoke-direct {p1, v0}, LI0/a;-><init>(LR/s;)V

    iput-object p1, p0, Lq3/i;->J:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(I)V
    .locals 3

    iput p1, p0, Lq3/i;->I:I

    sparse-switch p1, :sswitch_data_0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p1, Ljava/util/ArrayDeque;

    const/16 v0, 0x10

    invoke-direct {p1, v0}, Ljava/util/ArrayDeque;-><init>(I)V

    iput-object p1, p0, Lq3/i;->J:Ljava/lang/Object;

    return-void

    .line 4
    :sswitch_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    new-instance p1, Landroid/graphics/Region;

    invoke-direct {p1}, Landroid/graphics/Region;-><init>()V

    iput-object p1, p0, Lq3/i;->J:Ljava/lang/Object;

    return-void

    .line 6
    :sswitch_1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 p1, 0x5a0

    .line 7
    new-array p1, p1, [LO0/u;

    iput-object p1, p0, Lq3/i;->J:Ljava/lang/Object;

    return-void

    .line 8
    :sswitch_2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p1, Lh4/c;

    const/16 v0, 0xb

    invoke-direct {p1, v0}, Lh4/c;-><init>(I)V

    iput-object p1, p0, Lq3/i;->J:Ljava/lang/Object;

    return-void

    .line 9
    :sswitch_3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    new-instance p1, Ljava/util/LinkedHashMap;

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/high16 v2, 0x3f400000    # 0.75f

    invoke-direct {p1, v1, v2, v0}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    iput-object p1, p0, Lq3/i;->J:Ljava/lang/Object;

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x6 -> :sswitch_3
        0xa -> :sswitch_2
        0xe -> :sswitch_1
        0x16 -> :sswitch_0
    .end sparse-switch
.end method

.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Lq3/i;->I:I

    iput-object p2, p0, Lq3/i;->J:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(LD1/c;)V
    .locals 2

    const/4 v0, 0x7

    iput v0, p0, Lq3/i;->I:I

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    new-instance v0, LQ/U;

    .line 16
    sget v1, LQ/b0;->a:F

    .line 17
    invoke-direct {v0, v1, p1}, LQ/U;-><init>(FLD1/c;)V

    iput-object v0, p0, Lq3/i;->J:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(LJ3/d;Lo3/e;)V
    .locals 0

    const/4 p1, 0x3

    iput p1, p0, Lq3/i;->I:I

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lq3/i;->J:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(LR/r;FF)V
    .locals 5

    const/16 v0, 0x8

    iput v0, p0, Lq3/i;->I:I

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    invoke-virtual {p1}, LR/r;->b()I

    move-result v0

    new-array v1, v0, [LR/C;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 36
    new-instance v3, LR/C;

    invoke-virtual {p1, v2}, LR/r;->a(I)F

    move-result v4

    invoke-direct {v3, p2, p3, v4}, LR/C;-><init>(FFF)V

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 37
    :cond_0
    iput-object v1, p0, Lq3/i;->J:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lq3/i;->I:I

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lq3/b;->a(Landroid/content/Context;)Lq3/b;

    move-result-object p1

    iput-object p1, p0, Lq3/i;->J:Ljava/lang/Object;

    .line 12
    invoke-virtual {p1}, Lq3/b;->b()Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    .line 13
    invoke-virtual {p1}, Lq3/b;->c()Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;

    return-void
.end method

.method public constructor <init>(Landroid/view/View;)V
    .locals 2

    const/16 v0, 0xd

    iput v0, p0, Lq3/i;->I:I

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    .line 20
    new-instance v0, LV1/k;

    const/16 v1, 0xc

    .line 21
    invoke-direct {v0, v1, p1}, Lh4/c;-><init>(ILjava/lang/Object;)V

    .line 22
    iput-object p1, v0, LV1/k;->K:Landroid/view/View;

    .line 23
    iput-object v0, p0, Lq3/i;->J:Ljava/lang/Object;

    goto :goto_0

    .line 24
    :cond_0
    new-instance v0, Lh4/c;

    const/16 v1, 0xc

    invoke-direct {v0, v1, p1}, Lh4/c;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, Lq3/i;->J:Ljava/lang/Object;

    :goto_0
    return-void
.end method

.method public constructor <init>(Lk/D;)V
    .locals 1

    const/16 v0, 0x13

    iput v0, p0, Lq3/i;->I:I

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Lk2/g;

    invoke-direct {v0, p1}, Lk2/g;-><init>(Lk/D;)V

    iput-object v0, p0, Lq3/i;->J:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lk/m;)V
    .locals 1

    const/16 v0, 0x11

    iput v0, p0, Lq3/i;->I:I

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    new-instance v0, Lh4/c;

    invoke-direct {v0, p1}, Lh4/c;-><init>(Lk/m;)V

    iput-object v0, p0, Lq3/i;->J:Ljava/lang/Object;

    return-void
.end method

.method public static declared-synchronized D(Landroid/content/Context;)Lq3/i;
    .locals 3

    const-class v0, Lq3/i;

    monitor-enter v0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-class v1, Lq3/i;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    sget-object v2, Lq3/i;->K:Lq3/i;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v2, :cond_0

    :goto_0
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :cond_0
    :try_start_3
    new-instance v2, Lq3/i;

    invoke-direct {v2, p0}, Lq3/i;-><init>(Landroid/content/Context;)V

    sput-object v2, Lq3/i;->K:Lq3/i;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    :goto_1
    monitor-exit v0

    return-object v2

    :catchall_0
    move-exception p0

    :try_start_4
    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    throw p0

    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw p0
.end method

.method public static x(Lr/p;)Lq3/i;
    .locals 4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x0

    const/16 v2, 0x21

    if-lt v0, v2, :cond_2

    invoke-static {}, Lo0/i;->e()Landroid/hardware/camera2/CameraCharacteristics$Key;

    move-result-object v3

    invoke-virtual {p0, v3}, Lr/p;->a(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lo0/i;->f(Ljava/lang/Object;)Landroid/hardware/camera2/params/DynamicRangeProfiles;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_1

    :cond_0
    if-lt v0, v2, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    const-string v1, "DynamicRangeProfiles can only be converted to DynamicRangesCompat on API 33 or higher."

    invoke-static {v1, v0}, LO3/S3;->e(Ljava/lang/String;Z)V

    new-instance v1, Lq3/i;

    new-instance v0, Ls/c;

    invoke-direct {v0, p0}, Ls/c;-><init>(Ljava/lang/Object;)V

    const/16 p0, 0x1a

    invoke-direct {v1, p0, v0}, Lq3/i;-><init>(ILjava/lang/Object;)V

    :cond_2
    :goto_1
    if-nez v1, :cond_3

    sget-object v1, Ls/d;->a:Lq3/i;

    :cond_3
    return-object v1
.end method


# virtual methods
.method public A(DDJ)V
    .locals 0

    invoke-static {p1, p2}, LM4/a;->e(D)I

    move-result p1

    invoke-static {p3, p4}, LM4/a;->e(D)I

    move-result p2

    if-ltz p1, :cond_0

    const/16 p3, 0x28

    if-ge p1, p3, :cond_0

    if-ltz p2, :cond_0

    const/16 p4, 0x24

    if-ge p2, p4, :cond_0

    mul-int/2addr p2, p3

    add-int/2addr p2, p1

    new-instance p1, LO0/u;

    invoke-direct {p1, p5, p6}, LO0/u;-><init>(J)V

    iget-object p3, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast p3, [LO0/u;

    aput-object p1, p3, p2

    :cond_0
    return-void
.end method

.method public B(IIIIJ)V
    .locals 8

    if-gt p2, p4, :cond_1

    :goto_0
    if-gt p1, p3, :cond_0

    move v0, p1

    :goto_1
    int-to-double v2, v0

    int-to-double v4, p2

    move-object v1, p0

    move-wide v6, p5

    invoke-virtual/range {v1 .. v7}, Lq3/i;->A(DDJ)V

    if-eq v0, p3, :cond_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_0
    if-eq p2, p4, :cond_1

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public C(Z)V
    .locals 5

    iget-object v0, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v0, Lh4/c;

    iget-object v0, v0, Lh4/c;->J:Ljava/lang/Object;

    check-cast v0, Lk/t;

    iget-object v0, v0, Lk/t;->K:Ljava/lang/Object;

    check-cast v0, Lk2/i;

    iget-boolean v1, v0, Lk2/i;->K:Z

    if-eq v1, p1, :cond_1

    iget-object v1, v0, Lk2/i;->J:Lk2/h;

    if-eqz v1, :cond_0

    invoke-static {}, Li2/i;->a()Li2/i;

    move-result-object v1

    iget-object v2, v0, Lk2/i;->J:Lk2/h;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v3, "initCallback cannot be null"

    invoke-static {v2, v3}, LO3/S3;->d(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, v1, Li2/i;->a:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/concurrent/locks/Lock;->lock()V

    :try_start_0
    iget-object v1, v1, Li2/i;->b:LO/g;

    invoke-virtual {v1, v2}, LO/g;->remove(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw p1

    :cond_0
    :goto_0
    iput-boolean p1, v0, Lk2/i;->K:Z

    if-eqz p1, :cond_1

    invoke-static {}, Li2/i;->a()Li2/i;

    move-result-object p1

    invoke-virtual {p1}, Li2/i;->c()I

    move-result p1

    iget-object v0, v0, Lk2/i;->I:Lk/m;

    invoke-static {v0, p1}, Lk2/i;->a(Landroid/widget/EditText;I)V

    :cond_1
    return-void
.end method

.method public declared-synchronized E()V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v0, Lq3/b;

    iget-object v1, v0, Lq3/b;->a:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v0, v0, Lq3/b;->b:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_3
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v0

    :goto_0
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0

    :catchall_1
    move-exception v0

    goto :goto_0
.end method

.method public F()V
    .locals 5

    iget-object v0, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->size()I

    move-result v0

    invoke-virtual {p0}, Lq3/i;->H()J

    move-result-wide v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "data item not completed, stackSize: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " scope: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public G(J)V
    .locals 4

    invoke-virtual {p0}, Lq3/i;->H()J

    move-result-wide v0

    cmp-long v2, v0, p1

    if-eqz v2, :cond_2

    const-wide/16 v2, -0x1

    cmp-long v2, v0, v2

    if-eqz v2, :cond_1

    const-wide/16 v2, -0x2

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move-wide v0, v2

    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "expected non-string scope or scope "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " but found "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/io/IOException;

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_2
    :goto_0
    return-void
.end method

.method public H()J
    .locals 2

    iget-object v0, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public a(Ljava/lang/Object;)LW3/a;
    .locals 1

    iget-object v0, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v0, Ln/a;

    invoke-interface {v0, p1}, Ln/a;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, LC/h;->c(Ljava/lang/Object;)LC/j;

    move-result-object p1

    return-object p1
.end method

.method public b()Z
    .locals 1

    iget-object v0, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v0, LI0/a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    return v0
.end method

.method public c(LR/r;LR/r;LR/r;)J
    .locals 1

    iget-object v0, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v0, LI0/a;

    invoke-virtual {v0, p1, p2, p3}, LI0/a;->c(LR/r;LR/r;LR/r;)J

    move-result-wide p1

    return-wide p1
.end method

.method public d(Lj/h;Lj/i;)V
    .locals 7

    iget-object v0, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v0, Lj/e;

    iget-object v1, v0, Lj/e;->N:Landroid/os/Handler;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object v1, v0, Lj/e;->P:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    :goto_0
    const/4 v5, -0x1

    if-ge v4, v3, :cond_1

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lj/d;

    iget-object v6, v6, Lj/d;->b:Lj/h;

    if-ne p1, v6, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    move v4, v5

    :goto_1
    if-ne v4, v5, :cond_2

    return-void

    :cond_2
    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v4, v3, :cond_3

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lj/d;

    :cond_3
    new-instance v1, LP3/R7;

    invoke-direct {v1, p0, v2, p2, p1}, LP3/R7;-><init>(Lq3/i;Lj/d;Lj/i;Lj/h;)V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0xc8

    add-long/2addr v2, v4

    iget-object p2, v0, Lj/e;->N:Landroid/os/Handler;

    invoke-virtual {p2, v1, p1, v2, v3}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;Ljava/lang/Object;J)Z

    return-void
.end method

.method public e(FF)F
    .locals 9

    iget-object v0, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v0, LQ/U;

    invoke-virtual {v0, p2}, LQ/U;->b(F)D

    move-result-wide v1

    sget v3, LQ/V;->a:F

    float-to-double v3, v3

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    sub-double v5, v3, v5

    iget v7, v0, LQ/U;->I:F

    iget v0, v0, LQ/U;->J:F

    mul-float/2addr v7, v0

    float-to-double v7, v7

    div-double/2addr v3, v5

    mul-double/2addr v3, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->exp(D)D

    move-result-wide v0

    mul-double/2addr v0, v7

    double-to-float v0, v0

    invoke-static {p2}, Ljava/lang/Math;->signum(F)F

    move-result p2

    mul-float/2addr p2, v0

    add-float/2addr p2, p1

    return p2
.end method

.method public f(JLR/r;LR/r;LR/r;)LR/r;
    .locals 7

    iget-object v0, p0, Lq3/i;->J:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, LI0/a;

    move-wide v2, p1

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-virtual/range {v1 .. v6}, LI0/a;->f(JLR/r;LR/r;LR/r;)LR/r;

    move-result-object p1

    return-object p1
.end method

.method public g(Ljava/lang/Object;)V
    .locals 4

    check-cast p1, Le/a;

    iget-object v0, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v0, Ln2/z;

    iget-object v1, v0, Ln2/z;->C:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->pollFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ln2/w;

    const-string v2, "FragmentManager"

    if-nez v1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "No Activities were started for result for "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    iget-object v3, v1, Ln2/w;->I:Ljava/lang/String;

    iget-object v0, v0, Ln2/z;->c:LI0/a;

    invoke-virtual {v0, v3}, LI0/a;->j(Ljava/lang/String;)Ln2/n;

    move-result-object v0

    if-nez v0, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Activity result delivered for unknown Fragment "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_1
    iget v2, p1, Le/a;->I:I

    iget v1, v1, Ln2/w;->J:I

    iget-object p1, p1, Le/a;->J:Landroid/content/Intent;

    invoke-virtual {v0, v1, v2, p1}, Ln2/n;->v(IILandroid/content/Intent;)V

    :goto_0
    return-void
.end method

.method public get(I)LR/A;
    .locals 1

    iget-object v0, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v0, [LR/C;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public i(JF)F
    .locals 4

    const-wide/32 v0, 0xf4240

    div-long/2addr p1, v0

    iget-object v0, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v0, LQ/U;

    invoke-virtual {v0, p3}, LQ/U;->a(F)LQ/T;

    move-result-object p3

    const-wide/16 v0, 0x0

    iget-wide v2, p3, LQ/T;->c:J

    cmp-long v0, v2, v0

    if-lez v0, :cond_0

    long-to-float p1, p1

    long-to-float p2, v2

    div-float/2addr p1, p2

    goto :goto_0

    :cond_0
    const/high16 p1, 0x3f800000    # 1.0f

    :goto_0
    invoke-static {p1}, LQ/b;->a(F)LQ/a;

    move-result-object p1

    iget p2, p3, LQ/T;->a:F

    invoke-static {p2}, Ljava/lang/Math;->signum(F)F

    move-result p2

    iget p1, p1, LQ/a;->b:F

    mul-float/2addr p2, p1

    iget p1, p3, LQ/T;->b:F

    mul-float/2addr p2, p1

    long-to-float p1, v2

    div-float/2addr p2, p1

    const/high16 p1, 0x447a0000    # 1000.0f

    mul-float/2addr p2, p1

    return p2
.end method

.method public j(Lj/h;Lj/i;)V
    .locals 0

    iget-object p2, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast p2, Lj/e;

    iget-object p2, p2, Lj/e;->N:Landroid/os/Handler;

    invoke-virtual {p2, p1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void
.end method

.method public k(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 4

    iget-object v0, p0, Lq3/i;->J:Ljava/lang/Object;

    const/4 v1, 0x1

    iget v2, p0, Lq3/i;->I:I

    packed-switch v2, :pswitch_data_0

    check-cast p1, Lw3/c;

    check-cast p2, LT3/e;

    invoke-virtual {p1}, Lcom/google/android/gms/common/internal/a;->q()Landroid/os/IInterface;

    move-result-object p1

    check-cast p1, Lw3/a;

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    iget-object v3, p1, LJ3/a;->c:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    sget v3, LK3/a;->a:I

    check-cast v0, Lu3/j;

    const/4 v3, 0x0

    if-nez v0, :cond_0

    invoke-virtual {v2, v3}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_0

    :cond_0
    invoke-virtual {v2, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {v0, v2, v3}, Lu3/j;->writeToParcel(Landroid/os/Parcel;I)V

    :goto_0
    :try_start_0
    iget-object p1, p1, LJ3/a;->b:Landroid/os/IBinder;

    const/4 v0, 0x0

    invoke-interface {p1, v1, v2, v0, v1}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {p2, v0}, LT3/e;->b(Ljava/lang/Object;)V

    return-void

    :catchall_0
    move-exception p1

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    throw p1

    :pswitch_0
    check-cast p1, LJ3/f;

    check-cast p2, LT3/e;

    new-instance v2, LJ3/c;

    invoke-direct {v2, p2, v1}, LJ3/c;-><init>(LT3/e;I)V

    invoke-virtual {p1}, Lcom/google/android/gms/common/internal/a;->q()Landroid/os/IInterface;

    move-result-object p1

    check-cast p1, LJ3/o;

    check-cast v0, Lo3/e;

    invoke-virtual {p1}, LJ3/a;->e()Landroid/os/Parcel;

    move-result-object p2

    sget v3, LJ3/j;->a:I

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    invoke-static {p2, v0}, LJ3/j;->c(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    invoke-virtual {p1, p2, v1}, LJ3/a;->f(Landroid/os/Parcel;I)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_0
    .end packed-switch
.end method

.method public l(FFJ)F
    .locals 4

    const-wide/32 v0, 0xf4240

    div-long/2addr p3, v0

    iget-object v0, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v0, LQ/U;

    invoke-virtual {v0, p2}, LQ/U;->a(F)LQ/T;

    move-result-object p2

    const-wide/16 v0, 0x0

    iget-wide v2, p2, LQ/T;->c:J

    cmp-long v0, v2, v0

    if-lez v0, :cond_0

    long-to-float p3, p3

    long-to-float p4, v2

    div-float/2addr p3, p4

    goto :goto_0

    :cond_0
    const/high16 p3, 0x3f800000    # 1.0f

    :goto_0
    iget p4, p2, LQ/T;->a:F

    invoke-static {p4}, Ljava/lang/Math;->signum(F)F

    move-result p4

    iget p2, p2, LQ/T;->b:F

    mul-float/2addr p4, p2

    invoke-static {p3}, LQ/b;->a(F)LQ/a;

    move-result-object p2

    iget p2, p2, LQ/a;->a:F

    mul-float/2addr p4, p2

    add-float/2addr p4, p1

    return p4
.end method

.method public m(Lx/V;)V
    .locals 9

    invoke-static {}, LE3/h;->b()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v0, LL/m;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, LO3/O2;->b(Landroid/content/Context;)Ljava/util/concurrent/Executor;

    move-result-object v0

    new-instance v1, LH/e;

    const/16 v2, 0xa

    invoke-direct {v1, p0, v2, p1}, LH/e;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void

    :cond_0
    const-string v0, "PreviewView"

    const-string v1, "Surface requested by Preview."

    invoke-static {v0, v1}, LP3/c5;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p1, Lx/V;->c:Lz/s;

    iget-object v1, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v1, LL/m;

    invoke-interface {v0}, Lz/s;->g()Lz/q;

    move-result-object v2

    iput-object v2, v1, LL/m;->P:Lz/q;

    iget-object v1, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v1, LL/m;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, LO3/O2;->b(Landroid/content/Context;)Ljava/util/concurrent/Executor;

    move-result-object v1

    new-instance v2, LL/c;

    const/4 v3, 0x1

    invoke-direct {v2, p0, v0, p1, v3}, LL/c;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {p1, v1, v2}, Lx/V;->b(Ljava/util/concurrent/Executor;Lx/U;)V

    iget-object v1, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v1, LL/m;

    iget-object v2, v1, LL/m;->J:LL/n;

    iget-object v1, v1, LL/m;->I:LL/i;

    instance-of v2, v2, LL/u;

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    invoke-static {p1, v1}, LL/m;->b(Lx/V;LL/i;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    iget-object v1, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v1, LL/m;

    iget-object v2, v1, LL/m;->I:LL/i;

    invoke-static {p1, v2}, LL/m;->b(Lx/V;LL/i;)Z

    move-result v2

    if-eqz v2, :cond_2

    new-instance v2, LL/x;

    iget-object v4, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v4, LL/m;

    iget-object v5, v4, LL/m;->K:LL/f;

    invoke-direct {v2, v4, v5}, LL/n;-><init>(Landroid/widget/FrameLayout;LL/f;)V

    iput-boolean v3, v2, LL/x;->i:Z

    new-instance v4, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v4}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object v4, v2, LL/x;->k:Ljava/util/concurrent/atomic/AtomicReference;

    goto :goto_0

    :cond_2
    new-instance v2, LL/u;

    iget-object v4, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v4, LL/m;

    iget-object v5, v4, LL/m;->K:LL/f;

    invoke-direct {v2, v4, v5}, LL/u;-><init>(Landroid/widget/FrameLayout;LL/f;)V

    :goto_0
    iput-object v2, v1, LL/m;->J:LL/n;

    :goto_1
    new-instance v1, LL/e;

    invoke-interface {v0}, Lz/s;->g()Lz/q;

    move-result-object v2

    iget-object v4, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v4, LL/m;

    iget-object v5, v4, LL/m;->M:Landroidx/lifecycle/E;

    iget-object v4, v4, LL/m;->J:LL/n;

    invoke-direct {v1, v2, v5, v4}, LL/e;-><init>(Lz/q;Landroidx/lifecycle/E;LL/n;)V

    iget-object v2, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v2, LL/m;

    iget-object v2, v2, LL/m;->N:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    invoke-interface {v0}, Lz/s;->j()Ly/h;

    move-result-object v2

    iget-object v4, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v4, LL/m;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, LO3/O2;->b(Landroid/content/Context;)Ljava/util/concurrent/Executor;

    move-result-object v4

    iget-object v5, v2, Ly/h;->K:Ljava/lang/Object;

    check-cast v5, Ljava/util/HashMap;

    monitor-enter v5

    :try_start_0
    iget-object v6, v2, Ly/h;->K:Ljava/lang/Object;

    check-cast v6, Ljava/util/HashMap;

    invoke-virtual {v6, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lz/K;

    if-eqz v6, :cond_3

    iget-object v7, v6, Lz/K;->I:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v7, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :cond_3
    new-instance v3, Lz/K;

    invoke-direct {v3, v4, v1}, Lz/K;-><init>(Ljava/util/concurrent/Executor;LL/e;)V

    iget-object v4, v2, Ly/h;->K:Ljava/lang/Object;

    check-cast v4, Ljava/util/HashMap;

    invoke-virtual {v4, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, LO3/m;->c()LB/f;

    move-result-object v4

    new-instance v7, LH/i;

    const/16 v8, 0xb

    invoke-direct {v7, v2, v6, v3, v8}, LH/i;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v4, v7}, LB/f;->execute(Ljava/lang/Runnable;)V

    monitor-exit v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v2, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v2, LL/m;

    iget-object v2, v2, LL/m;->J:LL/n;

    new-instance v3, LL/c;

    invoke-direct {v3, p0, v1, v0}, LL/c;-><init>(Lq3/i;LL/e;Lz/s;)V

    invoke-virtual {v2, p1, v3}, LL/n;->e(Lx/V;LL/c;)V

    iget-object p1, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast p1, LL/m;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public n(Ljava/lang/Throwable;)V
    .locals 5

    iget v0, p0, Lq3/i;->I:I

    sparse-switch v0, :sswitch_data_0

    const-string v0, "Opening session with fail "

    iget-object v1, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v1, Lq/X;

    iget-object v1, v1, Lq/X;->a:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v2, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v2, Lq/X;

    iget-object v2, v2, Lq/X;->e:Lq3/i;

    iget-object v2, v2, Lq3/i;->J:Ljava/lang/Object;

    check-cast v2, Lq/q0;

    invoke-virtual {v2}, Lq/q0;->p()Z

    iget-object v2, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v2, Lq/X;

    iget v2, v2, Lq/X;->l:I

    invoke-static {v2}, Lq/q;->g(I)I

    move-result v2

    const/4 v3, 0x3

    if-eq v2, v3, :cond_0

    const/4 v3, 0x5

    if-eq v2, v3, :cond_0

    const/4 v3, 0x6

    if-eq v2, v3, :cond_0

    goto :goto_0

    :cond_0
    instance-of v2, p1, Ljava/util/concurrent/CancellationException;

    if-nez v2, :cond_1

    const-string v2, "CaptureSession"

    iget-object v3, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v3, Lq/X;

    iget v3, v3, Lq/X;->l:I

    invoke-static {v3}, Lq/q;->i(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0, p1}, LP3/c5;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object p1, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast p1, Lq/X;

    invoke-virtual {p1}, Lq/X;->b()V

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_1
    :goto_0
    monitor-exit v1

    return-void

    :goto_1
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :sswitch_0
    instance-of v0, p1, Lz/C;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v0, Lq/t;

    check-cast p1, Lz/C;

    iget-object p1, p1, Lz/C;->I:Lz/D;

    iget-object v0, v0, Lq/t;->I:Ly/h;

    invoke-virtual {v0}, Ly/h;->l()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lz/Z;

    invoke-virtual {v2}, Lz/Z;->b()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    move-object v1, v2

    :cond_3
    if-eqz v1, :cond_8

    iget-object p1, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast p1, Lq/t;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, LO3/m;->c()LB/f;

    move-result-object v0

    iget-object v2, v1, Lz/Z;->e:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_8

    const/4 v3, 0x0

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lz/X;

    new-instance v3, Ljava/lang/Throwable;

    invoke-direct {v3}, Ljava/lang/Throwable;-><init>()V

    const-string v4, "Posting surface closed"

    invoke-virtual {p1, v4, v3}, Lq/t;->r(Ljava/lang/String;Ljava/lang/Throwable;)V

    new-instance p1, LG1/a;

    invoke-direct {p1, v2, v1}, LG1/a;-><init>(Lz/X;Lz/Z;)V

    invoke-virtual {v0, p1}, LB/f;->execute(Ljava/lang/Runnable;)V

    goto :goto_2

    :cond_4
    instance-of v0, p1, Ljava/util/concurrent/CancellationException;

    if-eqz v0, :cond_5

    iget-object p1, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast p1, Lq/t;

    const-string v0, "Unable to configure camera cancelled"

    invoke-virtual {p1, v0, v1}, Lq/t;->r(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_2

    :cond_5
    iget-object v0, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v0, Lq/t;

    iget v0, v0, Lq/t;->h0:I

    const/4 v2, 0x4

    if-ne v0, v2, :cond_6

    iget-object v0, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v0, Lq/t;

    new-instance v3, Lx/e;

    invoke-direct {v3, v2, p1}, Lx/e;-><init>(ILjava/lang/Throwable;)V

    const/4 v4, 0x1

    invoke-virtual {v0, v2, v3, v4}, Lq/t;->E(ILx/e;Z)V

    :cond_6
    instance-of v0, p1, Landroid/hardware/camera2/CameraAccessException;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v0, Lq/t;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unable to configure camera due to "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, v1}, Lq/t;->r(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_2

    :cond_7
    instance-of p1, p1, Ljava/util/concurrent/TimeoutException;

    if-eqz p1, :cond_8

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Unable to configure camera "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v0, Lq/t;

    iget-object v0, v0, Lq/t;->P:Lq/v;

    iget-object v0, v0, Lq/v;->a:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", timeout!"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Camera2CameraImpl"

    invoke-static {v0, p1}, LP3/c5;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    :goto_2
    return-void

    :sswitch_1
    const-string v0, "SurfaceProcessorNode"

    const-string v1, "Downstream node failed to provide Surface."

    invoke-static {v0, v1, p1}, LP3/c5;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    :sswitch_data_0
    .sparse-switch
        0x2 -> :sswitch_1
        0x17 -> :sswitch_0
    .end sparse-switch
.end method

.method public o(JLR/r;LR/r;LR/r;)LR/r;
    .locals 7

    iget-object v0, p0, Lq3/i;->J:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, LI0/a;

    move-wide v2, p1

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-virtual/range {v1 .. v6}, LI0/a;->o(JLR/r;LR/r;LR/r;)LR/r;

    move-result-object p1

    return-object p1
.end method

.method public onSuccess(Ljava/lang/Object;)V
    .locals 4

    iget v0, p0, Lq3/i;->I:I

    sparse-switch v0, :sswitch_data_0

    check-cast p1, Ljava/lang/Void;

    return-void

    :sswitch_0
    check-cast p1, Ljava/lang/Void;

    iget-object p1, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast p1, Lq/t;

    iget-object v0, p1, Lq/t;->V:LX3/b;

    iget v0, v0, LX3/b;->I:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    iget p1, p1, Lq/t;->h0:I

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast p1, Lq/t;

    const/4 v0, 0x5

    invoke-virtual {p1, v0}, Lq/t;->D(I)V

    :cond_0
    return-void

    :sswitch_1
    check-cast p1, LH/s;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v0, LB/d;

    iget-object v0, v0, LB/d;->J:Ljava/lang/Object;

    check-cast v0, LH/k;

    iget-object v1, v0, LH/k;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p1}, LH/s;->close()V

    goto :goto_0

    :cond_1
    new-instance v1, LH/e;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2, p1}, LH/e;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    new-instance v2, LG1/a;

    const/4 v3, 0x3

    invoke-direct {v2, v3, p1}, LG1/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v1, v2}, LH/k;->b(Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    :goto_0
    return-void

    :sswitch_data_0
    .sparse-switch
        0x2 -> :sswitch_1
        0x17 -> :sswitch_0
    .end sparse-switch
.end method

.method public q(F)J
    .locals 6

    iget-object v0, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v0, LQ/U;

    invoke-virtual {v0, p1}, LQ/U;->b(F)D

    move-result-wide v0

    sget p1, LQ/V;->a:F

    float-to-double v2, p1

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v2, v4

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->exp(D)D

    move-result-wide v0

    const-wide v2, 0x408f400000000000L    # 1000.0

    mul-double/2addr v0, v2

    double-to-long v0, v0

    const-wide/32 v2, 0xf4240

    mul-long/2addr v0, v2

    return-wide v0
.end method

.method public r()F
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public s(Ljava/lang/Object;)V
    .locals 3

    check-cast p1, Landroidx/lifecycle/u;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast p1, Ln2/j;

    iget-boolean v0, p1, Ln2/j;->F0:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Fragment "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " did not return a View from onCreateView() or this was called before onCreateView()."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    return-void
.end method

.method public t(LR/r;LR/r;LR/r;)LR/r;
    .locals 1

    iget-object v0, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v0, LI0/a;

    invoke-virtual {v0, p1, p2, p3}, LI0/a;->t(LR/r;LR/r;LR/r;)LR/r;

    move-result-object p1

    return-object p1
.end method

.method public u(Ljava/lang/Object;)Lb3/c;
    .locals 21

    const-string v1, "TransportRuntime."

    move-object/from16 v0, p1

    check-cast v0, Lb3/b;

    move-object/from16 v2, p0

    iget-object v3, v2, Lq3/i;->J:Ljava/lang/Object;

    check-cast v3, Lb3/d;

    iget-object v4, v0, Lb3/b;->a:Ljava/net/URL;

    const-string v5, "Making request to: %s"

    const-string v6, "CctTransportBackend"

    invoke-static {v6, v5, v4}, LO3/D4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v4, v0, Lb3/b;->a:Ljava/net/URL;

    invoke-virtual {v4}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v4

    check-cast v4, Ljava/net/HttpURLConnection;

    const/16 v5, 0x7530

    invoke-virtual {v4, v5}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    iget v5, v3, Lb3/d;->g:I

    invoke-virtual {v4, v5}, Ljava/net/URLConnection;->setReadTimeout(I)V

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Ljava/net/URLConnection;->setDoOutput(Z)V

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const-string v5, "POST"

    invoke-virtual {v4, v5}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const-string v5, "User-Agent"

    const-string v7, "datatransport/2.3.3 android/"

    invoke-virtual {v4, v5, v7}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "Content-Encoding"

    const-string v7, "gzip"

    invoke-virtual {v4, v5, v7}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v8, "Content-Type"

    const-string v9, "application/json"

    invoke-virtual {v4, v8, v9}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v9, "Accept-Encoding"

    invoke-virtual {v4, v9, v7}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v9, v0, Lb3/b;->c:Ljava/lang/String;

    if-eqz v9, :cond_0

    const-string v10, "X-Goog-Api-Key"

    invoke-virtual {v4, v10, v9}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :try_start_0
    invoke-virtual {v4}, Ljava/net/URLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v12
    :try_end_0
    .catch Ljava/net/ConnectException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_2
    .catch LZ3/b; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    new-instance v13, Ljava/util/zip/GZIPOutputStream;

    invoke-direct {v13, v12}, Ljava/util/zip/GZIPOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    :try_start_2
    iget-object v3, v3, Lb3/d;->a:LC/f;

    iget-object v0, v0, Lb3/b;->b:Lc3/i;

    new-instance v15, Ljava/io/BufferedWriter;

    new-instance v14, Ljava/io/OutputStreamWriter;

    invoke-direct {v14, v13}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {v15, v14}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    new-instance v14, Lb4/e;

    iget-object v3, v3, LC/f;->J:Ljava/lang/Object;

    check-cast v3, Lb4/d;

    iget-object v9, v3, Lb4/d;->a:Ljava/util/HashMap;

    iget-object v10, v3, Lb4/d;->b:Ljava/util/HashMap;

    iget-object v11, v3, Lb4/d;->c:Lb4/a;

    iget-boolean v3, v3, Lb4/d;->d:Z

    move-object/from16 v20, v14

    move-object/from16 v14, v20

    move-object/from16 v16, v9

    move-object/from16 v17, v10

    move-object/from16 v18, v11

    move/from16 v19, v3

    invoke-direct/range {v14 .. v19}, Lb4/e;-><init>(Ljava/io/Writer;Ljava/util/HashMap;Ljava/util/HashMap;Lb4/a;Z)V

    move-object/from16 v3, v20

    invoke-virtual {v3, v0}, Lb4/e;->e(Ljava/lang/Object;)Lb4/e;

    invoke-virtual {v3}, Lb4/e;->g()V

    iget-object v0, v3, Lb4/e;->b:Landroid/util/JsonWriter;

    invoke-virtual {v0}, Landroid/util/JsonWriter;->flush()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    :try_start_3
    invoke-virtual {v13}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    if-eqz v12, :cond_1

    :try_start_4
    invoke-virtual {v12}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catch Ljava/net/ConnectException; {:try_start_4 .. :try_end_4} :catch_3
    .catch Ljava/net/UnknownHostException; {:try_start_4 .. :try_end_4} :catch_2
    .catch LZ3/b; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    goto/16 :goto_6

    :catch_1
    move-exception v0

    goto/16 :goto_6

    :catch_2
    move-exception v0

    goto/16 :goto_7

    :catch_3
    move-exception v0

    goto/16 :goto_7

    :cond_1
    :goto_0
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    const-string v3, "Status Code: "

    invoke-static {v0, v3}, Lk/A;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v9, "Content-Type: "

    invoke-direct {v3, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v8}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v8, "Content-Encoding: "

    invoke-direct {v3, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v1, 0x12e

    if-eq v0, v1, :cond_9

    const/16 v1, 0x12d

    if-eq v0, v1, :cond_9

    const/16 v1, 0x133

    if-ne v0, v1, :cond_2

    goto :goto_4

    :cond_2
    const/16 v1, 0xc8

    if-eq v0, v1, :cond_3

    new-instance v1, Lb3/c;

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    invoke-direct {v1, v0, v5, v3, v4}, Lb3/c;-><init>(ILjava/net/URL;J)V

    goto/16 :goto_8

    :cond_3
    invoke-virtual {v4}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    :try_start_5
    invoke-virtual {v4, v5}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    new-instance v3, Ljava/util/zip/GZIPInputStream;

    invoke-direct {v3, v1}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_1

    :cond_4
    move-object v3, v1

    :goto_1
    :try_start_6
    new-instance v4, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/InputStreamReader;

    invoke-direct {v5, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    invoke-static {v4}, Lc3/m;->a(Ljava/io/BufferedReader;)Lc3/m;

    move-result-object v4

    iget-wide v4, v4, Lc3/m;->a:J

    new-instance v6, Lb3/c;

    const/4 v7, 0x0

    invoke-direct {v6, v0, v7, v4, v5}, Lb3/c;-><init>(ILjava/net/URL;J)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    if-eqz v3, :cond_5

    :try_start_7
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    goto :goto_3

    :cond_5
    :goto_2
    if-eqz v1, :cond_6

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    :cond_6
    move-object v1, v6

    goto :goto_8

    :catchall_1
    move-exception v0

    if-eqz v3, :cond_7

    :try_start_8
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    :catchall_2
    :cond_7
    :try_start_9
    throw v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    :goto_3
    if-eqz v1, :cond_8

    :try_start_a
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    :catchall_3
    :cond_8
    throw v0

    :cond_9
    :goto_4
    const-string v1, "Location"

    invoke-virtual {v4, v1}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lb3/c;

    new-instance v4, Ljava/net/URL;

    invoke-direct {v4, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    const-wide/16 v5, 0x0

    invoke-direct {v3, v0, v4, v5, v6}, Lb3/c;-><init>(ILjava/net/URL;J)V

    move-object v1, v3

    goto :goto_8

    :catchall_4
    move-exception v0

    goto :goto_5

    :catchall_5
    move-exception v0

    :try_start_b
    invoke-virtual {v13}, Ljava/io/OutputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    :catchall_6
    :try_start_c
    throw v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    :goto_5
    if-eqz v12, :cond_a

    :try_start_d
    invoke-virtual {v12}, Ljava/io/OutputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_7

    :catchall_7
    :cond_a
    :try_start_e
    throw v0
    :try_end_e
    .catch Ljava/net/ConnectException; {:try_start_e .. :try_end_e} :catch_3
    .catch Ljava/net/UnknownHostException; {:try_start_e .. :try_end_e} :catch_2
    .catch LZ3/b; {:try_start_e .. :try_end_e} :catch_1
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_0

    :goto_6
    invoke-virtual {v1, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "Couldn\'t encode request, returning with 400"

    invoke-static {v1, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    new-instance v1, Lb3/c;

    const/16 v0, 0x190

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    invoke-direct {v1, v0, v5, v3, v4}, Lb3/c;-><init>(ILjava/net/URL;J)V

    goto :goto_8

    :goto_7
    invoke-virtual {v1, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "Couldn\'t open connection, returning with 500"

    invoke-static {v1, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    new-instance v1, Lb3/c;

    const/16 v0, 0x1f4

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    invoke-direct {v1, v0, v5, v3, v4}, Lb3/c;-><init>(ILjava/net/URL;J)V

    :goto_8
    return-object v1
.end method

.method public v()V
    .locals 2

    iget-object v0, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v0, Lh4/c;

    iget-object v0, v0, Lh4/c;->J:Ljava/lang/Object;

    check-cast v0, LT3/j;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, LT3/j;->i(Ljava/lang/Object;)Z

    return-void
.end method

.method public w(IIIJ)V
    .locals 12

    move v0, p3

    neg-int v1, v0

    if-gt v1, v0, :cond_2

    move v2, v1

    :goto_0
    if-gt v1, v0, :cond_1

    move v3, v1

    :goto_1
    mul-int v4, v3, v3

    mul-int v5, v2, v2

    add-int/2addr v5, v4

    mul-int v4, v0, v0

    div-int/lit8 v6, v0, 0x2

    add-int/2addr v6, v4

    if-gt v5, v6, :cond_0

    add-int v4, p1, v3

    int-to-double v6, v4

    add-int v4, p2, v2

    int-to-double v8, v4

    move-object v5, p0

    move-wide/from16 v10, p4

    invoke-virtual/range {v5 .. v11}, Lq3/i;->A(DDJ)V

    :cond_0
    if-eq v3, v0, :cond_1

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    if-eq v2, v0, :cond_2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public y(Landroid/text/method/KeyListener;)Landroid/text/method/KeyListener;
    .locals 1

    instance-of v0, p1, Landroid/text/method/NumberKeyListener;

    if-nez v0, :cond_3

    iget-object v0, p0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v0, Lh4/c;

    iget-object v0, v0, Lh4/c;->J:Ljava/lang/Object;

    check-cast v0, Lk/t;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p1, Lk2/e;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    if-nez p1, :cond_1

    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    instance-of v0, p1, Landroid/text/method/NumberKeyListener;

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    new-instance v0, Lk2/e;

    invoke-direct {v0, p1}, Lk2/e;-><init>(Landroid/text/method/KeyListener;)V

    move-object p1, v0

    :cond_3
    :goto_0
    return-object p1
.end method

.method public z(IIIIIJ)V
    .locals 23

    move/from16 v0, p1

    move/from16 v1, p2

    move/from16 v2, p5

    sub-int v3, p3, v0

    int-to-double v3, v3

    sub-int v5, p4, v1

    int-to-double v5, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->abs(D)D

    move-result-wide v7

    invoke-static {v5, v6}, Ljava/lang/Math;->abs(D)D

    move-result-wide v9

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->max(DD)D

    move-result-wide v7

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->max(DD)D

    move-result-wide v7

    double-to-int v7, v7

    if-ltz v7, :cond_2

    const/4 v9, 0x0

    :goto_0
    int-to-double v10, v0

    int-to-double v12, v9

    mul-double v14, v3, v12

    move/from16 p4, v9

    int-to-double v8, v7

    div-double/2addr v14, v8

    add-double/2addr v14, v10

    int-to-double v10, v1

    mul-double/2addr v12, v5

    div-double/2addr v12, v8

    add-double/2addr v12, v10

    const/4 v8, 0x0

    :goto_1
    if-ge v8, v2, :cond_1

    const/4 v9, 0x0

    :goto_2
    if-ge v9, v2, :cond_0

    int-to-double v10, v8

    add-double v17, v14, v10

    int-to-double v10, v9

    add-double v19, v12, v10

    move-object/from16 v16, p0

    move-wide/from16 v21, p6

    invoke-virtual/range {v16 .. v22}, Lq3/i;->A(DDJ)V

    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    :cond_0
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_1
    move/from16 v8, p4

    if-eq v8, v7, :cond_2

    add-int/lit8 v9, v8, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method
