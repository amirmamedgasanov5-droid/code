.class public final Lf0/P;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lh1/J0;

.field public b:Lf0/Q;

.field public c:LM0/j;


# direct methods
.method public constructor <init>(Lh1/J0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf0/P;->a:Lh1/J0;

    return-void
.end method


# virtual methods
.method public final a()Lf0/Q;
    .locals 1

    iget-object v0, p0, Lf0/P;->b:Lf0/Q;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    const-string v0, "keyboardActions"

    invoke-static {v0}, Lkotlin/jvm/internal/k;->l(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0
.end method

.method public final b(I)Z
    .locals 8

    const/4 v0, 0x7

    invoke-static {p1, v0}, Lw1/j;->a(II)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x5

    const/4 v5, 0x6

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lf0/P;->a()Lf0/Q;

    move-result-object v1

    iget-object v1, v1, Lf0/Q;->a:LK4/c;

    goto :goto_1

    :cond_0
    invoke-static {p1, v6}, Lw1/j;->a(II)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lf0/P;->a()Lf0/Q;

    move-result-object v1

    iget-object v1, v1, Lf0/Q;->b:LK4/c;

    goto :goto_1

    :cond_1
    invoke-static {p1, v5}, Lw1/j;->a(II)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Lf0/P;->a()Lf0/Q;

    move-result-object v1

    iget-object v1, v1, Lf0/Q;->c:LK4/c;

    goto :goto_1

    :cond_2
    invoke-static {p1, v4}, Lw1/j;->a(II)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {p0}, Lf0/P;->a()Lf0/Q;

    move-result-object v1

    iget-object v1, v1, Lf0/Q;->d:LK4/c;

    goto :goto_1

    :cond_3
    const/4 v1, 0x3

    invoke-static {p1, v1}, Lw1/j;->a(II)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {p0}, Lf0/P;->a()Lf0/Q;

    move-result-object v1

    iget-object v1, v1, Lf0/Q;->e:LK4/c;

    goto :goto_1

    :cond_4
    const/4 v1, 0x4

    invoke-static {p1, v1}, Lw1/j;->a(II)Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {p0}, Lf0/P;->a()Lf0/Q;

    move-result-object v1

    iget-object v1, v1, Lf0/Q;->f:LK4/c;

    goto :goto_1

    :cond_5
    invoke-static {p1, v7}, Lw1/j;->a(II)Z

    move-result v1

    if-nez v1, :cond_7

    invoke-static {p1, v3}, Lw1/j;->a(II)Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_0

    :cond_6
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "invalid ImeAction"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_7
    :goto_0
    move-object v1, v2

    :goto_1
    if-eqz v1, :cond_8

    invoke-interface {v1, p0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return v7

    :cond_8
    invoke-static {p1, v5}, Lw1/j;->a(II)Z

    move-result v1

    const-string v5, "focusManager"

    if-eqz v1, :cond_a

    iget-object p1, p0, Lf0/P;->c:LM0/j;

    if-eqz p1, :cond_9

    check-cast p1, LM0/m;

    invoke-virtual {p1, v7}, LM0/m;->f(I)Z

    :goto_2
    move v3, v7

    goto :goto_3

    :cond_9
    invoke-static {v5}, Lkotlin/jvm/internal/k;->l(Ljava/lang/String;)V

    throw v2

    :cond_a
    invoke-static {p1, v4}, Lw1/j;->a(II)Z

    move-result v1

    if-eqz v1, :cond_c

    iget-object p1, p0, Lf0/P;->c:LM0/j;

    if-eqz p1, :cond_b

    check-cast p1, LM0/m;

    invoke-virtual {p1, v6}, LM0/m;->f(I)Z

    goto :goto_2

    :cond_b
    invoke-static {v5}, Lkotlin/jvm/internal/k;->l(Ljava/lang/String;)V

    throw v2

    :cond_c
    invoke-static {p1, v0}, Lw1/j;->a(II)Z

    move-result p1

    if-eqz p1, :cond_d

    iget-object p1, p0, Lf0/P;->a:Lh1/J0;

    if-eqz p1, :cond_d

    check-cast p1, Lh1/o0;

    invoke-virtual {p1}, Lh1/o0;->a()V

    goto :goto_2

    :cond_d
    :goto_3
    return v3
.end method
