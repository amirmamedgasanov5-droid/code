.class public final synthetic LV2/I;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LK4/a;

.field public final synthetic K:LK4/a;

.field public final synthetic L:I


# direct methods
.method public synthetic constructor <init>(LK4/a;LK4/a;II)V
    .locals 0

    iput p4, p0, LV2/I;->I:I

    iput-object p1, p0, LV2/I;->J:LK4/a;

    iput-object p2, p0, LV2/I;->K:LK4/a;

    iput p3, p0, LV2/I;->L:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, LV2/I;->I:I

    check-cast p1, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p2, p0, LV2/I;->L:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LV2/I;->J:LK4/a;

    iget-object v1, p0, LV2/I;->K:LK4/a;

    invoke-static {v0, v1, p1, p2}, LV2/O;->c(LK4/a;LK4/a;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    iget p2, p0, LV2/I;->L:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LV2/I;->J:LK4/a;

    iget-object v1, p0, LV2/I;->K:LK4/a;

    invoke-static {v0, v1, p1, p2}, LV2/K;->a(LK4/a;LK4/a;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
