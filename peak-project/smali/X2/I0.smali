.class public final synthetic LX2/I0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LK4/c;

.field public final synthetic K:LK4/a;

.field public final synthetic L:I


# direct methods
.method public synthetic constructor <init>(LK4/a;LK4/c;I)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    iput v0, p0, LX2/I0;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LX2/I0;->K:LK4/a;

    iput-object p2, p0, LX2/I0;->J:LK4/c;

    iput p3, p0, LX2/I0;->L:I

    return-void
.end method

.method public synthetic constructor <init>(LK4/c;LK4/a;I)V
    .locals 1

    .line 2
    const/4 v0, 0x1

    iput v0, p0, LX2/I0;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LX2/I0;->J:LK4/c;

    iput-object p2, p0, LX2/I0;->K:LK4/a;

    iput p3, p0, LX2/I0;->L:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, LX2/I0;->I:I

    check-cast p1, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    packed-switch v0, :pswitch_data_0

    iget p2, p0, LX2/I0;->L:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LX2/I0;->J:LK4/c;

    iget-object v1, p0, LX2/I0;->K:LK4/a;

    invoke-static {p2, v1, v0, p1}, LX2/u1;->a(ILK4/a;LK4/c;Lv0/r;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    iget p2, p0, LX2/I0;->L:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LX2/I0;->K:LK4/a;

    iget-object v1, p0, LX2/I0;->J:LK4/c;

    invoke-static {p2, v0, v1, p1}, LX2/r1;->i(ILK4/a;LK4/c;Lv0/r;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
