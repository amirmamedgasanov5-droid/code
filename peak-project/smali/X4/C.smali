.class public final LX4/C;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LU4/G;


# instance fields
.field public final I:LX4/E;

.field public final J:J

.field public final K:Ljava/lang/Object;

.field public final L:LU4/g;


# direct methods
.method public constructor <init>(LX4/E;JLjava/lang/Object;LU4/g;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LX4/C;->I:LX4/E;

    iput-wide p2, p0, LX4/C;->J:J

    iput-object p4, p0, LX4/C;->K:Ljava/lang/Object;

    iput-object p5, p0, LX4/C;->L:LU4/g;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 6

    iget-object v0, p0, LX4/C;->I:LX4/E;

    monitor-enter v0

    :try_start_0
    iget-wide v1, p0, LX4/C;->J:J

    invoke-virtual {v0}, LX4/E;->o()J

    move-result-wide v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmp-long v1, v1, v3

    if-gez v1, :cond_0

    monitor-exit v0

    goto :goto_0

    :cond_0
    :try_start_1
    iget-object v1, v0, LX4/E;->P:[Ljava/lang/Object;

    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-wide v2, p0, LX4/C;->J:J

    long-to-int v4, v2

    array-length v5, v1

    add-int/lit8 v5, v5, -0x1

    and-int/2addr v4, v5

    aget-object v4, v1, v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eq v4, p0, :cond_1

    monitor-exit v0

    goto :goto_0

    :cond_1
    :try_start_2
    sget-object v4, LX4/F;->a:LZ4/u;

    invoke-static {v1, v2, v3, v4}, LX4/F;->d([Ljava/lang/Object;JLjava/lang/Object;)V

    invoke-virtual {v0}, LX4/E;->j()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v0

    :goto_0
    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method
