.class public final Lq/s0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LB/k;

.field public final b:LB/f;

.field public final c:Landroid/os/Handler;

.field public final d:LP3/j5;

.field public final e:Lq/p;

.field public final f:Lq/p;

.field public final g:Z


# direct methods
.method public constructor <init>(LB/f;LB/k;LP3/j5;Landroid/os/Handler;Lq/p;Lq/p;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lq/s0;->a:LB/k;

    iput-object p1, p0, Lq/s0;->b:LB/f;

    iput-object p4, p0, Lq/s0;->c:Landroid/os/Handler;

    iput-object p3, p0, Lq/s0;->d:LP3/j5;

    iput-object p5, p0, Lq/s0;->e:Lq/p;

    iput-object p6, p0, Lq/s0;->f:Lq/p;

    const-class p1, Lt/E;

    invoke-virtual {p6, p1}, Lq/p;->A(Ljava/lang/Class;)Z

    move-result p1

    const-class p2, Lt/z;

    invoke-virtual {p5, p2}, Lq/p;->A(Ljava/lang/Class;)Z

    move-result p2

    const-class p3, Lt/i;

    invoke-virtual {p5, p3}, Lq/p;->A(Ljava/lang/Class;)Z

    move-result p3

    if-nez p1, :cond_1

    if-nez p2, :cond_1

    if-eqz p3, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Lo4/b;

    invoke-direct {p1, p5}, Lo4/b;-><init>(Lq/p;)V

    iget-boolean p1, p1, Lo4/b;->a:Z

    if-nez p1, :cond_1

    const-class p1, Lt/g;

    invoke-virtual {p6, p1}, Lq/p;->B(Ljava/lang/Class;)Lz/S;

    move-result-object p1

    check-cast p1, Lt/g;

    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    iput-boolean p1, p0, Lq/s0;->g:Z

    return-void
.end method


# virtual methods
.method public final a()Lq3/i;
    .locals 9

    new-instance v0, Lq3/i;

    iget-boolean v1, p0, Lq/s0;->g:Z

    iget-object v4, p0, Lq/s0;->a:LB/k;

    iget-object v5, p0, Lq/s0;->d:LP3/j5;

    iget-object v3, p0, Lq/s0;->b:LB/f;

    if-eqz v1, :cond_0

    new-instance v1, Lq/r0;

    iget-object v7, p0, Lq/s0;->e:Lq/p;

    iget-object v8, p0, Lq/s0;->f:Lq/p;

    iget-object v6, p0, Lq/s0;->c:Landroid/os/Handler;

    move-object v2, v1

    invoke-direct/range {v2 .. v8}, Lq/r0;-><init>(LB/f;LB/k;LP3/j5;Landroid/os/Handler;Lq/p;Lq/p;)V

    goto :goto_0

    :cond_0
    new-instance v1, Lq/q0;

    iget-object v2, p0, Lq/s0;->c:Landroid/os/Handler;

    invoke-direct {v1, v5, v4, v3, v2}, Lq/q0;-><init>(LP3/j5;LB/k;LB/f;Landroid/os/Handler;)V

    :goto_0
    const/16 v2, 0x19

    invoke-direct {v0, v2, v1}, Lq3/i;-><init>(ILjava/lang/Object;)V

    return-object v0
.end method
