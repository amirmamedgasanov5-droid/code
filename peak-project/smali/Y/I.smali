.class public final synthetic LY/I;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LY/J;

.field public final synthetic K:LY/L;


# direct methods
.method public synthetic constructor <init>(LY/J;LY/L;I)V
    .locals 0

    iput p3, p0, LY/I;->I:I

    iput-object p1, p0, LY/I;->J:LY/J;

    iput-object p2, p0, LY/I;->K:LY/L;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, LY/I;->I:I

    check-cast p1, Le1/X;

    packed-switch v0, :pswitch_data_0

    if-eqz p1, :cond_0

    iget-object v0, p0, LY/I;->K:LY/L;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Le1/X;->F0()I

    move-result v0

    invoke-virtual {p1}, Le1/X;->C0()I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    move p1, v0

    :goto_0
    invoke-static {v0, p1}, LO/k;->a(II)J

    move-result-wide v0

    new-instance p1, LO/k;

    invoke-direct {p1, v0, v1}, LO/k;-><init>(J)V

    iget-object p1, p0, LY/I;->J:LY/J;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    if-eqz p1, :cond_1

    iget-object v0, p0, LY/I;->K:LY/L;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Le1/X;->F0()I

    move-result v0

    invoke-virtual {p1}, Le1/X;->C0()I

    move-result p1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    move p1, v0

    :goto_1
    invoke-static {v0, p1}, LO/k;->a(II)J

    move-result-wide v0

    new-instance p1, LO/k;

    invoke-direct {p1, v0, v1}, LO/k;-><init>(J)V

    iget-object p1, p0, LY/I;->J:LY/J;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
