.class public final synthetic LM2/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LK4/a;


# direct methods
.method public synthetic constructor <init>(LK4/a;I)V
    .locals 0

    iput p2, p0, LM2/f;->I:I

    iput-object p1, p0, LM2/f;->J:LK4/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 2

    iget v0, p0, LM2/f;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LM2/f;->J:LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_0
    iget-object v0, p0, LM2/f;->J:LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_1
    iget-object v0, p0, LM2/f;->J:LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_2
    iget-object v0, p0, LM2/f;->J:LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_3
    iget-object v0, p0, LM2/f;->J:LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_4
    iget-object v0, p0, LM2/f;->J:LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_5
    iget-object v0, p0, LM2/f;->J:LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_6
    iget-object v0, p0, LM2/f;->J:LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_7
    iget-object v0, p0, LM2/f;->J:LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_8
    sget-object v0, LI2/a;->a:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, LM2/f;->J:LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    :cond_0
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_9
    iget-object v0, p0, LM2/f;->J:LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_a
    iget-object v0, p0, LM2/f;->J:LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_b
    iget-object v0, p0, LM2/f;->J:LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_c
    iget-object v0, p0, LM2/f;->J:LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_d
    iget-object v0, p0, LM2/f;->J:LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_e
    iget-object v0, p0, LM2/f;->J:LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v0

    :pswitch_f
    iget-object v0, p0, LM2/f;->J:LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    return-object v0

    :pswitch_10
    iget-object v0, p0, LM2/f;->J:LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    const v1, 0x3a83126f    # 0.001f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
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
