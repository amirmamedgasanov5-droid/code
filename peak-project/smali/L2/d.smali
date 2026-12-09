.class public final synthetic LL2/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:I

.field public final synthetic K:I

.field public final synthetic L:Ljava/lang/Object;

.field public final synthetic M:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(LH0/q;LD0/g;II)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    iput v0, p0, LL2/d;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LL2/d;->L:Ljava/lang/Object;

    iput-object p2, p0, LL2/d;->M:Ljava/lang/Object;

    iput p3, p0, LL2/d;->J:I

    iput p4, p0, LL2/d;->K:I

    return-void
.end method

.method public synthetic constructor <init>(La0/i;ILjava/lang/Object;I)V
    .locals 1

    .line 2
    const/4 v0, 0x1

    iput v0, p0, LL2/d;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LL2/d;->L:Ljava/lang/Object;

    iput p2, p0, LL2/d;->J:I

    iput-object p3, p0, LL2/d;->M:Ljava/lang/Object;

    iput p4, p0, LL2/d;->K:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    iget v0, p0, LL2/d;->I:I

    check-cast p1, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    iget p2, p0, LL2/d;->K:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LL2/d;->L:Ljava/lang/Object;

    check-cast v0, La0/i;

    iget v1, p0, LL2/d;->J:I

    iget-object v2, p0, LL2/d;->M:Ljava/lang/Object;

    invoke-virtual {v0, v1, v2, p1, p2}, La0/i;->a(ILjava/lang/Object;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p2, p0, LL2/d;->J:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LL2/d;->M:Ljava/lang/Object;

    check-cast v0, LD0/g;

    iget v1, p0, LL2/d;->K:I

    iget-object v2, p0, LL2/d;->L:Ljava/lang/Object;

    check-cast v2, LH0/q;

    invoke-static {v2, v0, p1, p2, v1}, LL2/e;->a(LH0/q;LD0/g;Lv0/r;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
