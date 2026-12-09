.class public final synthetic LX2/P0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LH0/q;

.field public final synthetic K:LK4/a;

.field public final synthetic L:Z

.field public final synthetic M:I


# direct methods
.method public synthetic constructor <init>(LH0/q;LK4/a;ZI)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    iput v0, p0, LX2/P0;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LX2/P0;->J:LH0/q;

    iput-object p2, p0, LX2/P0;->K:LK4/a;

    iput-boolean p3, p0, LX2/P0;->L:Z

    iput p4, p0, LX2/P0;->M:I

    return-void
.end method

.method public synthetic constructor <init>(ZLK4/a;LH0/q;I)V
    .locals 1

    .line 2
    const/4 v0, 0x0

    iput v0, p0, LX2/P0;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, LX2/P0;->L:Z

    iput-object p2, p0, LX2/P0;->K:LK4/a;

    iput-object p3, p0, LX2/P0;->J:LH0/q;

    iput p4, p0, LX2/P0;->M:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    iget v0, p0, LX2/P0;->I:I

    check-cast p1, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    iget p2, p0, LX2/P0;->M:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LX2/P0;->J:LH0/q;

    iget-object v1, p0, LX2/P0;->K:LK4/a;

    iget-boolean v2, p0, LX2/P0;->L:Z

    invoke-static {p2, v0, v1, p1, v2}, LP3/j0;->c(ILH0/q;LK4/a;Lv0/r;Z)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p2, p0, LX2/P0;->M:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LX2/P0;->K:LK4/a;

    iget-object v1, p0, LX2/P0;->J:LH0/q;

    iget-boolean v2, p0, LX2/P0;->L:Z

    invoke-static {p2, v1, v0, p1, v2}, LX2/r1;->g(ILH0/q;LK4/a;Lv0/r;Z)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
