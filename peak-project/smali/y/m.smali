.class public final synthetic Ly/m;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LU1/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ly/h;


# direct methods
.method public synthetic constructor <init>(Ly/h;I)V
    .locals 0

    iput p2, p0, Ly/m;->a:I

    iput-object p1, p0, Ly/m;->b:Ly/h;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)V
    .locals 6

    iget v0, p0, Ly/m;->a:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Ly/j;

    iget-object v0, p0, Ly/m;->b:Ly/h;

    invoke-static {}, LE3/h;->a()V

    iget-object v1, p1, Ly/j;->g:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    const-string v4, "Cannot handle multi-image capture."

    invoke-static {v4, v1}, LO3/S3;->e(Ljava/lang/String;Z)V

    iget-object v1, v0, Ly/h;->J:Ljava/lang/Object;

    check-cast v1, Ly/j;

    if-nez v1, :cond_1

    move v2, v3

    :cond_1
    const-string v1, "Already has an existing request."

    invoke-static {v1, v2}, LO3/S3;->e(Ljava/lang/String;Z)V

    iput-object p1, v0, Ly/h;->J:Ljava/lang/Object;

    new-instance v1, Ly/h;

    const/4 v2, 0x2

    invoke-direct {v1, v0, v2, p1}, Ly/h;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object v0

    new-instance v2, LC/g;

    iget-object p1, p1, Ly/j;->h:LI1/l;

    const/4 v3, 0x0

    invoke-direct {v2, p1, v3, v1}, LC/g;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {p1, v2, v0}, LI1/l;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    return-void

    :pswitch_0
    check-cast p1, Lx/B;

    iget-object v0, p0, Ly/m;->b:Ly/h;

    invoke-static {}, LE3/h;->a()V

    iget-object v1, v0, Ly/h;->J:Ljava/lang/Object;

    check-cast v1, Ly/j;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    move v1, v2

    goto :goto_1

    :cond_2
    move v1, v3

    :goto_1
    const/4 v4, 0x0

    invoke-static {v4, v1}, LO3/S3;->e(Ljava/lang/String;Z)V

    invoke-interface {p1}, Lx/B;->j()Lx/A;

    move-result-object v1

    invoke-interface {v1}, Lx/A;->b()Lz/d0;

    move-result-object v1

    iget-object v5, v0, Ly/h;->J:Ljava/lang/Object;

    check-cast v5, Ly/j;

    iget-object v5, v5, Ly/j;->f:Ljava/lang/String;

    iget-object v1, v1, Lz/d0;->a:Landroid/util/ArrayMap;

    invoke-virtual {v1, v5}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object v5, v0, Ly/h;->J:Ljava/lang/Object;

    check-cast v5, Ly/j;

    iget-object v5, v5, Ly/j;->g:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-ne v1, v5, :cond_3

    goto :goto_2

    :cond_3
    move v2, v3

    :goto_2
    invoke-static {v4, v2}, LO3/S3;->e(Ljava/lang/String;Z)V

    iget-object v1, v0, Ly/h;->K:Ljava/lang/Object;

    check-cast v1, Ly/d;

    iget-object v1, v1, Ly/d;->a:LH/l;

    iget-object v2, v0, Ly/h;->J:Ljava/lang/Object;

    check-cast v2, Ly/j;

    new-instance v3, Ly/e;

    invoke-direct {v3, v2, p1}, Ly/e;-><init>(Ly/j;Lx/B;)V

    invoke-virtual {v1, v3}, LH/l;->a(Ljava/lang/Object;)V

    iput-object v4, v0, Ly/h;->J:Ljava/lang/Object;

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
