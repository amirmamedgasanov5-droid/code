.class public final Lq0/P;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic M:I

.field public final synthetic N:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;LB4/d;I)V
    .locals 0

    iput p3, p0, Lq0/P;->M:I

    iput-object p1, p0, Lq0/P;->N:Ljava/lang/Object;

    const/4 p1, 0x1

    invoke-direct {p0, p1, p2}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    sget-object v0, Lx4/n;->a:Lx4/n;

    iget-object v1, p0, Lq0/P;->N:Ljava/lang/Object;

    iget v2, p0, Lq0/P;->M:I

    packed-switch v2, :pswitch_data_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    check-cast v1, LR/c;

    invoke-static {v1}, LR/c;->a(LR/c;)V

    return-object v0

    :pswitch_0
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    check-cast v1, Lq0/Z;

    invoke-virtual {v1}, Lq0/Z;->p()V

    return-object v0

    :pswitch_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    check-cast v1, Lq0/Z;

    iget-boolean p1, v1, Lq0/Z;->A:Z

    invoke-virtual {v1, p1}, Lq0/Z;->d(Z)LU4/o0;

    return-object v0

    :pswitch_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    check-cast v1, Lq0/Z;

    invoke-virtual {v1}, Lq0/Z;->f()V

    return-object v0

    :pswitch_3
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    check-cast v1, Lq0/Z;

    const/4 p1, 0x0

    iput-boolean p1, v1, Lq0/Z;->A:Z

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    iget v0, p0, Lq0/P;->M:I

    check-cast p1, LB4/d;

    packed-switch v0, :pswitch_data_0

    new-instance v0, Lq0/P;

    iget-object v1, p0, Lq0/P;->N:Ljava/lang/Object;

    check-cast v1, LR/c;

    const/4 v2, 0x4

    invoke-direct {v0, v1, p1, v2}, Lq0/P;-><init>(Ljava/lang/Object;LB4/d;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    invoke-virtual {v0, p1}, Lq0/P;->h(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1

    :pswitch_0
    new-instance v0, Lq0/P;

    iget-object v1, p0, Lq0/P;->N:Ljava/lang/Object;

    check-cast v1, Lq0/Z;

    const/4 v2, 0x3

    invoke-direct {v0, v1, p1, v2}, Lq0/P;-><init>(Ljava/lang/Object;LB4/d;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    invoke-virtual {v0, p1}, Lq0/P;->h(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1

    :pswitch_1
    new-instance v0, Lq0/P;

    iget-object v1, p0, Lq0/P;->N:Ljava/lang/Object;

    check-cast v1, Lq0/Z;

    const/4 v2, 0x2

    invoke-direct {v0, v1, p1, v2}, Lq0/P;-><init>(Ljava/lang/Object;LB4/d;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    invoke-virtual {v0, p1}, Lq0/P;->h(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1

    :pswitch_2
    new-instance v0, Lq0/P;

    iget-object v1, p0, Lq0/P;->N:Ljava/lang/Object;

    check-cast v1, Lq0/Z;

    const/4 v2, 0x1

    invoke-direct {v0, v1, p1, v2}, Lq0/P;-><init>(Ljava/lang/Object;LB4/d;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    invoke-virtual {v0, p1}, Lq0/P;->h(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1

    :pswitch_3
    new-instance v0, Lq0/P;

    iget-object v1, p0, Lq0/P;->N:Ljava/lang/Object;

    check-cast v1, Lq0/Z;

    const/4 v2, 0x0

    invoke-direct {v0, v1, p1, v2}, Lq0/P;-><init>(Ljava/lang/Object;LB4/d;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    invoke-virtual {v0, p1}, Lq0/P;->h(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
