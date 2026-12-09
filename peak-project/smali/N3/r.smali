.class public final LN3/r;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final b:LN3/l;


# instance fields
.field public final a:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const-string v0, "com.google.android.gms.vision.barcode"

    const-string v1, "optional-module-barcode"

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v2, v0, v1}, LN3/l;->a(I[Ljava/lang/Object;LF0/A;)LN3/l;

    move-result-object v0

    sput-object v0, LN3/r;->b:LN3/l;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Li4/j;)V
    .locals 4

    const-string v0, "common"

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    invoke-static {p1}, Li4/c;->a(Landroid/content/Context;)Ljava/lang/String;

    const-class v1, LN3/v;

    monitor-enter v1

    :try_start_0
    sget-object v2, LN3/v;->J:LN3/v;

    if-nez v2, :cond_0

    new-instance v2, LN3/v;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, LN3/v;-><init>(I)V

    sput-object v2, LN3/v;->J:LN3/v;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_0
    :goto_0
    monitor-exit v1

    iput-object v0, p0, LN3/r;->a:Ljava/lang/String;

    invoke-static {}, Li4/f;->a()Li4/f;

    move-result-object v1

    new-instance v2, LB/b;

    const/4 v3, 0x1

    invoke-direct {v2, v3, p0}, LB/b;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2}, Li4/f;->b(Ljava/util/concurrent/Callable;)LT3/j;

    invoke-static {}, Li4/f;->a()Li4/f;

    move-result-object v1

    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, LN3/q;

    const/4 v3, 0x0

    invoke-direct {v2, p2, v3}, LN3/q;-><init>(Li4/j;I)V

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2}, Li4/f;->b(Ljava/util/concurrent/Callable;)LT3/j;

    sget-object p2, LN3/r;->b:LN3/l;

    invoke-virtual {p2, v0}, LN3/l;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p2, v0}, LN3/l;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, LE3/f;->d(Landroid/content/Context;Ljava/lang/String;Z)I

    :cond_1
    return-void

    :goto_1
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method
