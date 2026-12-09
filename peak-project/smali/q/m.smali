.class public final synthetic Lq/m;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lq/t;

.field public final synthetic K:Ljava/lang/String;

.field public final synthetic L:Lz/Z;

.field public final synthetic M:Lz/g0;


# direct methods
.method public synthetic constructor <init>(Lq/t;Ljava/lang/String;Lz/Z;Lz/g0;I)V
    .locals 0

    iput p5, p0, Lq/m;->I:I

    iput-object p1, p0, Lq/m;->J:Lq/t;

    iput-object p2, p0, Lq/m;->K:Ljava/lang/String;

    iput-object p3, p0, Lq/m;->L:Lz/Z;

    iput-object p4, p0, Lq/m;->M:Lz/g0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    iget v0, p0, Lq/m;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Lq/m;->J:Lq/t;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Use case "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lq/m;->K:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " ACTIVE"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3}, Lq/t;->r(Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object v1, v0, Lq/t;->I:Ly/h;

    iget-object v3, v1, Ly/h;->K:Ljava/lang/Object;

    check-cast v3, Ljava/util/LinkedHashMap;

    invoke-virtual {v3, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lz/e0;

    iget-object v5, p0, Lq/m;->L:Lz/Z;

    iget-object v6, p0, Lq/m;->M:Lz/g0;

    if-nez v4, :cond_0

    new-instance v4, Lz/e0;

    invoke-direct {v4, v5, v6}, Lz/e0;-><init>(Lz/Z;Lz/g0;)V

    invoke-interface {v3, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    const/4 v3, 0x1

    iput-boolean v3, v4, Lz/e0;->d:Z

    invoke-virtual {v1, v2, v5, v6}, Ly/h;->r(Ljava/lang/String;Lz/Z;Lz/g0;)V

    invoke-virtual {v0}, Lq/t;->J()V

    return-void

    :pswitch_0
    iget-object v0, p0, Lq/m;->J:Lq/t;

    iget-object v1, p0, Lq/m;->K:Ljava/lang/String;

    iget-object v2, p0, Lq/m;->L:Lz/Z;

    iget-object v3, p0, Lq/m;->M:Lz/g0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Use case "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " RESET"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v0, v4, v5}, Lq/t;->r(Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object v4, v0, Lq/t;->I:Ly/h;

    invoke-virtual {v4, v1, v2, v3}, Ly/h;->r(Ljava/lang/String;Lz/Z;Lz/g0;)V

    invoke-virtual {v0}, Lq/t;->i()V

    invoke-virtual {v0}, Lq/t;->C()V

    invoke-virtual {v0}, Lq/t;->J()V

    iget v1, v0, Lq/t;->h0:I

    const/4 v2, 0x4

    if-ne v1, v2, :cond_1

    invoke-virtual {v0}, Lq/t;->z()V

    :cond_1
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
