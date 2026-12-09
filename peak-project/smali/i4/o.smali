.class public final synthetic Li4/o;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/concurrent/Executor;


# instance fields
.field public final synthetic I:Ljava/util/concurrent/Executor;

.field public final synthetic J:Lh4/c;

.field public final synthetic K:Lq3/i;

.field public final synthetic L:LT3/e;


# direct methods
.method public synthetic constructor <init>(Ljava/util/concurrent/Executor;Lh4/c;Lq3/i;LT3/e;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li4/o;->I:Ljava/util/concurrent/Executor;

    iput-object p2, p0, Li4/o;->J:Lh4/c;

    iput-object p3, p0, Li4/o;->K:Lq3/i;

    iput-object p4, p0, Li4/o;->L:LT3/e;

    return-void
.end method


# virtual methods
.method public final execute(Ljava/lang/Runnable;)V
    .locals 1

    iget-object v0, p0, Li4/o;->I:Ljava/util/concurrent/Executor;

    :try_start_0
    invoke-interface {v0, p1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    iget-object v0, p0, Li4/o;->J:Lh4/c;

    iget-object v0, v0, Lh4/c;->J:Ljava/lang/Object;

    check-cast v0, LT3/j;

    invoke-virtual {v0}, LT3/j;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Li4/o;->K:Lq3/i;

    invoke-virtual {v0}, Lq3/i;->v()V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Li4/o;->L:LT3/e;

    invoke-virtual {v0, p1}, LT3/e;->a(Ljava/lang/Exception;)V

    :goto_0
    throw p1
.end method
