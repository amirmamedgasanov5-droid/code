.class public final LY0/e;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements LY0/d;


# instance fields
.field public W:LK4/c;

.field public X:LK4/c;


# virtual methods
.method public final G(Landroid/view/KeyEvent;)Z
    .locals 2

    iget-object v0, p0, LY0/e;->X:LK4/c;

    if-eqz v0, :cond_0

    new-instance v1, LY0/b;

    invoke-direct {v1, p1}, LY0/b;-><init>(Landroid/view/KeyEvent;)V

    invoke-interface {v0, v1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final M(Landroid/view/KeyEvent;)Z
    .locals 2

    iget-object v0, p0, LY0/e;->W:LK4/c;

    if-eqz v0, :cond_0

    new-instance v1, LY0/b;

    invoke-direct {v1, p1}, LY0/b;-><init>(Landroid/view/KeyEvent;)V

    invoke-interface {v0, v1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
