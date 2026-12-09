.class public final LX4/b;
.super LY4/f;
.source "SourceFile"


# static fields
.field public static final synthetic N:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;


# instance fields
.field public final L:LW4/c;

.field public final M:Z

.field private volatile synthetic consumed$volatile:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-class v0, LX4/b;

    const-string v1, "consumed$volatile"

    invoke-static {v0, v1}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    move-result-object v0

    sput-object v0, LX4/b;->N:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    return-void
.end method

.method public synthetic constructor <init>(LW4/c;Z)V
    .locals 6

    .line 1
    sget-object v3, LB4/j;->I:LB4/j;

    .line 2
    sget-object v5, LW4/a;->I:LW4/a;

    const/4 v4, -0x3

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    .line 3
    invoke-direct/range {v0 .. v5}, LX4/b;-><init>(LW4/c;ZLB4/i;ILW4/a;)V

    return-void
.end method

.method public constructor <init>(LW4/c;ZLB4/i;ILW4/a;)V
    .locals 0

    .line 4
    invoke-direct {p0, p3, p4, p5}, LY4/f;-><init>(LB4/i;ILW4/a;)V

    .line 5
    iput-object p1, p0, LX4/b;->L:LW4/c;

    .line 6
    iput-boolean p2, p0, LX4/b;->M:Z

    const/4 p1, 0x0

    .line 7
    iput p1, p0, LX4/b;->consumed$volatile:I

    return-void
.end method


# virtual methods
.method public final b()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "channel="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, LX4/b;->L:LW4/c;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final c(LX4/f;LB4/d;)Ljava/lang/Object;
    .locals 5

    sget-object v0, Lx4/n;->a:Lx4/n;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, p0, LY4/f;->J:I

    const/4 v3, -0x3

    if-ne v2, v3, :cond_3

    iget-boolean v2, p0, LX4/b;->M:Z

    if-eqz v2, :cond_1

    const/4 v3, 0x1

    sget-object v4, LX4/b;->N:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v4, p0, v3}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->getAndSet(Ljava/lang/Object;I)I

    move-result v3

    if-nez v3, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "ReceiveChannel.consumeAsFlow can be collected just once"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    iget-object v3, p0, LX4/b;->L:LW4/c;

    invoke-static {p1, v3, v2, p2}, LX4/F;->f(LX4/f;LW4/p;ZLB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_2

    return-object p1

    :cond_2
    return-object v0

    :cond_3
    new-instance v2, LY4/d;

    const/4 v3, 0x0

    invoke-direct {v2, p1, p0, v3}, LY4/d;-><init>(LX4/f;LY4/f;LB4/d;)V

    invoke-static {v2, p2}, LU4/y;->e(LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_4

    goto :goto_1

    :cond_4
    move-object p1, v0

    :goto_1
    if-ne p1, v1, :cond_5

    return-object p1

    :cond_5
    return-object v0
.end method

.method public final d(LW4/o;LY4/e;)Ljava/lang/Object;
    .locals 2

    new-instance v0, LY4/v;

    invoke-direct {v0, p1}, LY4/v;-><init>(LW4/o;)V

    iget-object p1, p0, LX4/b;->L:LW4/c;

    iget-boolean v1, p0, LX4/b;->M:Z

    invoke-static {v0, p1, v1, p2}, LX4/F;->f(LX4/f;LW4/p;ZLB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final e(LB4/i;ILW4/a;)LY4/f;
    .locals 7

    new-instance v6, LX4/b;

    iget-object v1, p0, LX4/b;->L:LW4/c;

    iget-boolean v2, p0, LX4/b;->M:Z

    move-object v0, v6

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, LX4/b;-><init>(LW4/c;ZLB4/i;ILW4/a;)V

    return-object v6
.end method

.method public final f()LX4/e;
    .locals 3

    new-instance v0, LX4/b;

    iget-object v1, p0, LX4/b;->L:LW4/c;

    iget-boolean v2, p0, LX4/b;->M:Z

    invoke-direct {v0, v1, v2}, LX4/b;-><init>(LW4/c;Z)V

    return-object v0
.end method

.method public final g(LU4/w;)LW4/p;
    .locals 2

    iget-boolean v0, p0, LX4/b;->M:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    sget-object v1, LX4/b;->N:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v1, p0, v0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->getAndSet(Ljava/lang/Object;I)I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "ReceiveChannel.consumeAsFlow can be collected just once"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    iget v0, p0, LY4/f;->J:I

    const/4 v1, -0x3

    if-ne v0, v1, :cond_2

    iget-object p1, p0, LX4/b;->L:LW4/c;

    goto :goto_1

    :cond_2
    invoke-super {p0, p1}, LY4/f;->g(LU4/w;)LW4/p;

    move-result-object p1

    :goto_1
    return-object p1
.end method
