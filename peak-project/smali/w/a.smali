.class public final synthetic Lw/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LI1/j;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lw/c;


# direct methods
.method public synthetic constructor <init>(Lw/c;I)V
    .locals 0

    iput p2, p0, Lw/a;->I:I

    iput-object p1, p0, Lw/a;->J:Lw/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final b(LI1/i;)Ljava/lang/Object;
    .locals 3

    iget v0, p0, Lw/a;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Lw/a;->J:Lw/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lw/b;

    const/4 v2, 0x1

    invoke-direct {v1, v0, p1, v2}, Lw/b;-><init>(Lw/c;LI1/i;I)V

    iget-object p1, v0, Lw/c;->d:LB/k;

    invoke-virtual {p1, v1}, LB/k;->execute(Ljava/lang/Runnable;)V

    const-string p1, "clearCaptureRequestOptions"

    return-object p1

    :pswitch_0
    iget-object v0, p0, Lw/a;->J:Lw/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lw/b;

    const/4 v2, 0x0

    invoke-direct {v1, v0, p1, v2}, Lw/b;-><init>(Lw/c;LI1/i;I)V

    iget-object p1, v0, Lw/c;->d:LB/k;

    invoke-virtual {p1, v1}, LB/k;->execute(Ljava/lang/Runnable;)V

    const-string p1, "addCaptureRequestOptions"

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
