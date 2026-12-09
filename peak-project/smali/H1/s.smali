.class public final LH1/s;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Le1/X;


# direct methods
.method public synthetic constructor <init>(Le1/X;I)V
    .locals 0

    iput p2, p0, LH1/s;->I:I

    iput-object p1, p0, LH1/s;->J:Le1/X;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, LH1/s;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Le1/W;

    iget-object v0, p0, LH1/s;->J:Le1/X;

    const/4 v1, 0x0

    invoke-static {p1, v0, v1, v1}, Le1/W;->B(Le1/W;Le1/X;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    check-cast p1, Le1/W;

    iget-object v0, p0, LH1/s;->J:Le1/X;

    const/4 v1, 0x0

    invoke-static {p1, v0, v1, v1}, Le1/W;->H(Le1/W;Le1/X;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    check-cast p1, Le1/W;

    iget-object v0, p0, LH1/s;->J:Le1/X;

    const/4 v1, 0x0

    invoke-static {p1, v0, v1, v1}, Le1/W;->B(Le1/W;Le1/X;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_2
    check-cast p1, Le1/W;

    iget-object v0, p0, LH1/s;->J:Le1/X;

    const/4 v1, 0x0

    invoke-static {p1, v0, v1, v1}, Le1/W;->B(Le1/W;Le1/X;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_3
    check-cast p1, Le1/W;

    iget-object v0, p0, LH1/s;->J:Le1/X;

    const/4 v1, 0x0

    invoke-static {p1, v0, v1, v1}, Le1/W;->B(Le1/W;Le1/X;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_4
    check-cast p1, Le1/W;

    iget-object v0, p0, LH1/s;->J:Le1/X;

    const/4 v1, 0x0

    invoke-static {p1, v0, v1, v1}, Le1/W;->G(Le1/W;Le1/X;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_5
    check-cast p1, Le1/W;

    iget-object v0, p0, LH1/s;->J:Le1/X;

    const/4 v1, 0x0

    invoke-static {p1, v0, v1, v1}, Le1/W;->G(Le1/W;Le1/X;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
