.class public final synthetic LV2/Z0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LL2/j;

.field public final synthetic K:Lv0/Y;


# direct methods
.method public synthetic constructor <init>(LL2/j;Lv0/Y;I)V
    .locals 0

    iput p3, p0, LV2/Z0;->I:I

    iput-object p1, p0, LV2/Z0;->J:LL2/j;

    iput-object p2, p0, LV2/Z0;->K:Lv0/Y;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 2

    iget v0, p0, LV2/Z0;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LV2/Z0;->J:LL2/j;

    invoke-virtual {v0}, LL2/j;->b()V

    sget-object v0, LV2/P;->I:LV2/P;

    iget-object v1, p0, LV2/Z0;->K:Lv0/Y;

    invoke-interface {v1, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_0
    iget-object v0, p0, LV2/Z0;->J:LL2/j;

    invoke-virtual {v0}, LL2/j;->b()V

    sget-object v0, LV2/P;->I:LV2/P;

    iget-object v1, p0, LV2/Z0;->K:Lv0/Y;

    invoke-interface {v1, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
