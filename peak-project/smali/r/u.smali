.class public final synthetic Lr/u;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lr/v;

.field public final synthetic K:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lr/v;Ljava/lang/String;I)V
    .locals 0

    iput p3, p0, Lr/u;->I:I

    iput-object p1, p0, Lr/u;->J:Lr/v;

    iput-object p2, p0, Lr/u;->K:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget v0, p0, Lr/u;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Lr/u;->J:Lr/v;

    iget-object v0, v0, Lr/v;->b:Lq/o;

    iget-object v1, p0, Lr/u;->K:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lq/o;->onCameraUnavailable(Ljava/lang/String;)V

    return-void

    :pswitch_0
    iget-object v0, p0, Lr/u;->J:Lr/v;

    iget-object v0, v0, Lr/v;->b:Lq/o;

    iget-object v1, p0, Lr/u;->K:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lq/o;->onCameraAvailable(Ljava/lang/String;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
