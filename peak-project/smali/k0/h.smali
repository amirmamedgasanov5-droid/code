.class public final synthetic Lk0/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LH0/q;

.field public final synthetic K:LD0/g;

.field public final synthetic L:I


# direct methods
.method public synthetic constructor <init>(LH0/q;LD0/g;II)V
    .locals 0

    iput p4, p0, Lk0/h;->I:I

    iput-object p1, p0, Lk0/h;->J:LH0/q;

    iput-object p2, p0, Lk0/h;->K:LD0/g;

    iput p3, p0, Lk0/h;->L:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, Lk0/h;->I:I

    check-cast p1, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    packed-switch v0, :pswitch_data_0

    iget p2, p0, Lk0/h;->L:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, Lk0/h;->K:LD0/g;

    iget-object v1, p0, Lk0/h;->J:LH0/q;

    invoke-static {v1, v0, p1, p2}, LP3/p0;->a(LH0/q;LD0/g;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    iget p2, p0, Lk0/h;->L:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, Lk0/h;->K:LD0/g;

    iget-object v1, p0, Lk0/h;->J:LH0/q;

    invoke-static {v1, v0, p1, p2}, LP2/c;->a(LH0/q;LD0/g;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    iget p2, p0, Lk0/h;->L:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, Lk0/h;->K:LD0/g;

    iget-object v1, p0, Lk0/h;->J:LH0/q;

    invoke-static {v1, v0, p1, p2}, LP2/c;->b(LH0/q;LD0/g;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_2
    iget p2, p0, Lk0/h;->L:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, Lk0/h;->K:LD0/g;

    iget-object v1, p0, Lk0/h;->J:LH0/q;

    invoke-static {v1, v0, p1, p2}, Lk0/l;->d(LH0/q;LD0/g;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_3
    iget p2, p0, Lk0/h;->L:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, Lk0/h;->K:LD0/g;

    iget-object v1, p0, Lk0/h;->J:LH0/q;

    invoke-static {v1, v0, p1, p2}, LO3/U4;->b(LH0/q;LD0/g;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_4
    iget p2, p0, Lk0/h;->L:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, Lk0/h;->K:LD0/g;

    iget-object v1, p0, Lk0/h;->J:LH0/q;

    invoke-static {v1, v0, p1, p2}, LO3/U4;->a(LH0/q;LD0/g;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
