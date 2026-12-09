.class public final LV/S;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:Lkotlin/jvm/internal/u;

.field public N:Lkotlin/jvm/internal/u;

.field public O:I

.field public synthetic P:Ljava/lang/Object;

.field public final synthetic Q:LV/T;


# direct methods
.method public constructor <init>(LV/T;LB4/d;)V
    .locals 0

    iput-object p1, p0, LV/S;->Q:LV/T;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance v0, LV/S;

    iget-object v1, p0, LV/S;->Q:LV/T;

    invoke-direct {v0, v1, p1}, LV/S;-><init>(LV/T;LB4/d;)V

    iput-object p2, v0, LV/S;->P:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LV/S;->O:I

    const/4 v2, 0x0

    iget-object v3, p0, LV/S;->Q:LV/T;

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    iget-object v1, p0, LV/S;->P:Ljava/lang/Object;

    check-cast v1, LU4/w;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :pswitch_1
    iget-object v1, p0, LV/S;->P:Ljava/lang/Object;

    check-cast v1, LU4/w;

    :goto_0
    :try_start_0
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_2

    goto :goto_1

    :pswitch_2
    iget-object v1, p0, LV/S;->P:Ljava/lang/Object;

    check-cast v1, LU4/w;

    goto :goto_0

    :cond_0
    :goto_1
    move-object v5, v1

    goto :goto_2

    :pswitch_3
    iget-object v1, p0, LV/S;->M:Lkotlin/jvm/internal/u;

    iget-object v4, p0, LV/S;->P:Ljava/lang/Object;

    check-cast v4, LU4/w;

    :try_start_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1 .. :try_end_1} :catch_0

    :cond_1
    move-object v5, v4

    goto/16 :goto_6

    :catch_0
    move-object v1, v4

    goto/16 :goto_7

    :pswitch_4
    iget-object v1, p0, LV/S;->M:Lkotlin/jvm/internal/u;

    iget-object v4, p0, LV/S;->P:Ljava/lang/Object;

    check-cast v4, LU4/w;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_5

    :pswitch_5
    iget-object v1, p0, LV/S;->N:Lkotlin/jvm/internal/u;

    iget-object v4, p0, LV/S;->M:Lkotlin/jvm/internal/u;

    iget-object v5, p0, LV/S;->P:Ljava/lang/Object;

    check-cast v5, LU4/w;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_3

    :pswitch_6
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LV/S;->P:Ljava/lang/Object;

    check-cast p1, LU4/w;

    move-object v5, p1

    :cond_2
    :goto_2
    invoke-static {v5}, LU4/y;->p(LU4/w;)Z

    move-result p1

    if-eqz p1, :cond_7

    new-instance v1, Lkotlin/jvm/internal/u;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iget-object p1, v3, LV/T;->c0:LW4/c;

    if-eqz p1, :cond_4

    iput-object v5, p0, LV/S;->P:Ljava/lang/Object;

    iput-object v1, p0, LV/S;->M:Lkotlin/jvm/internal/u;

    iput-object v1, p0, LV/S;->N:Lkotlin/jvm/internal/u;

    const/4 v4, 0x1

    iput v4, p0, LV/S;->O:I

    invoke-virtual {p1, p0}, LW4/c;->o(LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    move-object v4, v1

    :goto_3
    check-cast p1, LV/w;

    goto :goto_4

    :cond_4
    move-object v4, v1

    move-object p1, v2

    :goto_4
    iput-object p1, v1, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    iget-object p1, v4, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    instance-of v1, p1, LV/u;

    if-eqz v1, :cond_2

    check-cast p1, LV/u;

    iput-object v5, p0, LV/S;->P:Ljava/lang/Object;

    iput-object v4, p0, LV/S;->M:Lkotlin/jvm/internal/u;

    iput-object v2, p0, LV/S;->N:Lkotlin/jvm/internal/u;

    const/4 v1, 0x2

    iput v1, p0, LV/S;->O:I

    invoke-static {v3, p1, p0}, LV/T;->o1(LV/T;LV/u;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_5

    return-object v0

    :cond_5
    move-object v1, v4

    move-object v4, v5

    :goto_5
    :try_start_2
    new-instance p1, LV/Q;

    invoke-direct {p1, v1, v3, v2}, LV/Q;-><init>(Lkotlin/jvm/internal/u;LV/T;LB4/d;)V

    iput-object v4, p0, LV/S;->P:Ljava/lang/Object;

    iput-object v1, p0, LV/S;->M:Lkotlin/jvm/internal/u;

    const/4 v5, 0x3

    iput v5, p0, LV/S;->O:I

    invoke-virtual {v3, p1, p0}, LV/T;->r1(LV/Q;LV/S;)Ljava/lang/Object;

    move-result-object p1
    :try_end_2
    .catch Ljava/util/concurrent/CancellationException; {:try_start_2 .. :try_end_2} :catch_0

    if-ne p1, v0, :cond_1

    return-object v0

    :goto_6
    :try_start_3
    iget-object p1, v1, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    instance-of v1, p1, LV/v;

    if-eqz v1, :cond_6

    const-string v1, "null cannot be cast to non-null type androidx.compose.foundation.gestures.DragEvent.DragStopped"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, LV/v;

    iput-object v5, p0, LV/S;->P:Ljava/lang/Object;

    iput-object v2, p0, LV/S;->M:Lkotlin/jvm/internal/u;

    const/4 v1, 0x4

    iput v1, p0, LV/S;->O:I

    invoke-static {v3, p1, p0}, LV/T;->p1(LV/T;LV/v;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :catch_1
    move-object v1, v5

    goto :goto_7

    :cond_6
    instance-of p1, p1, LV/s;

    if-eqz p1, :cond_2

    iput-object v5, p0, LV/S;->P:Ljava/lang/Object;

    iput-object v2, p0, LV/S;->M:Lkotlin/jvm/internal/u;

    const/4 p1, 0x5

    iput p1, p0, LV/S;->O:I

    invoke-static {v3, p0}, LV/T;->n1(LV/T;LD4/c;)Ljava/lang/Object;

    move-result-object p1
    :try_end_3
    .catch Ljava/util/concurrent/CancellationException; {:try_start_3 .. :try_end_3} :catch_1

    if-ne p1, v0, :cond_2

    return-object v0

    :catch_2
    :goto_7
    iput-object v1, p0, LV/S;->P:Ljava/lang/Object;

    iput-object v2, p0, LV/S;->M:Lkotlin/jvm/internal/u;

    const/4 p1, 0x6

    iput p1, p0, LV/S;->O:I

    invoke-static {v3, p0}, LV/T;->n1(LV/T;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_0

    return-object v0

    :cond_7
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LV/S;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV/S;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV/S;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
