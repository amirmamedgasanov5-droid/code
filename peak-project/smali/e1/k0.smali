.class public final Le1/k0;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:[Le1/n;


# direct methods
.method public synthetic constructor <init>([Le1/n;I)V
    .locals 0

    iput p2, p0, Le1/k0;->I:I

    iput-object p1, p0, Le1/k0;->J:[Le1/n;

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, Le1/k0;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Le1/W;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->floatValue()F

    move-result p2

    const/4 v0, 0x0

    iget-object v1, p0, Le1/k0;->J:[Le1/n;

    invoke-static {p1, v0, v1, p2}, Le1/d0;->d(Le1/W;Z[Le1/n;F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    return-object p1

    :pswitch_0
    check-cast p1, Le1/W;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->floatValue()F

    move-result p2

    const/4 v0, 0x1

    iget-object v1, p0, Le1/k0;->J:[Le1/n;

    invoke-static {p1, v0, v1, p2}, Le1/d0;->d(Le1/W;Z[Le1/n;F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
