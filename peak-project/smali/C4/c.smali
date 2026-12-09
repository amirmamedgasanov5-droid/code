.class public final LC4/c;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:I

.field public final synthetic M:LK4/e;

.field public final synthetic N:LB4/d;


# direct methods
.method public constructor <init>(LB4/d;LB4/i;LK4/e;LB4/d;)V
    .locals 0

    iput-object p3, p0, LC4/c;->M:LK4/e;

    iput-object p4, p0, LC4/c;->N:LB4/d;

    invoke-direct {p0, p1, p2}, LD4/c;-><init>(LB4/d;LB4/i;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    iget v0, p0, LC4/c;->L:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    if-ne v0, v2, :cond_0

    iput v1, p0, LC4/c;->L:I

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "This coroutine had already completed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    iput v2, p0, LC4/c;->L:I

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LC4/c;->M:LK4/e;

    const-string v0, "null cannot be cast to non-null type kotlin.Function2<R of kotlin.coroutines.intrinsics.IntrinsicsKt__IntrinsicsJvmKt.createCoroutineUnintercepted, kotlin.coroutines.Continuation<T of kotlin.coroutines.intrinsics.IntrinsicsKt__IntrinsicsJvmKt.createCoroutineUnintercepted>, kotlin.Any?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, p1}, Lkotlin/jvm/internal/x;->c(ILjava/lang/Object;)V

    check-cast p1, LK4/e;

    iget-object v0, p0, LC4/c;->N:LB4/d;

    invoke-interface {p1, v0, p0}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    :goto_0
    return-object p1
.end method
