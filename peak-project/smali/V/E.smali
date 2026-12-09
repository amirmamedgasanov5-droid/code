.class public final synthetic LV/E;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lkotlin/jvm/internal/r;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/internal/r;I)V
    .locals 0

    iput p2, p0, LV/E;->I:I

    iput-object p1, p0, LV/E;->J:Lkotlin/jvm/internal/r;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget v0, p0, LV/E;->I:I

    check-cast p1, La1/r;

    check-cast p2, Ljava/lang/Float;

    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p2

    packed-switch v0, :pswitch_data_0

    const-string v0, "<unused var>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, LV/E;->J:Lkotlin/jvm/internal/r;

    iget v0, p1, Lkotlin/jvm/internal/r;->I:F

    add-float/2addr v0, p2

    iput v0, p1, Lkotlin/jvm/internal/r;->I:F

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    const-string v0, "<unused var>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, LV/E;->J:Lkotlin/jvm/internal/r;

    iget v0, p1, Lkotlin/jvm/internal/r;->I:F

    add-float/2addr v0, p2

    iput v0, p1, Lkotlin/jvm/internal/r;->I:F

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    const-string v0, "<unused var>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, LV/E;->J:Lkotlin/jvm/internal/r;

    iget v0, p1, Lkotlin/jvm/internal/r;->I:F

    add-float/2addr v0, p2

    iput v0, p1, Lkotlin/jvm/internal/r;->I:F

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_2
    invoke-virtual {p1}, La1/r;->a()V

    iget-object p1, p0, LV/E;->J:Lkotlin/jvm/internal/r;

    iput p2, p1, Lkotlin/jvm/internal/r;->I:F

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_3
    invoke-virtual {p1}, La1/r;->a()V

    iget-object p1, p0, LV/E;->J:Lkotlin/jvm/internal/r;

    iput p2, p1, Lkotlin/jvm/internal/r;->I:F

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
