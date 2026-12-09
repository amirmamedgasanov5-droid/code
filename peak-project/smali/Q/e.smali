.class public final LQ/e;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, LQ/e;->I:I

    iput-object p2, p0, LQ/e;->J:Ljava/lang/Object;

    const/4 p1, 0x3

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    iget v0, p0, LQ/e;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, LR/s0;

    check-cast p2, Lv0/r;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    const p1, 0x38f969d6

    invoke-virtual {p2, p1}, Lv0/r;->Z(I)V

    const/4 p1, 0x0

    invoke-virtual {p2, p1}, Lv0/r;->p(Z)V

    iget-object p1, p0, LQ/e;->J:Ljava/lang/Object;

    check-cast p1, LR/z;

    return-object p1

    :pswitch_0
    check-cast p1, Le1/N;

    check-cast p2, Le1/K;

    check-cast p3, LD1/a;

    iget-wide v0, p3, LD1/a;->a:J

    invoke-interface {p2, v0, v1}, Le1/K;->q(J)Le1/X;

    move-result-object p2

    iget p3, p2, Le1/X;->I:I

    iget v0, p2, Le1/X;->J:I

    new-instance v1, LG1/d;

    iget-object v2, p0, LQ/e;->J:Ljava/lang/Object;

    check-cast v2, LQ/B;

    const/4 v3, 0x4

    invoke-direct {v1, p2, v3, v2}, LG1/d;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    sget-object p2, Ly4/t;->I:Ly4/t;

    invoke-interface {p1, p3, v0, p2, v1}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object p1

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
