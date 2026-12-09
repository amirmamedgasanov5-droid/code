.class public final Lh1/L;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:Ljava/lang/Object;

.field public final synthetic L:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    iput p4, p0, Lh1/L;->I:I

    iput-object p1, p0, Lh1/L;->J:Ljava/lang/Object;

    iput-object p2, p0, Lh1/L;->K:Ljava/lang/Object;

    iput-object p3, p0, Lh1/L;->L:Ljava/lang/Object;

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    iget v0, p0, Lh1/L;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->floatValue()F

    new-instance p2, Ly2/u;

    iget-object v0, p0, Lh1/L;->L:Ljava/lang/Object;

    check-cast v0, Lx2/k;

    iget-object v1, p0, Lh1/L;->K:Ljava/lang/Object;

    check-cast v1, LR/f0;

    const/4 v2, 0x0

    invoke-direct {p2, p1, v1, v0, v2}, Ly2/u;-><init>(FLR/f0;Lx2/k;LB4/d;)V

    iget-object p1, p0, Lh1/L;->J:Ljava/lang/Object;

    check-cast p1, LU4/w;

    const/4 v0, 0x3

    invoke-static {p1, v2, v2, p2, v0}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    check-cast p1, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    and-int/lit8 v0, p2, 0x3

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v0, v1, :cond_0

    move v0, v3

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    and-int/2addr p2, v3

    invoke-virtual {p1, p2, v0}, Lv0/r;->R(IZ)Z

    move-result p2

    if-eqz p2, :cond_1

    iget-object p2, p0, Lh1/L;->J:Ljava/lang/Object;

    check-cast p2, Lh1/v;

    iget-object v0, p0, Lh1/L;->K:Ljava/lang/Object;

    check-cast v0, Lh1/Z;

    iget-object v1, p0, Lh1/L;->L:Ljava/lang/Object;

    check-cast v1, LD0/g;

    invoke-static {p2, v0, v1, p1, v2}, Lh1/n0;->a(Lg1/s0;Lh1/Z;LD0/g;Lv0/r;I)V

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Lv0/r;->U()V

    :goto_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
