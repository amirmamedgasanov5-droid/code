.class public final synthetic Lq/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LC/a;


# instance fields
.field public final synthetic I:Lq/j;

.field public final synthetic J:Ljava/util/ArrayList;

.field public final synthetic K:I

.field public final synthetic L:I

.field public final synthetic M:I


# direct methods
.method public synthetic constructor <init>(Lq/j;Ljava/util/ArrayList;III)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq/d;->I:Lq/j;

    iput-object p2, p0, Lq/d;->J:Ljava/util/ArrayList;

    iput p3, p0, Lq/d;->K:I

    iput p4, p0, Lq/d;->L:I

    iput p5, p0, Lq/d;->M:I

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)LW3/a;
    .locals 8

    check-cast p1, Ljava/lang/Void;

    new-instance p1, LY/B;

    iget-object v0, p0, Lq/d;->I:Lq/j;

    iget-object v6, v0, Lq/j;->U:Lq/K;

    iget-object v0, v6, Lq/K;->d:Lq/p;

    const/4 v1, 0x2

    invoke-direct {p1, v0, v1}, LY/B;-><init>(Lq/p;I)V

    new-instance v7, Lq/F;

    iget v1, v6, Lq/K;->g:I

    iget-boolean v4, v6, Lq/K;->f:Z

    iget-object v2, v6, Lq/K;->e:LB/k;

    iget-object v3, v6, Lq/K;->a:Lq/j;

    move-object v0, v7

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lq/F;-><init>(ILB/k;Lq/j;ZLY/B;)V

    iget-object v0, v7, Lq/F;->g:Ljava/util/ArrayList;

    iget v1, p0, Lq/d;->K:I

    iget-object v2, v6, Lq/K;->a:Lq/j;

    if-nez v1, :cond_0

    new-instance v1, Lq/A;

    invoke-direct {v1, v2}, Lq/A;-><init>(Lq/j;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    iget-boolean v1, v6, Lq/K;->c:Z

    iget v3, p0, Lq/d;->L:I

    if-eqz v1, :cond_3

    iget-object v1, v6, Lq/K;->b:LF/a;

    iget-boolean v1, v1, LF/a;->a:Z

    if-nez v1, :cond_2

    iget v1, v6, Lq/K;->g:I

    const/4 v4, 0x3

    if-eq v1, v4, :cond_2

    const/4 v1, 0x1

    iget v4, p0, Lq/d;->M:I

    if-ne v4, v1, :cond_1

    goto :goto_0

    :cond_1
    new-instance v1, Lq/z;

    invoke-direct {v1, v2, v3, p1}, Lq/z;-><init>(Lq/j;ILY/B;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    :goto_0
    new-instance p1, Lq/J;

    iget-object v1, v6, Lq/K;->e:LB/k;

    invoke-direct {p1, v2, v3, v1}, Lq/J;-><init>(Lq/j;ILB/k;)V

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3
    :goto_1
    sget-object p1, LC/j;->K:LC/j;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    iget-object v1, v7, Lq/F;->h:Lq/D;

    iget-object v2, v7, Lq/F;->b:LB/k;

    if-nez v0, :cond_5

    invoke-virtual {v1}, Lq/D;->a()Z

    move-result v0

    if-eqz v0, :cond_4

    new-instance p1, Lq/H;

    const-wide/16 v4, 0x0

    const/4 v0, 0x0

    invoke-direct {p1, v4, v5, v0}, Lq/H;-><init>(JLD/c;)V

    iget-object v0, v7, Lq/F;->c:Lq/j;

    invoke-virtual {v0, p1}, Lq/j;->a(Lq/i;)V

    iget-object p1, p1, Lq/H;->b:LI1/l;

    :cond_4
    invoke-static {p1}, LC/d;->b(LW3/a;)LC/d;

    move-result-object p1

    new-instance v0, Lq/B;

    invoke-direct {v0, v3, v7}, Lq/B;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v0, v2}, LC/h;->f(LW3/a;LC/a;Ljava/util/concurrent/Executor;)LC/b;

    move-result-object p1

    new-instance v0, LC/e;

    const/16 v4, 0xf

    invoke-direct {v0, v4, v7}, LC/e;-><init>(ILjava/lang/Object;)V

    invoke-static {p1, v0, v2}, LC/h;->f(LW3/a;LC/a;Ljava/util/concurrent/Executor;)LC/b;

    move-result-object p1

    :cond_5
    invoke-static {p1}, LC/d;->b(LW3/a;)LC/d;

    move-result-object p1

    new-instance v0, Lq/C;

    iget-object v4, p0, Lq/d;->J:Ljava/util/ArrayList;

    invoke-direct {v0, v7, v4, v3}, Lq/C;-><init>(Lq/F;Ljava/util/ArrayList;I)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v0, v2}, LC/h;->f(LW3/a;LC/a;Ljava/util/concurrent/Executor;)LC/b;

    move-result-object p1

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, LG1/a;

    const/16 v3, 0x17

    invoke-direct {v0, v3, v1}, LG1/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p1, v0, v2}, LC/d;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    invoke-static {p1}, LC/h;->d(LW3/a;)LW3/a;

    move-result-object p1

    return-object p1
.end method
