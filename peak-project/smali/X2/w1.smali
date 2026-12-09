.class public final synthetic LX2/w1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:F

.field public final synthetic K:I


# direct methods
.method public synthetic constructor <init>(FII)V
    .locals 0

    iput p3, p0, LX2/w1;->I:I

    iput p1, p0, LX2/w1;->J:F

    iput p2, p0, LX2/w1;->K:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget v0, p0, LX2/w1;->I:I

    check-cast p1, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    packed-switch v0, :pswitch_data_0

    iget p2, p0, LX2/w1;->K:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget v0, p0, LX2/w1;->J:F

    invoke-static {v0, p1, p2}, LX2/A1;->b(FLv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    iget p2, p0, LX2/w1;->K:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget v0, p0, LX2/w1;->J:F

    invoke-static {v0, p1, p2}, LX2/A1;->d(FLv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    iget p2, p0, LX2/w1;->K:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget v0, p0, LX2/w1;->J:F

    invoke-static {v0, p1, p2}, LX2/A1;->a(FLv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_2
    iget p2, p0, LX2/w1;->K:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget v0, p0, LX2/w1;->J:F

    invoke-static {v0, p1, p2}, LX2/A1;->c(FLv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
