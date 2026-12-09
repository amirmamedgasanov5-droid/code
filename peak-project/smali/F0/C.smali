.class public final LF0/C;
.super LF0/F;
.source "SourceFile"


# instance fields
.field public c:Lz0/b;

.field public d:I

.field public e:I


# direct methods
.method public constructor <init>(JLz0/b;)V
    .locals 0

    invoke-direct {p0, p1, p2}, LF0/F;-><init>(J)V

    iput-object p3, p0, LF0/C;->c:Lz0/b;

    return-void
.end method


# virtual methods
.method public final a(LF0/F;)V
    .locals 2

    sget-object v0, LF0/w;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    const-string v1, "null cannot be cast to non-null type androidx.compose.runtime.snapshots.StateListStateRecord<T of androidx.compose.runtime.snapshots.StateListStateRecord>"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v1, p1

    check-cast v1, LF0/C;

    iget-object v1, v1, LF0/C;->c:Lz0/b;

    iput-object v1, p0, LF0/C;->c:Lz0/b;

    move-object v1, p1

    check-cast v1, LF0/C;

    iget v1, v1, LF0/C;->d:I

    iput v1, p0, LF0/C;->d:I

    check-cast p1, LF0/C;

    iget p1, p1, LF0/C;->e:I

    iput p1, p0, LF0/C;->e:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0

    throw p1
.end method

.method public final b(J)LF0/F;
    .locals 2

    new-instance v0, LF0/C;

    iget-object v1, p0, LF0/C;->c:Lz0/b;

    invoke-direct {v0, p1, p2, v1}, LF0/C;-><init>(JLz0/b;)V

    return-object v0
.end method
