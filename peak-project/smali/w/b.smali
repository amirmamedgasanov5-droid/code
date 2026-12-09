.class public final synthetic Lw/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lw/c;

.field public final synthetic K:LI1/i;


# direct methods
.method public synthetic constructor <init>(Lw/c;LI1/i;I)V
    .locals 0

    iput p3, p0, Lw/b;->I:I

    iput-object p1, p0, Lw/b;->J:Lw/c;

    iput-object p2, p0, Lw/b;->K:LI1/i;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget v0, p0, Lw/b;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Lw/b;->J:Lw/c;

    iget-object v1, p0, Lw/b;->K:LI1/i;

    invoke-virtual {v0, v1}, Lw/c;->b(LI1/i;)V

    return-void

    :pswitch_0
    iget-object v0, p0, Lw/b;->J:Lw/c;

    iget-object v1, p0, Lw/b;->K:LI1/i;

    invoke-virtual {v0, v1}, Lw/c;->b(LI1/i;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
