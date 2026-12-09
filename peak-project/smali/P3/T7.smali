.class public final synthetic LP3/T7;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic I:LP3/V7;

.field public final synthetic J:LP3/B0;

.field public final synthetic K:J

.field public final synthetic L:LC/f;


# direct methods
.method public synthetic constructor <init>(LP3/V7;LP3/B0;JLC/f;)V
    .locals 1

    sget-object v0, LP3/D5;->J:LP3/D5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LP3/T7;->I:LP3/V7;

    iput-object p2, p0, LP3/T7;->J:LP3/B0;

    iput-wide p3, p0, LP3/T7;->K:J

    iput-object p5, p0, LP3/T7;->L:LC/f;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    iget-object v0, p0, LP3/T7;->I:LP3/V7;

    iget-object v1, v0, LP3/V7;->j:Ljava/util/HashMap;

    sget-object v2, LP3/D5;->R1:LP3/D5;

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    new-instance v3, LP3/j;

    new-instance v4, LP3/o;

    invoke-direct {v4}, LP3/o;-><init>()V

    invoke-direct {v3}, LP3/i;-><init>()V

    invoke-virtual {v4}, LP3/o;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_0

    iput-object v4, v3, LP3/j;->K:LP3/o;

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    :cond_1
    :goto_0
    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LP3/j;

    iget-wide v3, p0, LP3/T7;->K:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    iget-object v1, v1, LP3/j;->K:LP3/o;

    iget-object v4, p0, LP3/T7;->J:LP3/B0;

    invoke-virtual {v1, v4}, LP3/o;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Collection;

    if-nez v5, :cond_3

    new-instance v5, Ljava/util/ArrayList;

    const/4 v6, 0x3

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v1, v4, v5}, LP3/o;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_2
    new-instance v0, Ljava/lang/AssertionError;

    const-string v1, "New Collection violated the Collection spec"

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0

    :cond_3
    invoke-interface {v5, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :goto_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    invoke-virtual {v0, v2, v3, v4}, LP3/V7;->d(LP3/D5;J)Z

    move-result v1

    if-nez v1, :cond_4

    goto :goto_2

    :cond_4
    iget-object v1, v0, LP3/V7;->i:Ljava/util/HashMap;

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Li4/l;->I:Li4/l;

    new-instance v2, LC/g;

    iget-object v3, p0, LP3/T7;->L:LC/f;

    invoke-direct {v2, v0, v3}, LC/g;-><init>(LP3/V7;LC/f;)V

    invoke-virtual {v1, v2}, Li4/l;->execute(Ljava/lang/Runnable;)V

    :goto_2
    return-void
.end method
