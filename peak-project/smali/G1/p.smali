.class public final LG1/p;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:I

.field public final synthetic L:Ljava/lang/Object;

.field public final synthetic M:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;LH0/q;Lx4/c;II)V
    .locals 0

    .line 1
    iput p5, p0, LG1/p;->I:I

    iput-object p1, p0, LG1/p;->L:Ljava/lang/Object;

    iput-object p2, p0, LG1/p;->J:Ljava/lang/Object;

    iput-object p3, p0, LG1/p;->M:Ljava/lang/Object;

    iput p4, p0, LG1/p;->K:I

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;II)V
    .locals 0

    .line 2
    iput p5, p0, LG1/p;->I:I

    iput-object p1, p0, LG1/p;->L:Ljava/lang/Object;

    iput-object p2, p0, LG1/p;->M:Ljava/lang/Object;

    iput-object p3, p0, LG1/p;->J:Ljava/lang/Object;

    iput p4, p0, LG1/p;->K:I

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    iget v0, p0, LG1/p;->I:I

    check-cast p1, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    packed-switch v0, :pswitch_data_0

    iget p2, p0, LG1/p;->K:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LG1/p;->J:Ljava/lang/Object;

    check-cast v0, LD0/g;

    iget-object v1, p0, LG1/p;->L:Ljava/lang/Object;

    check-cast v1, Lx2/k;

    iget-object v2, p0, LG1/p;->M:Ljava/lang/Object;

    check-cast v2, LE0/i;

    invoke-static {v1, v2, v0, p1, p2}, LP3/m5;->a(Lx2/k;LE0/i;LD0/g;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    iget p2, p0, LG1/p;->K:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LG1/p;->L:Ljava/lang/Object;

    check-cast v0, Ls0/i;

    iget-object v1, p0, LG1/p;->M:Ljava/lang/Object;

    check-cast v1, Ls0/A;

    iget-object v2, p0, LG1/p;->J:Ljava/lang/Object;

    check-cast v2, Ls0/k0;

    invoke-static {v0, v1, v2, p1, p2}, Ls0/s;->a(Ls0/i;Ls0/A;Ls0/k0;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    iget p2, p0, LG1/p;->K:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LG1/p;->L:Ljava/lang/Object;

    check-cast v0, Lg1/s0;

    iget-object v1, p0, LG1/p;->M:Ljava/lang/Object;

    check-cast v1, Lh1/Z;

    iget-object v2, p0, LG1/p;->J:Ljava/lang/Object;

    check-cast v2, LD0/g;

    invoke-static {v0, v1, v2, p1, p2}, Lh1/n0;->a(Lg1/s0;Lh1/Z;LD0/g;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_2
    iget p2, p0, LG1/p;->K:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LG1/p;->M:Ljava/lang/Object;

    check-cast v0, LK4/e;

    iget-object v1, p0, LG1/p;->L:Ljava/lang/Object;

    check-cast v1, Le1/h0;

    iget-object v2, p0, LG1/p;->J:Ljava/lang/Object;

    check-cast v2, LH0/q;

    invoke-static {v1, v2, v0, p1, p2}, Le1/d0;->b(Le1/h0;LH0/q;LK4/e;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_3
    iget p2, p0, LG1/p;->K:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LG1/p;->M:Ljava/lang/Object;

    check-cast v0, LK4/c;

    iget-object v1, p0, LG1/p;->L:Ljava/lang/Object;

    check-cast v1, LK4/c;

    iget-object v2, p0, LG1/p;->J:Ljava/lang/Object;

    check-cast v2, LH0/q;

    invoke-static {p2, v2, v1, v0, p1}, Landroidx/compose/ui/viewinterop/a;->a(ILH0/q;LK4/c;LK4/c;Lv0/r;)V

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
