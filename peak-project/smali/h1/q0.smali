.class public final Lh1/q0;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:Z

.field public final synthetic J:Lo0/p;

.field public final synthetic K:Ljava/lang/String;


# direct methods
.method public constructor <init>(ZLo0/p;Ljava/lang/String;)V
    .locals 0

    iput-boolean p1, p0, Lh1/q0;->I:Z

    iput-object p2, p0, Lh1/q0;->J:Lo0/p;

    iput-object p3, p0, Lh1/q0;->K:Ljava/lang/String;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 3

    iget-boolean v0, p0, Lh1/q0;->I:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lh1/q0;->J:Lo0/p;

    iget-object v1, p0, Lh1/q0;->K:Ljava/lang/String;

    iget-object v0, v0, Lo0/p;->J:Ljava/lang/Object;

    check-cast v0, LC2/b;

    iget-object v2, v0, LC2/b;->c:Lg4/a;

    monitor-enter v2

    :try_start_0
    iget-object v0, v0, LC2/b;->d:Ljava/util/LinkedHashMap;

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LA2/d;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v2

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v2

    throw v0

    :cond_0
    :goto_0
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0
.end method
