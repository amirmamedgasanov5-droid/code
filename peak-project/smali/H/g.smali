.class public final synthetic LH/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lx/V;


# direct methods
.method public synthetic constructor <init>(Lx/V;I)V
    .locals 0

    iput p2, p0, LH/g;->I:I

    iput-object p1, p0, LH/g;->J:Lx/V;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget v0, p0, LH/g;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LH/g;->J:Lx/V;

    iget-object v0, v0, Lx/V;->d:LI1/l;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, LI1/l;->cancel(Z)Z

    return-void

    :pswitch_0
    iget-object v0, p0, LH/g;->J:Lx/V;

    invoke-virtual {v0}, Lx/V;->c()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
