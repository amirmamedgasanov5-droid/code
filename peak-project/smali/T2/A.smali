.class public final synthetic LT2/A;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LT2/u;

.field public final synthetic K:LH0/q;

.field public final synthetic L:I


# direct methods
.method public synthetic constructor <init>(LT2/u;LH0/q;II)V
    .locals 0

    iput p4, p0, LT2/A;->I:I

    iput-object p1, p0, LT2/A;->J:LT2/u;

    iput-object p2, p0, LT2/A;->K:LH0/q;

    iput p3, p0, LT2/A;->L:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, LT2/A;->I:I

    check-cast p1, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    packed-switch v0, :pswitch_data_0

    iget p2, p0, LT2/A;->L:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LT2/A;->J:LT2/u;

    iget-object v1, p0, LT2/A;->K:LH0/q;

    invoke-static {v0, v1, p1, p2}, LT2/J;->b(LT2/u;LH0/q;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    iget p2, p0, LT2/A;->L:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LT2/A;->J:LT2/u;

    iget-object v1, p0, LT2/A;->K:LH0/q;

    invoke-static {v0, v1, p1, p2}, LT2/J;->c(LT2/u;LH0/q;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
