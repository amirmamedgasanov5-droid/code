.class public final synthetic LM1/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:I

.field public final synthetic K:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(IILjava/lang/Object;)V
    .locals 0

    iput p2, p0, LM1/k;->I:I

    iput-object p3, p0, LM1/k;->K:Ljava/lang/Object;

    iput p1, p0, LM1/k;->J:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget v0, p0, LM1/k;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LM1/k;->K:Ljava/lang/Object;

    check-cast v0, Ljava/util/function/IntConsumer;

    iget v1, p0, LM1/k;->J:I

    invoke-interface {v0, v1}, Ljava/util/function/IntConsumer;->accept(I)V

    return-void

    :pswitch_0
    iget-object v0, p0, LM1/k;->K:Ljava/lang/Object;

    check-cast v0, LM1/b;

    iget v1, p0, LM1/k;->J:I

    invoke-virtual {v0, v1}, LM1/b;->g(I)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
