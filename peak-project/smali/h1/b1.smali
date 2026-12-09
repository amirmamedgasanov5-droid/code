.class public abstract Lh1/b1;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Ljava/util/LinkedHashMap;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lh1/b1;->a:Ljava/util/LinkedHashMap;

    return-void
.end method

.method public static final a(Landroid/content/Context;)LX4/N;
    .locals 10

    sget-object v0, Lh1/b1;->a:Ljava/util/LinkedHashMap;

    monitor-enter v0

    :try_start_0
    invoke-virtual {v0, p0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const-string v1, "animator_duration_scale"

    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    const/4 v1, -0x1

    const/4 v2, 0x6

    const/4 v9, 0x0

    invoke-static {v1, v2, v9}, LW4/j;->a(IILW4/a;)LW4/c;

    move-result-object v6

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {v1}, LO3/B3;->a(Landroid/os/Looper;)Landroid/os/Handler;

    move-result-object v1

    new-instance v5, Lf2/a;

    invoke-direct {v5, v6, v1}, Lf2/a;-><init>(LW4/c;Landroid/os/Handler;)V

    new-instance v1, Lh1/a1;

    const/4 v8, 0x0

    move-object v2, v1

    move-object v7, p0

    invoke-direct/range {v2 .. v8}, Lh1/a1;-><init>(Landroid/content/ContentResolver;Landroid/net/Uri;Lf2/a;LW4/c;Landroid/content/Context;LB4/d;)V

    new-instance v2, LX4/l;

    invoke-direct {v2, v1}, LX4/l;-><init>(LK4/e;)V

    new-instance v1, LZ4/d;

    new-instance v3, LU4/q0;

    invoke-direct {v3, v9}, LU4/b0;-><init>(LU4/Y;)V

    sget-object v4, LU4/F;->a:Lb5/e;

    sget-object v4, LZ4/n;->a:LV4/d;

    invoke-static {v3, v4}, LO3/p;->c(LB4/g;LB4/i;)LB4/i;

    move-result-object v3

    invoke-direct {v1, v3}, LZ4/d;-><init>(LB4/i;)V

    new-instance v3, LX4/M;

    const-wide/16 v4, 0x0

    const-wide v6, 0x7fffffffffffffffL

    invoke-direct {v3, v4, v5, v6, v7}, LX4/M;-><init>(JJ)V

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string v5, "animator_duration_scale"

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v4, v5, v6}, Landroid/provider/Settings$Global;->getFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)F

    move-result v4

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-static {v2, v1, v3, v4}, LX4/F;->j(LX4/l;LZ4/d;LX4/M;Ljava/lang/Float;)LX4/A;

    move-result-object v1

    invoke-interface {v0, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :cond_0
    :goto_0
    check-cast v1, LX4/N;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :goto_1
    monitor-exit v0

    throw p0
.end method

.method public static b(Landroid/view/View;LL2/b;I)Lv0/v0;
    .locals 10

    const/4 v0, 0x1

    and-int/2addr p2, v0

    if-eqz p2, :cond_0

    sget-object p1, LB4/j;->I:LB4/j;

    :cond_0
    sget-object p2, LB4/e;->I:LB4/e;

    invoke-interface {p1, p2}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object p2

    if-eqz p2, :cond_1

    sget-object p2, Lv0/U;->J:Lv0/U;

    invoke-interface {p1, p2}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object p2

    if-nez p2, :cond_3

    :cond_1
    sget-object p2, Lh1/W;->U:Lx4/k;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne p2, v1, :cond_2

    sget-object p2, Lh1/W;->U:Lx4/k;

    invoke-virtual {p2}, Lx4/k;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, LB4/i;

    goto :goto_0

    :cond_2
    sget-object p2, Lh1/W;->V:LA/g;

    invoke-virtual {p2}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, LB4/i;

    if-eqz p2, :cond_9

    :goto_0
    invoke-interface {p2, p1}, LB4/i;->u(LB4/i;)LB4/i;

    move-result-object p1

    :cond_3
    sget-object p2, Lv0/U;->J:Lv0/U;

    invoke-interface {p1, p2}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object p2

    check-cast p2, Lv0/V;

    const/4 v1, 0x0

    if-eqz p2, :cond_4

    new-instance v2, Lh1/Y;

    invoke-direct {v2, p2}, Lh1/Y;-><init>(Lv0/V;)V

    iget-object p2, v2, Lh1/Y;->K:Ljava/lang/Object;

    check-cast p2, LD/j;

    iget-object v3, p2, LD/j;->c:Ljava/lang/Object;

    monitor-enter v3

    const/4 v4, 0x0

    :try_start_0
    iput-boolean v4, p2, LD/j;->b:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v3

    move-object v6, v2

    goto :goto_1

    :catchall_0
    move-exception p0

    monitor-exit v3

    throw p0

    :cond_4
    move-object v6, v1

    :goto_1
    new-instance v8, Lkotlin/jvm/internal/u;

    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    sget-object p2, LH0/c;->X:LH0/c;

    invoke-interface {p1, p2}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object p2

    check-cast p2, LH0/s;

    if-nez p2, :cond_5

    new-instance p2, Lh1/A0;

    invoke-direct {p2}, Lh1/A0;-><init>()V

    iput-object p2, v8, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    :cond_5
    if-eqz v6, :cond_6

    move-object v2, v6

    goto :goto_2

    :cond_6
    sget-object v2, LB4/j;->I:LB4/j;

    :goto_2
    invoke-interface {p1, v2}, LB4/i;->u(LB4/i;)LB4/i;

    move-result-object p1

    invoke-interface {p1, p2}, LB4/i;->u(LB4/i;)LB4/i;

    move-result-object p1

    new-instance p2, Lv0/v0;

    invoke-direct {p2, p1}, Lv0/v0;-><init>(LB4/i;)V

    iget-object v2, p2, Lv0/v0;->b:Ljava/lang/Object;

    monitor-enter v2

    :try_start_1
    iput-boolean v0, p2, Lv0/v0;->s:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    monitor-exit v2

    invoke-static {p1}, LU4/y;->a(LB4/i;)LZ4/d;

    move-result-object v5

    invoke-static {p0}, Landroidx/lifecycle/Q;->e(Landroid/view/View;)Landroidx/lifecycle/u;

    move-result-object p1

    if-eqz p1, :cond_7

    invoke-interface {p1}, Landroidx/lifecycle/u;->i()Landroidx/lifecycle/w;

    move-result-object v1

    :cond_7
    if-eqz v1, :cond_8

    new-instance p1, Lh1/V0;

    invoke-direct {p1, p0, p2}, Lh1/V0;-><init>(Landroid/view/View;Lv0/v0;)V

    invoke-virtual {p0, p1}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    new-instance p1, Lh1/Z0;

    move-object v4, p1

    move-object v7, p2

    move-object v9, p0

    invoke-direct/range {v4 .. v9}, Lh1/Z0;-><init>(LZ4/d;Lh1/Y;Lv0/v0;Lkotlin/jvm/internal/u;Landroid/view/View;)V

    invoke-virtual {v1, p1}, Landroidx/lifecycle/w;->a(Landroidx/lifecycle/t;)V

    return-object p2

    :cond_8
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "ViewTreeLifecycleOwner not found from "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ld1/a;->c(Ljava/lang/String;)Ljava/lang/Void;

    new-instance p0, LD2/c;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    :catchall_1
    move-exception p0

    monitor-exit v2

    throw p0

    :cond_9
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "no AndroidUiDispatcher for this thread"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static final c(Landroid/view/View;)Lv0/u;
    .locals 1

    const v0, 0x7f09003f

    invoke-virtual {p0, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p0

    instance-of v0, p0, Lv0/u;

    if-eqz v0, :cond_0

    check-cast p0, Lv0/u;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method
