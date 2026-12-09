.class public final Lh1/o0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lh1/J0;


# instance fields
.field public final a:Lw1/v;


# direct methods
.method public constructor <init>(Lw1/v;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh1/o0;->a:Lw1/v;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    iget-object v0, p0, Lh1/o0;->a:Lw1/v;

    iget-object v0, v0, Lw1/v;->a:Lw1/p;

    invoke-interface {v0}, Lw1/p;->d()V

    return-void
.end method

.method public final b()V
    .locals 2

    iget-object v0, p0, Lh1/o0;->a:Lw1/v;

    iget-object v1, v0, Lw1/v;->b:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lw1/B;

    if-eqz v1, :cond_0

    iget-object v0, v0, Lw1/v;->a:Lw1/p;

    invoke-interface {v0}, Lw1/p;->b()V

    :cond_0
    return-void
.end method
