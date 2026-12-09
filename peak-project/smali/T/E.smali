.class public final LT/E;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LX4/f;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:Ljava/lang/Object;

.field public final synthetic L:Ljava/lang/Object;

.field public final synthetic M:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    iput p5, p0, LT/E;->I:I

    iput-object p1, p0, LT/E;->J:Ljava/lang/Object;

    iput-object p2, p0, LT/E;->K:Ljava/lang/Object;

    iput-object p3, p0, LT/E;->L:Ljava/lang/Object;

    iput-object p4, p0, LT/E;->M:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;LB4/d;)Ljava/lang/Object;
    .locals 7

    iget v0, p0, LT/E;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iget-object p2, p0, LT/E;->J:Ljava/lang/Object;

    check-cast p2, Lf0/T;

    if-eqz p1, :cond_0

    invoke-virtual {p2}, Lf0/T;->b()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, LT/E;->L:Ljava/lang/Object;

    check-cast p1, Lq0/Z;

    invoke-virtual {p1}, Lq0/Z;->n()Lw1/u;

    move-result-object v0

    iget-object p1, p1, Lq0/Z;->b:LV1/g;

    iget-object v1, p0, LT/E;->K:Ljava/lang/Object;

    check-cast v1, Lw1/v;

    iget-object v2, p0, LT/E;->M:Ljava/lang/Object;

    check-cast v2, Lw1/k;

    invoke-static {v1, p2, v0, v2, p1}, Lf0/O;->t(Lw1/v;Lf0/T;Lw1/u;Lw1/k;LV1/g;)V

    goto :goto_0

    :cond_0
    invoke-static {p2}, Lf0/O;->k(Lf0/T;)V

    :goto_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    instance-of v0, p2, LY4/k;

    if-eqz v0, :cond_1

    move-object v0, p2

    check-cast v0, LY4/k;

    iget v1, v0, LY4/k;->P:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_1

    sub-int/2addr v1, v2

    iput v1, v0, LY4/k;->P:I

    goto :goto_1

    :cond_1
    new-instance v0, LY4/k;

    invoke-direct {v0, p0, p2}, LY4/k;-><init>(LT/E;LB4/d;)V

    :goto_1
    iget-object p2, v0, LY4/k;->N:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LY4/k;->P:I

    const/4 v3, 0x1

    if-eqz v2, :cond_3

    if-ne v2, v3, :cond_2

    iget-object p1, v0, LY4/k;->M:Ljava/lang/Object;

    iget-object v0, v0, LY4/k;->L:LT/E;

    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_2

    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p2, p0, LT/E;->J:Ljava/lang/Object;

    check-cast p2, Lkotlin/jvm/internal/u;

    iget-object p2, p2, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    check-cast p2, LU4/Y;

    if-eqz p2, :cond_4

    new-instance v2, LR/N;

    const-string v4, "Child of the scoped flow was cancelled"

    const/4 v5, 0x1

    invoke-direct {v2, v5, v4}, LR/N;-><init>(ILjava/lang/String;)V

    invoke-interface {p2, v2}, LU4/Y;->c(Ljava/util/concurrent/CancellationException;)V

    iput-object p0, v0, LY4/k;->L:LT/E;

    iput-object p1, v0, LY4/k;->M:Ljava/lang/Object;

    iput v3, v0, LY4/k;->P:I

    invoke-interface {p2, v0}, LU4/Y;->k(LD4/c;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_4

    goto :goto_3

    :cond_4
    move-object v0, p0

    :goto_2
    iget-object p2, v0, LT/E;->J:Ljava/lang/Object;

    check-cast p2, Lkotlin/jvm/internal/u;

    sget-object v1, LU4/x;->L:LU4/x;

    new-instance v2, LY4/j;

    iget-object v4, v0, LT/E;->M:Ljava/lang/Object;

    check-cast v4, LX4/f;

    iget-object v5, v0, LT/E;->L:Ljava/lang/Object;

    check-cast v5, LY4/m;

    const/4 v6, 0x0

    invoke-direct {v2, v5, v4, p1, v6}, LY4/j;-><init>(LY4/m;LX4/f;Ljava/lang/Object;LB4/d;)V

    iget-object p1, v0, LT/E;->K:Ljava/lang/Object;

    check-cast p1, LU4/w;

    invoke-static {p1, v6, v1, v2, v3}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    move-result-object p1

    iput-object p1, p2, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    sget-object v1, Lx4/n;->a:Lx4/n;

    :goto_3
    return-object v1

    :pswitch_1
    check-cast p1, LW/h;

    instance-of p2, p1, LW/k;

    iget-object v0, p0, LT/E;->L:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/s;

    iget-object v1, p0, LT/E;->K:Ljava/lang/Object;

    check-cast v1, Lkotlin/jvm/internal/s;

    iget-object v2, p0, LT/E;->J:Ljava/lang/Object;

    check-cast v2, Lkotlin/jvm/internal/s;

    const/4 v3, 0x1

    if-eqz p2, :cond_5

    iget p1, v2, Lkotlin/jvm/internal/s;->I:I

    add-int/2addr p1, v3

    iput p1, v2, Lkotlin/jvm/internal/s;->I:I

    goto :goto_4

    :cond_5
    instance-of p2, p1, LW/l;

    if-eqz p2, :cond_6

    iget p1, v2, Lkotlin/jvm/internal/s;->I:I

    add-int/lit8 p1, p1, -0x1

    iput p1, v2, Lkotlin/jvm/internal/s;->I:I

    goto :goto_4

    :cond_6
    instance-of p2, p1, LW/j;

    if-eqz p2, :cond_7

    iget p1, v2, Lkotlin/jvm/internal/s;->I:I

    add-int/lit8 p1, p1, -0x1

    iput p1, v2, Lkotlin/jvm/internal/s;->I:I

    goto :goto_4

    :cond_7
    instance-of p2, p1, LW/f;

    if-eqz p2, :cond_8

    iget p1, v1, Lkotlin/jvm/internal/s;->I:I

    add-int/2addr p1, v3

    iput p1, v1, Lkotlin/jvm/internal/s;->I:I

    goto :goto_4

    :cond_8
    instance-of p2, p1, LW/g;

    if-eqz p2, :cond_9

    iget p1, v1, Lkotlin/jvm/internal/s;->I:I

    add-int/lit8 p1, p1, -0x1

    iput p1, v1, Lkotlin/jvm/internal/s;->I:I

    goto :goto_4

    :cond_9
    instance-of p2, p1, LW/d;

    if-eqz p2, :cond_a

    iget p1, v0, Lkotlin/jvm/internal/s;->I:I

    add-int/2addr p1, v3

    iput p1, v0, Lkotlin/jvm/internal/s;->I:I

    goto :goto_4

    :cond_a
    instance-of p1, p1, LW/e;

    if-eqz p1, :cond_b

    iget p1, v0, Lkotlin/jvm/internal/s;->I:I

    add-int/lit8 p1, p1, -0x1

    iput p1, v0, Lkotlin/jvm/internal/s;->I:I

    :cond_b
    :goto_4
    iget p1, v2, Lkotlin/jvm/internal/s;->I:I

    const/4 p2, 0x0

    if-lez p1, :cond_c

    move p1, v3

    goto :goto_5

    :cond_c
    move p1, p2

    :goto_5
    iget v1, v1, Lkotlin/jvm/internal/s;->I:I

    if-lez v1, :cond_d

    move v1, v3

    goto :goto_6

    :cond_d
    move v1, p2

    :goto_6
    iget v0, v0, Lkotlin/jvm/internal/s;->I:I

    if-lez v0, :cond_e

    move v0, v3

    goto :goto_7

    :cond_e
    move v0, p2

    :goto_7
    iget-object v2, p0, LT/E;->M:Ljava/lang/Object;

    check-cast v2, LT/G;

    iget-boolean v4, v2, LT/G;->X:Z

    if-eq v4, p1, :cond_f

    iput-boolean p1, v2, LT/G;->X:Z

    move p2, v3

    :cond_f
    iget-boolean p1, v2, LT/G;->Y:Z

    if-eq p1, v1, :cond_10

    iput-boolean v1, v2, LT/G;->Y:Z

    move p2, v3

    :cond_10
    iget-boolean p1, v2, LT/G;->Z:Z

    if-eq p1, v0, :cond_11

    iput-boolean v0, v2, LT/G;->Z:Z

    goto :goto_8

    :cond_11
    move v3, p2

    :goto_8
    if-eqz v3, :cond_12

    invoke-static {v2}, Lg1/f;->m(Lg1/p;)V

    :cond_12
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
