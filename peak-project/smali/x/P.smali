.class public final synthetic Lx/P;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LI1/j;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/util/concurrent/atomic/AtomicReference;

.field public final synthetic K:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/String;I)V
    .locals 0

    iput p3, p0, Lx/P;->I:I

    iput-object p1, p0, Lx/P;->J:Ljava/util/concurrent/atomic/AtomicReference;

    iput-object p2, p0, Lx/P;->K:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final b(LI1/i;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, Lx/P;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Lx/P;->J:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lx/P;->K:Ljava/lang/String;

    const-string v1, "-Surface"

    invoke-static {p1, v0, v1}, LA/f;->o(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_0
    iget-object v0, p0, Lx/P;->J:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lx/P;->K:Ljava/lang/String;

    const-string v1, "-status"

    invoke-static {p1, v0, v1}, LA/f;->o(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_1
    iget-object v0, p0, Lx/P;->J:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lx/P;->K:Ljava/lang/String;

    const-string v1, "-cancellation"

    invoke-static {p1, v0, v1}, LA/f;->o(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
