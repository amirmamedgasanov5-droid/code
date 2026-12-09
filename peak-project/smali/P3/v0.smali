.class public abstract LP3/v0;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(LO0/s;LO0/q;LO0/j;)V
    .locals 2

    const-string v0, "outline"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, p1, LO0/I;

    if-eqz v0, :cond_0

    check-cast p1, LO0/I;

    iget-object p1, p1, LO0/I;->e:LN0/c;

    invoke-static {p0, p1}, LO0/s;->s(LO0/s;LN0/c;)V

    goto :goto_0

    :cond_0
    instance-of v0, p1, LO0/J;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    invoke-static {p2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v0, p2, LO0/j;->a:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->rewind()V

    check-cast p1, LO0/J;

    iget-object p1, p1, LO0/J;->e:LN0/d;

    invoke-static {p2, p1}, LO0/j;->b(LO0/j;LN0/d;)V

    invoke-interface {p0, p2, v1}, LO0/s;->l(LO0/j;I)V

    goto :goto_0

    :cond_1
    instance-of p2, p1, LO0/H;

    if-eqz p2, :cond_2

    check-cast p1, LO0/H;

    iget-object p1, p1, LO0/H;->e:LO0/j;

    invoke-interface {p0, p1, v1}, LO0/s;->l(LO0/j;I)V

    :goto_0
    return-void

    :cond_2
    new-instance p0, LD2/c;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0
.end method
