.class public final synthetic Lx/K;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lx/u;


# instance fields
.field public final synthetic I:Lx/L;


# direct methods
.method public synthetic constructor <init>(Lx/L;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lx/K;->I:Lx/L;

    return-void
.end method


# virtual methods
.method public final h(Lx/v;)V
    .locals 4

    iget-object v0, p0, Lx/K;->I:Lx/L;

    iget-object v1, v0, Lx/L;->I:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget v2, v0, Lx/L;->J:I

    add-int/lit8 v2, v2, -0x1

    iput v2, v0, Lx/L;->J:I

    iget-boolean v3, v0, Lx/L;->K:Z

    if-eqz v3, :cond_0

    if-nez v2, :cond_0

    invoke-virtual {v0}, Lx/L;->close()V

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_0
    :goto_0
    iget-object v0, v0, Lx/L;->N:Lx/u;

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Lx/u;->h(Lx/v;)V

    :cond_1
    return-void

    :goto_1
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method
