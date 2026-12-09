.class public final synthetic LJ/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lz/X;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Lz/f;

.field public final synthetic d:Lx/X;

.field public final synthetic e:Lz/g0;


# direct methods
.method public synthetic constructor <init>(Lx/X;Ljava/lang/String;Lz/g0;Lz/f;I)V
    .locals 0

    iput p5, p0, LJ/a;->a:I

    iput-object p1, p0, LJ/a;->d:Lx/X;

    iput-object p2, p0, LJ/a;->b:Ljava/lang/String;

    iput-object p3, p0, LJ/a;->e:Lz/g0;

    iput-object p4, p0, LJ/a;->c:Lz/f;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 8

    iget v0, p0, LJ/a;->a:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LJ/a;->d:Lx/X;

    check-cast v0, Lx/J;

    invoke-virtual {v0}, Lx/X;->b()Lz/s;

    move-result-object v1

    iget-object v2, p0, LJ/a;->b:Ljava/lang/String;

    if-nez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lx/X;->d()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    :goto_0
    if-eqz v1, :cond_1

    iget-object v1, p0, LJ/a;->e:Lz/g0;

    check-cast v1, Lz/Q;

    iget-object v3, p0, LJ/a;->c:Lz/f;

    invoke-virtual {v0, v2, v1, v3}, Lx/J;->z(Ljava/lang/String;Lz/Q;Lz/f;)Lz/W;

    move-result-object v1

    invoke-virtual {v1}, Lz/W;->b()Lz/Z;

    move-result-object v1

    invoke-virtual {v0, v1}, Lx/X;->x(Lz/Z;)V

    invoke-virtual {v0}, Lx/X;->l()V

    :cond_1
    return-void

    :pswitch_0
    iget-object v0, p0, LJ/a;->d:Lx/X;

    check-cast v0, Lx/y;

    invoke-virtual {v0}, Lx/X;->b()Lz/s;

    move-result-object v1

    const/4 v2, 0x0

    iget-object v3, p0, LJ/a;->b:Ljava/lang/String;

    if-nez v1, :cond_2

    move v1, v2

    goto :goto_1

    :cond_2
    invoke-virtual {v0}, Lx/X;->d()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    :goto_1
    if-eqz v1, :cond_5

    iget-object v1, v0, Lx/y;->t:Ly/o;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, LE3/h;->a()V

    const/4 v4, 0x1

    iput-boolean v4, v1, Ly/o;->N:Z

    iget-object v1, v1, Ly/o;->L:Ly/l;

    if-eqz v1, :cond_4

    invoke-static {}, LE3/h;->a()V

    iget-object v5, v1, Ly/l;->d:LI1/l;

    iget-object v5, v5, LI1/l;->J:LI1/k;

    invoke-virtual {v5}, LI1/h;->isDone()Z

    move-result v5

    if-eqz v5, :cond_3

    goto :goto_2

    :cond_3
    new-instance v5, Lx/z;

    const-string v6, "The request is aborted silently and retried."

    const/4 v7, 0x0

    invoke-direct {v5, v6, v7}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-static {}, LE3/h;->a()V

    iput-boolean v4, v1, Ly/l;->g:Z

    iget-object v6, v1, Ly/l;->h:LC/b;

    invoke-static {v6}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v6, v4}, LC/b;->cancel(Z)Z

    iget-object v6, v1, Ly/l;->e:LI1/i;

    invoke-virtual {v6, v5}, LI1/i;->b(Ljava/lang/Throwable;)Z

    iget-object v5, v1, Ly/l;->f:LI1/i;

    invoke-virtual {v5, v7}, LI1/i;->a(Ljava/lang/Object;)Z

    iget-object v5, v1, Ly/l;->a:Ly/f;

    iget-object v1, v1, Ly/l;->b:Ly/o;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, LE3/h;->a()V

    const-string v6, "TakePictureManager"

    const-string v7, "Add a new request for retrying."

    invoke-static {v6, v7}, LP3/c5;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v6, v1, Ly/o;->I:Ljava/util/ArrayDeque;

    invoke-virtual {v6, v5}, Ljava/util/ArrayDeque;->addFirst(Ljava/lang/Object;)V

    invoke-virtual {v1}, Ly/o;->b()V

    :cond_4
    :goto_2
    invoke-virtual {v0, v4}, Lx/y;->y(Z)V

    iget-object v1, p0, LJ/a;->e:Lz/g0;

    check-cast v1, Lz/E;

    iget-object v4, p0, LJ/a;->c:Lz/f;

    invoke-virtual {v0, v3, v1, v4}, Lx/y;->z(Ljava/lang/String;Lz/E;Lz/f;)Lz/W;

    move-result-object v1

    iput-object v1, v0, Lx/y;->r:Lz/W;

    invoke-virtual {v1}, Lz/W;->b()Lz/Z;

    move-result-object v1

    invoke-virtual {v0, v1}, Lx/X;->x(Lz/Z;)V

    invoke-virtual {v0}, Lx/X;->l()V

    iget-object v0, v0, Lx/y;->t:Ly/o;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, LE3/h;->a()V

    iput-boolean v2, v0, Ly/o;->N:Z

    invoke-virtual {v0}, Ly/o;->b()V

    goto :goto_3

    :cond_5
    invoke-virtual {v0, v2}, Lx/y;->y(Z)V

    :goto_3
    return-void

    :pswitch_1
    iget-object v0, p0, LJ/a;->d:Lx/X;

    check-cast v0, LJ/b;

    invoke-virtual {v0}, LJ/b;->y()V

    invoke-virtual {v0}, Lx/X;->b()Lz/s;

    move-result-object v1

    iget-object v2, p0, LJ/a;->b:Ljava/lang/String;

    if-nez v1, :cond_6

    const/4 v1, 0x0

    goto :goto_4

    :cond_6
    invoke-virtual {v0}, Lx/X;->d()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    :goto_4
    if-eqz v1, :cond_7

    iget-object v1, p0, LJ/a;->e:Lz/g0;

    iget-object v3, p0, LJ/a;->c:Lz/f;

    invoke-virtual {v0, v2, v1, v3}, LJ/b;->z(Ljava/lang/String;Lz/g0;Lz/f;)Lz/Z;

    move-result-object v1

    invoke-virtual {v0, v1}, Lx/X;->x(Lz/Z;)V

    invoke-virtual {v0}, Lx/X;->l()V

    iget-object v0, v0, LJ/b;->n:LJ/f;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, LE3/h;->a()V

    iget-object v1, v0, LJ/f;->I:Ljava/util/HashSet;

    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lx/X;

    invoke-virtual {v0, v2}, LJ/f;->c(Lx/X;)V

    goto :goto_5

    :cond_7
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
