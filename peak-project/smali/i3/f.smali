.class public final synthetic Li3/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final I:Li3/g;

.field public final J:Ld3/b;

.field public final K:I

.field public final L:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Li3/g;Ld3/b;ILjava/lang/Runnable;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li3/f;->I:Li3/g;

    iput-object p2, p0, Li3/f;->J:Ld3/b;

    iput p3, p0, Li3/f;->K:I

    iput-object p4, p0, Li3/f;->L:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    iget-object v0, p0, Li3/f;->I:Li3/g;

    iget-object v1, p0, Li3/f;->J:Ld3/b;

    iget v2, p0, Li3/f;->K:I

    iget-object v3, p0, Li3/f;->L:Ljava/lang/Runnable;

    :try_start_0
    iget-object v4, v0, Li3/g;->f:Lk3/c;

    iget-object v5, v0, Li3/g;->c:Lj3/c;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v6, LC/f;

    const/16 v7, 0x15

    invoke-direct {v6, v7, v5}, LC/f;-><init>(ILjava/lang/Object;)V

    check-cast v4, Lj3/h;

    invoke-virtual {v4, v6}, Lj3/h;->g(Lk3/b;)Ljava/lang/Object;

    iget-object v4, v0, Li3/g;->a:Landroid/content/Context;

    const-string v5, "connectivity"

    invoke-virtual {v4, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/ConnectivityManager;

    invoke-virtual {v4}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v4

    if-eqz v4, :cond_0

    invoke-virtual {v4}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v0, v1, v2}, Li3/g;->a(Ld3/b;I)V

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_2

    :cond_0
    iget-object v4, v0, Li3/g;->f:Lk3/c;

    new-instance v5, LF0/A;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    iput-object v0, v5, LF0/A;->J:Ljava/lang/Object;

    iput-object v1, v5, LF0/A;->K:Ljava/lang/Object;

    iput v2, v5, LF0/A;->I:I

    check-cast v4, Lj3/h;

    invoke-virtual {v4, v5}, Lj3/h;->g(Lk3/b;)Ljava/lang/Object;
    :try_end_0
    .catch Lk3/a; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    invoke-interface {v3}, Ljava/lang/Runnable;->run()V

    goto :goto_1

    :catch_0
    :try_start_1
    iget-object v0, v0, Li3/g;->d:Li3/d;

    add-int/lit8 v2, v2, 0x1

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v4}, Li3/d;->a(Ld3/b;IZ)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :goto_1
    return-void

    :goto_2
    invoke-interface {v3}, Ljava/lang/Runnable;->run()V

    throw v0
.end method
