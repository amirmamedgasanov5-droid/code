.class public final Lh1/q;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LM0/d;


# direct methods
.method public synthetic constructor <init>(LM0/d;I)V
    .locals 0

    iput p2, p0, Lh1/q;->I:I

    iput-object p1, p0, Lh1/q;->J:LM0/d;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lh1/q;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, LM0/v;

    iget-object v0, p0, Lh1/q;->J:LM0/d;

    iget v0, v0, LM0/d;->a:I

    invoke-virtual {p1, v0}, LM0/v;->o1(I)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_0
    check-cast p1, LM0/v;

    iget-object v0, p0, Lh1/q;->J:LM0/d;

    iget v0, v0, LM0/d;->a:I

    invoke-virtual {p1, v0}, LM0/v;->o1(I)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
