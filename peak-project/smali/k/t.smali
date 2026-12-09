.class public Lk/t;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lq/w0;
.implements Lz/m;
.implements LC/c;
.implements Lt1/d;
.implements LT3/b;
.implements Lw0/K;


# instance fields
.field public final synthetic I:I

.field public J:Ljava/lang/Object;

.field public K:Ljava/lang/Object;


# direct methods
.method public constructor <init>(I)V
    .locals 1

    iput p1, p0, Lk/t;->I:I

    sparse-switch p1, :sswitch_data_0

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p1, p0, Lk/t;->J:Ljava/lang/Object;

    .line 61
    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p1, p0, Lk/t;->K:Ljava/lang/Object;

    return-void

    .line 62
    :sswitch_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    new-instance p1, Lj4/a;

    const/16 v0, 0x17

    .line 64
    invoke-direct {p1, v0}, Lj4/a;-><init>(I)V

    .line 65
    iput-object p1, p0, Lk/t;->J:Ljava/lang/Object;

    .line 66
    new-instance p1, LO/u;

    const/16 v0, 0x10

    invoke-direct {p1, v0}, LO/u;-><init>(I)V

    iput-object p1, p0, Lk/t;->K:Ljava/lang/Object;

    return-void

    .line 67
    :sswitch_1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    new-instance p1, LO/L;

    invoke-direct {p1}, LO/L;-><init>()V

    .line 69
    iput-object p1, p0, Lk/t;->J:Ljava/lang/Object;

    .line 70
    new-instance p1, LO/L;

    invoke-direct {p1}, LO/L;-><init>()V

    .line 71
    iput-object p1, p0, Lk/t;->K:Ljava/lang/Object;

    return-void

    .line 72
    :sswitch_2
    sget-object p1, Lr3/d;->d:Lr3/d;

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Lk/t;->J:Ljava/lang/Object;

    .line 74
    iput-object p1, p0, Lk/t;->K:Ljava/lang/Object;

    return-void

    .line 75
    :sswitch_3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p1, Ljava/util/WeakHashMap;

    invoke-direct {p1}, Ljava/util/WeakHashMap;-><init>()V

    .line 76
    invoke-static {p1}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lk/t;->J:Ljava/lang/Object;

    new-instance p1, Ljava/util/WeakHashMap;

    .line 77
    invoke-direct {p1}, Ljava/util/WeakHashMap;-><init>()V

    .line 78
    invoke-static {p1}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lk/t;->K:Ljava/lang/Object;

    return-void

    :sswitch_data_0
    .sparse-switch
        0x11 -> :sswitch_3
        0x16 -> :sswitch_2
        0x17 -> :sswitch_1
        0x18 -> :sswitch_0
    .end sparse-switch
.end method

.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;Z)V
    .locals 0

    .line 1
    iput p1, p0, Lk/t;->I:I

    iput-object p2, p0, Lk/t;->K:Ljava/lang/Object;

    iput-object p3, p0, Lk/t;->J:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(IZ)V
    .locals 0

    .line 2
    iput p1, p0, Lk/t;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/Object;Ljava/util/LinkedHashSet;)V
    .locals 3

    const/4 v0, 0x7

    iput v0, p0, Lk/t;->I:I

    .line 45
    new-instance v0, LN3/v;

    const/16 v1, 0x12

    .line 46
    invoke-direct {v0, v1}, LN3/v;-><init>(I)V

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lk/t;->J:Ljava/lang/Object;

    .line 49
    iput-object v0, p0, Lk/t;->K:Ljava/lang/Object;

    .line 50
    instance-of v0, p2, Lr/w;

    if-eqz v0, :cond_0

    .line 51
    check-cast p2, Lr/w;

    goto :goto_0

    .line 52
    :cond_0
    invoke-static {}, LA/q;->a()Landroid/os/Handler;

    move-result-object p2

    invoke-static {p1, p2}, Lr/w;->a(Landroid/content/Context;Landroid/os/Handler;)Lr/w;

    move-result-object p2

    .line 53
    :goto_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 54
    invoke-interface {p3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_1
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 55
    new-instance v1, Lq/m0;

    iget-object v2, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast v2, LN3/v;

    invoke-direct {v1, p1, v0, p2, v2}, Lq/m0;-><init>(Landroid/content/Context;Ljava/lang/String;Lr/w;LN3/v;)V

    iget-object v2, p0, Lk/t;->J:Ljava/lang/Object;

    check-cast v2, Ljava/util/HashMap;

    invoke-virtual {v2, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_1
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lk/t;)V
    .locals 1

    const/16 v0, 0xc

    iput v0, p0, Lk/t;->I:I

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    const-string v0, "camera"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/camera2/CameraManager;

    iput-object p1, p0, Lk/t;->J:Ljava/lang/Object;

    .line 37
    iput-object p2, p0, Lk/t;->K:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/hardware/camera2/CameraCaptureSession;Lr/n;)V
    .locals 1

    const/16 v0, 0xa

    iput v0, p0, Lk/t;->I:I

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 15
    iput-object p1, p0, Lk/t;->J:Ljava/lang/Object;

    .line 16
    iput-object p2, p0, Lk/t;->K:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/os/Handler;)V
    .locals 1

    const/16 v0, 0xb

    iput v0, p0, Lk/t;->I:I

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lk/t;->J:Ljava/lang/Object;

    .line 58
    iput-object p1, p0, Lk/t;->K:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroidx/lifecycle/u;Landroidx/lifecycle/c0;)V
    .locals 1

    const/16 v0, 0x19

    iput v0, p0, Lk/t;->I:I

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lk/t;->J:Ljava/lang/Object;

    .line 19
    new-instance p1, Landroidx/lifecycle/b0;

    sget-object v0, Lv2/b;->d:Ln2/B;

    invoke-direct {p1, p2, v0}, Landroidx/lifecycle/b0;-><init>(Landroidx/lifecycle/c0;Landroidx/lifecycle/Y;)V

    .line 20
    const-class p2, Lv2/b;

    invoke-static {p2}, Lkotlin/jvm/internal/v;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object p2

    .line 21
    invoke-virtual {p1, p2}, Landroidx/lifecycle/b0;->a(Lkotlin/jvm/internal/e;)Landroidx/lifecycle/W;

    move-result-object p1

    .line 22
    check-cast p1, Lv2/b;

    .line 23
    iput-object p1, p0, Lk/t;->K:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .locals 1

    const/16 v0, 0x15

    iput v0, p0, Lk/t;->I:I

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk/t;->K:Ljava/lang/Object;

    new-instance p1, Ljava/util/ArrayList;

    .line 5
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lk/t;->J:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    .line 3
    iput p2, p0, Lk/t;->I:I

    iput-object p1, p0, Lk/t;->J:Ljava/lang/Object;

    iput-object p3, p0, Lk/t;->K:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    const/16 v0, 0x13

    iput v0, p0, Lk/t;->I:I

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    sget-object v0, Lt/k;->a:Lq/p;

    const-class v1, Lt/n;

    invoke-virtual {v0, v1}, Lq/p;->B(Ljava/lang/Class;)Lz/S;

    move-result-object v0

    .line 40
    check-cast v0, Lt/n;

    iput-object v0, p0, Lk/t;->J:Ljava/lang/Object;

    .line 41
    new-instance v0, LZ4/u;

    const/4 v1, 0x2

    invoke-direct {v0, v1, p1}, LZ4/u;-><init>(ILjava/lang/String;)V

    iput-object v0, p0, Lk/t;->K:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;LJ3/b;LN3/v;)V
    .locals 0

    const/16 p3, 0xe

    iput p3, p0, Lk/t;->I:I

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    iput-object p1, p0, Lk/t;->K:Ljava/lang/Object;

    iput-object p2, p0, Lk/t;->J:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    const/16 v0, 0x14

    iput v0, p0, Lk/t;->I:I

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x17

    .line 10
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {p1, v2}, [Ljava/lang/Object;

    move-result-object v2

    if-gt v0, v1, :cond_2

    .line 11
    iput-object p1, p0, Lk/t;->J:Ljava/lang/Object;

    const/4 p1, 0x0

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-gtz v0, :cond_1

    :cond_0
    move-object p2, p1

    :cond_1
    iput-object p2, p0, Lk/t;->K:Ljava/lang/Object;

    return-void

    .line 12
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "tag \"%s\" is longer than the %d character maximum"

    invoke-static {p2, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public constructor <init>(Lk/m;)V
    .locals 5

    const/4 v0, 0x1

    iput v0, p0, Lk/t;->I:I

    const/4 v0, 0x0

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    iput-object p1, p0, Lk/t;->J:Ljava/lang/Object;

    .line 81
    new-instance v1, Lk2/i;

    invoke-direct {v1, p1}, Lk2/i;-><init>(Lk/m;)V

    iput-object v1, p0, Lk/t;->K:Ljava/lang/Object;

    .line 82
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 83
    sget-object v1, Lk2/a;->b:Lk2/a;

    if-nez v1, :cond_1

    .line 84
    sget-object v1, Lk2/a;->a:Ljava/lang/Object;

    monitor-enter v1

    .line 85
    :try_start_0
    sget-object v2, Lk2/a;->b:Lk2/a;

    if-nez v2, :cond_0

    .line 86
    new-instance v2, Lk2/a;

    .line 87
    invoke-direct {v2}, Landroid/text/Editable$Factory;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 88
    :try_start_1
    const-string v3, "android.text.DynamicLayout$ChangeWatcher"

    .line 89
    const-class v4, Lk2/a;

    invoke-virtual {v4}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v4

    invoke-static {v3, v0, v4}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lk2/a;->c:Ljava/lang/Class;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 90
    :catchall_0
    :try_start_2
    sput-object v2, Lk2/a;->b:Lk2/a;

    goto :goto_0

    :catchall_1
    move-exception p1

    goto :goto_1

    .line 91
    :cond_0
    :goto_0
    monitor-exit v1

    goto :goto_2

    :goto_1
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p1

    .line 92
    :cond_1
    :goto_2
    sget-object v0, Lk2/a;->b:Lk2/a;

    .line 93
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setEditableFactory(Landroid/text/Editable$Factory;)V

    return-void
.end method

.method public constructor <init>(Ln2/z;)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, Lk/t;->I:I

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lk/t;->J:Ljava/lang/Object;

    .line 44
    iput-object p1, p0, Lk/t;->K:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lr/p;)V
    .locals 1

    const/4 v0, 0x4

    iput v0, p0, Lk/t;->I:I

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Lk/t;->J:Ljava/lang/Object;

    .line 26
    invoke-static {}, Lq/a;->a()Landroid/hardware/camera2/CameraCharacteristics$Key;

    move-result-object v0

    .line 27
    invoke-virtual {p1, v0}, Lr/p;->a(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/util/Range;

    iput-object p1, p0, Lk/t;->K:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lz/u;)V
    .locals 3

    const/16 v0, 0x8

    iput v0, p0, Lk/t;->I:I

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lk/t;->J:Ljava/lang/Object;

    .line 30
    new-instance p1, Landroidx/lifecycle/E;

    .line 31
    invoke-direct {p1}, Landroidx/lifecycle/C;-><init>()V

    .line 32
    iput-object p1, p0, Lk/t;->K:Ljava/lang/Object;

    .line 33
    new-instance v0, Lx/d;

    const/4 v1, 0x0

    const/4 v2, 0x5

    invoke-direct {v0, v2, v1}, Lx/d;-><init>(ILx/e;)V

    .line 34
    invoke-virtual {p1, v0}, Landroidx/lifecycle/E;->k(Ljava/lang/Object;)V

    return-void
.end method

.method private final R(Ljava/lang/Throwable;)V
    .locals 0

    return-void
.end method


# virtual methods
.method public A(Z)V
    .locals 2

    iget-object v0, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast v0, Ln2/z;

    iget-object v1, v0, Ln2/z;->t:Ln2/p;

    iget-object v1, v1, Ln2/p;->J:Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;

    iget-object v0, v0, Ln2/z;->v:Ln2/n;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ln2/n;->o()Ln2/z;

    move-result-object v0

    const/4 v1, 0x1

    iget-object v0, v0, Ln2/z;->l:Lk/t;

    invoke-virtual {v0, v1}, Lk/t;->A(Z)V

    :cond_0
    iget-object v0, p0, Lk/t;->J:Ljava/lang/Object;

    check-cast v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_2

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    throw v0

    :cond_1
    throw v0

    :cond_2
    new-instance p1, Ljava/lang/ClassCastException;

    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    throw p1

    :cond_3
    return-void
.end method

.method public B(Z)V
    .locals 2

    iget-object v0, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast v0, Ln2/z;

    iget-object v0, v0, Ln2/z;->v:Ln2/n;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ln2/n;->o()Ln2/z;

    move-result-object v0

    const/4 v1, 0x1

    iget-object v0, v0, Ln2/z;->l:Lk/t;

    invoke-virtual {v0, v1}, Lk/t;->B(Z)V

    :cond_0
    iget-object v0, p0, Lk/t;->J:Ljava/lang/Object;

    check-cast v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_2

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    throw v0

    :cond_1
    throw v0

    :cond_2
    new-instance p1, Ljava/lang/ClassCastException;

    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    throw p1

    :cond_3
    return-void
.end method

.method public C(Z)V
    .locals 2

    iget-object v0, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast v0, Ln2/z;

    iget-object v0, v0, Ln2/z;->v:Ln2/n;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ln2/n;->o()Ln2/z;

    move-result-object v0

    const/4 v1, 0x1

    iget-object v0, v0, Ln2/z;->l:Lk/t;

    invoke-virtual {v0, v1}, Lk/t;->C(Z)V

    :cond_0
    iget-object v0, p0, Lk/t;->J:Ljava/lang/Object;

    check-cast v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_2

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    throw v0

    :cond_1
    throw v0

    :cond_2
    new-instance p1, Ljava/lang/ClassCastException;

    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    throw p1

    :cond_3
    return-void
.end method

.method public D(Z)V
    .locals 2

    iget-object v0, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast v0, Ln2/z;

    iget-object v0, v0, Ln2/z;->v:Ln2/n;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ln2/n;->o()Ln2/z;

    move-result-object v0

    const/4 v1, 0x1

    iget-object v0, v0, Ln2/z;->l:Lk/t;

    invoke-virtual {v0, v1}, Lk/t;->D(Z)V

    :cond_0
    iget-object v0, p0, Lk/t;->J:Ljava/lang/Object;

    check-cast v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_2

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    throw v0

    :cond_1
    throw v0

    :cond_2
    new-instance p1, Ljava/lang/ClassCastException;

    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    throw p1

    :cond_3
    return-void
.end method

.method public E(Z)V
    .locals 2

    iget-object v0, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast v0, Ln2/z;

    iget-object v0, v0, Ln2/z;->v:Ln2/n;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ln2/n;->o()Ln2/z;

    move-result-object v0

    const/4 v1, 0x1

    iget-object v0, v0, Ln2/z;->l:Lk/t;

    invoke-virtual {v0, v1}, Lk/t;->E(Z)V

    :cond_0
    iget-object v0, p0, Lk/t;->J:Ljava/lang/Object;

    check-cast v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_2

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    throw v0

    :cond_1
    throw v0

    :cond_2
    new-instance p1, Ljava/lang/ClassCastException;

    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    throw p1

    :cond_3
    return-void
.end method

.method public F(Z)V
    .locals 2

    iget-object v0, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast v0, Ln2/z;

    iget-object v1, v0, Ln2/z;->t:Ln2/p;

    iget-object v1, v1, Ln2/p;->J:Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;

    iget-object v0, v0, Ln2/z;->v:Ln2/n;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ln2/n;->o()Ln2/z;

    move-result-object v0

    const/4 v1, 0x1

    iget-object v0, v0, Ln2/z;->l:Lk/t;

    invoke-virtual {v0, v1}, Lk/t;->F(Z)V

    :cond_0
    iget-object v0, p0, Lk/t;->J:Ljava/lang/Object;

    check-cast v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_2

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    throw v0

    :cond_1
    throw v0

    :cond_2
    new-instance p1, Ljava/lang/ClassCastException;

    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    throw p1

    :cond_3
    return-void
.end method

.method public G(Z)V
    .locals 2

    iget-object v0, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast v0, Ln2/z;

    iget-object v0, v0, Ln2/z;->v:Ln2/n;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ln2/n;->o()Ln2/z;

    move-result-object v0

    const/4 v1, 0x1

    iget-object v0, v0, Ln2/z;->l:Lk/t;

    invoke-virtual {v0, v1}, Lk/t;->G(Z)V

    :cond_0
    iget-object v0, p0, Lk/t;->J:Ljava/lang/Object;

    check-cast v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_2

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    throw v0

    :cond_1
    throw v0

    :cond_2
    new-instance p1, Ljava/lang/ClassCastException;

    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    throw p1

    :cond_3
    return-void
.end method

.method public H(Z)V
    .locals 2

    iget-object v0, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast v0, Ln2/z;

    iget-object v0, v0, Ln2/z;->v:Ln2/n;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ln2/n;->o()Ln2/z;

    move-result-object v0

    const/4 v1, 0x1

    iget-object v0, v0, Ln2/z;->l:Lk/t;

    invoke-virtual {v0, v1}, Lk/t;->H(Z)V

    :cond_0
    iget-object v0, p0, Lk/t;->J:Ljava/lang/Object;

    check-cast v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_2

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    throw v0

    :cond_1
    throw v0

    :cond_2
    new-instance p1, Ljava/lang/ClassCastException;

    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    throw p1

    :cond_3
    return-void
.end method

.method public I(Z)V
    .locals 2

    iget-object v0, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast v0, Ln2/z;

    iget-object v0, v0, Ln2/z;->v:Ln2/n;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ln2/n;->o()Ln2/z;

    move-result-object v0

    const/4 v1, 0x1

    iget-object v0, v0, Ln2/z;->l:Lk/t;

    invoke-virtual {v0, v1}, Lk/t;->I(Z)V

    :cond_0
    iget-object v0, p0, Lk/t;->J:Ljava/lang/Object;

    check-cast v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_2

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    throw v0

    :cond_1
    throw v0

    :cond_2
    new-instance p1, Ljava/lang/ClassCastException;

    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    throw p1

    :cond_3
    return-void
.end method

.method public J(Z)V
    .locals 2

    iget-object v0, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast v0, Ln2/z;

    iget-object v0, v0, Ln2/z;->v:Ln2/n;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ln2/n;->o()Ln2/z;

    move-result-object v0

    const/4 v1, 0x1

    iget-object v0, v0, Ln2/z;->l:Lk/t;

    invoke-virtual {v0, v1}, Lk/t;->J(Z)V

    :cond_0
    iget-object v0, p0, Lk/t;->J:Ljava/lang/Object;

    check-cast v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_2

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    throw v0

    :cond_1
    throw v0

    :cond_2
    new-instance p1, Ljava/lang/ClassCastException;

    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    throw p1

    :cond_3
    return-void
.end method

.method public K(Z)V
    .locals 2

    iget-object v0, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast v0, Ln2/z;

    iget-object v0, v0, Ln2/z;->v:Ln2/n;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ln2/n;->o()Ln2/z;

    move-result-object v0

    const/4 v1, 0x1

    iget-object v0, v0, Ln2/z;->l:Lk/t;

    invoke-virtual {v0, v1}, Lk/t;->K(Z)V

    :cond_0
    iget-object v0, p0, Lk/t;->J:Ljava/lang/Object;

    check-cast v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_2

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    throw v0

    :cond_1
    throw v0

    :cond_2
    new-instance p1, Ljava/lang/ClassCastException;

    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    throw p1

    :cond_3
    return-void
.end method

.method public L(Z)V
    .locals 2

    iget-object v0, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast v0, Ln2/z;

    iget-object v0, v0, Ln2/z;->v:Ln2/n;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ln2/n;->o()Ln2/z;

    move-result-object v0

    const/4 v1, 0x1

    iget-object v0, v0, Ln2/z;->l:Lk/t;

    invoke-virtual {v0, v1}, Lk/t;->L(Z)V

    :cond_0
    iget-object v0, p0, Lk/t;->J:Ljava/lang/Object;

    check-cast v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_2

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    throw v0

    :cond_1
    throw v0

    :cond_2
    new-instance p1, Ljava/lang/ClassCastException;

    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    throw p1

    :cond_3
    return-void
.end method

.method public M(Ljava/lang/String;Ljava/io/PrintWriter;)V
    .locals 11

    iget-object v0, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast v0, Lv2/b;

    iget-object v1, v0, Lv2/b;->b:LO/W;

    invoke-virtual {v1}, LO/W;->f()I

    move-result v1

    if-lez v1, :cond_7

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v1, "Loaders:"

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "    "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    iget-object v4, v0, Lv2/b;->b:LO/W;

    invoke-virtual {v4}, LO/W;->f()I

    move-result v4

    if-ge v3, v4, :cond_7

    iget-object v4, v0, Lv2/b;->b:LO/W;

    invoke-virtual {v4, v3}, LO/W;->g(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lv2/a;

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v5, "  #"

    invoke-virtual {p2, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v5, v0, Lv2/b;->b:LO/W;

    invoke-virtual {v5, v3}, LO/W;->d(I)I

    move-result v5

    invoke-virtual {p2, v5}, Ljava/io/PrintWriter;->print(I)V

    const-string v5, ": "

    invoke-virtual {p2, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {v4}, Lv2/a;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v5, "mId="

    invoke-virtual {p2, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {p2, v2}, Ljava/io/PrintWriter;->print(I)V

    const-string v6, " mArgs="

    invoke-virtual {p2, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const/4 v6, 0x0

    invoke-virtual {p2, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v6, "mLoader="

    invoke-virtual {p2, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v6, v4, Lv2/a;->l:Lq3/d;

    invoke-virtual {p2, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    iget-object v6, v4, Lv2/a;->l:Lq3/d;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "  "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2, v7}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {p2, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {p2, v2}, Ljava/io/PrintWriter;->print(I)V

    const-string v5, " mListener="

    invoke-virtual {p2, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v5, v6, Lq3/d;->a:Lv2/a;

    invoke-virtual {p2, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    iget-boolean v5, v6, Lq3/d;->b:Z

    const-string v9, "mStarted="

    if-nez v5, :cond_0

    iget-boolean v5, v6, Lq3/d;->e:Z

    if-nez v5, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p2, v7}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {p2, v9}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean v5, v6, Lq3/d;->b:Z

    invoke-virtual {p2, v5}, Ljava/io/PrintWriter;->print(Z)V

    const-string v5, " mContentChanged="

    invoke-virtual {p2, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean v5, v6, Lq3/d;->e:Z

    invoke-virtual {p2, v5}, Ljava/io/PrintWriter;->print(Z)V

    const-string v5, " mProcessingChange="

    invoke-virtual {p2, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {p2, v2}, Ljava/io/PrintWriter;->println(Z)V

    :goto_1
    iget-boolean v5, v6, Lq3/d;->c:Z

    if-nez v5, :cond_1

    iget-boolean v5, v6, Lq3/d;->d:Z

    if-eqz v5, :cond_2

    :cond_1
    invoke-virtual {p2, v7}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v5, "mAbandoned="

    invoke-virtual {p2, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean v5, v6, Lq3/d;->c:Z

    invoke-virtual {p2, v5}, Ljava/io/PrintWriter;->print(Z)V

    const-string v5, " mReset="

    invoke-virtual {p2, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean v5, v6, Lq3/d;->d:Z

    invoke-virtual {p2, v5}, Ljava/io/PrintWriter;->println(Z)V

    :cond_2
    iget-object v5, v6, Lq3/d;->g:Lw2/a;

    const-string v10, " waiting="

    if-eqz v5, :cond_3

    invoke-virtual {p2, v7}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v5, "mTask="

    invoke-virtual {p2, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v5, v6, Lq3/d;->g:Lw2/a;

    invoke-virtual {p2, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/Object;)V

    invoke-virtual {p2, v10}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v5, v6, Lq3/d;->g:Lw2/a;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2, v2}, Ljava/io/PrintWriter;->println(Z)V

    :cond_3
    iget-object v5, v6, Lq3/d;->h:Lw2/a;

    if-eqz v5, :cond_4

    invoke-virtual {p2, v7}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v5, "mCancellingTask="

    invoke-virtual {p2, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v5, v6, Lq3/d;->h:Lw2/a;

    invoke-virtual {p2, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/Object;)V

    invoke-virtual {p2, v10}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v5, v6, Lq3/d;->h:Lw2/a;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2, v2}, Ljava/io/PrintWriter;->println(Z)V

    :cond_4
    iget-object v5, v4, Lv2/a;->n:LV/H0;

    if-eqz v5, :cond_5

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v5, "mCallbacks="

    invoke-virtual {p2, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v5, v4, Lv2/a;->n:LV/H0;

    invoke-virtual {p2, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    iget-object v5, v4, Lv2/a;->n:LV/H0;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v6, "mDeliveredData="

    invoke-virtual {p2, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean v5, v5, LV/H0;->J:Z

    invoke-virtual {p2, v5}, Ljava/io/PrintWriter;->println(Z)V

    :cond_5
    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v5, "mData="

    invoke-virtual {p2, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v5, v4, Lv2/a;->l:Lq3/d;

    invoke-virtual {v4}, Landroidx/lifecycle/C;->d()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v5, Ljava/lang/StringBuilder;

    const/16 v7, 0x40

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(I)V

    invoke-static {v6, v5}, LO3/R3;->a(Ljava/lang/Object;Ljava/lang/StringBuilder;)V

    const-string v6, "}"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {p2, v9}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget v4, v4, Landroidx/lifecycle/C;->c:I

    if-lez v4, :cond_6

    const/4 v4, 0x1

    goto :goto_2

    :cond_6
    move v4, v2

    :goto_2
    invoke-virtual {p2, v4}, Ljava/io/PrintWriter;->println(Z)V

    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :cond_7
    return-void
.end method

.method public N()I
    .locals 6

    iget-object v0, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast v0, Landroid/hardware/camera2/TotalCaptureResult;

    sget-object v1, Landroid/hardware/camera2/CaptureResult;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v0, v1}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v3, 0x2

    if-eqz v2, :cond_3

    const/4 v4, 0x3

    if-eq v2, v1, :cond_2

    if-eq v2, v3, :cond_2

    const/4 v5, 0x4

    if-eq v2, v4, :cond_1

    if-eq v2, v5, :cond_1

    const/4 v4, 0x5

    if-eq v2, v4, :cond_3

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Undefined af mode: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "C2CameraCaptureResult"

    invoke-static {v2, v0}, LP3/c5;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_1
    return v5

    :cond_2
    return v4

    :cond_3
    return v3
.end method

.method public O(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;
    .locals 1

    :try_start_0
    iget-object v0, p0, Lk/t;->J:Ljava/lang/Object;

    check-cast v0, Landroid/hardware/camera2/CameraManager;

    invoke-virtual {v0, p1}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object p1
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    new-instance v0, Lr/f;

    invoke-direct {v0, p1}, Lr/f;-><init>(Landroid/hardware/camera2/CameraAccessException;)V

    throw v0
.end method

.method public P()Ljava/util/Set;
    .locals 1

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public Q(ILjava/lang/String;Ljava/util/ArrayList;Ljava/util/HashMap;)Landroid/util/Pair;
    .locals 38

    move/from16 v9, p1

    move-object/from16 v0, p2

    move-object/from16 v10, p3

    move-object/from16 v1, p4

    const/4 v11, 0x1

    invoke-virtual/range {p4 .. p4}, Ljava/util/HashMap;->isEmpty()Z

    move-result v2

    xor-int/2addr v2, v11

    const-string v3, "No new use cases to be bound."

    invoke-static {v3, v2}, LO3/S3;->a(Ljava/lang/String;Z)V

    move-object/from16 v12, p0

    iget-object v2, v12, Lk/t;->J:Ljava/lang/Object;

    check-cast v2, Ljava/util/HashMap;

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v13, v2

    check-cast v13, Lq/m0;

    if-eqz v13, :cond_a2

    iget-object v0, v13, Lq/m0;->s:Lq/Y;

    invoke-virtual {v0}, Lq/Y;->a()Landroid/util/Size;

    move-result-object v2

    iput-object v2, v0, Lq/Y;->b:Landroid/util/Size;

    iget-object v0, v13, Lq/m0;->q:Lz/h;

    if-nez v0, :cond_0

    invoke-virtual {v13}, Lq/m0;->b()V

    goto :goto_0

    :cond_0
    iget-object v0, v13, Lq/m0;->s:Lq/Y;

    invoke-virtual {v0}, Lq/Y;->e()Landroid/util/Size;

    move-result-object v17

    iget-object v0, v13, Lq/m0;->q:Lz/h;

    iget-object v15, v0, Lz/h;->a:Landroid/util/Size;

    iget-object v2, v0, Lz/h;->b:Ljava/util/HashMap;

    iget-object v3, v0, Lz/h;->d:Ljava/util/HashMap;

    iget-object v4, v0, Lz/h;->e:Landroid/util/Size;

    iget-object v5, v0, Lz/h;->f:Ljava/util/HashMap;

    iget-object v0, v0, Lz/h;->g:Ljava/util/HashMap;

    new-instance v6, Lz/h;

    move-object v14, v6

    move-object/from16 v16, v2

    move-object/from16 v18, v3

    move-object/from16 v19, v4

    move-object/from16 v20, v5

    move-object/from16 v21, v0

    invoke-direct/range {v14 .. v21}, Lz/h;-><init>(Landroid/util/Size;Ljava/util/HashMap;Landroid/util/Size;Ljava/util/HashMap;Landroid/util/Size;Ljava/util/HashMap;Ljava/util/HashMap;)V

    iput-object v6, v13, Lq/m0;->q:Lz/h;

    :goto_0
    new-instance v14, Ljava/util/ArrayList;

    invoke-virtual/range {p4 .. p4}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-direct {v14, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v14}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v8, 0x0

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lz/g0;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    sget-object v5, Lz/g0;->C:Lz/c;

    invoke-interface {v3, v5, v4}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    invoke-static {v0}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_4
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lz/g0;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    sget-object v6, Lz/g0;->C:Lz/c;

    invoke-interface {v4, v6, v5}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-ne v2, v5, :cond_4

    invoke-virtual {v14, v4}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v15, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_5
    iget-object v0, v13, Lq/m0;->v:LT3/h;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/util/LinkedHashSet;

    invoke-direct {v2}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-virtual/range {p3 .. p3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lz/a;

    iget-object v4, v4, Lz/a;->d:Lx/s;

    invoke-interface {v2, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_6
    iget-object v3, v0, LT3/h;->L:Ljava/lang/Object;

    check-cast v3, Lq3/i;

    iget-object v4, v3, Lq3/i;->J:Ljava/lang/Object;

    check-cast v4, Ls/b;

    invoke-interface {v4}, Ls/b;->b()Ljava/util/Set;

    move-result-object v4

    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5, v4}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_4
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_7

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lx/s;

    invoke-static {v5, v7, v3}, LT3/h;->q(Ljava/util/HashSet;Lx/s;Lq3/i;)V

    goto :goto_4

    :cond_7
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v15}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_5
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    sget-object v11, Lx/s;->c:Lx/s;

    if-eqz v17, :cond_c

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/lang/Integer;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Integer;->intValue()I

    move-result v12

    invoke-virtual {v14, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lz/g0;

    sget-object v10, Lz/F;->n:Lz/c;

    invoke-interface {v12, v10, v11}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lx/s;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v10, v11}, Lx/s;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_8

    invoke-virtual {v8, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v17, v14

    goto :goto_7

    :cond_8
    iget v11, v10, Lx/s;->a:I

    move-object/from16 v17, v14

    const/4 v14, 0x2

    if-eq v11, v14, :cond_b

    iget v10, v10, Lx/s;->b:I

    if-eqz v11, :cond_9

    if-eqz v10, :cond_b

    :cond_9
    if-nez v11, :cond_a

    if-eqz v10, :cond_a

    goto :goto_6

    :cond_a
    invoke-virtual {v6, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_7

    :cond_b
    :goto_6
    invoke-virtual {v7, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_7
    move-object/from16 v12, p0

    move-object/from16 v10, p3

    move-object/from16 v14, v17

    const/4 v11, 0x1

    goto :goto_5

    :cond_c
    move-object/from16 v17, v14

    new-instance v10, Ljava/util/HashMap;

    invoke-direct {v10}, Ljava/util/HashMap;-><init>()V

    new-instance v12, Ljava/util/LinkedHashSet;

    invoke-direct {v12}, Ljava/util/LinkedHashSet;-><init>()V

    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v14, v6}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v14, v7}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v14, v8}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v14}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_8
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    sget-object v8, Lx/s;->d:Lx/s;

    if-eqz v7, :cond_1e

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lz/g0;

    sget-object v14, Lz/F;->n:Lz/c;

    invoke-interface {v7, v14, v11}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lx/s;

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object/from16 v22, v6

    sget-object v6, LD/l;->b:Lz/c;

    invoke-interface {v7, v6}, Lz/T;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v14}, Lx/s;->b()Z

    move-result v23

    if-eqz v23, :cond_e

    invoke-virtual {v5, v14}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_d

    move-object/from16 v20, v0

    move-object/from16 v26, v4

    move-object/from16 v23, v11

    move-object/from16 v25, v13

    move-object v8, v14

    move-object/from16 v24, v15

    goto/16 :goto_e

    :cond_d
    move-object/from16 v20, v0

    move-object/from16 v26, v4

    move-object/from16 v23, v11

    move-object/from16 v25, v13

    move-object/from16 v24, v15

    :goto_9
    const/4 v8, 0x0

    goto/16 :goto_e

    :cond_e
    move-object/from16 v23, v11

    iget v11, v14, Lx/s;->a:I

    move-object/from16 v24, v15

    iget v15, v14, Lx/s;->b:I

    const/4 v1, 0x1

    if-ne v11, v1, :cond_10

    if-nez v15, :cond_10

    invoke-virtual {v5, v8}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    move-object/from16 v20, v0

    move-object/from16 v26, v4

    move-object/from16 v25, v13

    goto/16 :goto_e

    :cond_f
    move-object/from16 v20, v0

    move-object/from16 v26, v4

    move-object/from16 v25, v13

    goto :goto_9

    :cond_10
    invoke-static {v14, v2, v5}, LT3/h;->n(Lx/s;Ljava/util/LinkedHashSet;Ljava/util/HashSet;)Lx/s;

    move-result-object v1

    move-object/from16 v25, v13

    const-string v13, "\n->\n"

    const-string v9, "Resolved dynamic range for use case "

    move-object/from16 v26, v4

    const-string v4, "DynamicRangeResolver"

    if-eqz v1, :cond_11

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " from existing attached surface.\n"

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, LP3/c5;->a(Ljava/lang/String;Ljava/lang/String;)V

    :goto_a
    move-object/from16 v20, v0

    move-object v8, v1

    goto/16 :goto_e

    :cond_11
    invoke-static {v14, v12, v5}, LT3/h;->n(Lx/s;Ljava/util/LinkedHashSet;Ljava/util/HashSet;)Lx/s;

    move-result-object v1

    if-eqz v1, :cond_12

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " from concurrently bound use case.\n"

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, LP3/c5;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_a

    :cond_12
    invoke-static {v14, v8, v5}, LT3/h;->l(Lx/s;Lx/s;Ljava/util/HashSet;)Z

    move-result v1

    if-eqz v1, :cond_13

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " to no compatible HDR dynamic ranges.\n"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, LP3/c5;->a(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v20, v0

    goto/16 :goto_e

    :cond_13
    const/4 v1, 0x2

    if-ne v11, v1, :cond_18

    const/16 v1, 0xa

    if-eq v15, v1, :cond_14

    if-nez v15, :cond_18

    :cond_14
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    sget v11, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v15, 0x21

    if-lt v11, v15, :cond_15

    iget-object v11, v0, LT3/h;->K:Ljava/lang/Object;

    check-cast v11, Lr/p;

    invoke-static {v11}, Lq/Z;->a(Lr/p;)Lx/s;

    move-result-object v11

    if-eqz v11, :cond_16

    invoke-interface {v1, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_b

    :cond_15
    const/4 v11, 0x0

    :cond_16
    :goto_b
    sget-object v15, Lx/s;->e:Lx/s;

    invoke-interface {v1, v15}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    invoke-static {v14, v1, v5}, LT3/h;->n(Lx/s;Ljava/util/LinkedHashSet;Ljava/util/HashSet;)Lx/s;

    move-result-object v1

    if-eqz v1, :cond_18

    invoke-virtual {v1, v11}, Lx/s;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_17

    const-string v8, "recommended"

    goto :goto_c

    :cond_17
    const-string v8, "required"

    :goto_c
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " from "

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " 10-bit supported dynamic range.\n"

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, LP3/c5;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_a

    :cond_18
    invoke-virtual {v5}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_1b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lx/s;

    invoke-virtual {v11}, Lx/s;->b()Z

    move-result v15

    move-object/from16 v20, v0

    const-string v0, "Candidate dynamic range must be fully specified."

    invoke-static {v0, v15}, LO3/S3;->e(Ljava/lang/String;Z)V

    invoke-virtual {v11, v8}, Lx/s;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    :cond_19
    move-object/from16 v0, v20

    goto :goto_d

    :cond_1a
    invoke-static {v14, v11}, LT3/h;->k(Lx/s;Lx/s;)Z

    move-result v0

    if-eqz v0, :cond_19

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " from validated dynamic range constraints or supported HDR dynamic ranges.\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, LP3/c5;->a(Ljava/lang/String;Ljava/lang/String;)V

    move-object v8, v11

    goto :goto_e

    :cond_1b
    move-object/from16 v20, v0

    goto/16 :goto_9

    :goto_e
    if-eqz v8, :cond_1d

    invoke-static {v5, v8, v3}, LT3/h;->q(Ljava/util/HashSet;Lx/s;Lq3/i;)V

    invoke-virtual {v10, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v2, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1c

    invoke-interface {v12, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_1c
    move/from16 v9, p1

    move-object/from16 v1, p4

    move-object/from16 v0, v20

    move-object/from16 v6, v22

    move-object/from16 v11, v23

    move-object/from16 v15, v24

    move-object/from16 v13, v25

    move-object/from16 v4, v26

    goto/16 :goto_8

    :cond_1d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    sget-object v1, LD/l;->b:Lz/c;

    invoke-interface {v7, v1}, Lz/T;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "\n  "

    move-object/from16 v3, v26

    invoke-static {v2, v3}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v5}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Unable to resolve supported dynamic range. The dynamic range may not be supported on the device or may not be allowed concurrently with other attached use cases.\nUse case:\n  "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\nRequested dynamic range:\n  "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "\nSupported dynamic ranges:\n  "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\nConstrained set of concurrent dynamic ranges:\n  "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1e
    move-object/from16 v25, v13

    move-object/from16 v24, v15

    invoke-virtual {v10}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lx/s;

    iget v1, v1, Lx/s;->b:I

    const/16 v2, 0xa

    if-ne v1, v2, :cond_1f

    move/from16 v9, p1

    move v1, v2

    goto :goto_f

    :cond_20
    const/16 v2, 0xa

    const/16 v1, 0x8

    move/from16 v9, p1

    :goto_f
    if-eqz v9, :cond_23

    if-ne v1, v2, :cond_23

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const/4 v1, 0x1

    if-eq v9, v1, :cond_22

    const/4 v2, 0x2

    if-eq v9, v2, :cond_21

    const-string v1, "DEFAULT"

    goto :goto_10

    :cond_21
    const-string v1, "ULTRA_HIGH_RESOLUTION_CAMERA"

    goto :goto_10

    :cond_22
    const-string v1, "CONCURRENT_CAMERA"

    :goto_10
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Camera device id is "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v11, v25

    iget-object v3, v11, Lq/m0;->g:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ". 10 bit dynamic range is not currently supported in "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " camera mode."

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_23
    move-object/from16 v11, v25

    const/4 v2, 0x2

    new-instance v12, Lq/c;

    invoke-direct {v12, v9, v1}, Lq/c;-><init>(II)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual/range {p3 .. p3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_24

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lz/a;

    iget-object v3, v3, Lz/a;->a:Lz/g;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_11

    :cond_24
    new-instance v1, LA/d;

    const/4 v3, 0x0

    invoke-direct {v1, v3}, LA/d;-><init>(Z)V

    invoke-virtual/range {p4 .. p4}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_12
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_26

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lz/g0;

    move-object/from16 v5, p4

    invoke-virtual {v5, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    if-eqz v6, :cond_25

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_25

    const/4 v7, 0x1

    goto :goto_13

    :cond_25
    const/4 v7, 0x0

    :goto_13
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v13, "No available output size is found for "

    invoke-direct {v8, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v13, "."

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v7}, LO3/S3;->a(Ljava/lang/String;Z)V

    invoke-static {v6, v1}, Ljava/util/Collections;->min(Ljava/util/Collection;Ljava/util/Comparator;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/util/Size;

    invoke-interface {v4}, Lz/F;->v()I

    move-result v4

    iget v7, v12, Lq/c;->a:I

    invoke-virtual {v11, v4}, Lq/m0;->h(I)Lz/h;

    move-result-object v8

    invoke-static {v7, v4, v6, v8}, Lz/g;->a(IILandroid/util/Size;Lz/h;)Lz/g;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_12

    :cond_26
    move-object/from16 v5, p4

    invoke-virtual {v11, v12, v0}, Lq/m0;->a(Lq/c;Ljava/util/List;)Z

    move-result v13

    const-string v14, ".  May be attempting to bind too many use cases. Existing surfaces: "

    const-string v15, " New configs: "

    const-string v8, "No supported surface combination is found for camera device - Id : "

    if-eqz v13, :cond_a1

    invoke-virtual/range {p3 .. p3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :catch_0
    :cond_27
    :goto_14
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_29

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lz/a;

    iget-object v3, v3, Lz/a;->g:Landroid/util/Range;

    if-nez v1, :cond_28

    move-object v1, v3

    goto :goto_14

    :cond_28
    if-eqz v3, :cond_27

    :try_start_0
    invoke-virtual {v1, v3}, Landroid/util/Range;->intersect(Landroid/util/Range;)Landroid/util/Range;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_14

    :cond_29
    invoke-virtual/range {v24 .. v24}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move-object v7, v1

    :goto_15
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    move-object/from16 v6, v17

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lz/g0;

    sget-object v3, Lz/g0;->E:Lz/c;

    const/4 v4, 0x0

    invoke-interface {v1, v3, v4}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Range;

    if-nez v7, :cond_2a

    :goto_16
    move-object v7, v1

    goto :goto_17

    :cond_2a
    if-eqz v1, :cond_2b

    :try_start_1
    invoke-virtual {v7, v1}, Landroid/util/Range;->intersect(Landroid/util/Range;)Landroid/util/Range;

    move-result-object v1
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_16

    :catch_1
    :cond_2b
    :goto_17
    move-object/from16 v17, v6

    goto :goto_15

    :cond_2c
    move-object/from16 v6, v17

    const/4 v4, 0x0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-virtual/range {p4 .. p4}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_18
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const-wide v16, 0x41cdcd6500000000L    # 1.0E9

    if-eqz v3, :cond_31

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lz/g0;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {v5, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v22

    check-cast v22, Ljava/util/List;

    invoke-interface/range {v22 .. v22}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v22

    :goto_19
    invoke-interface/range {v22 .. v22}, Ljava/util/Iterator;->hasNext()Z

    move-result v23

    if-eqz v23, :cond_30

    invoke-interface/range {v22 .. v22}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v23

    move-object/from16 v9, v23

    check-cast v9, Landroid/util/Size;

    move-object/from16 v23, v1

    invoke-interface {v3}, Lz/F;->v()I

    move-result v1

    iget v5, v12, Lq/c;->a:I

    move-object/from16 v26, v8

    invoke-virtual {v11, v1}, Lq/m0;->h(I)Lz/h;

    move-result-object v8

    invoke-static {v5, v1, v9, v8}, Lz/g;->a(IILandroid/util/Size;Lz/h;)Lz/g;

    move-result-object v5

    if-eqz v7, :cond_2d

    iget-object v8, v11, Lq/m0;->i:Lr/p;

    move-object/from16 v27, v7

    :try_start_2
    sget-object v7, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v8, v7}, Lr/p;->a(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/hardware/camera2/params/StreamConfigurationMap;

    invoke-virtual {v7, v1, v9}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputMinFrameDuration(ILandroid/util/Size;)J

    move-result-wide v7
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    long-to-double v7, v7

    div-double v7, v16, v7

    double-to-int v1, v7

    goto :goto_1a

    :catch_2
    const/4 v1, 0x0

    goto :goto_1a

    :cond_2d
    move-object/from16 v27, v7

    const v1, 0x7fffffff

    :goto_1a
    iget-object v5, v5, Lz/g;->b:Lz/c0;

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Set;

    if-nez v7, :cond_2e

    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    invoke-virtual {v4, v5, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2e
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v7, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2f

    invoke-virtual {v2, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v7, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_2f
    move-object/from16 v5, p4

    move-object/from16 v1, v23

    move-object/from16 v8, v26

    move-object/from16 v7, v27

    goto :goto_19

    :cond_30
    move-object/from16 v23, v1

    move-object/from16 v27, v7

    move-object/from16 v26, v8

    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move/from16 v9, p1

    move-object/from16 v5, p4

    const/4 v2, 0x2

    const/4 v4, 0x0

    goto/16 :goto_18

    :cond_31
    move-object/from16 v27, v7

    move-object/from16 v26, v8

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual/range {v24 .. v24}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_39

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lz/g0;

    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-interface {v3}, Lz/F;->v()I

    move-result v3

    iget-object v5, v11, Lq/m0;->t:LN3/v;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v5, Lt/k;->a:Lq/p;

    const-class v7, Lt/y;

    invoke-virtual {v5, v7}, Lq/p;->B(Ljava/lang/Class;)Lz/S;

    move-result-object v5

    check-cast v5, Lt/y;

    const/4 v5, 0x3

    iget-object v7, v11, Lq/m0;->i:Lr/p;

    invoke-static {v7}, LP3/x0;->a(Lr/p;)Lq/p;

    move-result-object v7

    const-class v8, Lt/c;

    invoke-virtual {v7, v8}, Lq/p;->B(Ljava/lang/Class;)Lz/S;

    move-result-object v7

    check-cast v7, Lt/c;

    const/16 v7, 0x100

    const/16 v8, 0x23

    if-ne v3, v8, :cond_32

    const/4 v3, 0x2

    goto :goto_1c

    :cond_32
    if-ne v3, v7, :cond_33

    move v3, v5

    goto :goto_1c

    :cond_33
    const/16 v5, 0x20

    if-ne v3, v5, :cond_34

    const/4 v3, 0x4

    goto :goto_1c

    :cond_34
    const/4 v3, 0x1

    :goto_1c
    iget-object v5, v11, Lq/m0;->u:Lq/p;

    iget-object v5, v5, Lq/p;->I:Ljava/lang/Object;

    check-cast v5, Lt/m;

    if-nez v5, :cond_35

    goto :goto_1e

    :cond_35
    invoke-static {v3}, Lt/m;->a(I)Landroid/util/Size;

    move-result-object v3

    if-nez v3, :cond_36

    goto :goto_1e

    :cond_36
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_37
    :goto_1d
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_38

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/util/Size;

    invoke-virtual {v7, v3}, Landroid/util/Size;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_37

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1d

    :cond_38
    move-object v4, v5

    :goto_1e
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1b

    :cond_39
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v2, 0x1

    :goto_1f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    mul-int/2addr v2, v3

    goto :goto_1f

    :cond_3a
    if-eqz v2, :cond_a0

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x0

    :goto_20
    if-ge v0, v2, :cond_3b

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v9, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v3, 0x1

    add-int/2addr v0, v3

    goto :goto_20

    :cond_3b
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    div-int v0, v2, v0

    move v4, v2

    const/4 v3, 0x0

    :goto_21
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v3, v5, :cond_3e

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    const/4 v7, 0x0

    :goto_22
    if-ge v7, v2, :cond_3c

    invoke-virtual {v9, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/List;

    rem-int v19, v7, v4

    move/from16 p4, v2

    div-int v2, v19, v0

    invoke-interface {v5, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/Size;

    invoke-interface {v8, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x1

    add-int/2addr v7, v2

    move/from16 v2, p4

    goto :goto_22

    :cond_3c
    move/from16 p4, v2

    const/4 v2, 0x1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v5

    sub-int/2addr v5, v2

    if-ge v3, v5, :cond_3d

    add-int/lit8 v4, v3, 0x1

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    div-int v4, v0, v4

    move/from16 v37, v4

    move v4, v0

    move/from16 v0, v37

    :cond_3d
    add-int/2addr v3, v2

    move/from16 v2, p4

    goto :goto_21

    :cond_3e
    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    sget-object v0, Lq/j0;->a:Lz/c;

    invoke-virtual/range {p3 .. p3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_40

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lz/a;

    iget-object v2, v1, Lz/a;->e:Ljava/util/ArrayList;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lz/i0;

    iget-object v1, v1, Lz/a;->f:Lp/b;

    invoke-static {v1, v2}, Lq/j0;->c(Lz/T;Lz/i0;)Z

    move-result v1

    if-eqz v1, :cond_3f

    :goto_23
    const/4 v0, 0x1

    goto :goto_24

    :cond_40
    const/4 v3, 0x0

    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_41
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_42

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lz/g0;

    invoke-interface {v1}, Lz/g0;->l()Lz/i0;

    move-result-object v2

    invoke-static {v1, v2}, Lq/j0;->c(Lz/T;Lz/i0;)Z

    move-result v1

    if-eqz v1, :cond_41

    goto :goto_23

    :cond_42
    move v0, v3

    :goto_24
    invoke-virtual/range {p3 .. p3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const v2, 0x7fffffff

    :goto_25
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    if-eqz v19, :cond_43

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v19

    move-object/from16 v3, v19

    check-cast v3, Lz/a;

    move-object/from16 p4, v1

    iget v1, v3, Lz/a;->b:I

    iget-object v3, v3, Lz/a;->c:Landroid/util/Size;

    move-object/from16 v19, v4

    iget-object v4, v11, Lq/m0;->i:Lr/p;

    move-object/from16 v22, v5

    :try_start_3
    sget-object v5, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v4, v5}, Lr/p;->a(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/hardware/camera2/params/StreamConfigurationMap;

    invoke-virtual {v4, v1, v3}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputMinFrameDuration(ILandroid/util/Size;)J

    move-result-wide v3
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    long-to-double v3, v3

    div-double v3, v16, v3

    double-to-int v3, v3

    goto :goto_26

    :catch_3
    const/4 v3, 0x0

    :goto_26
    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    move-object/from16 v1, p4

    move-object/from16 v4, v19

    move-object/from16 v5, v22

    const/4 v3, 0x0

    goto :goto_25

    :cond_43
    move-object/from16 v19, v4

    move-object/from16 v22, v5

    iget-boolean v1, v11, Lq/m0;->o:Z

    const-string v5, "SurfaceConfig does not map to any use case"

    if-eqz v1, :cond_55

    if-nez v0, :cond_55

    invoke-virtual {v9}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v16

    const/4 v0, 0x0

    :goto_27
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_51

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljava/util/List;

    move-object v0, v11

    move/from16 v1, p1

    move v4, v2

    move-object/from16 v2, p3

    const/16 v17, 0x0

    move/from16 p4, v4

    move-object/from16 p2, v19

    const/16 v19, 0x0

    move-object v4, v6

    move-object/from16 v20, v22

    move-object/from16 v22, v10

    move-object v10, v5

    move-object/from16 v5, v24

    move-object/from16 v23, v9

    move-object v9, v6

    move/from16 v6, p4

    move-object/from16 v29, v7

    move-object/from16 v28, v27

    move-object/from16 v7, v20

    move-object/from16 v31, v8

    move-object/from16 v27, v9

    move/from16 v9, v17

    move-object/from16 v30, v26

    move-object/from16 v8, p2

    invoke-virtual/range {v0 .. v8}, Lq/m0;->g(ILjava/util/ArrayList;Ljava/util/List;Ljava/util/ArrayList;Ljava/util/ArrayList;ILjava/util/HashMap;Ljava/util/HashMap;)Landroid/util/Pair;

    move-result-object v0

    iget-object v0, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-virtual {v11, v12, v0}, Lq/m0;->d(Lq/c;Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_4a

    move v8, v9

    :goto_28
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v0

    if-ge v8, v0, :cond_4a

    invoke-interface {v4, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lz/g;

    iget-wide v0, v0, Lz/g;->c:J

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object/from16 v7, v20

    invoke-virtual {v7, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    sget-object v3, Lz/i0;->M:Lz/i0;

    if-eqz v2, :cond_47

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v7, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lz/a;

    iget-object v5, v2, Lz/a;->e:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    iget-object v2, v2, Lz/a;->e:Ljava/util/ArrayList;

    const/4 v6, 0x1

    if-ne v5, v6, :cond_44

    invoke-virtual {v2, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lz/i0;

    :cond_44
    invoke-static {v3, v0, v1, v2}, Lq/j0;->b(Lz/i0;JLjava/util/List;)Z

    move-result v0

    if-nez v0, :cond_45

    move-object/from16 v6, p2

    goto :goto_2a

    :cond_45
    move-object/from16 v6, p2

    :cond_46
    const/4 v0, 0x1

    goto :goto_2b

    :cond_47
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object/from16 v6, p2

    invoke-virtual {v6, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_49

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lz/g0;

    invoke-interface {v2}, Lz/g0;->l()Lz/i0;

    move-result-object v5

    invoke-interface {v2}, Lz/g0;->l()Lz/i0;

    move-result-object v9

    if-ne v9, v3, :cond_48

    check-cast v2, LJ/d;

    sget-object v3, LJ/d;->J:Lz/c;

    invoke-interface {v2, v3}, Lz/T;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    goto :goto_29

    :cond_48
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v2

    :goto_29
    invoke-static {v5, v0, v1, v2}, Lq/j0;->b(Lz/i0;JLjava/util/List;)Z

    move-result v0

    if-nez v0, :cond_46

    :goto_2a
    move-object/from16 v4, v19

    goto :goto_2c

    :goto_2b
    add-int/2addr v8, v0

    move-object/from16 p2, v6

    move-object/from16 v20, v7

    const/4 v9, 0x0

    goto/16 :goto_28

    :cond_49
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0, v10}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0

    :cond_4a
    move-object/from16 v6, p2

    move-object/from16 v7, v20

    :goto_2c
    if-eqz v4, :cond_50

    iget-object v0, v11, Lq/m0;->i:Lr/p;

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-ge v1, v2, :cond_4b

    goto :goto_2e

    :cond_4b
    invoke-static {}, Lq/i0;->a()Landroid/hardware/camera2/CameraCharacteristics$Key;

    move-result-object v1

    invoke-virtual {v0, v1}, Lr/p;->a(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    if-eqz v0, :cond_4f

    array-length v1, v0

    if-nez v1, :cond_4c

    goto :goto_2e

    :cond_4c
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    array-length v2, v0

    const/4 v8, 0x0

    :goto_2d
    if-ge v8, v2, :cond_4d

    aget-wide v32, v0, v8

    invoke-static/range {v32 .. v33}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    const/4 v3, 0x1

    add-int/2addr v8, v3

    goto :goto_2d

    :cond_4d
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_52

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lz/g;

    iget-wide v2, v2, Lz/g;->c:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4e

    :cond_4f
    :goto_2e
    move-object/from16 v0, v19

    goto :goto_2f

    :cond_50
    move-object v0, v4

    :goto_2f
    invoke-virtual {v7}, Ljava/util/HashMap;->clear()V

    invoke-virtual {v6}, Ljava/util/HashMap;->clear()V

    move/from16 v2, p4

    move-object/from16 v19, v6

    move-object v5, v10

    move-object/from16 v10, v22

    move-object/from16 v9, v23

    move-object/from16 v6, v27

    move-object/from16 v27, v28

    move-object/from16 v26, v30

    move-object/from16 v8, v31

    move-object/from16 v22, v7

    move-object/from16 v7, v29

    goto/16 :goto_27

    :cond_51
    move/from16 p4, v2

    move-object/from16 v29, v7

    move-object/from16 v31, v8

    move-object/from16 v23, v9

    move-object/from16 v7, v22

    move-object/from16 v30, v26

    move-object/from16 v28, v27

    move-object/from16 v27, v6

    move-object/from16 v22, v10

    move-object/from16 v6, v19

    const/16 v19, 0x0

    move-object v10, v5

    move-object v4, v0

    :cond_52
    if-nez v4, :cond_53

    if-eqz v13, :cond_54

    :cond_53
    move-object/from16 v13, p3

    move-object/from16 v14, v27

    move-object/from16 v9, v30

    goto :goto_30

    :cond_54
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v9, v30

    invoke-direct {v1, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v11, Lq/m0;->g:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v13, p3

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v14, v27

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :goto_30
    move-object v8, v4

    goto :goto_31

    :cond_55
    move-object/from16 v13, p3

    move/from16 p4, v2

    move-object v14, v6

    move-object/from16 v29, v7

    move-object/from16 v31, v8

    move-object/from16 v23, v9

    move-object/from16 v6, v19

    move-object/from16 v7, v22

    move-object/from16 v9, v26

    move-object/from16 v28, v27

    const/16 v19, 0x0

    move-object/from16 v22, v10

    move-object v10, v5

    move-object/from16 v8, v19

    :goto_31
    invoke-virtual/range {v23 .. v23}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v16

    move-object/from16 v17, v19

    move-object/from16 v20, v17

    const v4, 0x7fffffff

    const v5, 0x7fffffff

    const/16 v23, 0x0

    const/16 v26, 0x0

    :goto_32
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_61

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v27, v0

    check-cast v27, Ljava/util/List;

    const/16 v30, 0x0

    const/16 v32, 0x0

    move-object v0, v11

    move/from16 v1, p1

    move-object/from16 v2, p3

    move-object/from16 v3, v27

    move/from16 v34, v4

    move-object v4, v14

    move/from16 v35, v5

    move-object/from16 v5, v24

    move-object/from16 v36, v6

    move/from16 v6, p4

    move-object/from16 v33, v15

    move-object v15, v7

    move-object/from16 v7, v30

    move-object v13, v8

    move-object/from16 v8, v32

    invoke-virtual/range {v0 .. v8}, Lq/m0;->g(ILjava/util/ArrayList;Ljava/util/List;Ljava/util/ArrayList;Ljava/util/ArrayList;ILjava/util/HashMap;Ljava/util/HashMap;)Landroid/util/Pair;

    move-result-object v0

    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v5

    move-object/from16 v7, v28

    move/from16 v2, p4

    if-eqz v7, :cond_56

    if-le v2, v5, :cond_56

    invoke-virtual {v7}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ge v5, v0, :cond_56

    const/4 v8, 0x0

    goto :goto_33

    :cond_56
    const/4 v8, 0x1

    :goto_33
    if-nez v23, :cond_5a

    invoke-virtual {v11, v12, v1}, Lq/m0;->a(Lq/c;Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_5a

    move/from16 v3, v35

    const v0, 0x7fffffff

    if-ne v3, v0, :cond_57

    goto :goto_34

    :cond_57
    if-ge v3, v5, :cond_58

    :goto_34
    move v3, v5

    move-object/from16 v17, v27

    :cond_58
    if-eqz v8, :cond_5b

    if-eqz v26, :cond_59

    move-object/from16 v1, v20

    move-object/from16 v0, v27

    move/from16 v4, v34

    goto/16 :goto_39

    :cond_59
    move v3, v5

    move-object/from16 v17, v27

    const/16 v23, 0x1

    goto :goto_35

    :cond_5a
    move/from16 v3, v35

    :cond_5b
    :goto_35
    if-eqz v13, :cond_5f

    if-nez v26, :cond_5f

    invoke-virtual {v11, v12, v1}, Lq/m0;->d(Lq/c;Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_5f

    move/from16 v1, v34

    const v0, 0x7fffffff

    if-ne v1, v0, :cond_5c

    goto :goto_36

    :cond_5c
    if-ge v1, v5, :cond_5d

    :goto_36
    move v4, v5

    move-object/from16 v20, v27

    goto :goto_37

    :cond_5d
    move v4, v1

    :goto_37
    if-eqz v8, :cond_60

    move v4, v5

    if-eqz v23, :cond_5e

    move-object/from16 v0, v17

    move-object/from16 v1, v27

    move v5, v3

    goto :goto_39

    :cond_5e
    move-object/from16 v20, v27

    const/16 v26, 0x1

    goto :goto_38

    :cond_5f
    move/from16 v1, v34

    const v0, 0x7fffffff

    move v4, v1

    :cond_60
    :goto_38
    move/from16 p4, v2

    move v5, v3

    move-object/from16 v28, v7

    move-object v8, v13

    move-object v7, v15

    move-object/from16 v15, v33

    move-object/from16 v6, v36

    move-object/from16 v13, p3

    goto/16 :goto_32

    :cond_61
    move v1, v4

    move v3, v5

    move-object/from16 v36, v6

    move-object v13, v8

    move-object/from16 v33, v15

    move-object v15, v7

    move-object/from16 v7, v28

    move-object/from16 v0, v17

    move-object/from16 v1, v20

    :goto_39
    if-eqz v0, :cond_9f

    if-eqz v7, :cond_72

    sget-object v2, Lz/f;->e:Landroid/util/Range;

    invoke-virtual {v7, v2}, Landroid/util/Range;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_62

    :goto_3a
    move-object/from16 p4, v0

    move-object/from16 v20, v1

    move/from16 v17, v4

    move-object/from16 v16, v10

    move-object/from16 v25, v11

    :goto_3b
    move-object/from16 v23, v13

    move-object/from16 v27, v14

    move-object v14, v2

    goto/16 :goto_45

    :cond_62
    iget-object v3, v11, Lq/m0;->i:Lr/p;

    sget-object v6, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_AVAILABLE_TARGET_FPS_RANGES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v3, v6}, Lr/p;->a(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Landroid/util/Range;

    if-nez v3, :cond_63

    goto :goto_3a

    :cond_63
    new-instance v6, Landroid/util/Range;

    invoke-virtual {v7}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-static {v8, v5}, Ljava/lang/Math;->min(II)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v7}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-static {v7, v5}, Ljava/lang/Math;->min(II)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-direct {v6, v8, v7}, Landroid/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;)V

    array-length v7, v3

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_3c
    if-ge v8, v7, :cond_71

    aget-object v12, v3, v8

    invoke-virtual {v12}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v16

    check-cast v16, Ljava/lang/Integer;

    move-object/from16 p1, v3

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-lt v5, v3, :cond_70

    sget-object v3, Lz/f;->e:Landroid/util/Range;

    invoke-virtual {v2, v3}, Landroid/util/Range;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_64

    move-object v2, v12

    :cond_64
    invoke-virtual {v12, v6}, Landroid/util/Range;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_65

    move-object/from16 p4, v0

    move-object/from16 v20, v1

    move/from16 v17, v4

    move-object/from16 v16, v10

    move-object/from16 v25, v11

    move-object v2, v12

    goto :goto_3b

    :cond_65
    :try_start_4
    invoke-virtual {v12, v6}, Landroid/util/Range;->intersect(Landroid/util/Range;)Landroid/util/Range;

    move-result-object v3

    invoke-static {v3}, Lq/m0;->f(Landroid/util/Range;)I

    move-result v3

    if-nez v9, :cond_66

    move-object/from16 p4, v0

    move-object/from16 v20, v1

    move v9, v3

    move/from16 v17, v4

    move/from16 v19, v7

    move-object/from16 v16, v10

    move-object/from16 v25, v11

    move-object/from16 v23, v13

    move-object/from16 v27, v14

    goto/16 :goto_40

    :cond_66
    if-lt v3, v9, :cond_6c

    invoke-virtual {v2, v6}, Landroid/util/Range;->intersect(Landroid/util/Range;)Landroid/util/Range;

    move-result-object v3

    invoke-static {v3}, Lq/m0;->f(Landroid/util/Range;)I

    move-result v3
    :try_end_4
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_4} :catch_6

    move-object/from16 v16, v10

    move-object/from16 v25, v11

    int-to-double v10, v3

    :try_start_5
    invoke-virtual {v12, v6}, Landroid/util/Range;->intersect(Landroid/util/Range;)Landroid/util/Range;

    move-result-object v3

    invoke-static {v3}, Lq/m0;->f(Landroid/util/Range;)I

    move-result v3
    :try_end_5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_5} :catch_5

    move/from16 v17, v4

    int-to-double v3, v3

    move/from16 v19, v7

    :try_start_6
    invoke-static {v12}, Lq/m0;->f(Landroid/util/Range;)I

    move-result v7
    :try_end_6
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6 .. :try_end_6} :catch_4

    move-object/from16 p4, v0

    move-object/from16 v20, v1

    int-to-double v0, v7

    div-double v0, v3, v0

    :try_start_7
    invoke-static {v2}, Lq/m0;->f(Landroid/util/Range;)I

    move-result v7
    :try_end_7
    .catch Ljava/lang/IllegalArgumentException; {:try_start_7 .. :try_end_7} :catch_7

    move-object/from16 v23, v13

    move-object/from16 v27, v14

    int-to-double v13, v7

    div-double v13, v10, v13

    cmpl-double v3, v3, v10

    const-wide/high16 v10, 0x3fe0000000000000L    # 0.5

    if-lez v3, :cond_68

    cmpl-double v3, v0, v10

    if-gez v3, :cond_67

    cmpl-double v0, v0, v13

    if-ltz v0, :cond_6b

    :cond_67
    :goto_3d
    move-object v2, v12

    goto :goto_3e

    :cond_68
    if-nez v3, :cond_6a

    cmpl-double v0, v0, v13

    if-lez v0, :cond_69

    goto :goto_3d

    :cond_69
    if-nez v0, :cond_6b

    :try_start_8
    invoke-virtual {v12}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v2}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-le v0, v1, :cond_6b

    goto :goto_3d

    :cond_6a
    cmpg-double v3, v13, v10

    if-gez v3, :cond_6b

    cmpl-double v0, v0, v13

    if-lez v0, :cond_6b

    goto :goto_3d

    :cond_6b
    :goto_3e
    invoke-virtual {v6, v2}, Landroid/util/Range;->intersect(Landroid/util/Range;)Landroid/util/Range;

    move-result-object v0

    invoke-static {v0}, Lq/m0;->f(Landroid/util/Range;)I

    move-result v9
    :try_end_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_8 .. :try_end_8} :catch_8

    :goto_3f
    move-object v12, v2

    goto :goto_40

    :catch_4
    move-object/from16 p4, v0

    move-object/from16 v20, v1

    goto :goto_42

    :catch_5
    move-object/from16 p4, v0

    move-object/from16 v20, v1

    move/from16 v17, v4

    move/from16 v19, v7

    goto :goto_42

    :cond_6c
    move-object/from16 p4, v0

    move-object/from16 v20, v1

    move/from16 v17, v4

    move/from16 v19, v7

    move-object/from16 v16, v10

    move-object/from16 v25, v11

    move-object/from16 v23, v13

    move-object/from16 v27, v14

    goto :goto_3f

    :goto_40
    move-object v2, v12

    :cond_6d
    :goto_41
    const/4 v0, 0x1

    goto :goto_44

    :catch_6
    move-object/from16 p4, v0

    move-object/from16 v20, v1

    move/from16 v17, v4

    move/from16 v19, v7

    move-object/from16 v16, v10

    move-object/from16 v25, v11

    :catch_7
    :goto_42
    move-object/from16 v23, v13

    move-object/from16 v27, v14

    :catch_8
    if-nez v9, :cond_6d

    invoke-static {v12, v6}, Lq/m0;->e(Landroid/util/Range;Landroid/util/Range;)I

    move-result v0

    invoke-static {v2, v6}, Lq/m0;->e(Landroid/util/Range;Landroid/util/Range;)I

    move-result v1

    if-ge v0, v1, :cond_6e

    goto :goto_43

    :cond_6e
    invoke-static {v12, v6}, Lq/m0;->e(Landroid/util/Range;Landroid/util/Range;)I

    move-result v0

    invoke-static {v2, v6}, Lq/m0;->e(Landroid/util/Range;Landroid/util/Range;)I

    move-result v1

    if-ne v0, v1, :cond_6d

    invoke-virtual {v12}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v2}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-le v0, v1, :cond_6f

    goto :goto_43

    :cond_6f
    invoke-static {v12}, Lq/m0;->f(Landroid/util/Range;)I

    move-result v0

    invoke-static {v2}, Lq/m0;->f(Landroid/util/Range;)I

    move-result v1

    if-ge v0, v1, :cond_6d

    :goto_43
    goto :goto_40

    :cond_70
    move-object/from16 p4, v0

    move-object/from16 v20, v1

    move/from16 v17, v4

    move/from16 v19, v7

    move-object/from16 v16, v10

    move-object/from16 v25, v11

    move-object/from16 v23, v13

    move-object/from16 v27, v14

    goto :goto_41

    :goto_44
    add-int/2addr v8, v0

    move-object/from16 v3, p1

    move-object/from16 v0, p4

    move-object/from16 v10, v16

    move/from16 v4, v17

    move/from16 v7, v19

    move-object/from16 v1, v20

    move-object/from16 v13, v23

    move-object/from16 v11, v25

    move-object/from16 v14, v27

    goto/16 :goto_3c

    :cond_71
    move-object/from16 p4, v0

    move-object/from16 v20, v1

    move/from16 v17, v4

    move-object/from16 v16, v10

    move-object/from16 v25, v11

    goto/16 :goto_3b

    :cond_72
    move-object/from16 p4, v0

    move-object/from16 v20, v1

    move/from16 v17, v4

    move-object/from16 v16, v10

    move-object/from16 v25, v11

    move-object/from16 v23, v13

    move-object/from16 v27, v14

    move-object/from16 v14, v19

    :goto_45
    invoke-virtual/range {v27 .. v27}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_46
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const-string v2, "Null resolution"

    const-string v3, "Null expectedFrameRateRange"

    if-eqz v1, :cond_7a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lz/g0;

    move-object/from16 v4, v27

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    move-object/from16 v7, v24

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v6

    move-object/from16 v8, p4

    invoke-interface {v8, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/util/Size;

    sget-object v9, Lz/f;->e:Landroid/util/Range;

    if-eqz v6, :cond_79

    sget-object v2, Lz/f;->e:Landroid/util/Range;

    if-eqz v2, :cond_78

    move-object/from16 v9, v22

    invoke-virtual {v9, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lx/s;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lz/N;->j()Lz/N;

    move-result-object v10

    sget-object v11, Lp/b;->K:Lz/c;

    invoke-interface {v1, v11}, Lz/T;->f(Lz/c;)Z

    move-result v12

    if-eqz v12, :cond_73

    invoke-interface {v1, v11}, Lz/T;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Long;

    invoke-virtual {v10, v11, v12}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    :cond_73
    sget-object v11, Lz/g0;->F:Lz/c;

    invoke-interface {v1, v11}, Lz/T;->f(Lz/c;)Z

    move-result v12

    if-eqz v12, :cond_74

    invoke-interface {v1, v11}, Lz/T;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Boolean;

    invoke-virtual {v10, v11, v12}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    :cond_74
    sget-object v11, Lz/E;->J:Lz/c;

    invoke-interface {v1, v11}, Lz/T;->f(Lz/c;)Z

    move-result v12

    if-eqz v12, :cond_75

    invoke-interface {v1, v11}, Lz/T;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v10, v11, v12}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    :cond_75
    sget-object v11, Lz/F;->m:Lz/c;

    invoke-interface {v1, v11}, Lz/T;->f(Lz/c;)Z

    move-result v12

    if-eqz v12, :cond_76

    invoke-interface {v1, v11}, Lz/T;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v10, v11, v12}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    :cond_76
    new-instance v11, Lp/b;

    invoke-direct {v11, v10}, Lq/p;-><init>(Ljava/lang/Object;)V

    if-eqz v14, :cond_77

    move-object v2, v14

    :cond_77
    new-instance v10, Lz/f;

    invoke-direct {v10, v6, v3, v2, v11}, Lz/f;-><init>(Landroid/util/Size;Lx/s;Landroid/util/Range;Lp/b;)V

    move-object/from16 v6, v29

    invoke-virtual {v6, v1, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v27, v4

    move-object/from16 v29, v6

    move-object/from16 v24, v7

    move-object/from16 p4, v8

    move-object/from16 v22, v9

    goto/16 :goto_46

    :cond_78
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0, v3}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_79
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0, v2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_7a
    move-object/from16 v8, p4

    move-object/from16 v6, v29

    if-eqz v23, :cond_7b

    move/from16 v1, v17

    if-ne v5, v1, :cond_7b

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface/range {v20 .. v20}, Ljava/util/List;->size()I

    move-result v1

    if-ne v0, v1, :cond_7b

    const/4 v0, 0x0

    :goto_47
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_7d

    invoke-interface {v8, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Size;

    move-object/from16 v4, v20

    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/util/Size;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7c

    :cond_7b
    move-object/from16 v7, v31

    goto/16 :goto_59

    :cond_7c
    const/4 v1, 0x1

    add-int/2addr v0, v1

    move-object/from16 v20, v4

    goto :goto_47

    :cond_7d
    move-object/from16 v0, v25

    iget-object v0, v0, Lq/m0;->i:Lr/p;

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const-string v4, "Null dynamicRange"

    const/16 v5, 0x21

    if-ge v1, v5, :cond_7f

    :cond_7e
    :goto_48
    move-object/from16 v7, v31

    goto/16 :goto_54

    :cond_7f
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v5

    invoke-direct {v1, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual/range {p3 .. p3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_49
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_80

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lz/a;

    iget-object v7, v7, Lz/a;->f:Lp/b;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_49

    :cond_80
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_4a
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_81

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lz/g0;

    invoke-virtual {v6, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lz/f;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v7, v7, Lz/f;->d:Lp/b;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_4a

    :cond_81
    invoke-static {}, Lq/i0;->a()Landroid/hardware/camera2/CameraCharacteristics$Key;

    move-result-object v5

    invoke-virtual {v0, v5}, Lr/p;->a(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    if-eqz v0, :cond_7e

    array-length v5, v0

    if-nez v5, :cond_82

    goto :goto_48

    :cond_82
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    array-length v7, v0

    const/4 v8, 0x0

    :goto_4b
    if-ge v8, v7, :cond_83

    aget-wide v9, v0, v8

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    const/4 v9, 0x1

    add-int/2addr v8, v9

    goto :goto_4b

    :cond_83
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-virtual/range {p3 .. p3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const-wide/16 v9, 0x0

    if-eqz v8, :cond_86

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lz/a;

    iget-object v8, v7, Lz/a;->f:Lp/b;

    sget-object v11, Lp/b;->K:Lz/c;

    invoke-interface {v8, v11}, Lz/A;->f(Lz/c;)Z

    move-result v8

    if-nez v8, :cond_84

    :goto_4c
    const/4 v7, 0x1

    :goto_4d
    const/4 v8, 0x0

    goto :goto_4e

    :cond_84
    iget-object v7, v7, Lz/a;->f:Lp/b;

    invoke-interface {v7, v11}, Lz/A;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    cmp-long v7, v7, v9

    if-nez v7, :cond_85

    goto :goto_4c

    :cond_85
    const/4 v7, 0x0

    const/4 v8, 0x1

    goto :goto_4e

    :cond_86
    const/4 v7, 0x0

    goto :goto_4d

    :goto_4e
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_4f
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_8c

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lz/g0;

    sget-object v13, Lp/b;->K:Lz/c;

    invoke-interface {v12, v13}, Lz/T;->f(Lz/c;)Z

    move-result v14

    const-string v9, "Either all use cases must have non-default stream use case assigned or none should have it"

    if-nez v14, :cond_88

    if-nez v8, :cond_87

    const/4 v7, 0x1

    const-wide/16 v19, 0x0

    goto :goto_50

    :cond_87
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, v9}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_88
    invoke-interface {v12, v13}, Lz/T;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Long;

    invoke-virtual {v10}, Ljava/lang/Long;->longValue()J

    move-result-wide v12

    const-wide/16 v19, 0x0

    cmp-long v12, v12, v19

    if-nez v12, :cond_8a

    if-nez v8, :cond_89

    const/4 v7, 0x1

    goto :goto_50

    :cond_89
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, v9}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_8a
    if-nez v7, :cond_8b

    invoke-virtual {v0, v10}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    const/4 v8, 0x1

    :goto_50
    move-wide/from16 v9, v19

    goto :goto_4f

    :cond_8b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, v9}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_8c
    if-nez v7, :cond_7e

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_8e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v5, v7}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_8d

    goto/16 :goto_48

    :cond_8e
    invoke-virtual/range {p3 .. p3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_51
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_94

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lz/a;

    iget-object v7, v5, Lz/a;->f:Lp/b;

    sget-object v8, Lp/b;->K:Lz/c;

    invoke-interface {v7, v8}, Lz/A;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Long;

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    invoke-static {v7, v8, v9}, Lq/j0;->a(Lp/b;J)Lp/b;

    move-result-object v7

    if-eqz v7, :cond_93

    sget-object v8, Lz/f;->e:Landroid/util/Range;

    iget-object v8, v5, Lz/a;->c:Landroid/util/Size;

    if-eqz v8, :cond_92

    sget-object v9, Lz/f;->e:Landroid/util/Range;

    if-eqz v9, :cond_91

    iget-object v10, v5, Lz/a;->d:Lx/s;

    if-eqz v10, :cond_90

    iget-object v11, v5, Lz/a;->g:Landroid/util/Range;

    if-eqz v11, :cond_8f

    move-object v9, v11

    :cond_8f
    new-instance v11, Lz/f;

    invoke-direct {v11, v8, v10, v9, v7}, Lz/f;-><init>(Landroid/util/Size;Lx/s;Landroid/util/Range;Lp/b;)V

    move-object/from16 v7, v31

    invoke-virtual {v7, v5, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_52

    :cond_90
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0, v4}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_91
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0, v3}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_92
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0, v2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_93
    move-object/from16 v7, v31

    :goto_52
    move-object/from16 v31, v7

    goto :goto_51

    :cond_94
    move-object/from16 v7, v31

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_95
    :goto_53
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lz/g0;

    invoke-virtual {v6, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lz/f;

    iget-object v3, v2, Lz/f;->d:Lp/b;

    sget-object v4, Lp/b;->K:Lz/c;

    invoke-interface {v3, v4}, Lz/A;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    invoke-static {v3, v4, v5}, Lq/j0;->a(Lp/b;J)Lp/b;

    move-result-object v3

    if-eqz v3, :cond_95

    invoke-virtual {v2}, Lz/f;->a()LI0/a;

    move-result-object v2

    iput-object v3, v2, LI0/a;->L:Ljava/lang/Object;

    invoke-virtual {v2}, LI0/a;->e()Lz/f;

    move-result-object v2

    invoke-virtual {v6, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_53

    :goto_54
    const/4 v8, 0x0

    :goto_55
    invoke-interface/range {v23 .. v23}, Ljava/util/List;->size()I

    move-result v0

    if-ge v8, v0, :cond_9e

    move-object/from16 v0, v23

    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lz/g;

    iget-wide v9, v1, Lz/g;->c:J

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v15, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9c

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v15, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lz/a;

    iget-object v5, v1, Lz/a;->f:Lp/b;

    invoke-static {v5, v9, v10}, Lq/j0;->a(Lp/b;J)Lp/b;

    move-result-object v5

    if-eqz v5, :cond_9a

    sget-object v9, Lz/f;->e:Landroid/util/Range;

    iget-object v9, v1, Lz/a;->c:Landroid/util/Size;

    if-eqz v9, :cond_99

    sget-object v10, Lz/f;->e:Landroid/util/Range;

    if-eqz v10, :cond_98

    iget-object v11, v1, Lz/a;->d:Lx/s;

    if-eqz v11, :cond_97

    iget-object v12, v1, Lz/a;->g:Landroid/util/Range;

    if-eqz v12, :cond_96

    move-object v10, v12

    :cond_96
    new-instance v12, Lz/f;

    invoke-direct {v12, v9, v11, v10, v5}, Lz/f;-><init>(Landroid/util/Size;Lx/s;Landroid/util/Range;Lp/b;)V

    invoke-virtual {v7, v1, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_56

    :cond_97
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0, v4}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_98
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0, v3}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_99
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0, v2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_9a
    :goto_56
    move-object/from16 v5, v36

    :cond_9b
    :goto_57
    const/4 v1, 0x1

    goto :goto_58

    :cond_9c
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    move-object/from16 v5, v36

    invoke-virtual {v5, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9d

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lz/g0;

    invoke-virtual {v6, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lz/f;

    iget-object v12, v11, Lz/f;->d:Lp/b;

    invoke-static {v12, v9, v10}, Lq/j0;->a(Lp/b;J)Lp/b;

    move-result-object v9

    if-eqz v9, :cond_9b

    invoke-virtual {v11}, Lz/f;->a()LI0/a;

    move-result-object v10

    iput-object v9, v10, LI0/a;->L:Ljava/lang/Object;

    invoke-virtual {v10}, LI0/a;->e()Lz/f;

    move-result-object v9

    invoke-virtual {v6, v1, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_57

    :goto_58
    add-int/2addr v8, v1

    move-object/from16 v23, v0

    move-object/from16 v36, v5

    goto/16 :goto_55

    :cond_9d
    new-instance v0, Ljava/lang/AssertionError;

    move-object/from16 v1, v16

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0

    :cond_9e
    :goto_59
    new-instance v0, Landroid/util/Pair;

    invoke-direct {v0, v6, v7}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    :cond_9f
    move-object v0, v11

    move-object v4, v14

    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v0, Lq/m0;->g:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " and Hardware level: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v0, Lq/m0;->k:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ". May be the specified resolution is too large and not supported. Existing surfaces: "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v3, p3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-object/from16 v5, v33

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_a0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Failed to find supported resolutions."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_a1
    move-object/from16 v3, p3

    move-object v9, v8

    move-object v0, v11

    move-object v5, v15

    move-object/from16 v1, v17

    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lq/m0;->g:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_a2
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "No such camera id in supported combination list: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public S(Ljava/lang/String;LB/k;Landroid/hardware/camera2/CameraDevice$StateCallback;)V
    .locals 1

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lr/r;

    invoke-direct {v0, p2, p3}, Lr/r;-><init>(LB/k;Landroid/hardware/camera2/CameraDevice$StateCallback;)V

    iget-object p2, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast p2, Lk/t;

    :try_start_0
    iget-object p3, p0, Lk/t;->J:Ljava/lang/Object;

    check-cast p3, Landroid/hardware/camera2/CameraManager;

    iget-object p2, p2, Lk/t;->K:Ljava/lang/Object;

    check-cast p2, Landroid/os/Handler;

    invoke-virtual {p3, p1, v0, p2}, Landroid/hardware/camera2/CameraManager;->openCamera(Ljava/lang/String;Landroid/hardware/camera2/CameraDevice$StateCallback;Landroid/os/Handler;)V
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    new-instance p2, Lr/f;

    invoke-direct {p2, p1}, Lr/f;-><init>(Landroid/hardware/camera2/CameraAccessException;)V

    throw p2
.end method

.method public T(LB/k;Lq/o;)V
    .locals 3

    iget-object v0, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast v0, Lk/t;

    iget-object v1, v0, Lk/t;->J:Ljava/lang/Object;

    check-cast v1, Ljava/util/HashMap;

    monitor-enter v1

    :try_start_0
    iget-object v2, v0, Lk/t;->J:Ljava/lang/Object;

    check-cast v2, Ljava/util/HashMap;

    invoke-virtual {v2, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lr/v;

    if-nez v2, :cond_0

    new-instance v2, Lr/v;

    invoke-direct {v2, p1, p2}, Lr/v;-><init>(LB/k;Lq/o;)V

    iget-object p1, v0, Lk/t;->J:Ljava/lang/Object;

    check-cast p1, Ljava/util/HashMap;

    invoke-virtual {p1, p2, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_0
    :goto_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p1, p0, Lk/t;->J:Ljava/lang/Object;

    check-cast p1, Landroid/hardware/camera2/CameraManager;

    iget-object p2, v0, Lk/t;->K:Ljava/lang/Object;

    check-cast p2, Landroid/os/Handler;

    invoke-virtual {p1, v2, p2}, Landroid/hardware/camera2/CameraManager;->registerAvailabilityCallback(Landroid/hardware/camera2/CameraManager$AvailabilityCallback;Landroid/os/Handler;)V

    return-void

    :goto_1
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public U(Landroid/hardware/camera2/CaptureRequest;LB/k;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;)I
    .locals 1

    new-instance v0, Lq/h;

    invoke-direct {v0, p2, p3}, Lq/h;-><init>(LB/k;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;)V

    iget-object p2, p0, Lk/t;->J:Ljava/lang/Object;

    check-cast p2, Landroid/hardware/camera2/CameraCaptureSession;

    iget-object p3, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast p3, Lr/n;

    iget-object p3, p3, Lr/n;->a:Landroid/os/Handler;

    invoke-virtual {p2, p1, v0, p3}, Landroid/hardware/camera2/CameraCaptureSession;->setRepeatingRequest(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I

    move-result p1

    return p1
.end method

.method public V(Landroid/hardware/camera2/CameraManager$AvailabilityCallback;)V
    .locals 2

    if-eqz p1, :cond_0

    iget-object v0, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast v0, Lk/t;

    iget-object v1, v0, Lk/t;->J:Ljava/lang/Object;

    check-cast v1, Ljava/util/HashMap;

    monitor-enter v1

    :try_start_0
    iget-object v0, v0, Lk/t;->J:Ljava/lang/Object;

    check-cast v0, Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lr/v;

    monitor-exit v1

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_1

    iget-object v0, p1, Lr/v;->c:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x1

    :try_start_1
    iput-boolean v1, p1, Lr/v;->d:Z

    monitor-exit v0

    goto :goto_1

    :catchall_1
    move-exception p1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw p1

    :cond_1
    :goto_1
    iget-object v0, p0, Lk/t;->J:Ljava/lang/Object;

    check-cast v0, Landroid/hardware/camera2/CameraManager;

    invoke-virtual {v0, p1}, Landroid/hardware/camera2/CameraManager;->unregisterAvailabilityCallback(Landroid/hardware/camera2/CameraManager$AvailabilityCallback;)V

    return-void
.end method

.method public W(Lv0/X;)V
    .locals 1

    iget-object v0, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast v0, LO/L;

    invoke-virtual {v0, p1}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_2

    instance-of v0, p1, LO/H;

    if-eqz v0, :cond_1

    check-cast p1, LO/H;

    iget-object v0, p1, LO/H;->a:[Ljava/lang/Object;

    iget p1, p1, LO/H;->b:I

    if-gtz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    aget-object p1, v0, p1

    const-string v0, "null cannot be cast to non-null type V of androidx.compose.runtime.collection.MultiValueMap"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p1, Ljava/lang/ClassCastException;

    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    throw p1

    :cond_1
    new-instance p1, Ljava/lang/ClassCastException;

    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    throw p1

    :cond_2
    :goto_0
    return-void
.end method

.method public X(ZLcom/google/android/gms/common/api/Status;)V
    .locals 4

    iget-object v0, p0, Lk/t;->J:Ljava/lang/Object;

    check-cast v0, Ljava/util/Map;

    monitor-enter v0

    :try_start_0
    new-instance v1, Ljava/util/HashMap;

    iget-object v2, p0, Lk/t;->J:Ljava/lang/Object;

    check-cast v2, Ljava/util/Map;

    invoke-direct {v1, v2}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    iget-object v0, p0, Lk/t;->K:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Ljava/util/Map;

    monitor-enter v2

    :try_start_1
    new-instance v0, Ljava/util/HashMap;

    iget-object v3, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast v3, Ljava/util/Map;

    invoke-direct {v0, v3}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-virtual {v1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    if-nez p1, :cond_1

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_0

    :cond_1
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/common/api/internal/BasePendingResult;

    invoke-virtual {v2, p2}, Lcom/google/android/gms/common/api/internal/BasePendingResult;->c(Lcom/google/android/gms/common/api/Status;)V

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    if-nez p1, :cond_4

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_3

    :cond_4
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LT3/e;

    new-instance v2, Ls3/d;

    invoke-direct {v2, p2}, Ls3/d;-><init>(Lcom/google/android/gms/common/api/Status;)V

    invoke-virtual {v1, v2}, LT3/e;->c(Ljava/lang/Exception;)Z

    goto :goto_1

    :cond_5
    return-void

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1

    :catchall_1
    move-exception p1

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p1
.end method

.method public a(LA/l;)V
    .locals 7

    invoke-super {p0, p1}, Lz/m;->a(LA/l;)V

    sget-object v0, Landroid/hardware/camera2/CaptureResult;->SCALER_CROP_REGION:Landroid/hardware/camera2/CaptureResult$Key;

    iget-object v1, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast v1, Landroid/hardware/camera2/TotalCaptureResult;

    invoke-virtual {v1, v0}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Rect;

    iget-object v2, p1, LA/l;->a:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "ImageWidth"

    invoke-virtual {p1, v4, v3, v2}, LA/l;->c(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const-string v3, "ImageLength"

    invoke-virtual {p1, v3, v0, v2}, LA/l;->c(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    :cond_0
    :try_start_0
    sget-object v0, Landroid/hardware/camera2/CaptureResult;->JPEG_ORIENTATION:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v1, v0}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p1, v0}, LA/l;->d(I)V
    :try_end_0
    .catch Ljava/nio/BufferUnderflowException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v0, "C2CameraCaptureResult"

    const-string v3, "Failed to get JPEG orientation."

    invoke-static {v0, v3}, LP3/c5;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    sget-object v0, Landroid/hardware/camera2/CaptureResult;->SENSOR_EXPOSURE_TIME:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v1, v0}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    long-to-double v3, v3

    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0x1

    invoke-virtual {v0, v5, v6}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v5

    long-to-double v5, v5

    div-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v0

    const-string v3, "ExposureTime"

    invoke-virtual {p1, v3, v0, v2}, LA/l;->c(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    :cond_2
    sget-object v0, Landroid/hardware/camera2/CaptureResult;->LENS_APERTURE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v1, v0}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v0

    const-string v3, "FNumber"

    invoke-virtual {p1, v3, v0, v2}, LA/l;->c(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    :cond_3
    sget-object v0, Landroid/hardware/camera2/CaptureResult;->SENSOR_SENSITIVITY:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v1, v0}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_5

    sget-object v3, Landroid/hardware/camera2/CaptureResult;->CONTROL_POST_RAW_SENSITIVITY_BOOST:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v1, v3}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    if-eqz v3, :cond_4

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x42c80000    # 100.0f

    div-float/2addr v3, v4

    float-to-int v3, v3

    mul-int/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    :cond_4
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v3, 0x3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "SensitivityType"

    invoke-virtual {p1, v4, v3, v2}, LA/l;->c(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    const v3, 0xffff

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const-string v3, "PhotographicSensitivity"

    invoke-virtual {p1, v3, v0, v2}, LA/l;->c(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    :cond_5
    sget-object v0, Landroid/hardware/camera2/CaptureResult;->LENS_FOCAL_LENGTH:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v1, v0}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const/high16 v3, 0x447a0000    # 1000.0f

    mul-float/2addr v0, v3

    float-to-long v3, v0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, "/1000"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "FocalLength"

    invoke-virtual {p1, v3, v0, v2}, LA/l;->c(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    :cond_6
    sget-object v0, Landroid/hardware/camera2/CaptureResult;->CONTROL_AWB_MODE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v1, v0}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_7

    const/4 v0, 0x2

    goto :goto_1

    :cond_7
    move v0, v1

    :goto_1
    invoke-static {v0}, Lq/q;->g(I)I

    move-result v0

    if-eqz v0, :cond_9

    if-eq v0, v1, :cond_8

    const/4 v0, 0x0

    goto :goto_2

    :cond_8
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_9
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    :goto_2
    const-string v1, "WhiteBalance"

    invoke-virtual {p1, v1, v0, v2}, LA/l;->c(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    :cond_a
    return-void
.end method

.method public b()Lz/d0;
    .locals 1

    iget-object v0, p0, Lk/t;->J:Ljava/lang/Object;

    check-cast v0, Lz/d0;

    return-object v0
.end method

.method public c()J
    .locals 2

    iget-object v0, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast v0, Landroid/hardware/camera2/TotalCaptureResult;

    sget-object v1, Landroid/hardware/camera2/CaptureResult;->SENSOR_TIMESTAMP:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v0, v1}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    if-nez v0, :cond_0

    const-wide/16 v0, -0x1

    return-wide v0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public d()Lz/l;
    .locals 4

    iget-object v0, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast v0, Landroid/hardware/camera2/TotalCaptureResult;

    sget-object v1, Landroid/hardware/camera2/CaptureResult;->CONTROL_AWB_STATE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v0, v1}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    sget-object v1, Lz/l;->I:Lz/l;

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-eqz v2, :cond_4

    const/4 v3, 0x1

    if-eq v2, v3, :cond_3

    const/4 v3, 0x2

    if-eq v2, v3, :cond_2

    const/4 v3, 0x3

    if-eq v2, v3, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Undefined awb state: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "C2CameraCaptureResult"

    invoke-static {v2, v0}, LP3/c5;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_1
    sget-object v0, Lz/l;->M:Lz/l;

    return-object v0

    :cond_2
    sget-object v0, Lz/l;->L:Lz/l;

    return-object v0

    :cond_3
    sget-object v0, Lz/l;->K:Lz/l;

    return-object v0

    :cond_4
    sget-object v0, Lz/l;->J:Lz/l;

    return-object v0
.end method

.method public e(Landroid/hardware/camera2/TotalCaptureResult;)V
    .locals 0

    return-void
.end method

.method public f(LT3/j;)V
    .locals 1

    iget-object p1, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast p1, Lk/t;

    iget-object p1, p1, Lk/t;->K:Ljava/lang/Object;

    check-cast p1, Ljava/util/Map;

    iget-object v0, p0, Lk/t;->J:Ljava/lang/Object;

    check-cast v0, LT3/e;

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public g()I
    .locals 5

    iget-object v0, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast v0, Landroid/hardware/camera2/TotalCaptureResult;

    sget-object v1, Landroid/hardware/camera2/CaptureResult;->FLASH_STATE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v0, v1}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v3, 0x2

    if-eqz v2, :cond_3

    if-eq v2, v1, :cond_3

    const/4 v4, 0x3

    if-eq v2, v3, :cond_2

    const/4 v3, 0x4

    if-eq v2, v4, :cond_1

    if-eq v2, v3, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Undefined flash state: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "C2CameraCaptureResult"

    invoke-static {v2, v0}, LP3/c5;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_1
    return v3

    :cond_2
    return v4

    :cond_3
    return v3
.end method

.method public h(I)I
    .locals 1

    :cond_0
    iget-object v0, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast v0, Lt1/e;

    invoke-virtual {v0, p1}, Lt1/e;->j(I)I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_1

    return v0

    :cond_1
    iget-object v0, p0, Lk/t;->J:Ljava/lang/Object;

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0, p1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v0

    if-nez v0, :cond_0

    return p1
.end method

.method public i()Landroid/hardware/camera2/CaptureResult;
    .locals 1

    iget-object v0, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast v0, Landroid/hardware/camera2/TotalCaptureResult;

    return-object v0
.end method

.method public j(Lp/a;)V
    .locals 2

    invoke-static {}, Lq/a;->b()Landroid/hardware/camera2/CaptureRequest$Key;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lp/a;->a(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    return-void
.end method

.method public k()Lz/k;
    .locals 4

    iget-object v0, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast v0, Landroid/hardware/camera2/TotalCaptureResult;

    sget-object v1, Landroid/hardware/camera2/CaptureResult;->CONTROL_AF_STATE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v0, v1}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    sget-object v1, Lz/k;->I:Lz/k;

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    packed-switch v2, :pswitch_data_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Undefined af state: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "C2CameraCaptureResult"

    invoke-static {v2, v0}, LP3/c5;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :pswitch_0
    sget-object v0, Lz/k;->M:Lz/k;

    return-object v0

    :pswitch_1
    sget-object v0, Lz/k;->O:Lz/k;

    return-object v0

    :pswitch_2
    sget-object v0, Lz/k;->N:Lz/k;

    return-object v0

    :pswitch_3
    sget-object v0, Lz/k;->L:Lz/k;

    return-object v0

    :pswitch_4
    sget-object v0, Lz/k;->K:Lz/k;

    return-object v0

    :pswitch_5
    sget-object v0, Lz/k;->J:Lz/k;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_4
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public l()Lz/j;
    .locals 4

    iget-object v0, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast v0, Landroid/hardware/camera2/TotalCaptureResult;

    sget-object v1, Landroid/hardware/camera2/CaptureResult;->CONTROL_AE_STATE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v0, v1}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    sget-object v1, Lz/j;->I:Lz/j;

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-eqz v2, :cond_5

    const/4 v3, 0x1

    if-eq v2, v3, :cond_4

    const/4 v3, 0x2

    if-eq v2, v3, :cond_3

    const/4 v3, 0x3

    if-eq v2, v3, :cond_2

    const/4 v3, 0x4

    if-eq v2, v3, :cond_1

    const/4 v3, 0x5

    if-eq v2, v3, :cond_4

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Undefined ae state: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "C2CameraCaptureResult"

    invoke-static {v2, v0}, LP3/c5;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_1
    sget-object v0, Lz/j;->L:Lz/j;

    return-object v0

    :cond_2
    sget-object v0, Lz/j;->N:Lz/j;

    return-object v0

    :cond_3
    sget-object v0, Lz/j;->M:Lz/j;

    return-object v0

    :cond_4
    sget-object v0, Lz/j;->K:Lz/j;

    return-object v0

    :cond_5
    sget-object v0, Lz/j;->J:Lz/j;

    return-object v0
.end method

.method public m(I)I
    .locals 2

    :cond_0
    iget-object v0, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast v0, Lt1/e;

    invoke-virtual {v0, p1}, Lt1/e;->i(I)I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_1

    return v0

    :cond_1
    add-int/lit8 v0, p1, -0x1

    iget-object v1, p0, Lk/t;->J:Ljava/lang/Object;

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v0

    if-nez v0, :cond_0

    return p1
.end method

.method public n(Ljava/lang/Throwable;)V
    .locals 3

    iget v0, p0, Lk/t;->I:I

    sparse-switch v0, :sswitch_data_0

    instance-of v0, p1, Lx/T;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Camera surface session should only fail with request cancellation. Instead failed due to:\n"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v0}, LO3/S3;->e(Ljava/lang/String;Z)V

    new-instance p1, Lx/h;

    const/4 v0, 0x1

    iget-object v1, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast v1, Landroid/view/Surface;

    invoke-direct {p1, v0, v1}, Lx/h;-><init>(ILandroid/view/Surface;)V

    iget-object v0, p0, Lk/t;->J:Ljava/lang/Object;

    check-cast v0, LU1/a;

    invoke-interface {v0, p1}, LU1/a;->a(Ljava/lang/Object;)V

    return-void

    :sswitch_0
    instance-of p1, p1, Lx/T;

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    iget-object p1, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast p1, LI1/l;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, LI1/l;->cancel(Z)Z

    move-result p1

    invoke-static {v0, p1}, LO3/S3;->e(Ljava/lang/String;Z)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lk/t;->J:Ljava/lang/Object;

    check-cast p1, LI1/i;

    invoke-virtual {p1, v0}, LI1/i;->a(Ljava/lang/Object;)Z

    move-result p1

    invoke-static {v0, p1}, LO3/S3;->e(Ljava/lang/String;Z)V

    :goto_0
    return-void

    :sswitch_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Future should never fail. Did it get completed by GC?"

    invoke-direct {v0, v1, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :sswitch_2
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x6 -> :sswitch_2
        0x9 -> :sswitch_1
        0x1c -> :sswitch_0
    .end sparse-switch
.end method

.method public o(Ljava/lang/Integer;)Ljava/util/List;
    .locals 4

    iget-object v0, p0, Lk/t;->J:Ljava/lang/Object;

    check-cast v0, Lw0/K;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lw0/K;->o(Ljava/lang/Integer;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast v1, Lv0/F0;

    iget v2, v1, Lv0/F0;->v:I

    if-gez v2, :cond_0

    return-object v0

    :cond_0
    iget-object v3, v1, Lv0/F0;->b:[I

    invoke-virtual {v1, v3, v2}, Lv0/F0;->D([II)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1, p1, v2, v3}, LO3/J;->a(Lv0/F0;Ljava/lang/Object;ILjava/lang/Integer;)Ljava/util/List;

    move-result-object p1

    invoke-static {p1, v0}, Ly4/l;->E(Ljava/util/Collection;Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object p1

    return-object p1
.end method

.method public onSuccess(Ljava/lang/Object;)V
    .locals 2

    iget v0, p0, Lk/t;->I:I

    sparse-switch v0, :sswitch_data_0

    check-cast p1, Ljava/lang/Void;

    new-instance p1, Lx/h;

    const/4 v0, 0x0

    iget-object v1, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast v1, Landroid/view/Surface;

    invoke-direct {p1, v0, v1}, Lx/h;-><init>(ILandroid/view/Surface;)V

    iget-object v0, p0, Lk/t;->J:Ljava/lang/Object;

    check-cast v0, LU1/a;

    invoke-interface {v0, p1}, LU1/a;->a(Ljava/lang/Object;)V

    return-void

    :sswitch_0
    check-cast p1, Ljava/lang/Void;

    iget-object p1, p0, Lk/t;->J:Ljava/lang/Object;

    check-cast p1, LI1/i;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, LI1/i;->a(Ljava/lang/Object;)Z

    move-result p1

    invoke-static {v0, p1}, LO3/S3;->e(Ljava/lang/String;Z)V

    return-void

    :sswitch_1
    check-cast p1, Ljava/lang/Void;

    iget-object p1, p0, Lk/t;->J:Ljava/lang/Object;

    check-cast p1, Landroid/view/Surface;

    invoke-virtual {p1}, Landroid/view/Surface;->release()V

    iget-object p1, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast p1, Landroid/graphics/SurfaceTexture;

    invoke-virtual {p1}, Landroid/graphics/SurfaceTexture;->release()V

    return-void

    :sswitch_2
    check-cast p1, Ljava/lang/Void;

    iget-object p1, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast p1, Lq/t;

    iget-object p1, p1, Lq/t;->T:Ljava/util/LinkedHashMap;

    iget-object v0, p0, Lk/t;->J:Ljava/lang/Object;

    check-cast v0, Lq/X;

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast p1, Lq/t;

    iget p1, p1, Lq/t;->h0:I

    invoke-static {p1}, Lq/q;->g(I)I

    move-result p1

    const/4 v0, 0x5

    if-eq p1, v0, :cond_1

    const/4 v0, 0x6

    if-eq p1, v0, :cond_0

    const/4 v0, 0x7

    if-eq p1, v0, :cond_1

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast p1, Lq/t;

    iget p1, p1, Lq/t;->R:I

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast p1, Lq/t;

    invoke-virtual {p1}, Lq/t;->w()Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast p1, Lq/t;

    iget-object p1, p1, Lq/t;->Q:Landroid/hardware/camera2/CameraDevice;

    if-eqz p1, :cond_2

    invoke-static {p1}, Lr/a;->a(Landroid/hardware/camera2/CameraDevice;)V

    iget-object p1, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast p1, Lq/t;

    const/4 v0, 0x0

    iput-object v0, p1, Lq/t;->Q:Landroid/hardware/camera2/CameraDevice;

    :cond_2
    :goto_0
    return-void

    :sswitch_data_0
    .sparse-switch
        0x6 -> :sswitch_2
        0x9 -> :sswitch_1
        0x1c -> :sswitch_0
    .end sparse-switch
.end method

.method public p(I)I
    .locals 3

    :cond_0
    iget-object v0, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast v0, Lt1/e;

    invoke-virtual {v0, p1}, Lt1/e;->i(I)I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_2

    iget-object v1, p0, Lk/t;->J:Ljava/lang/Object;

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-ne p1, v2, :cond_1

    goto :goto_0

    :cond_1
    invoke-interface {v1, p1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v0

    if-nez v0, :cond_0

    return p1

    :cond_2
    :goto_0
    return v0
.end method

.method public q(I)I
    .locals 2

    :cond_0
    iget-object v0, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast v0, Lt1/e;

    invoke-virtual {v0, p1}, Lt1/e;->j(I)I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_1

    if-eqz p1, :cond_1

    add-int/lit8 v0, p1, -0x1

    iget-object v1, p0, Lk/t;->J:Ljava/lang/Object;

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v0

    if-nez v0, :cond_0

    return p1

    :cond_1
    return v0
.end method

.method public r()F
    .locals 1

    iget-object v0, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast v0, Landroid/util/Range;

    invoke-virtual {v0}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    return v0
.end method

.method public s(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "="

    invoke-static {p2, v0, p1}, LA/f;->l(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lk/t;->J:Ljava/lang/Object;

    check-cast p2, Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public t(Ljava/util/List;)Lw1/u;
    .locals 7

    const/4 v0, 0x0

    :try_start_0
    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    const/4 v2, 0x0

    move-object v3, v0

    :goto_0
    if-ge v2, v1, :cond_0

    :try_start_1
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lw1/g;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :try_start_2
    iget-object v3, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast v3, Lw1/h;

    invoke-interface {v4, v3}, Lw1/g;->a(Lw1/h;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    add-int/lit8 v2, v2, 0x1

    move-object v3, v4

    goto :goto_0

    :catch_0
    move-exception v0

    move-object v3, v4

    goto :goto_2

    :catch_1
    move-exception v0

    goto :goto_2

    :cond_0
    iget-object p1, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast p1, Lw1/h;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lr1/g;

    iget-object p1, p1, Lw1/h;->a:Lt1/e;

    invoke-virtual {p1}, Lt1/e;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Lr1/g;-><init>(Ljava/lang/String;)V

    iget-object p1, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast p1, Lw1/h;

    iget v2, p1, Lw1/h;->b:I

    iget p1, p1, Lw1/h;->c:I

    invoke-static {v2, p1}, Lr1/D;->b(II)J

    move-result-wide v2

    new-instance p1, Lr1/M;

    invoke-direct {p1, v2, v3}, Lr1/M;-><init>(J)V

    iget-object v4, p0, Lk/t;->J:Ljava/lang/Object;

    check-cast v4, Lw1/u;

    iget-wide v4, v4, Lw1/u;->b:J

    invoke-static {v4, v5}, Lr1/M;->g(J)Z

    move-result v4

    if-nez v4, :cond_1

    move-object v0, p1

    :cond_1
    if-eqz v0, :cond_2

    iget-wide v2, v0, Lr1/M;->a:J

    goto :goto_1

    :cond_2
    invoke-static {v2, v3}, Lr1/M;->e(J)I

    move-result p1

    invoke-static {v2, v3}, Lr1/M;->f(J)I

    move-result v0

    invoke-static {p1, v0}, Lr1/D;->b(II)J

    move-result-wide v2

    :goto_1
    iget-object p1, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast p1, Lw1/h;

    invoke-virtual {p1}, Lw1/h;->c()Lr1/M;

    move-result-object p1

    new-instance v0, Lw1/u;

    invoke-direct {v0, v1, v2, v3, p1}, Lw1/u;-><init>(Lr1/g;JLr1/M;)V

    iput-object v0, p0, Lk/t;->J:Ljava/lang/Object;

    return-object v0

    :catch_2
    move-exception v1

    move-object v3, v0

    move-object v0, v1

    :goto_2
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Error while applying EditCommand batch to buffer (length="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast v5, Lw1/h;

    iget-object v5, v5, Lw1/h;->a:Lt1/e;

    invoke-virtual {v5}, Lt1/e;->b()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", composition="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast v5, Lw1/h;

    invoke-virtual {v5}, Lw1/h;->c()Lr1/M;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ", selection="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast v5, Lw1/h;

    iget v6, v5, Lw1/h;->b:I

    iget v5, v5, Lw1/h;->c:I

    invoke-static {v6, v5}, Lr1/D;->b(II)J

    move-result-wide v5

    invoke-static {v5, v6}, Lr1/M;->h(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, "):"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v4, 0xa

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    new-instance v4, LZ2/d;

    const/16 v5, 0xd

    invoke-direct {v4, v3, v5, p0}, LZ2/d;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    const/16 v3, 0x3c

    invoke-static {p1, v2, v4, v3}, Ly4/l;->v(Ljava/util/List;Ljava/lang/StringBuilder;LZ2/d;I)V

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "toString(...)"

    invoke-static {p1, v2}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v1, p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    iget v0, p0, Lk/t;->I:I

    sparse-switch v0, :sswitch_data_0

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :sswitch_0
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x80

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "LoaderManager{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " in "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lk/t;->J:Ljava/lang/Object;

    check-cast v1, Landroidx/lifecycle/u;

    invoke-static {v1, v0}, LO3/R3;->a(Ljava/lang/Object;Ljava/lang/StringBuilder;)V

    const-string v1, "}}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :sswitch_1
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x64

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    iget-object v1, p0, Lk/t;->K:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7b

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lk/t;->J:Ljava/lang/Object;

    check-cast v1, Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v2, -0x1

    if-ge v3, v4, :cond_0

    const-string v4, ", "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :sswitch_data_0
    .sparse-switch
        0x15 -> :sswitch_1
        0x19 -> :sswitch_0
    .end sparse-switch
.end method

.method public u()Landroid/graphics/Rect;
    .locals 2

    iget-object v0, p0, Lk/t;->J:Ljava/lang/Object;

    check-cast v0, Lr/p;

    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_ACTIVE_ARRAY_SIZE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v0, v1}, Lr/p;->a(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Rect;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object v0
.end method

.method public v([Landroid/util/Size;I)[Landroid/util/Size;
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p2

    new-instance v2, Ljava/util/ArrayList;

    invoke-static/range {p1 .. p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const/4 v3, 0x0

    iget-object v4, v0, Lk/t;->J:Ljava/lang/Object;

    check-cast v4, Lt/n;

    const/16 v5, 0x2d0

    const/16 v6, 0x5a0

    const/16 v7, 0x438

    const/16 v8, 0x780

    const/16 v9, 0x22

    if-nez v4, :cond_0

    goto :goto_1

    :cond_0
    if-ne v1, v9, :cond_1

    const-string v4, "motorola"

    sget-object v10, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v4, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    const-string v4, "moto e5 play"

    sget-object v10, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v4, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    new-instance v10, Landroid/util/Size;

    invoke-direct {v10, v8, v7}, Landroid/util/Size;-><init>(II)V

    new-instance v11, Landroid/util/Size;

    invoke-direct {v11, v6, v7}, Landroid/util/Size;-><init>(II)V

    new-instance v12, Landroid/util/Size;

    const/16 v4, 0x500

    invoke-direct {v12, v4, v5}, Landroid/util/Size;-><init>(II)V

    new-instance v13, Landroid/util/Size;

    const/16 v4, 0x3c0

    invoke-direct {v13, v4, v5}, Landroid/util/Size;-><init>(II)V

    new-instance v14, Landroid/util/Size;

    const/16 v4, 0x360

    const/16 v15, 0x1e0

    invoke-direct {v14, v4, v15}, Landroid/util/Size;-><init>(II)V

    new-instance v4, Landroid/util/Size;

    invoke-direct {v4, v5, v15}, Landroid/util/Size;-><init>(II)V

    move-object v15, v4

    filled-new-array/range {v10 .. v15}, [Landroid/util/Size;

    move-result-object v4

    goto :goto_0

    :cond_1
    new-array v4, v3, [Landroid/util/Size;

    :goto_0
    array-length v10, v4

    if-lez v10, :cond_2

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_2
    :goto_1
    iget-object v4, v0, Lk/t;->K:Ljava/lang/Object;

    check-cast v4, LZ4/u;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v10, Lt/k;->a:Lq/p;

    const-class v11, Lt/l;

    invoke-virtual {v10, v11}, Lq/p;->B(Ljava/lang/Class;)Lz/S;

    move-result-object v10

    check-cast v10, Lt/l;

    if-nez v10, :cond_3

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    goto/16 :goto_6

    :cond_3
    sget-object v10, Landroid/os/Build;->BRAND:Ljava/lang/String;

    const-string v11, "OnePlus"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_4

    const-string v12, "OnePlus6"

    sget-object v14, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    invoke-virtual {v12, v14}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_4

    const/4 v12, 0x1

    goto :goto_2

    :cond_4
    move v12, v3

    :goto_2
    iget-object v4, v4, LZ4/u;->J:Ljava/lang/String;

    const/16 v14, 0xbb8

    const/16 v15, 0xfa0

    const/16 v13, 0xc30

    const/16 v3, 0x1040

    const/16 v6, 0x100

    const-string v7, "0"

    if-eqz v12, :cond_6

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    if-ne v1, v6, :cond_5

    new-instance v1, Landroid/util/Size;

    invoke-direct {v1, v3, v13}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Landroid/util/Size;

    invoke-direct {v1, v15, v14}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5
    :goto_3
    move-object v1, v5

    goto/16 :goto_6

    :cond_6
    invoke-virtual {v11, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_7

    const-string v11, "OnePlus6T"

    sget-object v12, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_7

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    if-ne v1, v6, :cond_5

    new-instance v1, Landroid/util/Size;

    invoke-direct {v1, v3, v13}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Landroid/util/Size;

    invoke-direct {v1, v15, v14}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_7
    const-string v3, "HUAWEI"

    invoke-virtual {v3, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_8

    const-string v3, "HWANE"

    sget-object v11, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    invoke-virtual {v3, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_8

    const/4 v13, 0x1

    goto :goto_4

    :cond_8
    const/4 v13, 0x0

    :goto_4
    const/16 v3, 0x23

    if-eqz v13, :cond_b

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a

    if-eq v1, v9, :cond_9

    if-eq v1, v3, :cond_9

    goto :goto_5

    :cond_9
    new-instance v1, Landroid/util/Size;

    invoke-direct {v1, v5, v5}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Landroid/util/Size;

    const/16 v3, 0x190

    invoke-direct {v1, v3, v3}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_a
    :goto_5
    move-object v1, v6

    goto/16 :goto_6

    :cond_b
    invoke-static {}, Lt/l;->b()Z

    move-result v5

    const-string v11, "1"

    const/16 v13, 0xc10

    const/16 v14, 0x1020

    const/16 v15, 0x912

    const/16 v6, 0xcc0

    const/16 v8, 0x990

    const/16 v12, 0x480

    if-eqz v5, :cond_f

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_d

    if-eq v1, v9, :cond_c

    if-ne v1, v3, :cond_5

    new-instance v1, Landroid/util/Size;

    invoke-direct {v1, v14, v15}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Landroid/util/Size;

    invoke-direct {v1, v13, v13}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Landroid/util/Size;

    invoke-direct {v1, v6, v8}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Landroid/util/Size;

    const/16 v3, 0x72c

    invoke-direct {v1, v6, v3}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Landroid/util/Size;

    const/16 v3, 0x800

    const/16 v4, 0x600

    invoke-direct {v1, v3, v4}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Landroid/util/Size;

    invoke-direct {v1, v3, v12}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Landroid/util/Size;

    const/16 v3, 0x438

    const/16 v4, 0x780

    invoke-direct {v1, v4, v3}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_3

    :cond_c
    new-instance v1, Landroid/util/Size;

    const/16 v3, 0xc18

    invoke-direct {v1, v14, v3}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Landroid/util/Size;

    invoke-direct {v1, v14, v15}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Landroid/util/Size;

    invoke-direct {v1, v13, v13}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Landroid/util/Size;

    invoke-direct {v1, v6, v8}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Landroid/util/Size;

    const/16 v3, 0x72c

    invoke-direct {v1, v6, v3}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Landroid/util/Size;

    const/16 v3, 0x800

    const/16 v4, 0x600

    invoke-direct {v1, v3, v4}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Landroid/util/Size;

    invoke-direct {v1, v3, v12}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Landroid/util/Size;

    const/16 v3, 0x438

    const/16 v4, 0x780

    invoke-direct {v1, v4, v3}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_3

    :cond_d
    invoke-virtual {v4, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    if-eq v1, v9, :cond_e

    if-eq v1, v3, :cond_e

    goto/16 :goto_3

    :cond_e
    new-instance v1, Landroid/util/Size;

    invoke-direct {v1, v6, v8}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Landroid/util/Size;

    const/16 v3, 0x72c

    invoke-direct {v1, v6, v3}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Landroid/util/Size;

    invoke-direct {v1, v8, v8}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Landroid/util/Size;

    const/16 v3, 0x780

    invoke-direct {v1, v3, v3}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Landroid/util/Size;

    const/16 v4, 0x800

    const/16 v6, 0x600

    invoke-direct {v1, v4, v6}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Landroid/util/Size;

    invoke-direct {v1, v4, v12}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Landroid/util/Size;

    const/16 v4, 0x438

    invoke-direct {v1, v3, v4}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_3

    :cond_f
    invoke-static {}, Lt/l;->a()Z

    move-result v5

    if-eqz v5, :cond_13

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_11

    if-eq v1, v9, :cond_10

    if-ne v1, v3, :cond_5

    new-instance v1, Landroid/util/Size;

    const/16 v3, 0x800

    const/16 v4, 0x600

    invoke-direct {v1, v3, v4}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Landroid/util/Size;

    invoke-direct {v1, v3, v12}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Landroid/util/Size;

    const/16 v3, 0x438

    const/16 v4, 0x780

    invoke-direct {v1, v4, v3}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_3

    :cond_10
    new-instance v1, Landroid/util/Size;

    const/16 v3, 0xc18

    invoke-direct {v1, v14, v3}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Landroid/util/Size;

    invoke-direct {v1, v14, v15}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Landroid/util/Size;

    invoke-direct {v1, v13, v13}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Landroid/util/Size;

    invoke-direct {v1, v6, v8}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Landroid/util/Size;

    const/16 v3, 0x72c

    invoke-direct {v1, v6, v3}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Landroid/util/Size;

    const/16 v3, 0x800

    const/16 v4, 0x600

    invoke-direct {v1, v3, v4}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Landroid/util/Size;

    invoke-direct {v1, v3, v12}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Landroid/util/Size;

    const/16 v3, 0x438

    const/16 v4, 0x780

    invoke-direct {v1, v4, v3}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_3

    :cond_11
    invoke-virtual {v4, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    if-eq v1, v9, :cond_12

    if-eq v1, v3, :cond_12

    goto/16 :goto_3

    :cond_12
    new-instance v1, Landroid/util/Size;

    const/16 v3, 0xa10

    const/16 v4, 0x78c

    invoke-direct {v1, v3, v4}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Landroid/util/Size;

    const/16 v3, 0xa00

    const/16 v4, 0x5a0

    invoke-direct {v1, v3, v4}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Landroid/util/Size;

    const/16 v3, 0x780

    invoke-direct {v1, v3, v3}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Landroid/util/Size;

    const/16 v4, 0x800

    const/16 v6, 0x600

    invoke-direct {v1, v4, v6}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Landroid/util/Size;

    invoke-direct {v1, v4, v12}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Landroid/util/Size;

    const/16 v4, 0x438

    invoke-direct {v1, v3, v4}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_3

    :cond_13
    const-string v3, "REDMI"

    invoke-virtual {v3, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_15

    const-string v3, "joyeuse"

    sget-object v5, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_15

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_14

    const/16 v4, 0x100

    if-ne v1, v4, :cond_14

    new-instance v1, Landroid/util/Size;

    const/16 v4, 0x2440

    const/16 v5, 0x1b20

    invoke-direct {v1, v4, v5}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_14
    move-object v1, v3

    goto :goto_6

    :cond_15
    const-string v1, "ExcludedSupportedSizesQuirk"

    const-string v3, "Cannot retrieve list of supported sizes to exclude on this device."

    invoke-static {v1, v3}, LP3/c5;->e(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    :goto_6
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_16

    goto :goto_7

    :cond_16
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    :goto_7
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_17

    const-string v1, "OutputSizesCorrector"

    const-string v3, "Sizes array becomes empty after excluding problematic output sizes."

    invoke-static {v1, v3}, LP3/c5;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_17
    const/4 v1, 0x0

    new-array v1, v1, [Landroid/util/Size;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/util/Size;

    return-object v1
.end method

.method public w()F
    .locals 1

    iget-object v0, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast v0, Landroid/util/Range;

    invoke-virtual {v0}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    return v0
.end method

.method public x()V
    .locals 0

    return-void
.end method

.method public y(Ljava/util/ArrayList;LB/k;Lq/h;)I
    .locals 1

    new-instance v0, Lq/h;

    invoke-direct {v0, p2, p3}, Lq/h;-><init>(LB/k;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;)V

    iget-object p2, p0, Lk/t;->J:Ljava/lang/Object;

    check-cast p2, Landroid/hardware/camera2/CameraCaptureSession;

    iget-object p3, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast p3, Lr/n;

    iget-object p3, p3, Lr/n;->a:Landroid/os/Handler;

    invoke-virtual {p2, p1, v0, p3}, Landroid/hardware/camera2/CameraCaptureSession;->captureBurst(Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I

    move-result p1

    return p1
.end method

.method public z(Z)V
    .locals 2

    iget-object v0, p0, Lk/t;->K:Ljava/lang/Object;

    check-cast v0, Ln2/z;

    iget-object v0, v0, Ln2/z;->v:Ln2/n;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ln2/n;->o()Ln2/z;

    move-result-object v0

    const/4 v1, 0x1

    iget-object v0, v0, Ln2/z;->l:Lk/t;

    invoke-virtual {v0, v1}, Lk/t;->z(Z)V

    :cond_0
    iget-object v0, p0, Lk/t;->J:Ljava/lang/Object;

    check-cast v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_2

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    throw v0

    :cond_1
    throw v0

    :cond_2
    new-instance p1, Ljava/lang/ClassCastException;

    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    throw p1

    :cond_3
    return-void
.end method
