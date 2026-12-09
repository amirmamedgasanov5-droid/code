.class public final synthetic Lq/n;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Z

.field public final synthetic K:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Z)V
    .locals 0

    iput p1, p0, Lq/n;->I:I

    iput-object p2, p0, Lq/n;->K:Ljava/lang/Object;

    iput-boolean p3, p0, Lq/n;->J:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget v0, p0, Lq/n;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Lq/n;->K:Ljava/lang/Object;

    check-cast v0, Lw/c;

    iget-boolean v1, v0, Lw/c;->a:Z

    iget-boolean v2, p0, Lq/n;->J:Z

    if-ne v1, v2, :cond_0

    goto :goto_0

    :cond_0
    iput-boolean v2, v0, Lw/c;->a:Z

    if-eqz v2, :cond_1

    iget-boolean v1, v0, Lw/c;->b:Z

    if-eqz v1, :cond_2

    iget-object v1, v0, Lw/c;->c:Lq/j;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Lq/e;

    const/4 v3, 0x1

    invoke-direct {v2, v1, v3}, Lq/e;-><init>(Lq/j;I)V

    iget-object v1, v1, Lq/j;->J:LB/k;

    invoke-virtual {v1, v2}, LB/k;->execute(Ljava/lang/Runnable;)V

    const/4 v1, 0x0

    iput-boolean v1, v0, Lw/c;->b:Z

    goto :goto_0

    :cond_1
    iget-object v1, v0, Lw/c;->g:LI1/i;

    if-eqz v1, :cond_2

    new-instance v2, LF0/i;

    const-string v3, "The camera control has became inactive."

    invoke-direct {v2, v3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, LI1/i;->b(Ljava/lang/Throwable;)Z

    const/4 v1, 0x0

    iput-object v1, v0, Lw/c;->g:LI1/i;

    :cond_2
    :goto_0
    return-void

    :pswitch_0
    iget-object v0, p0, Lq/n;->K:Ljava/lang/Object;

    check-cast v0, Lq/t;

    iget-boolean v1, p0, Lq/n;->J:Z

    iput-boolean v1, v0, Lq/t;->e0:Z

    if-eqz v1, :cond_3

    iget v1, v0, Lq/t;->h0:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_3

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lq/t;->H(Z)V

    :cond_3
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
