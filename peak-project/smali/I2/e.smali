.class public final synthetic LI2/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lv0/Y;

.field public final synthetic K:Lv0/Y;


# direct methods
.method public synthetic constructor <init>(Lv0/Y;Lv0/Y;I)V
    .locals 0

    iput p3, p0, LI2/e;->I:I

    iput-object p1, p0, LI2/e;->J:Lv0/Y;

    iput-object p2, p0, LI2/e;->K:Lv0/Y;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 5

    iget v0, p0, LI2/e;->I:I

    packed-switch v0, :pswitch_data_0

    const/4 v0, 0x0

    iget-object v1, p0, LI2/e;->J:Lv0/Y;

    invoke-static {v1, v0}, LX2/r1;->j(Lv0/Y;Z)V

    iget-object v0, p0, LI2/e;->K:Lv0/Y;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_0
    iget-object v0, p0, LI2/e;->J:Lv0/Y;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    iget-object v0, p0, LI2/e;->K:Lv0/Y;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_1
    iget-object v0, p0, LI2/e;->J:Lv0/Y;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    iget-object v0, p0, LI2/e;->K:Lv0/Y;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_2
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iget-object v1, p0, LI2/e;->J:Lv0/Y;

    invoke-interface {v1, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    iget-object v0, p0, LI2/e;->K:Lv0/Y;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_3
    iget-object v0, p0, LI2/e;->J:Lv0/Y;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v0, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    iget-object v0, p0, LI2/e;->K:Lv0/Y;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_4
    iget-object v0, p0, LI2/e;->J:Lv0/Y;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v0, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    iget-object v0, p0, LI2/e;->K:Lv0/Y;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_5
    sget-object v0, LR2/y;->J:LR2/y;

    iget-object v1, p0, LI2/e;->J:Lv0/Y;

    invoke-interface {v1, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    sget-object v0, LR2/b;->I:LR2/b;

    iget-object v1, p0, LI2/e;->K:Lv0/Y;

    invoke-interface {v1, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_6
    const/4 v0, 0x0

    iget-object v1, p0, LI2/e;->J:Lv0/Y;

    invoke-interface {v1, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    sget-object v0, LR2/y;->J:LR2/y;

    iget-object v1, p0, LI2/e;->K:Lv0/Y;

    invoke-interface {v1, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_7
    iget-object v0, p0, LI2/e;->J:Lv0/Y;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LI2/b;

    iget-object v2, p0, LI2/e;->K:Lv0/Y;

    if-nez v1, :cond_0

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LI2/b;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v3, v1, LI2/b;->a:Ljava/lang/Object;

    invoke-static {v3}, LP3/v5;->c(Ljava/util/List;)I

    move-result v4

    iget v1, v1, LI2/b;->b:I

    if-ge v1, v4, :cond_2

    add-int/lit8 v1, v1, 0x1

    new-instance v4, LI2/b;

    invoke-direct {v4, v1, v3}, LI2/b;-><init>(ILjava/util/List;)V

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LI2/b;

    if-eqz v1, :cond_1

    invoke-interface {v0, v4}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    invoke-interface {v2, v4}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    :cond_2
    :goto_0
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_8
    iget-object v0, p0, LI2/e;->J:Lv0/Y;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    iget-object v0, p0, LI2/e;->K:Lv0/Y;

    invoke-interface {v0, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_9
    iget-object v0, p0, LI2/e;->J:Lv0/Y;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LI2/b;

    iget-object v2, p0, LI2/e;->K:Lv0/Y;

    if-nez v1, :cond_3

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LI2/b;

    if-nez v1, :cond_3

    goto :goto_1

    :cond_3
    iget v3, v1, LI2/b;->b:I

    if-lez v3, :cond_5

    add-int/lit8 v3, v3, -0x1

    new-instance v4, LI2/b;

    iget-object v1, v1, LI2/b;->a:Ljava/lang/Object;

    invoke-direct {v4, v3, v1}, LI2/b;-><init>(ILjava/util/List;)V

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LI2/b;

    if-eqz v1, :cond_4

    invoke-interface {v0, v4}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    goto :goto_1

    :cond_4
    invoke-interface {v2, v4}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    :cond_5
    :goto_1
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_9
        :pswitch_8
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
