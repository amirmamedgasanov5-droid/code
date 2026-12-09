.class public final LH1/j;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LH0/q;

.field public final synthetic K:LK4/e;

.field public final synthetic L:I


# direct methods
.method public synthetic constructor <init>(LH0/q;LK4/e;II)V
    .locals 0

    iput p4, p0, LH1/j;->I:I

    iput-object p1, p0, LH1/j;->J:LH0/q;

    iput-object p2, p0, LH1/j;->K:LK4/e;

    iput p3, p0, LH1/j;->L:I

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, LH1/j;->I:I

    check-cast p1, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    packed-switch v0, :pswitch_data_0

    iget p2, p0, LH1/j;->L:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LH1/j;->J:LH0/q;

    iget-object v1, p0, LH1/j;->K:LK4/e;

    invoke-static {v0, v1, p1, p2}, Le1/d0;->a(LH0/q;LK4/e;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    iget p2, p0, LH1/j;->L:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LH1/j;->J:LH0/q;

    iget-object v1, p0, LH1/j;->K:LK4/e;

    invoke-static {v0, v1, p1, p2}, LO3/M;->b(LH0/q;LK4/e;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
