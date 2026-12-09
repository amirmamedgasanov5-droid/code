.class public final synthetic Lx/O;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lx/U;

.field public final synthetic K:Lx/i;


# direct methods
.method public synthetic constructor <init>(Lx/U;Lx/i;I)V
    .locals 0

    iput p3, p0, Lx/O;->I:I

    iput-object p1, p0, Lx/O;->J:Lx/U;

    iput-object p2, p0, Lx/O;->K:Lx/i;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget v0, p0, Lx/O;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Lx/O;->J:Lx/U;

    iget-object v1, p0, Lx/O;->K:Lx/i;

    invoke-interface {v0, v1}, Lx/U;->c(Lx/i;)V

    return-void

    :pswitch_0
    iget-object v0, p0, Lx/O;->J:Lx/U;

    iget-object v1, p0, Lx/O;->K:Lx/i;

    invoke-interface {v0, v1}, Lx/U;->c(Lx/i;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
