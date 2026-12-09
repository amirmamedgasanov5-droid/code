.class public final LH1/B;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:I

.field public final synthetic K:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(IILjava/lang/Object;)V
    .locals 0

    iput p2, p0, LH1/B;->I:I

    iput-object p3, p0, LH1/B;->K:Ljava/lang/Object;

    iput p1, p0, LH1/B;->J:I

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget v0, p0, LH1/B;->I:I

    check-cast p1, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    packed-switch v0, :pswitch_data_0

    iget p2, p0, LH1/B;->J:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LH1/B;->K:Ljava/lang/Object;

    check-cast v0, Ly2/p;

    invoke-static {v0, p1, p2}, LP3/l5;->a(Ly2/p;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    iget p2, p0, LH1/B;->J:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LH1/B;->K:Ljava/lang/Object;

    check-cast v0, Lr1/N;

    invoke-static {v0, p1, p2}, Ls0/e0;->a(Lr1/N;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    iget p2, p0, LH1/B;->J:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LH1/B;->K:Ljava/lang/Object;

    check-cast v0, Lh1/m0;

    invoke-virtual {v0, p2, p1}, Lh1/m0;->a(ILv0/r;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_2
    iget p2, p0, LH1/B;->J:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LH1/B;->K:Ljava/lang/Object;

    check-cast v0, LH1/J;

    invoke-virtual {v0, p2, p1}, LH1/J;->a(ILv0/r;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_3
    iget p2, p0, LH1/B;->J:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LH1/B;->K:Ljava/lang/Object;

    check-cast v0, LH1/C;

    invoke-virtual {v0, p2, p1}, LH1/C;->a(ILv0/r;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
