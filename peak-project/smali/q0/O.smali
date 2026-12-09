.class public final Lq0/O;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic M:I

.field public N:I

.field public final synthetic O:Lq0/Z;


# direct methods
.method public synthetic constructor <init>(Lq0/Z;LB4/d;I)V
    .locals 0

    iput p3, p0, Lq0/O;->M:I

    iput-object p1, p0, Lq0/O;->O:Lq0/Z;

    const/4 p1, 0x1

    invoke-direct {p0, p1, p2}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    iget v0, p0, Lq0/O;->M:I

    packed-switch v0, :pswitch_data_0

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Lq0/O;->N:I

    iget-object v2, p0, Lq0/O;->O:Lq0/Z;

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v4, :cond_1

    if-ne v1, v3, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iput v4, p0, Lq0/O;->N:I

    invoke-virtual {v2, p0}, Lq0/Z;->s(LD4/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    goto :goto_2

    :cond_3
    :goto_0
    iput v3, p0, Lq0/O;->N:I

    invoke-static {v2, p0}, Lq0/Z;->b(Lq0/Z;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    goto :goto_2

    :cond_4
    :goto_1
    iput-boolean v4, v2, Lq0/Z;->A:Z

    sget-object v0, Lx4/n;->a:Lx4/n;

    :goto_2
    return-object v0

    :pswitch_0
    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Lq0/O;->N:I

    iget-object v2, p0, Lq0/O;->O:Lq0/Z;

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v1, :cond_7

    if-eq v1, v4, :cond_6

    if-ne v1, v3, :cond_5

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_4

    :cond_5
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_3

    :cond_7
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iput v4, p0, Lq0/O;->N:I

    invoke-virtual {v2, p0}, Lq0/Z;->s(LD4/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_8

    goto :goto_5

    :cond_8
    :goto_3
    iput v3, p0, Lq0/O;->N:I

    invoke-static {v2, p0}, Lq0/Z;->b(Lq0/Z;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_9

    goto :goto_5

    :cond_9
    :goto_4
    sget-object v0, Lx4/n;->a:Lx4/n;

    :goto_5
    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    iget v0, p0, Lq0/O;->M:I

    check-cast p1, LB4/d;

    packed-switch v0, :pswitch_data_0

    new-instance v0, Lq0/O;

    iget-object v1, p0, Lq0/O;->O:Lq0/Z;

    const/4 v2, 0x1

    invoke-direct {v0, v1, p1, v2}, Lq0/O;-><init>(Lq0/Z;LB4/d;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    invoke-virtual {v0, p1}, Lq0/O;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :pswitch_0
    new-instance v0, Lq0/O;

    iget-object v1, p0, Lq0/O;->O:Lq0/Z;

    const/4 v2, 0x0

    invoke-direct {v0, v1, p1, v2}, Lq0/O;-><init>(Lq0/Z;LB4/d;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    invoke-virtual {v0, p1}, Lq0/O;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
