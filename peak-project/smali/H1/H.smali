.class public final synthetic LH1/H;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LK4/a;


# direct methods
.method public synthetic constructor <init>(LK4/a;I)V
    .locals 0

    iput p2, p0, LH1/H;->I:I

    iput-object p1, p0, LH1/H;->J:LK4/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget v0, p0, LH1/H;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LH1/H;->J:LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    return-void

    :pswitch_0
    iget-object v0, p0, LH1/H;->J:LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    return-void

    :pswitch_1
    iget-object v0, p0, LH1/H;->J:LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
