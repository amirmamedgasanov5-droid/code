.class public final synthetic LT/A;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LK4/c;

.field public final synthetic K:LH0/q;

.field public final synthetic L:I


# direct methods
.method public synthetic constructor <init>(LH0/q;LK4/c;I)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    iput v0, p0, LT/A;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LT/A;->K:LH0/q;

    iput-object p2, p0, LT/A;->J:LK4/c;

    iput p3, p0, LT/A;->L:I

    return-void
.end method

.method public synthetic constructor <init>(LK4/c;LH0/q;I)V
    .locals 1

    .line 2
    const/4 v0, 0x1

    iput v0, p0, LT/A;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LT/A;->J:LK4/c;

    iput-object p2, p0, LT/A;->K:LH0/q;

    iput p3, p0, LT/A;->L:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, LT/A;->I:I

    check-cast p1, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p2, p0, LT/A;->L:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LT/A;->J:LK4/c;

    iget-object v1, p0, LT/A;->K:LH0/q;

    invoke-static {p2, v1, v0, p1}, LT2/J;->f(ILH0/q;LK4/c;Lv0/r;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    iget p2, p0, LT/A;->L:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LT/A;->K:LH0/q;

    iget-object v1, p0, LT/A;->J:LK4/c;

    invoke-static {p2, v0, v1, p1}, LO3/I3;->a(ILH0/q;LK4/c;Lv0/r;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
