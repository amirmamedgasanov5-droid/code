.class public final Ls0/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LX4/f;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LF0/v;


# direct methods
.method public synthetic constructor <init>(LF0/v;I)V
    .locals 0

    iput p2, p0, Ls0/c;->I:I

    iput-object p1, p0, Ls0/c;->J:LF0/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;LB4/d;)Ljava/lang/Object;
    .locals 1

    iget p2, p0, Ls0/c;->I:I

    packed-switch p2, :pswitch_data_0

    check-cast p1, LW/h;

    instance-of p2, p1, LW/k;

    iget-object v0, p0, Ls0/c;->J:LF0/v;

    if-eqz p2, :cond_0

    invoke-virtual {v0, p1}, LF0/v;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    instance-of p2, p1, LW/l;

    if-eqz p2, :cond_1

    check-cast p1, LW/l;

    iget-object p1, p1, LW/l;->a:LW/k;

    invoke-virtual {v0, p1}, LF0/v;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    instance-of p2, p1, LW/j;

    if-eqz p2, :cond_2

    check-cast p1, LW/j;

    iget-object p1, p1, LW/j;->a:LW/k;

    invoke-virtual {v0, p1}, LF0/v;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    instance-of p2, p1, LW/b;

    if-eqz p2, :cond_3

    invoke-virtual {v0, p1}, LF0/v;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    instance-of p2, p1, LW/c;

    if-eqz p2, :cond_4

    check-cast p1, LW/c;

    iget-object p1, p1, LW/c;->a:LW/b;

    invoke-virtual {v0, p1}, LF0/v;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_4
    instance-of p2, p1, LW/a;

    if-eqz p2, :cond_5

    check-cast p1, LW/a;

    iget-object p1, p1, LW/a;->a:LW/b;

    invoke-virtual {v0, p1}, LF0/v;->remove(Ljava/lang/Object;)Z

    :cond_5
    :goto_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    check-cast p1, LW/h;

    instance-of p2, p1, LW/f;

    iget-object v0, p0, Ls0/c;->J:LF0/v;

    if-eqz p2, :cond_6

    invoke-virtual {v0, p1}, LF0/v;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_6
    instance-of p2, p1, LW/g;

    if-eqz p2, :cond_7

    check-cast p1, LW/g;

    iget-object p1, p1, LW/g;->a:LW/f;

    invoke-virtual {v0, p1}, LF0/v;->remove(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_7
    instance-of p2, p1, LW/d;

    if-eqz p2, :cond_8

    invoke-virtual {v0, p1}, LF0/v;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_8
    instance-of p2, p1, LW/e;

    if-eqz p2, :cond_9

    check-cast p1, LW/e;

    iget-object p1, p1, LW/e;->a:LW/d;

    invoke-virtual {v0, p1}, LF0/v;->remove(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_9
    instance-of p2, p1, LW/k;

    if-eqz p2, :cond_a

    invoke-virtual {v0, p1}, LF0/v;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_a
    instance-of p2, p1, LW/l;

    if-eqz p2, :cond_b

    check-cast p1, LW/l;

    iget-object p1, p1, LW/l;->a:LW/k;

    invoke-virtual {v0, p1}, LF0/v;->remove(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_b
    instance-of p2, p1, LW/j;

    if-eqz p2, :cond_c

    check-cast p1, LW/j;

    iget-object p1, p1, LW/j;->a:LW/k;

    invoke-virtual {v0, p1}, LF0/v;->remove(Ljava/lang/Object;)Z

    :cond_c
    :goto_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
