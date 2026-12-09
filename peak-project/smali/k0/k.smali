.class public final synthetic Lk0/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:I

.field public final synthetic K:J

.field public final synthetic L:I


# direct methods
.method public synthetic constructor <init>(IIIJ)V
    .locals 0

    iput p3, p0, Lk0/k;->I:I

    iput p1, p0, Lk0/k;->J:I

    iput-wide p4, p0, Lk0/k;->K:J

    iput p2, p0, Lk0/k;->L:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    iget v0, p0, Lk0/k;->I:I

    check-cast p1, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    packed-switch v0, :pswitch_data_0

    iget p2, p0, Lk0/k;->L:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget v0, p0, Lk0/k;->J:I

    iget-wide v1, p0, Lk0/k;->K:J

    invoke-static {v0, v1, v2, p1, p2}, Lk0/l;->b(IJLv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    iget p2, p0, Lk0/k;->L:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget v0, p0, Lk0/k;->J:I

    iget-wide v1, p0, Lk0/k;->K:J

    invoke-static {v0, v1, v2, p1, p2}, Lk0/l;->b(IJLv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
