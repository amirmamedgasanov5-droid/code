.class public final LQ/N;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LQ/O;


# direct methods
.method public synthetic constructor <init>(LQ/O;I)V
    .locals 0

    iput p2, p0, LQ/N;->I:I

    iput-object p1, p0, LQ/N;->J:LQ/O;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    iget v0, p0, LQ/N;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, LR/s0;

    sget-object v0, LQ/E;->I:LQ/E;

    sget-object v1, LQ/E;->J:LQ/E;

    invoke-interface {p1, v0, v1}, LR/s0;->c(LQ/E;LQ/E;)Z

    move-result v0

    iget-object v2, p0, LQ/N;->J:LQ/O;

    if-eqz v0, :cond_1

    iget-object p1, v2, LQ/O;->a0:LQ/P;

    iget-object p1, p1, LQ/P;->a:LQ/c0;

    iget-object p1, p1, LQ/c0;->b:LQ/a0;

    if-eqz p1, :cond_0

    iget-object p1, p1, LQ/a0;->b:LR/z;

    goto :goto_0

    :cond_0
    sget-object p1, LQ/K;->c:LR/i0;

    goto :goto_0

    :cond_1
    sget-object v0, LQ/E;->K:LQ/E;

    invoke-interface {p1, v1, v0}, LR/s0;->c(LQ/E;LQ/E;)Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, v2, LQ/O;->b0:LQ/Q;

    iget-object p1, p1, LQ/Q;->a:LQ/c0;

    iget-object p1, p1, LQ/c0;->b:LQ/a0;

    if-eqz p1, :cond_2

    iget-object p1, p1, LQ/a0;->b:LR/z;

    goto :goto_0

    :cond_2
    sget-object p1, LQ/K;->c:LR/i0;

    goto :goto_0

    :cond_3
    sget-object p1, LQ/K;->c:LR/i0;

    :goto_0
    return-object p1

    :pswitch_0
    check-cast p1, LR/s0;

    sget-object v0, LQ/E;->I:LQ/E;

    sget-object v1, LQ/E;->J:LQ/E;

    invoke-interface {p1, v0, v1}, LR/s0;->c(LQ/E;LQ/E;)Z

    move-result v0

    const/4 v2, 0x0

    iget-object v3, p0, LQ/N;->J:LQ/O;

    if-eqz v0, :cond_4

    iget-object p1, v3, LQ/O;->a0:LQ/P;

    iget-object p1, p1, LQ/P;->a:LQ/c0;

    iget-object p1, p1, LQ/c0;->c:LQ/A;

    if-eqz p1, :cond_6

    iget-object v2, p1, LQ/A;->c:LR/z;

    goto :goto_1

    :cond_4
    sget-object v0, LQ/E;->K:LQ/E;

    invoke-interface {p1, v1, v0}, LR/s0;->c(LQ/E;LQ/E;)Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, v3, LQ/O;->b0:LQ/Q;

    iget-object p1, p1, LQ/Q;->a:LQ/c0;

    iget-object p1, p1, LQ/c0;->c:LQ/A;

    if-eqz p1, :cond_6

    iget-object v2, p1, LQ/A;->c:LR/z;

    goto :goto_1

    :cond_5
    sget-object v2, LQ/K;->d:LR/i0;

    :cond_6
    :goto_1
    if-nez v2, :cond_7

    sget-object v2, LQ/K;->d:LR/i0;

    :cond_7
    return-object v2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
