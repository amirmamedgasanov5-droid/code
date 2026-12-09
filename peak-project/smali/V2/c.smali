.class public final synthetic LV2/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lkotlin/jvm/internal/r;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/internal/r;I)V
    .locals 0

    iput p2, p0, LV2/c;->I:I

    iput-object p1, p0, LV2/c;->J:Lkotlin/jvm/internal/r;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget v0, p0, LV2/c;->I:I

    check-cast p1, LN0/b;

    packed-switch v0, :pswitch_data_0

    const/4 p1, 0x0

    iget-object v0, p0, LV2/c;->J:Lkotlin/jvm/internal/r;

    iput p1, v0, Lkotlin/jvm/internal/r;->I:F

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    const/4 p1, 0x0

    iget-object v0, p0, LV2/c;->J:Lkotlin/jvm/internal/r;

    iput p1, v0, Lkotlin/jvm/internal/r;->I:F

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    const/4 p1, 0x0

    iget-object v0, p0, LV2/c;->J:Lkotlin/jvm/internal/r;

    iput p1, v0, Lkotlin/jvm/internal/r;->I:F

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
