.class public final Lw/c;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Z

.field public b:Z

.field public final c:Lq/j;

.field public final d:LB/k;

.field public final e:Ljava/lang/Object;

.field public f:Lp/a;

.field public g:LI1/i;

.field public final h:Lq/t0;


# direct methods
.method public constructor <init>(Lq/j;LB/k;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lw/c;->a:Z

    iput-boolean v0, p0, Lw/c;->b:Z

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lw/c;->e:Ljava/lang/Object;

    new-instance v0, Lp/a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lp/a;-><init>(I)V

    iput-object v0, p0, Lw/c;->f:Lp/a;

    new-instance v0, Lq/t0;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p0}, Lq/t0;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, Lw/c;->h:Lq/t0;

    iput-object p1, p0, Lw/c;->c:Lq/j;

    iput-object p2, p0, Lw/c;->d:LB/k;

    return-void
.end method


# virtual methods
.method public final a()Lp/b;
    .locals 4

    iget-object v0, p0, Lw/c;->e:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lw/c;->g:LI1/i;

    if-eqz v1, :cond_0

    iget-object v2, p0, Lw/c;->f:Lp/a;

    iget-object v2, v2, Lp/a;->J:Lz/N;

    sget-object v3, Lp/b;->P:Lz/c;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    :cond_0
    :goto_0
    iget-object v1, p0, Lw/c;->f:Lp/a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Lp/b;

    iget-object v1, v1, Lp/a;->J:Lz/N;

    invoke-static {v1}, Lz/P;->e(Lz/A;)Lz/P;

    move-result-object v1

    invoke-direct {v2, v1}, Lq/p;-><init>(Ljava/lang/Object;)V

    monitor-exit v0

    return-object v2

    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public final b(LI1/i;)V
    .locals 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Lw/c;->b:Z

    iget-object v0, p0, Lw/c;->g:LI1/i;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-object p1, p0, Lw/c;->g:LI1/i;

    iget-boolean p1, p0, Lw/c;->a:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Lw/c;->c:Lq/j;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lq/e;

    const/4 v2, 0x1

    invoke-direct {v1, p1, v2}, Lq/e;-><init>(Lq/j;I)V

    iget-object p1, p1, Lq/j;->J:LB/k;

    invoke-virtual {p1, v1}, LB/k;->execute(Ljava/lang/Runnable;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lw/c;->b:Z

    :cond_1
    if-eqz v0, :cond_2

    new-instance p1, LF0/i;

    const-string v1, "Camera2CameraControl was updated with new options."

    invoke-direct {p1, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, LI1/i;->b(Ljava/lang/Throwable;)Z

    :cond_2
    return-void
.end method
