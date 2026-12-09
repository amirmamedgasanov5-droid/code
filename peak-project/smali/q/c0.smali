.class public final synthetic Lq/c0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:J


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;JI)V
    .locals 0

    iput p4, p0, Lq/c0;->I:I

    iput-object p1, p0, Lq/c0;->J:Ljava/lang/Object;

    iput-wide p2, p0, Lq/c0;->K:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    iget v0, p0, Lq/c0;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Lq/c0;->J:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    iget-wide v1, p0, Lq/c0;->K:J

    const-string v3, "/rest/v1/workouts?finished_at=eq."

    :try_start_0
    sget-object v4, LJ2/a;->a:LJ2/a;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v4, v0}, LJ2/a;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v4, "DELETE"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ly4/t;->I:Ly4/t;

    const/4 v3, 0x0

    invoke-static {v4, v1, v3, v0, v2}, LJ2/a;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Lx4/f;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    return-void

    :pswitch_0
    iget-object v0, p0, Lq/c0;->J:Ljava/lang/Object;

    check-cast v0, Lq/e0;

    iget-wide v1, v0, Lq/e0;->k:J

    iget-wide v3, p0, Lq/c0;->K:J

    cmp-long v1, v3, v1

    if-nez v1, :cond_2

    iget-object v1, v0, Lq/e0;->j:Ljava/util/concurrent/ScheduledFuture;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    const/4 v3, 0x1

    invoke-interface {v1, v3}, Ljava/util/concurrent/Future;->cancel(Z)Z

    iput-object v2, v0, Lq/e0;->j:Ljava/util/concurrent/ScheduledFuture;

    :cond_1
    iget-object v1, v0, Lq/e0;->r:LI1/i;

    if-eqz v1, :cond_2

    new-instance v3, LN3/v;

    const/16 v4, 0x15

    invoke-direct {v3, v4}, LN3/v;-><init>(I)V

    invoke-virtual {v1, v3}, LI1/i;->a(Ljava/lang/Object;)Z

    iput-object v2, v0, Lq/e0;->r:LI1/i;

    :cond_2
    return-void

    :pswitch_1
    iget-object v0, p0, Lq/c0;->J:Ljava/lang/Object;

    check-cast v0, Lq/e0;

    iget-wide v1, v0, Lq/e0;->k:J

    iget-wide v3, p0, Lq/c0;->K:J

    cmp-long v1, v3, v1

    if-nez v1, :cond_3

    invoke-virtual {v0}, Lq/e0;->b()V

    :cond_3
    return-void

    :pswitch_2
    iget-object v0, p0, Lq/c0;->J:Ljava/lang/Object;

    check-cast v0, Lq/e0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lq/c0;

    iget-wide v2, p0, Lq/c0;->K:J

    const/4 v4, 0x2

    invoke-direct {v1, v0, v2, v3, v4}, Lq/c0;-><init>(Ljava/lang/Object;JI)V

    iget-object v0, v0, Lq/e0;->b:LB/k;

    invoke-virtual {v0, v1}, LB/k;->execute(Ljava/lang/Runnable;)V

    return-void

    :pswitch_3
    iget-object v0, p0, Lq/c0;->J:Ljava/lang/Object;

    check-cast v0, Lq/e0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lq/c0;

    iget-wide v2, p0, Lq/c0;->K:J

    const/4 v4, 0x3

    invoke-direct {v1, v0, v2, v3, v4}, Lq/c0;-><init>(Ljava/lang/Object;JI)V

    iget-object v0, v0, Lq/e0;->b:LB/k;

    invoke-virtual {v0, v1}, LB/k;->execute(Ljava/lang/Runnable;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
