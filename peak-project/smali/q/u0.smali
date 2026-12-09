.class public final Lq/u0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Z

.field public b:Z

.field public c:Z

.field public final d:Ljava/lang/Object;

.field public final e:Ljava/lang/Object;

.field public f:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lq/j;Lr/p;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lq/u0;->d:Ljava/lang/Object;

    .line 3
    new-instance v0, LC/e;

    const/16 v1, 0xd

    invoke-direct {v0, v1, p2}, LC/e;-><init>(ILjava/lang/Object;)V

    invoke-static {v0}, LP3/G4;->a(LC/e;)Z

    move-result p2

    iput-boolean p2, p0, Lq/u0;->a:Z

    .line 4
    new-instance p2, Landroidx/lifecycle/E;

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 5
    invoke-direct {p2, v0}, Landroidx/lifecycle/C;-><init>(Ljava/lang/Object;)V

    .line 6
    iput-object p2, p0, Lq/u0;->e:Ljava/lang/Object;

    .line 7
    new-instance p2, Lq/t0;

    const/4 v0, 0x0

    invoke-direct {p2, v0, p0}, Lq/t0;-><init>(ILjava/lang/Object;)V

    .line 8
    invoke-virtual {p1, p2}, Lq/j;->a(Lq/i;)V

    return-void
.end method

.method public constructor <init>(Lv0/o0;Ljava/lang/Object;ZLv0/K0;Z)V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    iput-object p1, p0, Lq/u0;->d:Ljava/lang/Object;

    .line 11
    iput-boolean p3, p0, Lq/u0;->a:Z

    .line 12
    iput-object p4, p0, Lq/u0;->e:Ljava/lang/Object;

    .line 13
    iput-boolean p5, p0, Lq/u0;->b:Z

    .line 14
    iput-object p2, p0, Lq/u0;->f:Ljava/lang/Object;

    const/4 p1, 0x1

    .line 15
    iput-boolean p1, p0, Lq/u0;->c:Z

    return-void
.end method


# virtual methods
.method public a(LI1/i;Z)V
    .locals 2

    iget-boolean v0, p0, Lq/u0;->a:Z

    if-nez v0, :cond_1

    if-eqz p1, :cond_0

    new-instance p2, Ljava/lang/IllegalStateException;

    const-string v0, "No flash unit"

    invoke-direct {p2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, LI1/i;->b(Ljava/lang/Throwable;)Z

    :cond_0
    return-void

    :cond_1
    iget-boolean v0, p0, Lq/u0;->b:Z

    iget-object v1, p0, Lq/u0;->e:Ljava/lang/Object;

    check-cast v1, Landroidx/lifecycle/E;

    if-nez v0, :cond_4

    const/4 p2, 0x0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {}, LE3/h;->b()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {v1, p2}, Landroidx/lifecycle/E;->j(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-virtual {v1, p2}, Landroidx/lifecycle/E;->k(Ljava/lang/Object;)V

    :goto_0
    if-eqz p1, :cond_3

    new-instance p2, LF0/i;

    const-string v0, "Camera is not active."

    invoke-direct {p2, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, LI1/i;->b(Ljava/lang/Throwable;)Z

    :cond_3
    return-void

    :cond_4
    iput-boolean p2, p0, Lq/u0;->c:Z

    iget-object v0, p0, Lq/u0;->d:Ljava/lang/Object;

    check-cast v0, Lq/j;

    invoke-virtual {v0, p2}, Lq/j;->h(Z)V

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {}, LE3/h;->b()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {v1, p2}, Landroidx/lifecycle/E;->j(Ljava/lang/Object;)V

    goto :goto_1

    :cond_5
    invoke-virtual {v1, p2}, Landroidx/lifecycle/E;->k(Ljava/lang/Object;)V

    :goto_1
    iget-object p2, p0, Lq/u0;->f:Ljava/lang/Object;

    check-cast p2, LI1/i;

    if-eqz p2, :cond_6

    new-instance v0, LF0/i;

    const-string v1, "There is a new enableTorch being set"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, LI1/i;->b(Ljava/lang/Throwable;)Z

    :cond_6
    iput-object p1, p0, Lq/u0;->f:Ljava/lang/Object;

    return-void
.end method

.method public b()Ljava/lang/Object;
    .locals 1

    iget-boolean v0, p0, Lq/u0;->a:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lq/u0;->f:Ljava/lang/Object;

    if-eqz v0, :cond_1

    :goto_0
    return-object v0

    :cond_1
    const-string v0, "Unexpected form of a provided value"

    invoke-static {v0}, Lv0/s;->d(Ljava/lang/String;)Ljava/lang/Void;

    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0
.end method
