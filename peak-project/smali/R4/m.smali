.class public final LR4/m;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Iterator;
.implements LL4/a;


# instance fields
.field public final I:Ljava/util/Iterator;

.field public final synthetic J:LR4/f;


# direct methods
.method public constructor <init>(LR4/f;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LR4/m;->J:LR4/f;

    iget-object p1, p1, LR4/f;->b:Ljava/lang/Object;

    check-cast p1, LR4/g;

    invoke-interface {p1}, LR4/g;->iterator()Ljava/util/Iterator;

    move-result-object p1

    iput-object p1, p0, LR4/m;->I:Ljava/util/Iterator;

    return-void
.end method


# virtual methods
.method public final hasNext()Z
    .locals 1

    iget-object v0, p0, LR4/m;->I:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    return v0
.end method

.method public final next()Ljava/lang/Object;
    .locals 2

    iget-object v0, p0, LR4/m;->J:LR4/f;

    iget-object v0, v0, LR4/f;->c:Ljava/lang/Object;

    check-cast v0, LK4/c;

    iget-object v1, p0, LR4/m;->I:Ljava/util/Iterator;

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final remove()V
    .locals 2

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Operation is not supported for read-only collection"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
