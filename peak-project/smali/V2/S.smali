.class public final synthetic LV2/S;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LV2/h0;


# direct methods
.method public synthetic constructor <init>(LV2/h0;I)V
    .locals 0

    iput p2, p0, LV2/S;->I:I

    iput-object p1, p0, LV2/S;->J:LV2/h0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 3

    iget v0, p0, LV2/S;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LV2/S;->J:LV2/h0;

    iget-object v0, v0, LV2/h0;->i:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_0
    iget-object v0, p0, LV2/S;->J:LV2/h0;

    invoke-static {v0}, LV2/g0;->d(LV2/h0;)I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    const/4 v2, -0x1

    :cond_0
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v0, v0, LV2/h0;->a:Lv0/g0;

    invoke-virtual {v0, v1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_1
    iget-object v0, p0, LV2/S;->J:LV2/h0;

    invoke-static {v0}, LV2/g0;->d(LV2/h0;)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    const/4 v2, -0x1

    :cond_1
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v0, v0, LV2/h0;->a:Lv0/g0;

    invoke-virtual {v0, v1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_2
    iget-object v0, p0, LV2/S;->J:LV2/h0;

    invoke-static {v0}, LV2/g0;->d(LV2/h0;)I

    move-result v1

    if-nez v1, :cond_2

    const/4 v1, -0x1

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v0, v0, LV2/h0;->a:Lv0/g0;

    invoke-virtual {v0, v1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_3
    iget-object v0, p0, LV2/S;->J:LV2/h0;

    iget-object v0, v0, LV2/h0;->b:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_4
    const/4 v0, 0x2

    iget-object v1, p0, LV2/S;->J:LV2/h0;

    invoke-virtual {v1, v0}, LV2/h0;->a(I)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_5
    const/4 v0, 0x1

    iget-object v1, p0, LV2/S;->J:LV2/h0;

    invoke-virtual {v1, v0}, LV2/h0;->a(I)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_6
    const/4 v0, 0x0

    iget-object v1, p0, LV2/S;->J:LV2/h0;

    invoke-virtual {v1, v0}, LV2/h0;->a(I)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_7
    const/4 v0, 0x0

    iget-object v1, p0, LV2/S;->J:LV2/h0;

    invoke-virtual {v1, v0}, LV2/h0;->a(I)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
