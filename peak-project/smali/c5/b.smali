.class public final Lc5/b;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lc5/d;

.field public final synthetic K:Lc5/c;


# direct methods
.method public synthetic constructor <init>(Lc5/d;Lc5/c;I)V
    .locals 0

    iput p3, p0, Lc5/b;->I:I

    iput-object p1, p0, Lc5/b;->J:Lc5/d;

    iput-object p2, p0, Lc5/b;->K:Lc5/c;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    iget v0, p0, Lc5/b;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Ljava/lang/Throwable;

    sget-object p1, Lc5/d;->g:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    iget-object v0, p0, Lc5/b;->K:Lc5/c;

    iget-object v1, v0, Lc5/c;->J:Ljava/lang/Object;

    iget-object v2, p0, Lc5/b;->J:Lc5/d;

    invoke-virtual {p1, v2, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object p1, v0, Lc5/c;->J:Ljava/lang/Object;

    invoke-virtual {v2, p1}, Lc5/d;->f(Ljava/lang/Object;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    check-cast p1, Ljava/lang/Throwable;

    iget-object p1, p0, Lc5/b;->K:Lc5/c;

    iget-object p1, p1, Lc5/c;->J:Ljava/lang/Object;

    iget-object v0, p0, Lc5/b;->J:Lc5/d;

    invoke-virtual {v0, p1}, Lc5/d;->f(Ljava/lang/Object;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
