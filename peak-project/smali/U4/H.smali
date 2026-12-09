.class public final LU4/H;
.super LU4/c0;
.source "SourceFile"


# instance fields
.field public final synthetic M:I

.field public final N:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, LU4/H;->M:I

    invoke-direct {p0}, LZ4/j;-><init>()V

    iput-object p2, p0, LU4/H;->N:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final c(Ljava/lang/Throwable;)V
    .locals 2

    iget v0, p0, LU4/H;->M:I

    packed-switch v0, :pswitch_data_0

    sget-object p1, Lx4/n;->a:Lx4/n;

    iget-object v0, p0, LU4/H;->N:Ljava/lang/Object;

    check-cast v0, LU4/g;

    invoke-virtual {v0, p1}, LU4/g;->y(Ljava/lang/Object;)V

    return-void

    :pswitch_0
    invoke-virtual {p0}, LU4/c0;->k()LU4/h0;

    move-result-object p1

    invoke-virtual {p1}, LU4/h0;->Q()Ljava/lang/Object;

    move-result-object p1

    instance-of v0, p1, LU4/n;

    iget-object v1, p0, LU4/H;->N:Ljava/lang/Object;

    check-cast v1, LU4/d0;

    if-eqz v0, :cond_0

    check-cast p1, LU4/n;

    iget-object p1, p1, LU4/n;->a:Ljava/lang/Throwable;

    invoke-static {p1}, LP3/g5;->a(Ljava/lang/Throwable;)Lx4/h;

    move-result-object p1

    invoke-virtual {v1, p1}, LU4/g;->y(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    invoke-static {p1}, LU4/y;->w(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, p1}, LU4/g;->y(Ljava/lang/Object;)V

    :goto_0
    return-void

    :pswitch_1
    iget-object v0, p0, LU4/H;->N:Ljava/lang/Object;

    check-cast v0, LU4/W;

    invoke-interface {v0, p1}, LU4/W;->c(Ljava/lang/Throwable;)V

    return-void

    :pswitch_2
    iget-object p1, p0, LU4/H;->N:Ljava/lang/Object;

    check-cast p1, LU4/G;

    invoke-interface {p1}, LU4/G;->a()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
