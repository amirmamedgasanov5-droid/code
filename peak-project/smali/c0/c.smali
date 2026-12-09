.class public final Lc0/c;
.super LH0/p;
.source "SourceFile"


# instance fields
.field public W:Lc0/b;


# virtual methods
.method public final Z0()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final c1()V
    .locals 2

    iget-object v0, p0, Lc0/c;->W:Lc0/b;

    if-eqz v0, :cond_0

    iget-object v1, v0, Lc0/b;->a:Lx0/b;

    invoke-virtual {v1, p0}, Lx0/b;->k(Ljava/lang/Object;)Z

    :cond_0
    if-eqz v0, :cond_1

    iget-object v1, v0, Lc0/b;->a:Lx0/b;

    invoke-virtual {v1, p0}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_1
    iput-object v0, p0, Lc0/c;->W:Lc0/b;

    return-void
.end method

.method public final d1()V
    .locals 2

    iget-object v0, p0, Lc0/c;->W:Lc0/b;

    if-eqz v0, :cond_0

    const-string v1, "null cannot be cast to non-null type androidx.compose.foundation.relocation.BringIntoViewRequesterImpl"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v0, Lc0/b;->a:Lx0/b;

    invoke-virtual {v0, p0}, Lx0/b;->k(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method
