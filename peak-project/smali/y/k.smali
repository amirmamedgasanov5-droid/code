.class public final synthetic Ly/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LI1/j;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ly/l;


# direct methods
.method public synthetic constructor <init>(Ly/l;I)V
    .locals 0

    iput p2, p0, Ly/k;->I:I

    iput-object p1, p0, Ly/k;->J:Ly/l;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final b(LI1/i;)Ljava/lang/Object;
    .locals 1

    iget v0, p0, Ly/k;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Ly/k;->J:Ly/l;

    iput-object p1, v0, Ly/l;->f:LI1/i;

    const-string p1, "RequestCompleteFuture"

    return-object p1

    :pswitch_0
    iget-object v0, p0, Ly/k;->J:Ly/l;

    iput-object p1, v0, Ly/l;->e:LI1/i;

    const-string p1, "CaptureCompleteFuture"

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
