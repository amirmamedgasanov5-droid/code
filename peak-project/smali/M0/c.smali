.class public final LM0/c;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements LM0/e;


# instance fields
.field public W:LK4/c;

.field public X:LM0/u;


# virtual methods
.method public final W0(LM0/u;)V
    .locals 1

    iget-object v0, p0, LM0/c;->X:LM0/u;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iput-object p1, p0, LM0/c;->X:LM0/u;

    iget-object v0, p0, LM0/c;->W:LK4/c;

    invoke-interface {v0, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method
