.class public final synthetic Lq/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lq/j;


# direct methods
.method public synthetic constructor <init>(Lq/j;I)V
    .locals 0

    iput p2, p0, Lq/e;->I:I

    iput-object p1, p0, Lq/e;->J:Lq/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget v0, p0, Lq/e;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Lq/e;->J:Lq/j;

    invoke-virtual {v0}, Lq/j;->u()J

    return-void

    :pswitch_0
    iget-object v0, p0, Lq/e;->J:Lq/j;

    iget-object v1, v0, Lq/j;->T:Lw/c;

    iget-object v1, v1, Lw/c;->h:Lq/t0;

    invoke-virtual {v0, v1}, Lq/j;->a(Lq/i;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
