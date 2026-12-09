.class public final Landroidx/lifecycle/y;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic I:Landroidx/lifecycle/C;


# direct methods
.method public constructor <init>(Landroidx/lifecycle/C;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/lifecycle/y;->I:Landroidx/lifecycle/C;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Landroidx/lifecycle/y;->I:Landroidx/lifecycle/C;

    iget-object v0, v0, Landroidx/lifecycle/C;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Landroidx/lifecycle/y;->I:Landroidx/lifecycle/C;

    iget-object v1, v1, Landroidx/lifecycle/C;->f:Ljava/lang/Object;

    iget-object v2, p0, Landroidx/lifecycle/y;->I:Landroidx/lifecycle/C;

    sget-object v3, Landroidx/lifecycle/C;->k:Ljava/lang/Object;

    iput-object v3, v2, Landroidx/lifecycle/C;->f:Ljava/lang/Object;

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p0, Landroidx/lifecycle/y;->I:Landroidx/lifecycle/C;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/C;->j(Ljava/lang/Object;)V

    return-void

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method
