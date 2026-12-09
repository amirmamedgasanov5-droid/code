.class public final Lh1/S;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LU4/w;


# instance fields
.field public final I:Landroid/view/View;

.field public final J:Lw1/v;

.field public final K:LU4/w;

.field public final L:Ljava/util/concurrent/atomic/AtomicReference;


# direct methods
.method public constructor <init>(Landroid/view/View;Lw1/v;LU4/w;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh1/S;->I:Landroid/view/View;

    iput-object p2, p0, Lh1/S;->J:Lw1/v;

    iput-object p3, p0, Lh1/S;->K:LU4/w;

    new-instance p1, Ljava/util/concurrent/atomic/AtomicReference;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lh1/S;->L:Ljava/util/concurrent/atomic/AtomicReference;

    return-void
.end method


# virtual methods
.method public final a(Lo0/v;LD4/c;)V
    .locals 5

    instance-of v0, p2, Lh1/P;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lh1/P;

    iget v1, v0, Lh1/P;->N:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lh1/P;->N:I

    goto :goto_0

    :cond_0
    new-instance v0, Lh1/P;

    invoke-direct {v0, p0, p2}, Lh1/P;-><init>(Lh1/S;LD4/c;)V

    :goto_0
    iget-object p2, v0, Lh1/P;->L:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, Lh1/P;->N:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-eq v2, v3, :cond_1

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p2, p0, Lh1/S;->L:Ljava/util/concurrent/atomic/AtomicReference;

    new-instance v2, LG1/d;

    const/16 v4, 0xa

    invoke-direct {v2, p1, v4, p0}, LG1/d;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    new-instance p1, Lh1/Q;

    const/4 v4, 0x0

    invoke-direct {p1, p0, v4}, Lh1/Q;-><init>(Lh1/S;LB4/d;)V

    iput v3, v0, Lh1/P;->N:I

    new-instance v3, LH0/u;

    invoke-direct {v3, v2, p2, p1, v4}, LH0/u;-><init>(LK4/c;Ljava/util/concurrent/atomic/AtomicReference;LK4/e;LB4/d;)V

    invoke-static {v3, v0}, LU4/y;->e(LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_3

    return-void

    :cond_3
    :goto_1
    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1
.end method

.method public final f()LB4/i;
    .locals 1

    iget-object v0, p0, Lh1/S;->K:LU4/w;

    invoke-interface {v0}, LU4/w;->f()LB4/i;

    move-result-object v0

    return-object v0
.end method
