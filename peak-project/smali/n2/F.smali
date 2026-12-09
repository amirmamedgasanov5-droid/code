.class public final Ln2/F;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lk/t;

.field public final b:LI0/a;

.field public final c:Ln2/n;

.field public d:Z

.field public e:I


# direct methods
.method public constructor <init>(Lk/t;LI0/a;Ljava/lang/ClassLoader;Ln2/u;Ln2/E;)V
    .locals 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 8
    iput-boolean v0, p0, Ln2/F;->d:Z

    const/4 v0, -0x1

    .line 9
    iput v0, p0, Ln2/F;->e:I

    .line 10
    iput-object p1, p0, Ln2/F;->a:Lk/t;

    .line 11
    iput-object p2, p0, Ln2/F;->b:LI0/a;

    .line 12
    iget-object p1, p5, Ln2/E;->I:Ljava/lang/String;

    invoke-virtual {p4, p1}, Ln2/u;->a(Ljava/lang/String;)Ln2/n;

    move-result-object p1

    .line 13
    iget-object p2, p5, Ln2/E;->R:Landroid/os/Bundle;

    if-eqz p2, :cond_0

    .line 14
    invoke-virtual {p2, p3}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    .line 15
    :cond_0
    iget-object p3, p1, Ln2/n;->Z:Ln2/z;

    if-eqz p3, :cond_2

    .line 16
    iget-boolean p4, p3, Ln2/z;->E:Z

    if-nez p4, :cond_1

    iget-boolean p3, p3, Ln2/z;->F:Z

    if-nez p3, :cond_1

    goto :goto_0

    .line 17
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Fragment already added and state has been saved"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 18
    :cond_2
    :goto_0
    iput-object p2, p1, Ln2/n;->N:Landroid/os/Bundle;

    .line 19
    iget-object p2, p5, Ln2/E;->J:Ljava/lang/String;

    iput-object p2, p1, Ln2/n;->M:Ljava/lang/String;

    .line 20
    iget-boolean p2, p5, Ln2/E;->K:Z

    iput-boolean p2, p1, Ln2/n;->U:Z

    const/4 p2, 0x1

    .line 21
    iput-boolean p2, p1, Ln2/n;->W:Z

    .line 22
    iget p2, p5, Ln2/E;->L:I

    iput p2, p1, Ln2/n;->d0:I

    .line 23
    iget p2, p5, Ln2/E;->M:I

    iput p2, p1, Ln2/n;->e0:I

    .line 24
    iget-object p2, p5, Ln2/E;->N:Ljava/lang/String;

    iput-object p2, p1, Ln2/n;->f0:Ljava/lang/String;

    .line 25
    iget-boolean p2, p5, Ln2/E;->O:Z

    iput-boolean p2, p1, Ln2/n;->i0:Z

    .line 26
    iget-boolean p2, p5, Ln2/E;->P:Z

    iput-boolean p2, p1, Ln2/n;->T:Z

    .line 27
    iget-boolean p2, p5, Ln2/E;->Q:Z

    iput-boolean p2, p1, Ln2/n;->h0:Z

    .line 28
    iget-boolean p2, p5, Ln2/E;->S:Z

    iput-boolean p2, p1, Ln2/n;->g0:Z

    .line 29
    invoke-static {}, Landroidx/lifecycle/p;->values()[Landroidx/lifecycle/p;

    move-result-object p2

    iget p3, p5, Ln2/E;->T:I

    aget-object p2, p2, p3

    iput-object p2, p1, Ln2/n;->s0:Landroidx/lifecycle/p;

    .line 30
    iget-object p2, p5, Ln2/E;->U:Landroid/os/Bundle;

    if-eqz p2, :cond_3

    .line 31
    iput-object p2, p1, Ln2/n;->J:Landroid/os/Bundle;

    goto :goto_1

    .line 32
    :cond_3
    new-instance p2, Landroid/os/Bundle;

    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    iput-object p2, p1, Ln2/n;->J:Landroid/os/Bundle;

    .line 33
    :goto_1
    iput-object p1, p0, Ln2/F;->c:Ln2/n;

    const/4 p2, 0x2

    .line 34
    const-string p3, "FragmentManager"

    invoke-static {p3, p2}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result p2

    if-eqz p2, :cond_4

    .line 35
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p4, "Instantiated fragment "

    invoke-direct {p2, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    return-void
.end method

.method public constructor <init>(Lk/t;LI0/a;Ln2/n;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Ln2/F;->d:Z

    const/4 v0, -0x1

    .line 3
    iput v0, p0, Ln2/F;->e:I

    .line 4
    iput-object p1, p0, Ln2/F;->a:Lk/t;

    .line 5
    iput-object p2, p0, Ln2/F;->b:LI0/a;

    .line 6
    iput-object p3, p0, Ln2/F;->c:Ln2/n;

    return-void
.end method

.method public constructor <init>(Lk/t;LI0/a;Ln2/n;Ln2/E;)V
    .locals 2

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 37
    iput-boolean v0, p0, Ln2/F;->d:Z

    const/4 v1, -0x1

    .line 38
    iput v1, p0, Ln2/F;->e:I

    .line 39
    iput-object p1, p0, Ln2/F;->a:Lk/t;

    .line 40
    iput-object p2, p0, Ln2/F;->b:LI0/a;

    .line 41
    iput-object p3, p0, Ln2/F;->c:Ln2/n;

    const/4 p1, 0x0

    .line 42
    iput-object p1, p3, Ln2/n;->K:Landroid/util/SparseArray;

    .line 43
    iput-object p1, p3, Ln2/n;->L:Landroid/os/Bundle;

    .line 44
    iput v0, p3, Ln2/n;->Y:I

    .line 45
    iput-boolean v0, p3, Ln2/n;->V:Z

    .line 46
    iput-boolean v0, p3, Ln2/n;->S:Z

    .line 47
    iget-object p2, p3, Ln2/n;->O:Ln2/n;

    if-eqz p2, :cond_0

    iget-object p2, p2, Ln2/n;->M:Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object p2, p1

    :goto_0
    iput-object p2, p3, Ln2/n;->P:Ljava/lang/String;

    .line 48
    iput-object p1, p3, Ln2/n;->O:Ln2/n;

    .line 49
    iget-object p1, p4, Ln2/E;->U:Landroid/os/Bundle;

    if-eqz p1, :cond_1

    .line 50
    iput-object p1, p3, Ln2/n;->J:Landroid/os/Bundle;

    goto :goto_1

    .line 51
    :cond_1
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    iput-object p1, p3, Ln2/n;->J:Landroid/os/Bundle;

    :goto_1
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 5

    const-string v0, "FragmentManager"

    const/4 v1, 0x3

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v2

    iget-object v3, p0, Ln2/F;->c:Ln2/n;

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "moveto ACTIVITY_CREATED: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v2, v3, Ln2/n;->J:Landroid/os/Bundle;

    iget-object v2, v3, Ln2/n;->b0:Ln2/z;

    invoke-virtual {v2}, Ln2/z;->L()V

    iput v1, v3, Ln2/n;->I:I

    const/4 v2, 0x0

    iput-boolean v2, v3, Ln2/n;->k0:Z

    invoke-virtual {v3}, Ln2/n;->u()V

    iget-boolean v4, v3, Ln2/n;->k0:Z

    if-eqz v4, :cond_2

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "moveto RESTORE_VIEW_STATE: "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    const/4 v0, 0x0

    iput-object v0, v3, Ln2/n;->J:Landroid/os/Bundle;

    iget-object v0, v3, Ln2/n;->b0:Ln2/z;

    iput-boolean v2, v0, Ln2/z;->E:Z

    iput-boolean v2, v0, Ln2/z;->F:Z

    iget-object v1, v0, Ln2/z;->L:Ln2/C;

    iput-boolean v2, v1, Ln2/C;->g:Z

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Ln2/z;->t(I)V

    iget-object v0, p0, Ln2/F;->a:Lk/t;

    invoke-virtual {v0, v2}, Lk/t;->z(Z)V

    return-void

    :cond_2
    new-instance v0, Ln2/K;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Fragment "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " did not call through to super.onActivityCreated()"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/util/AndroidRuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final b()V
    .locals 8

    const/4 v0, 0x3

    const-string v1, "FragmentManager"

    invoke-static {v1, v0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    iget-object v2, p0, Ln2/F;->c:Ln2/n;

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "moveto ATTACHED: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, v2, Ln2/n;->O:Ln2/n;

    const/4 v1, 0x0

    const-string v3, " that does not belong to this FragmentManager!"

    const-string v4, " declared target fragment "

    iget-object v5, p0, Ln2/F;->b:LI0/a;

    const-string v6, "Fragment "

    if-eqz v0, :cond_2

    iget-object v0, v0, Ln2/n;->M:Ljava/lang/String;

    iget-object v5, v5, LI0/a;->J:Ljava/lang/Object;

    check-cast v5, Ljava/util/HashMap;

    invoke-virtual {v5, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ln2/F;

    if-eqz v0, :cond_1

    iget-object v3, v2, Ln2/n;->O:Ln2/n;

    iget-object v3, v3, Ln2/n;->M:Ljava/lang/String;

    iput-object v3, v2, Ln2/n;->P:Ljava/lang/String;

    iput-object v1, v2, Ln2/n;->O:Ln2/n;

    move-object v1, v0

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v2, Ln2/n;->O:Ln2/n;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object v0, v2, Ln2/n;->P:Ljava/lang/String;

    if-eqz v0, :cond_4

    iget-object v1, v5, LI0/a;->J:Ljava/lang/Object;

    check-cast v1, Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ln2/F;

    if-eqz v1, :cond_3

    goto :goto_0

    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v2, Ln2/n;->P:Ljava/lang/String;

    invoke-static {v1, v2, v3}, LA/f;->o(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4
    :goto_0
    if-eqz v1, :cond_5

    invoke-virtual {v1}, Ln2/F;->j()V

    :cond_5
    iget-object v0, v2, Ln2/n;->Z:Ln2/z;

    iget-object v1, v0, Ln2/z;->t:Ln2/p;

    iput-object v1, v2, Ln2/n;->a0:Ln2/p;

    iget-object v0, v0, Ln2/z;->v:Ln2/n;

    iput-object v0, v2, Ln2/n;->c0:Ln2/n;

    iget-object v0, p0, Ln2/F;->a:Lk/t;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lk/t;->F(Z)V

    iget-object v3, v2, Ln2/n;->x0:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ln2/k;

    iget-object v5, v5, Ln2/k;->a:Ln2/n;

    iget-object v7, v5, Ln2/n;->w0:Lo0/p;

    iget-object v7, v7, Lo0/p;->J:Ljava/lang/Object;

    check-cast v7, LC2/b;

    invoke-virtual {v7}, LC2/b;->a()V

    invoke-static {v5}, Landroidx/lifecycle/Q;->d(LA2/f;)V

    goto :goto_1

    :cond_6
    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    iget-object v3, v2, Ln2/n;->b0:Ln2/z;

    iget-object v4, v2, Ln2/n;->a0:Ln2/p;

    invoke-virtual {v2}, Ln2/n;->j()LP3/Y;

    move-result-object v5

    invoke-virtual {v3, v4, v5, v2}, Ln2/z;->b(Ln2/p;LP3/Y;Ln2/n;)V

    iput v1, v2, Ln2/n;->I:I

    iput-boolean v1, v2, Ln2/n;->k0:Z

    iget-object v3, v2, Ln2/n;->a0:Ln2/p;

    iget-object v3, v3, Ln2/p;->J:Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;

    invoke-virtual {v2, v3}, Ln2/n;->w(Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;)V

    iget-boolean v3, v2, Ln2/n;->k0:Z

    if-eqz v3, :cond_8

    iget-object v3, v2, Ln2/n;->Z:Ln2/z;

    iget-object v3, v3, Ln2/z;->m:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ln2/D;

    invoke-interface {v4}, Ln2/D;->a()V

    goto :goto_2

    :cond_7
    iget-object v2, v2, Ln2/n;->b0:Ln2/z;

    iput-boolean v1, v2, Ln2/z;->E:Z

    iput-boolean v1, v2, Ln2/z;->F:Z

    iget-object v3, v2, Ln2/z;->L:Ln2/C;

    iput-boolean v1, v3, Ln2/C;->g:Z

    invoke-virtual {v2, v1}, Ln2/z;->t(I)V

    invoke-virtual {v0, v1}, Lk/t;->A(Z)V

    return-void

    :cond_8
    new-instance v0, Ln2/K;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " did not call through to super.onAttach()"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/util/AndroidRuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final c()I
    .locals 11

    iget-object v0, p0, Ln2/F;->c:Ln2/n;

    iget-object v1, v0, Ln2/n;->Z:Ln2/z;

    if-nez v1, :cond_0

    iget v0, v0, Ln2/n;->I:I

    return v0

    :cond_0
    iget v1, p0, Ln2/F;->e:I

    iget-object v2, v0, Ln2/n;->s0:Landroidx/lifecycle/p;

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    const/4 v3, 0x5

    const/4 v4, -0x1

    const/4 v5, 0x4

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eq v2, v7, :cond_3

    if-eq v2, v6, :cond_2

    const/4 v8, 0x3

    if-eq v2, v8, :cond_1

    if-eq v2, v5, :cond_4

    invoke-static {v1, v4}, Ljava/lang/Math;->min(II)I

    move-result v1

    goto :goto_0

    :cond_1
    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    goto :goto_0

    :cond_2
    invoke-static {v1, v7}, Ljava/lang/Math;->min(II)I

    move-result v1

    goto :goto_0

    :cond_3
    const/4 v2, 0x0

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    :cond_4
    :goto_0
    iget-boolean v2, v0, Ln2/n;->U:Z

    if-eqz v2, :cond_7

    iget-boolean v2, v0, Ln2/n;->V:Z

    if-eqz v2, :cond_5

    iget v1, p0, Ln2/F;->e:I

    invoke-static {v1, v6}, Ljava/lang/Math;->max(II)I

    move-result v1

    goto :goto_1

    :cond_5
    iget v2, p0, Ln2/F;->e:I

    if-ge v2, v5, :cond_6

    iget v2, v0, Ln2/n;->I:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    goto :goto_1

    :cond_6
    invoke-static {v1, v7}, Ljava/lang/Math;->min(II)I

    move-result v1

    :cond_7
    :goto_1
    iget-boolean v2, v0, Ln2/n;->S:Z

    if-nez v2, :cond_8

    invoke-static {v1, v7}, Ljava/lang/Math;->min(II)I

    move-result v1

    :cond_8
    iget-object v2, v0, Ln2/n;->l0:Landroid/view/ViewGroup;

    if-eqz v2, :cond_b

    invoke-virtual {v0}, Ln2/n;->o()Ln2/z;

    move-result-object v8

    invoke-virtual {v8}, Ln2/z;->E()Lg4/a;

    move-result-object v8

    invoke-static {v2, v8}, Ln2/f;->d(Landroid/view/ViewGroup;Lg4/a;)Ln2/f;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v8, v2, Ln2/f;->b:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const/4 v10, 0x0

    if-nez v9, :cond_a

    iget-object v2, v2, Ln2/f;->c:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-nez v8, :cond_9

    goto :goto_2

    :cond_9
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ln2/J;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    throw v10

    :cond_a
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ln2/J;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    throw v10

    :cond_b
    :goto_2
    iget-boolean v2, v0, Ln2/n;->T:Z

    if-eqz v2, :cond_d

    invoke-virtual {v0}, Ln2/n;->t()Z

    move-result v2

    if-eqz v2, :cond_c

    invoke-static {v1, v7}, Ljava/lang/Math;->min(II)I

    move-result v1

    goto :goto_3

    :cond_c
    invoke-static {v1, v4}, Ljava/lang/Math;->min(II)I

    move-result v1

    :cond_d
    :goto_3
    iget-boolean v2, v0, Ln2/n;->m0:Z

    if-eqz v2, :cond_e

    iget v2, v0, Ln2/n;->I:I

    if-ge v2, v3, :cond_e

    invoke-static {v1, v5}, Ljava/lang/Math;->min(II)I

    move-result v1

    :cond_e
    const-string v2, "FragmentManager"

    invoke-static {v2, v6}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v3

    if-eqz v3, :cond_f

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "computeExpectedState() of "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " for "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_f
    return v1
.end method

.method public final d()V
    .locals 8

    const/4 v0, 0x3

    const-string v1, "FragmentManager"

    invoke-static {v1, v0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    iget-object v2, p0, Ln2/F;->c:Ln2/n;

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "moveto CREATED: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-boolean v0, v2, Ln2/n;->q0:Z

    const/4 v1, 0x0

    const/4 v3, 0x1

    if-nez v0, :cond_2

    iget-object v0, p0, Ln2/F;->a:Lk/t;

    invoke-virtual {v0, v1}, Lk/t;->G(Z)V

    iget-object v4, v2, Ln2/n;->J:Landroid/os/Bundle;

    iget-object v5, v2, Ln2/n;->b0:Ln2/z;

    invoke-virtual {v5}, Ln2/z;->L()V

    iput v3, v2, Ln2/n;->I:I

    iput-boolean v1, v2, Ln2/n;->k0:Z

    iget-object v5, v2, Ln2/n;->t0:Landroidx/lifecycle/w;

    new-instance v6, LA2/b;

    const/4 v7, 0x2

    invoke-direct {v6, v2, v7}, LA2/b;-><init>(LA2/f;I)V

    invoke-virtual {v5, v6}, Landroidx/lifecycle/w;->a(Landroidx/lifecycle/t;)V

    iget-object v5, v2, Ln2/n;->w0:Lo0/p;

    invoke-virtual {v5, v4}, Lo0/p;->s(Landroid/os/Bundle;)V

    invoke-virtual {v2, v4}, Ln2/n;->x(Landroid/os/Bundle;)V

    iput-boolean v3, v2, Ln2/n;->q0:Z

    iget-boolean v3, v2, Ln2/n;->k0:Z

    if-eqz v3, :cond_1

    iget-object v2, v2, Ln2/n;->t0:Landroidx/lifecycle/w;

    sget-object v3, Landroidx/lifecycle/o;->ON_CREATE:Landroidx/lifecycle/o;

    invoke-virtual {v2, v3}, Landroidx/lifecycle/w;->d(Landroidx/lifecycle/o;)V

    invoke-virtual {v0, v1}, Lk/t;->B(Z)V

    goto :goto_0

    :cond_1
    new-instance v0, Ln2/K;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Fragment "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " did not call through to super.onCreate()"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/util/AndroidRuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object v0, v2, Ln2/n;->J:Landroid/os/Bundle;

    if-eqz v0, :cond_3

    const-string v4, "android:support:fragments"

    invoke-virtual {v0, v4}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v4, v2, Ln2/n;->b0:Ln2/z;

    invoke-virtual {v4, v0}, Ln2/z;->Q(Landroid/os/Parcelable;)V

    iget-object v0, v2, Ln2/n;->b0:Ln2/z;

    iput-boolean v1, v0, Ln2/z;->E:Z

    iput-boolean v1, v0, Ln2/z;->F:Z

    iget-object v4, v0, Ln2/z;->L:Ln2/C;

    iput-boolean v1, v4, Ln2/C;->g:Z

    invoke-virtual {v0, v3}, Ln2/z;->t(I)V

    :cond_3
    iput v3, v2, Ln2/n;->I:I

    :goto_0
    return-void
.end method

.method public final e()V
    .locals 6

    iget-object v0, p0, Ln2/F;->c:Ln2/n;

    iget-boolean v1, v0, Ln2/n;->U:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x3

    const-string v2, "FragmentManager"

    invoke-static {v2, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "moveto CREATE_VIEW: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    iget-object v1, v0, Ln2/n;->J:Landroid/os/Bundle;

    invoke-virtual {v0, v1}, Ln2/n;->B(Landroid/os/Bundle;)Landroid/view/LayoutInflater;

    move-result-object v1

    iget-object v2, v0, Ln2/n;->l0:Landroid/view/ViewGroup;

    if-eqz v2, :cond_2

    goto/16 :goto_1

    :cond_2
    iget v2, v0, Ln2/n;->e0:I

    if-eqz v2, :cond_6

    const/4 v3, -0x1

    if-eq v2, v3, :cond_5

    iget-object v3, v0, Ln2/n;->Z:Ln2/z;

    iget-object v3, v3, Ln2/z;->u:LP3/Y;

    invoke-virtual {v3, v2}, LP3/Y;->e(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    if-nez v2, :cond_4

    iget-boolean v3, v0, Ln2/n;->W:Z

    if-eqz v3, :cond_3

    goto/16 :goto_1

    :cond_3
    :try_start_0
    invoke-virtual {v0}, Ln2/n;->H()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget v2, v0, Ln2/n;->e0:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v1, "unknown"

    :goto_0
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "No view found for id 0x"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, v0, Ln2/n;->e0:I

    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ") for fragment "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_4
    instance-of v3, v2, Ln2/q;

    if-nez v3, :cond_7

    sget-object v3, Lo2/d;->a:Lo2/c;

    new-instance v3, Lo2/a;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Attempting to add fragment "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " to container "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " which is not a FragmentContainerView"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v0, v4}, Lo2/a;-><init>(Ln2/n;Ljava/lang/String;)V

    invoke-static {v3}, Lo2/d;->b(Lo2/a;)V

    invoke-static {v0}, Lo2/d;->a(Ln2/n;)Lo2/c;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_1

    :cond_5
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Cannot create fragment "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " for a container view with no id"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_6
    const/4 v2, 0x0

    :cond_7
    :goto_1
    iput-object v2, v0, Ln2/n;->l0:Landroid/view/ViewGroup;

    iget-object v3, v0, Ln2/n;->J:Landroid/os/Bundle;

    invoke-virtual {v0, v1, v2, v3}, Ln2/n;->G(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)V

    const/4 v1, 0x2

    iput v1, v0, Ln2/n;->I:I

    return-void
.end method

.method public final f()V
    .locals 8

    const/4 v0, 0x3

    const-string v1, "FragmentManager"

    invoke-static {v1, v0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    iget-object v2, p0, Ln2/F;->c:Ln2/n;

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "movefrom CREATED: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-boolean v0, v2, Ln2/n;->T:Z

    const/4 v1, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v2}, Ln2/n;->t()Z

    move-result v0

    if-nez v0, :cond_1

    move v0, v1

    goto :goto_0

    :cond_1
    move v0, v3

    :goto_0
    iget-object v4, p0, Ln2/F;->b:LI0/a;

    if-eqz v0, :cond_2

    iget-object v5, v2, Ln2/n;->M:Ljava/lang/String;

    iget-object v6, v4, LI0/a;->K:Ljava/lang/Object;

    check-cast v6, Ljava/util/HashMap;

    invoke-virtual {v6, v5}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ln2/E;

    :cond_2
    if-nez v0, :cond_7

    iget-object v5, v4, LI0/a;->L:Ljava/lang/Object;

    check-cast v5, Ln2/C;

    iget-object v6, v5, Ln2/C;->b:Ljava/util/HashMap;

    iget-object v7, v2, Ln2/n;->M:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_4

    :cond_3
    move v5, v1

    goto :goto_1

    :cond_4
    iget-boolean v6, v5, Ln2/C;->e:Z

    if-eqz v6, :cond_3

    iget-boolean v5, v5, Ln2/C;->f:Z

    :goto_1
    if-eqz v5, :cond_5

    goto :goto_2

    :cond_5
    iget-object v0, v2, Ln2/n;->P:Ljava/lang/String;

    if-eqz v0, :cond_6

    invoke-virtual {v4, v0}, LI0/a;->i(Ljava/lang/String;)Ln2/n;

    move-result-object v0

    if-eqz v0, :cond_6

    iget-boolean v1, v0, Ln2/n;->i0:Z

    if-eqz v1, :cond_6

    iput-object v0, v2, Ln2/n;->O:Ln2/n;

    :cond_6
    iput v3, v2, Ln2/n;->I:I

    goto/16 :goto_6

    :cond_7
    :goto_2
    iget-object v5, v2, Ln2/n;->a0:Ln2/p;

    if-eqz v5, :cond_8

    iget-object v1, v4, LI0/a;->L:Ljava/lang/Object;

    check-cast v1, Ln2/C;

    iget-boolean v1, v1, Ln2/C;->f:Z

    goto :goto_3

    :cond_8
    iget-object v5, v5, Ln2/p;->J:Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;

    if-eqz v5, :cond_9

    invoke-virtual {v5}, Landroid/app/Activity;->isChangingConfigurations()Z

    move-result v5

    xor-int/2addr v1, v5

    :cond_9
    :goto_3
    if-eqz v0, :cond_a

    goto :goto_4

    :cond_a
    if-eqz v1, :cond_b

    :goto_4
    iget-object v0, v4, LI0/a;->L:Ljava/lang/Object;

    check-cast v0, Ln2/C;

    invoke-virtual {v0, v2}, Ln2/C;->d(Ln2/n;)V

    :cond_b
    iget-object v0, v2, Ln2/n;->b0:Ln2/z;

    invoke-virtual {v0}, Ln2/z;->k()V

    iget-object v0, v2, Ln2/n;->t0:Landroidx/lifecycle/w;

    sget-object v1, Landroidx/lifecycle/o;->ON_DESTROY:Landroidx/lifecycle/o;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/w;->d(Landroidx/lifecycle/o;)V

    iput v3, v2, Ln2/n;->I:I

    iput-boolean v3, v2, Ln2/n;->k0:Z

    iput-boolean v3, v2, Ln2/n;->q0:Z

    invoke-virtual {v2}, Ln2/n;->y()V

    iget-boolean v0, v2, Ln2/n;->k0:Z

    if-eqz v0, :cond_f

    iget-object v0, p0, Ln2/F;->a:Lk/t;

    invoke-virtual {v0, v3}, Lk/t;->C(Z)V

    invoke-virtual {v4}, LI0/a;->k()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_c
    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ln2/F;

    if-eqz v1, :cond_c

    iget-object v3, v2, Ln2/n;->M:Ljava/lang/String;

    iget-object v1, v1, Ln2/F;->c:Ln2/n;

    iget-object v5, v1, Ln2/n;->P:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    iput-object v2, v1, Ln2/n;->O:Ln2/n;

    const/4 v3, 0x0

    iput-object v3, v1, Ln2/n;->P:Ljava/lang/String;

    goto :goto_5

    :cond_d
    iget-object v0, v2, Ln2/n;->P:Ljava/lang/String;

    if-eqz v0, :cond_e

    invoke-virtual {v4, v0}, LI0/a;->i(Ljava/lang/String;)Ln2/n;

    move-result-object v0

    iput-object v0, v2, Ln2/n;->O:Ln2/n;

    :cond_e
    invoke-virtual {v4, p0}, LI0/a;->s(Ln2/F;)V

    :goto_6
    return-void

    :cond_f
    new-instance v0, Ln2/K;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Fragment "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " did not call through to super.onDestroy()"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/util/AndroidRuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final g()V
    .locals 6

    const/4 v0, 0x3

    const-string v1, "FragmentManager"

    invoke-static {v1, v0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    iget-object v2, p0, Ln2/F;->c:Ln2/n;

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "movefrom CREATE_VIEW: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, v2, Ln2/n;->l0:Landroid/view/ViewGroup;

    iget-object v0, v2, Ln2/n;->b0:Ln2/z;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ln2/z;->t(I)V

    iput v1, v2, Ln2/n;->I:I

    const/4 v0, 0x0

    iput-boolean v0, v2, Ln2/n;->k0:Z

    invoke-virtual {v2}, Ln2/n;->z()V

    iget-boolean v1, v2, Ln2/n;->k0:Z

    if-eqz v1, :cond_2

    invoke-interface {v2}, Landroidx/lifecycle/d0;->f()Landroidx/lifecycle/c0;

    move-result-object v1

    new-instance v3, Landroidx/lifecycle/b0;

    sget-object v4, Lv2/b;->d:Ln2/B;

    invoke-direct {v3, v1, v4}, Landroidx/lifecycle/b0;-><init>(Landroidx/lifecycle/c0;Landroidx/lifecycle/Y;)V

    const-class v1, Lv2/b;

    invoke-static {v1}, Lkotlin/jvm/internal/v;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroidx/lifecycle/b0;->a(Lkotlin/jvm/internal/e;)Landroidx/lifecycle/W;

    move-result-object v1

    check-cast v1, Lv2/b;

    iget-object v1, v1, Lv2/b;->b:LO/W;

    invoke-virtual {v1}, LO/W;->f()I

    move-result v3

    move v4, v0

    :goto_0
    if-ge v4, v3, :cond_1

    invoke-virtual {v1, v4}, LO/W;->g(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lv2/a;

    invoke-virtual {v5}, Lv2/a;->l()V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    iput-boolean v0, v2, Ln2/n;->X:Z

    iget-object v1, p0, Ln2/F;->a:Lk/t;

    invoke-virtual {v1, v0}, Lk/t;->L(Z)V

    const/4 v1, 0x0

    iput-object v1, v2, Ln2/n;->l0:Landroid/view/ViewGroup;

    iget-object v3, v2, Ln2/n;->u0:Landroidx/lifecycle/E;

    invoke-virtual {v3, v1}, Landroidx/lifecycle/E;->j(Ljava/lang/Object;)V

    iput-boolean v0, v2, Ln2/n;->V:Z

    return-void

    :cond_2
    new-instance v0, Ln2/K;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Fragment "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " did not call through to super.onDestroyView()"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/util/AndroidRuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final h()V
    .locals 7

    const-string v0, "FragmentManager"

    const/4 v1, 0x3

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v2

    iget-object v3, p0, Ln2/F;->c:Ln2/n;

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "movefrom ATTACHED: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 v2, -0x1

    iput v2, v3, Ln2/n;->I:I

    const/4 v4, 0x0

    iput-boolean v4, v3, Ln2/n;->k0:Z

    invoke-virtual {v3}, Ln2/n;->A()V

    iget-boolean v5, v3, Ln2/n;->k0:Z

    if-eqz v5, :cond_7

    iget-object v5, v3, Ln2/n;->b0:Ln2/z;

    iget-boolean v6, v5, Ln2/z;->G:Z

    if-nez v6, :cond_1

    invoke-virtual {v5}, Ln2/z;->k()V

    new-instance v5, Ln2/z;

    invoke-direct {v5}, Ln2/z;-><init>()V

    iput-object v5, v3, Ln2/n;->b0:Ln2/z;

    :cond_1
    iget-object v5, p0, Ln2/F;->a:Lk/t;

    invoke-virtual {v5, v4}, Lk/t;->D(Z)V

    iput v2, v3, Ln2/n;->I:I

    const/4 v2, 0x0

    iput-object v2, v3, Ln2/n;->a0:Ln2/p;

    iput-object v2, v3, Ln2/n;->c0:Ln2/n;

    iput-object v2, v3, Ln2/n;->Z:Ln2/z;

    iget-boolean v2, v3, Ln2/n;->T:Z

    if-eqz v2, :cond_2

    invoke-virtual {v3}, Ln2/n;->t()Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_1

    :cond_2
    iget-object v2, p0, Ln2/F;->b:LI0/a;

    iget-object v2, v2, LI0/a;->L:Ljava/lang/Object;

    check-cast v2, Ln2/C;

    iget-object v4, v2, Ln2/C;->b:Ljava/util/HashMap;

    iget-object v5, v3, Ln2/n;->M:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x1

    if-nez v4, :cond_3

    goto :goto_0

    :cond_3
    iget-boolean v4, v2, Ln2/C;->e:Z

    if-eqz v4, :cond_4

    iget-boolean v5, v2, Ln2/C;->f:Z

    :cond_4
    :goto_0
    if-eqz v5, :cond_6

    :goto_1
    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_5

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "initState called for fragment: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    invoke-virtual {v3}, Ln2/n;->q()V

    :cond_6
    return-void

    :cond_7
    new-instance v0, Ln2/K;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Fragment "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " did not call through to super.onDetach()"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/util/AndroidRuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final i()V
    .locals 4

    iget-object v0, p0, Ln2/F;->c:Ln2/n;

    iget-boolean v1, v0, Ln2/n;->U:Z

    if-eqz v1, :cond_1

    iget-boolean v1, v0, Ln2/n;->V:Z

    if-eqz v1, :cond_1

    iget-boolean v1, v0, Ln2/n;->X:Z

    if-nez v1, :cond_1

    const/4 v1, 0x3

    const-string v2, "FragmentManager"

    invoke-static {v2, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "moveto CREATE_VIEW: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v1, v0, Ln2/n;->J:Landroid/os/Bundle;

    invoke-virtual {v0, v1}, Ln2/n;->B(Landroid/os/Bundle;)Landroid/view/LayoutInflater;

    move-result-object v1

    const/4 v2, 0x0

    iget-object v3, v0, Ln2/n;->J:Landroid/os/Bundle;

    invoke-virtual {v0, v1, v2, v3}, Ln2/n;->G(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)V

    :cond_1
    return-void
.end method

.method public final j()V
    .locals 10

    iget-object v0, p0, Ln2/F;->b:LI0/a;

    iget-boolean v1, p0, Ln2/F;->d:Z

    const/4 v2, 0x2

    const-string v3, "FragmentManager"

    iget-object v4, p0, Ln2/F;->c:Ln2/n;

    if-eqz v1, :cond_1

    invoke-static {v3, v2}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Ignoring re-entrant call to moveToExpectedState() for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    :cond_1
    const/4 v1, 0x1

    const/4 v5, 0x0

    :try_start_0
    iput-boolean v1, p0, Ln2/F;->d:Z

    move v6, v5

    :goto_0
    invoke-virtual {p0}, Ln2/F;->c()I

    move-result v7

    iget v8, v4, Ln2/n;->I:I

    const/4 v9, 0x3

    if-eq v7, v8, :cond_4

    if-le v7, v8, :cond_2

    add-int/lit8 v8, v8, 0x1

    packed-switch v8, :pswitch_data_0

    goto/16 :goto_1

    :pswitch_0
    invoke-virtual {p0}, Ln2/F;->m()V

    goto/16 :goto_1

    :catchall_0
    move-exception v0

    goto/16 :goto_2

    :pswitch_1
    const/4 v6, 0x6

    iput v6, v4, Ln2/n;->I:I

    goto :goto_1

    :pswitch_2
    invoke-virtual {p0}, Ln2/F;->n()V

    goto :goto_1

    :pswitch_3
    const/4 v6, 0x4

    iput v6, v4, Ln2/n;->I:I

    goto :goto_1

    :pswitch_4
    invoke-virtual {p0}, Ln2/F;->a()V

    goto :goto_1

    :pswitch_5
    invoke-virtual {p0}, Ln2/F;->i()V

    invoke-virtual {p0}, Ln2/F;->e()V

    goto :goto_1

    :pswitch_6
    invoke-virtual {p0}, Ln2/F;->d()V

    goto :goto_1

    :pswitch_7
    invoke-virtual {p0}, Ln2/F;->b()V

    goto :goto_1

    :cond_2
    add-int/lit8 v8, v8, -0x1

    packed-switch v8, :pswitch_data_1

    goto :goto_1

    :pswitch_8
    invoke-virtual {p0}, Ln2/F;->k()V

    goto :goto_1

    :pswitch_9
    const/4 v6, 0x5

    iput v6, v4, Ln2/n;->I:I

    goto :goto_1

    :pswitch_a
    invoke-virtual {p0}, Ln2/F;->o()V

    goto :goto_1

    :pswitch_b
    invoke-static {v3, v9}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v6

    if-eqz v6, :cond_3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "movefrom ACTIVITY_CREATED: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    iput v9, v4, Ln2/n;->I:I

    goto :goto_1

    :pswitch_c
    iput-boolean v5, v4, Ln2/n;->V:Z

    iput v2, v4, Ln2/n;->I:I

    goto :goto_1

    :pswitch_d
    invoke-virtual {p0}, Ln2/F;->g()V

    iput v1, v4, Ln2/n;->I:I

    goto :goto_1

    :pswitch_e
    invoke-virtual {p0}, Ln2/F;->f()V

    goto :goto_1

    :pswitch_f
    invoke-virtual {p0}, Ln2/F;->h()V

    :goto_1
    move v6, v1

    goto :goto_0

    :cond_4
    if-nez v6, :cond_7

    const/4 v2, -0x1

    if-ne v8, v2, :cond_7

    iget-boolean v2, v4, Ln2/n;->T:Z

    if-eqz v2, :cond_7

    invoke-virtual {v4}, Ln2/n;->t()Z

    move-result v2

    if-nez v2, :cond_7

    invoke-static {v3, v9}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_5

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Cleaning up state of never attached fragment: "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    iget-object v2, v0, LI0/a;->L:Ljava/lang/Object;

    check-cast v2, Ln2/C;

    invoke-virtual {v2, v4}, Ln2/C;->d(Ln2/n;)V

    invoke-virtual {v0, p0}, LI0/a;->s(Ln2/F;)V

    invoke-static {v3, v9}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "initState called for fragment: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    invoke-virtual {v4}, Ln2/n;->q()V

    :cond_7
    iget-boolean v0, v4, Ln2/n;->p0:Z

    if-eqz v0, :cond_9

    iget-object v0, v4, Ln2/n;->Z:Ln2/z;

    if-eqz v0, :cond_8

    iget-boolean v2, v4, Ln2/n;->S:Z

    if-eqz v2, :cond_8

    invoke-static {v4}, Ln2/z;->G(Ln2/n;)Z

    move-result v2

    if-eqz v2, :cond_8

    iput-boolean v1, v0, Ln2/z;->D:Z

    :cond_8
    iput-boolean v5, v4, Ln2/n;->p0:Z

    iget-object v0, v4, Ln2/n;->b0:Ln2/z;

    invoke-virtual {v0}, Ln2/z;->n()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_9
    iput-boolean v5, p0, Ln2/F;->d:Z

    return-void

    :goto_2
    iput-boolean v5, p0, Ln2/F;->d:Z

    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch -0x1
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
    .end packed-switch
.end method

.method public final k()V
    .locals 4

    const/4 v0, 0x3

    const-string v1, "FragmentManager"

    invoke-static {v1, v0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    iget-object v2, p0, Ln2/F;->c:Ln2/n;

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "movefrom RESUMED: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, v2, Ln2/n;->b0:Ln2/z;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Ln2/z;->t(I)V

    iget-object v0, v2, Ln2/n;->t0:Landroidx/lifecycle/w;

    sget-object v1, Landroidx/lifecycle/o;->ON_PAUSE:Landroidx/lifecycle/o;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/w;->d(Landroidx/lifecycle/o;)V

    const/4 v0, 0x6

    iput v0, v2, Ln2/n;->I:I

    const/4 v0, 0x1

    iput-boolean v0, v2, Ln2/n;->k0:Z

    iget-object v0, p0, Ln2/F;->a:Lk/t;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lk/t;->E(Z)V

    return-void
.end method

.method public final l(Ljava/lang/ClassLoader;)V
    .locals 3

    iget-object v0, p0, Ln2/F;->c:Ln2/n;

    iget-object v1, v0, Ln2/n;->J:Landroid/os/Bundle;

    if-nez v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {v1, p1}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    iget-object p1, v0, Ln2/n;->J:Landroid/os/Bundle;

    const-string v1, "android:view_state"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getSparseParcelableArray(Ljava/lang/String;)Landroid/util/SparseArray;

    move-result-object p1

    iput-object p1, v0, Ln2/n;->K:Landroid/util/SparseArray;

    iget-object p1, v0, Ln2/n;->J:Landroid/os/Bundle;

    const-string v1, "android:view_registry_state"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    iput-object p1, v0, Ln2/n;->L:Landroid/os/Bundle;

    iget-object p1, v0, Ln2/n;->J:Landroid/os/Bundle;

    const-string v1, "android:target_state"

    invoke-virtual {p1, v1}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Ln2/n;->P:Ljava/lang/String;

    if-eqz p1, :cond_1

    iget-object p1, v0, Ln2/n;->J:Landroid/os/Bundle;

    const-string v1, "android:target_req_state"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, v0, Ln2/n;->Q:I

    :cond_1
    iget-object p1, v0, Ln2/n;->J:Landroid/os/Bundle;

    const-string v1, "android:user_visible_hint"

    const/4 v2, 0x1

    invoke-virtual {p1, v1, v2}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, v0, Ln2/n;->n0:Z

    if-nez p1, :cond_2

    iput-boolean v2, v0, Ln2/n;->m0:Z

    :cond_2
    return-void
.end method

.method public final m()V
    .locals 6

    const/4 v0, 0x3

    const-string v1, "FragmentManager"

    invoke-static {v1, v0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    iget-object v2, p0, Ln2/F;->c:Ln2/n;

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "moveto RESUMED: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, v2, Ln2/n;->o0:Ln2/m;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    move-object v0, v1

    goto :goto_0

    :cond_1
    iget-object v0, v0, Ln2/m;->i:Landroid/view/View;

    :goto_0
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    :goto_1
    if-eqz v0, :cond_2

    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    goto :goto_1

    :cond_2
    invoke-virtual {v2}, Ln2/n;->l()Ln2/m;

    move-result-object v0

    iput-object v1, v0, Ln2/m;->i:Landroid/view/View;

    iget-object v0, v2, Ln2/n;->b0:Ln2/z;

    invoke-virtual {v0}, Ln2/z;->L()V

    iget-object v0, v2, Ln2/n;->b0:Ln2/z;

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Ln2/z;->y(Z)Z

    const/4 v0, 0x7

    iput v0, v2, Ln2/n;->I:I

    const/4 v3, 0x0

    iput-boolean v3, v2, Ln2/n;->k0:Z

    invoke-virtual {v2}, Ln2/n;->C()V

    iget-boolean v4, v2, Ln2/n;->k0:Z

    if-eqz v4, :cond_3

    iget-object v4, v2, Ln2/n;->t0:Landroidx/lifecycle/w;

    sget-object v5, Landroidx/lifecycle/o;->ON_RESUME:Landroidx/lifecycle/o;

    invoke-virtual {v4, v5}, Landroidx/lifecycle/w;->d(Landroidx/lifecycle/o;)V

    iget-object v4, v2, Ln2/n;->b0:Ln2/z;

    iput-boolean v3, v4, Ln2/z;->E:Z

    iput-boolean v3, v4, Ln2/z;->F:Z

    iget-object v5, v4, Ln2/z;->L:Ln2/C;

    iput-boolean v3, v5, Ln2/C;->g:Z

    invoke-virtual {v4, v0}, Ln2/z;->t(I)V

    iget-object v0, p0, Ln2/F;->a:Lk/t;

    invoke-virtual {v0, v3}, Lk/t;->H(Z)V

    iput-object v1, v2, Ln2/n;->J:Landroid/os/Bundle;

    iput-object v1, v2, Ln2/n;->K:Landroid/util/SparseArray;

    iput-object v1, v2, Ln2/n;->L:Landroid/os/Bundle;

    return-void

    :cond_3
    new-instance v0, Ln2/K;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Fragment "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " did not call through to super.onResume()"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/util/AndroidRuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final n()V
    .locals 5

    const/4 v0, 0x3

    const-string v1, "FragmentManager"

    invoke-static {v1, v0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    iget-object v2, p0, Ln2/F;->c:Ln2/n;

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "moveto STARTED: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, v2, Ln2/n;->b0:Ln2/z;

    invoke-virtual {v0}, Ln2/z;->L()V

    iget-object v0, v2, Ln2/n;->b0:Ln2/z;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ln2/z;->y(Z)Z

    const/4 v0, 0x5

    iput v0, v2, Ln2/n;->I:I

    const/4 v1, 0x0

    iput-boolean v1, v2, Ln2/n;->k0:Z

    invoke-virtual {v2}, Ln2/n;->E()V

    iget-boolean v3, v2, Ln2/n;->k0:Z

    if-eqz v3, :cond_1

    iget-object v3, v2, Ln2/n;->t0:Landroidx/lifecycle/w;

    sget-object v4, Landroidx/lifecycle/o;->ON_START:Landroidx/lifecycle/o;

    invoke-virtual {v3, v4}, Landroidx/lifecycle/w;->d(Landroidx/lifecycle/o;)V

    iget-object v2, v2, Ln2/n;->b0:Ln2/z;

    iput-boolean v1, v2, Ln2/z;->E:Z

    iput-boolean v1, v2, Ln2/z;->F:Z

    iget-object v3, v2, Ln2/z;->L:Ln2/C;

    iput-boolean v1, v3, Ln2/C;->g:Z

    invoke-virtual {v2, v0}, Ln2/z;->t(I)V

    iget-object v0, p0, Ln2/F;->a:Lk/t;

    invoke-virtual {v0, v1}, Lk/t;->J(Z)V

    return-void

    :cond_1
    new-instance v0, Ln2/K;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Fragment "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " did not call through to super.onStart()"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/util/AndroidRuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final o()V
    .locals 4

    const/4 v0, 0x3

    const-string v1, "FragmentManager"

    invoke-static {v1, v0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    iget-object v2, p0, Ln2/F;->c:Ln2/n;

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "movefrom STARTED: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, v2, Ln2/n;->b0:Ln2/z;

    const/4 v1, 0x1

    iput-boolean v1, v0, Ln2/z;->F:Z

    iget-object v3, v0, Ln2/z;->L:Ln2/C;

    iput-boolean v1, v3, Ln2/C;->g:Z

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Ln2/z;->t(I)V

    iget-object v0, v2, Ln2/n;->t0:Landroidx/lifecycle/w;

    sget-object v3, Landroidx/lifecycle/o;->ON_STOP:Landroidx/lifecycle/o;

    invoke-virtual {v0, v3}, Landroidx/lifecycle/w;->d(Landroidx/lifecycle/o;)V

    iput v1, v2, Ln2/n;->I:I

    const/4 v0, 0x0

    iput-boolean v0, v2, Ln2/n;->k0:Z

    invoke-virtual {v2}, Ln2/n;->F()V

    iget-boolean v1, v2, Ln2/n;->k0:Z

    if-eqz v1, :cond_1

    iget-object v1, p0, Ln2/F;->a:Lk/t;

    invoke-virtual {v1, v0}, Lk/t;->K(Z)V

    return-void

    :cond_1
    new-instance v0, Ln2/K;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Fragment "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " did not call through to super.onStop()"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/util/AndroidRuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
