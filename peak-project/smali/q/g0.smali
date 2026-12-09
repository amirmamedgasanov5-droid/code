.class public final synthetic Lq/g0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lz/X;


# instance fields
.field public final synthetic a:LK/d;


# direct methods
.method public synthetic constructor <init>(LK/d;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq/g0;->a:LK/d;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 8

    iget-object v0, p0, Lq/g0;->a:LK/d;

    invoke-virtual {v0}, LK/d;->f()Lz/Z;

    move-result-object v1

    iput-object v1, v0, LK/d;->J:Ljava/lang/Object;

    iget-object v0, v0, LK/d;->M:Ljava/lang/Object;

    check-cast v0, Lq/k;

    if-eqz v0, :cond_1

    iget-object v0, v0, Lq/k;->I:Lq/t;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_0
    new-instance v1, Lq/k;

    invoke-direct {v1, v0}, Lq/k;-><init>(Lq/t;)V

    invoke-static {v1}, LO3/D2;->a(LI1/j;)LI1/l;

    move-result-object v1

    iget-object v1, v1, LI1/l;->J:LI1/k;

    invoke-virtual {v1}, LI1/h;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    iget-object v1, v0, Lq/t;->Y:LK/d;

    iget-object v2, v1, LK/d;->J:Ljava/lang/Object;

    move-object v4, v2

    check-cast v4, Lz/Z;

    invoke-static {v1}, Lq/t;->u(LK/d;)Ljava/lang/String;

    move-result-object v3

    new-instance v7, Lq/m;

    iget-object v1, v1, LK/d;->K:Ljava/lang/Object;

    move-object v5, v1

    check-cast v5, Lq/h0;

    const/4 v6, 0x0

    move-object v1, v7

    move-object v2, v0

    invoke-direct/range {v1 .. v6}, Lq/m;-><init>(Lq/t;Ljava/lang/String;Lz/Z;Lz/g0;I)V

    iget-object v0, v0, Lq/t;->K:LB/k;

    invoke-virtual {v0, v7}, LB/k;->execute(Ljava/lang/Runnable;)V

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    :goto_0
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Unable to check if MeteringRepeating is attached."

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :cond_1
    :goto_1
    return-void
.end method
